"""Synchronize the Packwiz release files and a local Minecraft instance."""

import argparse
from dataclasses import dataclass, replace
from fnmatch import fnmatchcase
import hashlib
import io
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import tomllib
from urllib.request import urlopen
import zipfile


GAME_DIRS = {"agents", "config", "fontfiles", "groovy", "patchouli_books", "resourcepacks", "resources", "scripts"}
EXCLUDED_CONFIG = {"cleanroom_load_timings.dat", "customloadingscreen_timings.nbt", "relauncher.json",
                   "stellarcore_*_cache_*.dat", "tconstruct_oredictcache.dat"}
# These configuration files are intentionally local-only.  They are removed
# from the Packwiz project and must not be re-added by a later Push.
EXCLUDED_CONFIG_PATHS = {
    "appliedenergistics2/customrecipes.cfg",
    "appliedenergistics2/items.csv",
    "jei/jei.cfg",
    "jei/worldsettings.cfg",
    "teamreborn/configdata.nbt",
}
# These specific fields are rewritten by the game or contain a player's current search text.
PROPERTIES_STAMP = rb"(?m)^#(?:Mon|Tue|Wed|Thu|Fri|Sat|Sun) [A-Za-z]{3} \d{2} \d{2}:\d{2}:\d{2} [^\r\n ]+ \d{4}(?:\r?\n|$)"
VOLATILE_CONFIG = {
    "config/ic2.ini": (rb"(?m)^; created [^\r\n]*(?:\r?\n|$)", b""),
    "config/appliedenergistics2/versionchecker.cfg": (rb"(?m)^([ \t]*S:lastCheck=)[^\r\n]*", rb"\1"),
    "config/jei/worldsettings.cfg": (rb"(?m)^([ \t]*S:filterText=)[^\r\n]*", rb"\1"),
    **{f"config/{name}": (PROPERTIES_STAMP, b"") for name in (
        "invtweaks.cfg", "lookatit.properties", "packetfixer.properties", "splash.properties",
    )},
}
EXCLUDED_ROOT = {".cleanroom", "cache", "crash-reports", "fancymenu_setups", "index.toml", "libraries", "local",
                 "logs", "pack.toml", "pcl", "saves", "screenshots", "shaderpacks", "unzipped", "versions"}
MODS = "mods/"
LOCAL_JAR_HASH = "sha256"


@dataclass(frozen=True)
class Entry:
    pack: str
    game: str
    algorithm: str
    digest: str
    source: str | Path | bytes  # Git blob, worktree file, or generated metafile
    metadata: dict | None = None
    comparable_digest: str | None = None

    @property
    def payload(self):
        return self.game.casefold(), self.algorithm, self.comparable_digest or self.digest


@dataclass(frozen=True)
class Installed:
    entry: Entry
    path: Path


def git(repo, *args, **kwargs):
    return subprocess.run(["git", "-C", repo, *args], check=True, **kwargs)


def safe_path(root, name):
    parts = name.split("/")
    if any(not p or p in {".", ".."} or p.endswith((" ", "."))
           or re.search(r'[\x00-\x1f\\:<>"|?*]', p)
           or re.fullmatch(r"(?i:CON|PRN|AUX|NUL|COM[1-9]|LPT[1-9])(?:\..*)?", p) for p in parts):
        raise ValueError(f"Unsafe pack path: {name!r}")
    path = root.joinpath(*parts)
    if path.is_symlink() or path.resolve() != path:
        raise ValueError(f"Cannot sync through a link: {path}")
    return path


def file_paths(root):
    if not root.exists():
        return

    def raise_error(error):
        raise error

    for folder, dirs, files in os.walk(root, onerror=raise_error):
        # A junction may look like a regular directory in Python 3.11.
        for name in dirs[:]:
            path = Path(folder, name)
            if path.is_symlink() or path.resolve() != path:
                dirs.remove(name)
        yield from (Path(folder, name) for name in files)


def pack_file(name):
    root, _, tail = name.casefold().partition("/")
    if (root in EXCLUDED_ROOT or root.startswith((".", "opencomputersmod-1.8.9a-"))
            or name.casefold().rsplit("/", 1)[-1] in {".ds_store", "thumbs.db"}):
        return False
    if root == "config":
        config_name = tail.casefold()
        filename = config_name.rsplit("/", 1)[-1]
        if config_name in EXCLUDED_CONFIG_PATHS or any(fnmatchcase(filename, p.casefold()) for p in EXCLUDED_CONFIG):
            return False
    if root != "mods":
        return True
    if tail.endswith(".pw.toml") and "/" not in tail:
        return True
    # Raw mods use submods in dev; the installer and game use a flat mods folder.
    return tail.startswith("submods/") and tail.endswith(".jar")


def put_once(entries, key, entry):
    if key in entries:
        before = entries[key]
        left = before.path.name if isinstance(before, Installed) else before.game
        right = entry.path.name if isinstance(entry, Installed) else entry.game
        raise ValueError(f"Duplicate pack or game entry: {left} / {right}")
    entries[key] = entry


def mod_identity(file):
    """Identify renamed local mods when Forge declares an unambiguous mod ID."""
    try:
        with zipfile.ZipFile(file) as archive:
            if "mcmod.info" not in archive.namelist():
                return None
            info = json.loads(archive.read("mcmod.info").decode("utf-8-sig"))
        if isinstance(info, dict):
            info = info.get("modList", [])
        ids = {mod.get("modid", "").casefold() for mod in info if isinstance(mod, dict)}
        ids.discard("")
        return ",".join(sorted(ids)) if ids else None
    except (ValueError, TypeError, AttributeError, zipfile.BadZipFile):
        return None


class Sync:
    def __init__(self, args, temporary):
        self.args = args
        self.repo = args.repo.resolve(strict=True)
        self.pack = safe_path(self.repo, "minecraft")
        self.instance = args.instance.resolve(strict=True)
        self.temp = temporary
        self.git_hash = "git:" + git(self.repo, "rev-parse", "--show-object-format",
                                     capture_output=True, text=True).stdout.strip()
        self.hashes = {}
        self.raw_ids = {}
        self.raw_blob_digests = {}

    def hash_file(self, path, algorithms):
        if not path.is_file() or path.is_symlink() or path.resolve() != path:
            raise ValueError(f"Expected a regular file: {path}")
        stats = path.stat()
        cached = self.hashes.setdefault((path, stats.st_size, stats.st_mtime_ns), {})
        wanted = {}
        for algorithm in sorted(set(algorithms) - cached.keys()):
            name = algorithm.removeprefix("git:")
            h = hashlib.new(name)
            if algorithm.startswith("git:"):
                h.update(f"blob {stats.st_size}\0".encode("ascii"))
            wanted[algorithm] = h
        if wanted:
            with path.open("rb") as data:
                while block := data.read(1024 * 1024):
                    for h in wanted.values():
                        h.update(block)
            cached.update((algorithm, h.hexdigest()) for algorithm, h in wanted.items())
        return cached

    def data(self, source):
        if isinstance(source, bytes):
            return source
        if isinstance(source, Path):
            return source.read_bytes()
        return git(self.repo, "cat-file", "blob", source, capture_output=True).stdout

    def ordinary(self, name, source, digest):
        comparison = VOLATILE_CONFIG.get(name.casefold())
        comparable_digest = None
        if comparison:
            pattern, replacement = comparison
            content = re.sub(pattern, replacement, self.data(source))
            comparable_digest = hashlib.sha256(content).hexdigest()
        return Entry(name, name, self.git_hash, digest, source, comparable_digest=comparable_digest)

    def raw(self, name, source, digest=None):
        filename = name.rsplit("/", 1)[-1]
        if isinstance(source, Path):
            digest = digest or self.hash_file(source, [LOCAL_JAR_HASH])[LOCAL_JAR_HASH]
            if digest not in self.raw_ids:
                self.raw_ids[digest] = mod_identity(source)
        else:
            digest = self.raw_blob_digests.get(source)
            if digest is None:
                data = self.data(source)
                digest = self.raw_blob_digests[source] = hashlib.sha256(data).hexdigest()
                if digest not in self.raw_ids:
                    self.raw_ids[digest] = mod_identity(io.BytesIO(data))
        # The Forge ID or filename pairs versions; only byte hashes prove equality.
        identity = self.raw_ids[digest] or filename.casefold()
        return "jar:" + identity, Entry(name, MODS + filename, LOCAL_JAR_HASH, digest, source)

    def pin(self, name, source, data):
        mod = tomllib.loads(data.decode("utf-8-sig"))
        filename = mod["filename"]
        if not filename.casefold().endswith(".jar") or "/" in filename:
            raise ValueError(f"Expected a JAR filename in {name}: {filename!r}")
        download = mod["download"]
        algorithm, digest = download["hash-format"].lower(), download["hash"].lower()
        check = hashlib.new(algorithm)
        if not re.fullmatch(rf"[0-9a-f]{{{check.digest_size * 2}}}", digest):
            raise ValueError(f"Invalid {algorithm} hash in {name}")
        key = "pin:" + name.casefold()
        for site in ("curseforge", "modrinth", "github"):
            project = mod.get("update", {}).get(site, {}).get("project-id")
            if project is not None:
                key = f"pin:{site}:{project}"
                break
        return key, Entry(name, MODS + filename, algorithm, digest, source, mod)

    def git_tree(self, revision):
        paths = git(self.repo, "ls-tree", "-r", "-z", revision, "--", "minecraft/",
                    capture_output=True).stdout.split(b"\0")[:-1]
        entries = {}
        for record in paths:
            info, raw_name = record.split(b"\t", 1)
            mode, _, oid = info.decode("ascii").split()
            name = raw_name.decode("utf-8").removeprefix("minecraft/")
            if pack_file(name):
                if mode not in {"100644", "100755"}:
                    raise ValueError(f"Cannot sync a non-regular pack file: {name}")
                entries[name] = oid
        pins = [oid for name, oid in entries.items() if name.startswith(MODS) and name.endswith(".pw.toml")]
        pin_data = {}
        if pins:
            out = git(self.repo, "cat-file", "--batch", input=("\n".join(pins) + "\n").encode("ascii"),
                      capture_output=True).stdout
            with io.BytesIO(out) as stream:
                for oid in pins:
                    size = int(stream.readline().split()[-1])
                    pin_data[oid] = stream.read(size)
                    stream.read(1)
        return self.entries((name, oid, oid, pin_data.get(oid)) for name, oid in entries.items())

    def working_tree(self):
        paths = git(self.repo, "ls-files", "-z", "--cached", "--others", "--exclude-standard", "--", "minecraft/",
                    capture_output=True).stdout.split(b"\0")[:-1]

        def files():
            for raw_name in dict.fromkeys(paths):
                name = raw_name.decode("utf-8").removeprefix("minecraft/")
                if not pack_file(name):
                    continue
                path = safe_path(self.pack, name)
                if not path.exists():
                    continue  # local deletion
                if name.startswith(MODS):
                    yield name, path, None, path.read_bytes() if name.endswith(".pw.toml") else None
                else:
                    yield name, path, self.hash_file(path, [self.git_hash])[self.git_hash], None

        return self.entries(files())

    def entries(self, files):
        entries = {}
        for name, source, digest, pin_data in files:
            if name.startswith(MODS):
                key, entry = self.pin(name, source, pin_data) if pin_data is not None else self.raw(name, source)
            else:
                key, entry = "file:" + name.casefold(), self.ordinary(name, source, digest)
            safe_path(self.instance, entry.game)
            put_once(entries, key, entry)
        return entries

    def installed(self, base, target):
        result = {}
        tracked = {e.game for e in (*base.values(), *target.values()) if not e.game.startswith(MODS)}
        directories = GAME_DIRS | {name.split("/", 1)[0] for name in tracked if "/" in name}
        for directory in sorted(directories):
            for path in file_paths(safe_path(self.instance, directory)):
                name = path.relative_to(self.instance).as_posix()
                if pack_file(name):
                    digest = self.hash_file(path, [self.git_hash])[self.git_hash]
                    key = "file:" + name.casefold()
                    put_once(result, key, self.ordinary(name, path, digest))
        for name in tracked | {"icon.png"}:
            if "file:" + name.casefold() in result:
                continue
            path = safe_path(self.instance, name)
            if path.exists():
                digest = self.hash_file(path, [self.git_hash])[self.git_hash]
                result["file:" + name.casefold()] = self.ordinary(name, path, digest)
        return {key: Installed(entry, entry.source) for key, entry in result.items()}

    def installed_mods(self, base, target, result, hydrate):
        by_name, by_content = {}, {}
        pinned = {}
        for view in (base, target):
            names = set()
            for key, entry in view.items():
                if not entry.game.startswith(MODS):
                    continue
                name = entry.game.casefold()
                if name in names:
                    raise ValueError(f"Two pack mods have the same filename: {entry.game}")
                names.add(name)
                by_name.setdefault(name, {})[key] = entry
                by_content.setdefault((entry.algorithm, entry.digest), {}).setdefault(key, []).append(entry)
                if entry.metadata:
                    pinned[key] = entry
        algorithms = {LOCAL_JAR_HASH, *(algorithm for algorithm, _ in by_content)}
        mod_dir = safe_path(self.instance, "mods")
        if self.args.pull_only and not mod_dir.exists():
            return
        if not mod_dir.is_dir():
            raise ValueError(f"Game mods directory not found: {mod_dir}")
        unknown = []
        for path in sorted(mod_dir.iterdir()):
            name = path.name.casefold()
            disabled = name.endswith(".jar.disabled")
            if not (disabled or name.endswith(".jar")):
                continue
            name = MODS + name.removesuffix(".disabled")
            digests = self.hash_file(path, algorithms)
            identities = {}
            for algorithm in algorithms:
                for key, candidates in by_content.get((algorithm, digests[algorithm]), {}).items():
                    identities.setdefault(key, []).extend(candidates)
            exact = {key: [e for e in candidates if e.game.casefold() == name]
                     for key, candidates in identities.items()}
            matches = {key: candidates for key, candidates in exact.items() if candidates} or identities
            if len(matches) > 1:
                raise ValueError(f"Cannot match this JAR to a single pack mod: {path.name}")
            if matches:
                key, candidates = next(iter(matches.items()))
                entry = target[key] if target.get(key) in candidates else candidates[0]
                put_once(result, key, Installed(entry, path))
                continue
            expected = by_name.get(name, {})
            old_key, old_raw = next(((key, e) for key, e in expected.items() if not e.metadata), (None, None))
            pack_path = old_raw.pack if old_raw else "mods/submods/client/" + path.name.removesuffix(".disabled")
            key, entry = self.raw(pack_path, path, digests[LOCAL_JAR_HASH])
            if old_raw:
                # Same filename means a possible replacement, even when the embedded mod ID changed.
                key = old_key
            raw_ancestor = next((e for e in (target.get(key), base.get(key)) if e and not e.metadata), None)
            if disabled:
                if expected or raw_ancestor:
                    raise ValueError(f"Disabled JAR differs from the pack: {path.name}. Enable or reconcile it before syncing.")
                continue
            if raw_ancestor:
                # Keep the existing storage folder; use the new filename for renamed versions.
                folder = raw_ancestor.pack.rsplit("/", 1)[0]
                entry = replace(entry, pack=folder + "/" + path.name, game=MODS + path.name)
                put_once(result, key, Installed(entry, path))
            else:
                unknown.append((key, entry, path, {k for k, e in expected.items() if e.metadata}))
        changed_mods = {k: e.payload for k, e in base.items() if e.game.startswith(MODS)} != {
            k: e.payload for k, e in target.items() if e.game.startswith(MODS)
        }
        if unknown:
            discovered = self.detect(unknown, pinned) if not self.args.pull_only or changed_mods or hydrate else {}
            for key, entry, path, expected in unknown:
                if path in discovered:
                    key, entry = discovered[path]
                if expected and key not in expected:
                    if path in discovered or len(expected) != 1:
                        raise ValueError(f"Cannot tell which pack mod {path.name} replaces.")
                    key = next(iter(expected))
                put_once(result, key, Installed(entry, path))

    def mod_workspace(self, name):
        folder = self.temp / name
        (folder / "mods").mkdir(parents=True)
        shutil.copyfile(self.pack / "pack.toml", folder / "pack.toml")
        index = tomllib.loads((folder / "pack.toml").read_text(encoding="utf-8"))["index"]["file"]
        path = safe_path(folder, index)
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text('hash-format = "sha256"\nfiles = []\n', encoding="utf-8")
        return folder

    def detect(self, unknown, pinned):
        folder = self.mod_workspace("detect")
        for _, _, path, _ in unknown:
            shutil.copyfile(path, folder / "mods" / path.name)
        print(f"Checking {len(unknown)} new or replaced JARs against CurseForge...", flush=True)
        command = [self.args.packwiz, "curseforge", "detect", "--yes"]
        detection = subprocess.run(command, cwd=folder, timeout=300, stdin=subprocess.DEVNULL,
                                   stdout=subprocess.PIPE, stderr=subprocess.STDOUT, encoding="utf-8", errors="replace")
        # The version of Packwiz used by this pack requests project metadata even
        # after a successful fingerprint query returns zero matches. CF rejects
        # that empty request. Other failures must not be mistaken for local JARs.
        no_matches = ("Successfully matched 0 files" in detection.stdout
                      and "invalid response status: 400 Bad Request" in detection.stdout)
        if no_matches:
            print("No matching CurseForge files. Keeping these JARs as local mods.", flush=True)
        else:
            print(detection.stdout.rstrip(), flush=True)
            detection.check_returncode()
        discovered = {}
        for mf in sorted((folder / "mods").glob("*.pw.toml")):
            data = mf.read_bytes()
            key, entry = self.pin(MODS + mf.name, data, data)
            previous = pinned.get(key)
            if previous:
                data = pin_settings(data, previous.metadata)
                key, entry = self.pin(previous.pack, data, data)
            candidates = [p for _, _, p, _ in unknown
                          if self.hash_file(p, [entry.algorithm])[entry.algorithm] == entry.digest]
            if len(candidates) != 1 or candidates[0] in discovered:
                raise ValueError(f"CurseForge detection did not identify one exact JAR for {entry.game}")
            discovered[candidates[0]] = (key, entry)
        for _, _, path, _ in unknown:
            if path not in discovered and not (folder / "mods" / path.name).exists():
                raise ValueError(f"CurseForge detection did not keep an exact pin for {path.name}. Keep only one version per mod.")
        return discovered

    def packwiz(self, folder, *args):
        subprocess.run([self.args.packwiz, *args], cwd=folder, check=True, timeout=300, stdin=subprocess.DEVNULL)

    def download(self, entries):
        if not entries:
            return {}
        print(f"Downloading {len(entries)} pinned mod JARs...", flush=True)
        folder = self.mod_workspace("download")
        for i, entry in enumerate(entries):
            (folder / "mods" / f"{i}.pw.toml").write_bytes(self.data(entry.source))
        archive = folder / "client.mrpack"
        try:
            self.packwiz(folder, "modrinth", "export", "--yes", "--restrictDomains=false", "-o", str(archive))
        except subprocess.CalledProcessError as error:
            raise ValueError("Packwiz could not download the pinned mods. If it listed manual downloads above, "
                             "place those exact JARs in the game's mods folder and retry.") from error
        files = {}
        with zipfile.ZipFile(archive) as exported:
            names = set(exported.namelist())
            indexed = {m["path"]: m["downloads"] for m in json.loads(exported.read("modrinth.index.json"))["files"]}
            for i, entry in enumerate(entries):
                file = folder / f"download-{i}.jar"
                embedded = "overrides/" + entry.game
                if embedded in names:
                    with exported.open(embedded) as source, file.open("wb") as out:
                        shutil.copyfileobj(source, out)
                else:
                    for url in indexed.get(entry.game, ()):
                        if not url.startswith(("https://", "http://")):
                            continue
                        try:
                            with urlopen(url, timeout=30) as source, file.open("wb") as out:
                                shutil.copyfileobj(source, out)
                        except OSError:
                            continue
                        if self.hash_file(file, [entry.algorithm])[entry.algorithm] == entry.digest:
                            break
                if not file.exists() or self.hash_file(file, [entry.algorithm])[entry.algorithm] != entry.digest:
                    raise ValueError(f"Could not download the exact pinned JAR: {entry.game}. "
                                     "Download that version manually to the game instance and retry.")
                files[entry.game.casefold()] = file
        return files

    def write(self, root, name, source):
        destination = safe_path(root, name)
        destination.parent.mkdir(parents=True, exist_ok=True)
        with tempfile.NamedTemporaryFile(dir=destination.parent, delete=False) as temp:
            staged = Path(temp.name)
            try:
                if isinstance(source, bytes):
                    temp.write(source)
                elif isinstance(source, Path):
                    with source.open("rb") as data:
                        shutil.copyfileobj(data, temp)
                else:
                    git(self.repo, "cat-file", "blob", source, stdout=temp)
            except BaseException:
                temp.close()
                staged.unlink(missing_ok=True)
                raise
        try:
            staged.replace(destination)
        finally:
            staged.unlink(missing_ok=True)

    @staticmethod
    def conflict_version(entry):
        if entry is None:
            return "不存在"
        if entry.game.startswith(MODS):
            return mod_version(entry)
        return f"{entry.game} ({entry.algorithm}:{entry.digest[:12]})"

    def ask_conflict(self, before, actual, after):
        """Ask which side wins one conflict and return True for the remote side."""
        print("\n检测到同步冲突：", flush=True)
        print(f"  基准：{self.conflict_version(before)}", flush=True)
        print(f"  本地：{self.conflict_version(actual)}", flush=True)
        print(f"  远程：{self.conflict_version(after)}", flush=True)
        print("  Y = 使用远程版本", flush=True)
        print("  N = 保留本地版本", flush=True)
        while True:
            try:
                answer = input("请输入 Y 或 N：").strip().upper()
            except EOFError as error:
                raise ValueError("无法读取冲突选择。请在可交互的命令窗口中运行同步脚本。") from error
            if answer in {"Y", "N"}:
                return answer == "Y"
            print("请输入 Y 或 N。", flush=True)

    def run(self):
        committed_base = self.git_tree(self.args.base)
        committed_target = committed_base if self.args.base == self.args.target else self.git_tree(self.args.target)
        workspace = committed_target if self.args.pull_only else self.working_tree()
        base = client_entries(committed_base)
        target = align_names(base, client_entries(workspace))
        recorded = json.loads(self.args.state.read_text(encoding="utf-8-sig")) if self.args.state.is_file() else {}
        bootstrap = recorded.get("revision") != self.args.base
        exempt = set(recorded.get("omitted", ())) if not bootstrap else set()
        local = self.installed(base, target)
        missing_mod_dir = self.args.pull_only and not safe_path(self.instance, "mods").exists()

        def unobserved(key, before):
            return before and (bootstrap or key in exempt or missing_mod_dir and before.game.startswith(MODS))

        hydrate = any(key in target and e.metadata and unobserved(key, e) for key, e in base.items())
        self.installed_mods(base, target, local, hydrate)
        omitted = set()
        pull = []
        push = []
        kept = []
        conflicts = []

        for key in sorted(base.keys() | target.keys() | local.keys()):
            before, after, disk = base.get(key), target.get(key), local.get(key)
            if self.args.push_only and not disk and unobserved(key, before):
                # A first Push must not interpret files the instance has never
                # observed as deletions, and it must never hydrate them from
                # the remote pack.
                continue
            if not disk and unobserved(key, before):
                # An instance that has never seen this file cannot have deleted it.
                # Fill required files in both modes, even when dev did not change them.
                if after:
                    if (after.metadata or {}).get("option", {}).get("optional", False):
                        omitted.add(key)
                    else:
                        pull.append((None, after))
                continue
            actual = disk.entry if disk else None
            if self.args.push_only:
                # Push mode treats the game instance as the only source of
                # changes.  Remote edits already present in the Packwiz
                # worktree are left there and are never copied back into the
                # game.  A remote edit conflicts only when the game changed
                # the same entry to a different payload.
                if payload(actual) == payload(before) or payload(actual) == payload(after):
                    continue
                if payload(after) == payload(before):
                    push.append((after, actual))
                elif before is None and after is not None and actual is None:
                    # A remote-only addition is not a local deletion: this
                    # instance has not pulled that file yet.
                    continue
                else:
                    conflicts.append((before, actual, after, disk))
                continue
            if payload(actual) == payload(after):
                continue
            if payload(actual) == payload(before):
                pull.append((disk, after))
            elif payload(after) == payload(before):
                if self.args.pull_only:
                    kept.append((before, after, actual))
                else:
                    push.append((after, actual))
            else:
                conflicts.append((before, actual, after, disk))

        for before, actual, after, disk in conflicts:
            use_remote = self.ask_conflict(before, actual, after)
            if self.args.pull_only:
                if use_remote:
                    pull.append((disk, after))
                else:
                    kept.append((before, after, actual))
            elif self.args.push_only:
                if use_remote:
                    # Push mode never writes remote files back to the game.
                    # Keeping the remote side leaves the game change
                    # unpublished for the user to reconcile later.
                    kept.append((before, after, actual))
                else:
                    push.append((after, actual))

        self.preflight(workspace, pull, push)
        downloads = self.download([incoming for _, incoming in pull if incoming and incoming.metadata])
        self.preflight(workspace, pull, push)
        # Read affected files again; an editor can preserve the old size and mtime.
        self.hashes.clear()
        for disk, _ in pull:
            if disk and self.hash_file(disk.path, [disk.entry.algorithm])[disk.entry.algorithm] != disk.entry.digest:
                raise ValueError(f"Game file changed while syncing: {disk.path}")
        for old, new in push:
            for entry in (old, new):
                if entry and isinstance(entry.source, Path) and not entry.metadata:
                    if self.hash_file(entry.source, [entry.algorithm])[entry.algorithm] != entry.digest:
                        raise ValueError(f"Source file changed while syncing: {entry.source}")
        retained = {new.pack.casefold() for _, new in push if new}
        for old, new in push:
            if new:
                self.write(self.pack, new.pack, new.source)
            if old and old.pack.casefold() not in retained:
                safe_path(self.pack, old.pack).unlink()
            if (new or old).game.startswith(MODS):
                print(f"Copy mod to Packwiz: {mod_version(old)} -> {mod_version(new)}")
            else:
                print(f"{'Copy file to' if new else 'Remove file from'} Packwiz: {(new or old).pack}")
        for disk, incoming in pull:
            old_path = disk.path if disk else None
            if incoming:
                name = incoming.game
                if disk and disk.entry.game.casefold() == name.casefold():
                    name = old_path.relative_to(self.instance).as_posix()  # Keep launcher aliases.
                elif disk and old_path.name.casefold().endswith(".jar.disabled"):
                    name += ".disabled"
                source = downloads[name_key(incoming)] if incoming.metadata else incoming.source
                self.write(self.instance, name, source)
                if old_path == safe_path(self.instance, name):
                    old_path = None
            if old_path:
                old_path.unlink()
            if (incoming or disk.entry).game.startswith(MODS):
                print(f"Update game mod: {mod_version(disk.entry if disk else None)} -> {mod_version(incoming)}")
        print(f"游戏文件已更新：{len(pull)}；写入 Packwiz：{len(push)}。", flush=True)
        if kept:
            print(f"按选择保留的变更：{len(kept)} 项。", flush=True)
        if not pull and not push:
            if kept:
                print("没有需要写入的更改；已按选择保留现有内容。", flush=True)
            else:
                print("没有检测到任何需要同步的更改。", flush=True)
        self.args.next_state.write_text(json.dumps({"revision": self.args.target, "omitted": sorted(omitted)}),
                                        encoding="utf-8")

    def preflight(self, workspace, pull, push):
        pack_names = {e.pack.casefold(): e for e in workspace.values()}
        pack_mods = {name_key(e): e for e in workspace.values() if e.game.startswith(MODS)}
        for old, new in push:
            if old:
                pack_names.pop(old.pack.casefold(), None)
                pack_mods.pop(name_key(old), None)
        new_paths = []
        for _, new in push:
            if new:
                if new.pack.casefold() in pack_names or new.game.startswith(MODS) and name_key(new) in pack_mods:
                    raise ValueError(f"This game change would overwrite another pack file: {new.pack}")
                safe_path(self.pack, new.pack)
                if new.game.startswith(MODS):
                    pack_mods[name_key(new)] = new
                    if not new.metadata and new.source.stat().st_size > 100 * 1024 * 1024:
                        raise ValueError(f"{new.game} exceeds GitHub's limit for bundled JARs. Use a Packwiz download pin.")
                pack_names[new.pack.casefold()] = new
                new_paths.append("minecraft/" + new.pack)
        if new_paths:
            ignored = subprocess.run(["git", "-C", self.repo, "check-ignore", "-z", "--stdin"], check=False,
                                     input=("\0".join(new_paths) + "\0").encode("utf-8"), capture_output=True)
            if ignored.returncode not in {0, 1}:
                ignored.check_returncode()
            if ignored.stdout:
                names = ignored.stdout.decode("utf-8").rstrip("\0").replace("\0", "\n  ")
                raise ValueError(f"Git ignores these game files; move them out of the release folders or adjust the ignore rules:\n  {names}")
        for disk, incoming in pull:
            if incoming:
                path = safe_path(self.instance, incoming.game)
                if path.exists() and (not disk or path != disk.path):
                    raise ValueError(f"An existing game file blocks the incoming update: {incoming.game}")
                if path.with_name(path.name + ".disabled").is_file() and (
                        not disk or path.with_name(path.name + ".disabled") != disk.path):
                    raise ValueError(f"An existing disabled game file blocks the incoming update: {incoming.game}")


def align_names(base, target):
    # A maintainer can switch a JAR from a download pin to a bundled copy.
    replaced = {e.game.casefold(): key for key, e in base.items() if key not in target}
    return {replaced.get(e.game.casefold(), key) if key not in base else key: e for key, e in target.items()}


def client_entries(entries):
    return {key: entry for key, entry in entries.items() if not entry.metadata or entry.metadata.get("side") != "server"}


def pin_settings(data, previous):
    """Retain install side, optional settings and the pin flag when detecting an update."""
    text = data.decode("utf-8")
    side = json.dumps(previous.get("side", "both"), ensure_ascii=False)
    text = re.sub(r'^side = "[^"\n]*"$', lambda _: f"side = {side}", text, flags=re.MULTILINE)
    if "pin" in previous:
        text = text.replace("[download]", f"pin = {str(previous['pin']).lower()}\n\n[download]", 1)
    if "option" in previous:
        text += "\n[option]\n" + "".join(f"{json.dumps(k)} = {json.dumps(v, ensure_ascii=False)}\n"
                                        for k, v in previous["option"].items())
    return text.encode("utf-8")


def name_key(entry):
    return entry.game.casefold()


def mod_version(entry):
    return f"{entry.game} ({entry.algorithm}:{entry.digest[:12]})" if entry else "absent"


def payload(entry):
    return entry.payload if entry else None


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repo", type=Path)
    parser.add_argument("instance", type=Path)
    parser.add_argument("base")
    parser.add_argument("target")
    parser.add_argument("--packwiz", required=True)
    parser.add_argument("--state", required=True, type=Path)
    parser.add_argument("--next-state", required=True, type=Path)
    parser.add_argument("--pull-only", action="store_true")
    parser.add_argument("--push-only", action="store_true")
    args = parser.parse_args()
    try:
        with tempfile.TemporaryDirectory(prefix="packwiz-sync-") as temp:
            Sync(args, Path(temp).resolve(strict=True)).run()
    except (OSError, ValueError, KeyError, subprocess.SubprocessError, zipfile.BadZipFile) as error:
        print(f"同步已停止：{error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    # The CMD launchers switch the console to UTF-8.  Reconfigure all three
    # streams so Chinese prompts and answers work in Windows PowerShell/cmd.
    for stream in (sys.stdin, sys.stdout, sys.stderr):
        try:
            stream.reconfigure(encoding="utf-8", errors="replace")
        except (AttributeError, ValueError):
            pass
    sys.exit(main())
