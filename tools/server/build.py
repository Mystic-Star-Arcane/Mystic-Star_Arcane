"""Generate the dedicated server's Packwiz source from a dev checkout."""

import argparse
from fnmatch import fnmatchcase
from hashlib import file_digest, sha256
import json
from pathlib import Path, PurePosixPath
import re
import shutil
import subprocess
import tomllib


HERE = Path(__file__).resolve().parent
SERVER_FOLDERS = {"config", "groovy", "resources", "scripts"}


def read_toml(path):
    return tomllib.loads(path.read_text(encoding="utf-8"))


def pack_path(root, name):
    parts = PurePosixPath(name)
    if parts.is_absolute() or ".." in parts.parts or re.search(r'[\\:]', name):
        raise ValueError(f"Invalid pack path: {name!r}")
    path = root.joinpath(*parts.parts)
    if not path.resolve().is_relative_to(root.resolve()):
        raise ValueError(f"Pack path leaves its source: {name!r}")
    return path


def matches(name, patterns):
    return any(fnmatchcase(name, pattern) for pattern in patterns)


def build(source, destination, packwiz, revision):
    exclusions = read_toml(HERE / "exclude.toml")
    excluded = set(exclusions["client_mods"]) | set(exclusions["redundant_mods"])
    pack = read_toml(source / "pack.toml")
    source_index = pack_path(source, pack["index"]["file"])
    files = read_toml(source_index)["files"]
    destination.mkdir(parents=True, exist_ok=False)
    output = destination / "pack"
    output.mkdir()
    shutil.copyfile(source / "pack.toml", output / "pack.toml")
    empty_index = pack_path(output, pack["index"]["file"])
    empty_index.parent.mkdir(parents=True, exist_ok=True)
    empty_index.write_text('hash-format = "sha256"\nfiles = []\n', encoding="utf-8")

    mod_names = set()
    counts = {"managed": 0, "local": 0}
    used_metadata = []

    def register_mod(filename):
        if not re.fullmatch(r'[^/\\:]+\.jar', filename, re.IGNORECASE):
            raise ValueError(f"Expected a plain JAR filename: {filename!r}")
        if filename.casefold() in mod_names:
            raise ValueError(f"Duplicate server mod: {filename}")
        mod_names.add(filename.casefold())

    def copy_file(origin, target):
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(origin, target)

    for entry in files:
        name = entry["file"]
        file = pack_path(source, name)
        directory = PurePosixPath(name).parts[0]
        if directory in SERVER_FOLDERS and not matches(name, exclusions["client_files"]):
            copy_file(file, pack_path(output, name))
        elif file.parent == source / "mods" and file.name.endswith(".pw.toml"):
            mod = read_toml(file)
            if mod.get("side") == "client" or file.name.removesuffix(".pw.toml") in excluded:
                continue
            register_mod(mod["filename"])
            # Author-licensed releases in bundled/ can satisfy exact Packwiz pins.
            # Any newer or different pin continues through Packwiz as usual.
            bundled = HERE / "bundled" / mod["filename"]
            download = mod["download"]
            if bundled.is_file() and download["hash-format"] == "sha1":
                with bundled.open("rb") as binary:
                    bundled_matches = file_digest(binary, "sha1").hexdigest() == download["hash"]
                if bundled_matches:
                    copy_file(bundled, output / "mods" / mod["filename"])
                    counts["local"] += 1
                    continue
            copy_file(file, pack_path(output, name))
            used_metadata.append(mod)
            counts["managed"] += 1

    for jar in sorted((source / "mods" / "submods").rglob("*.jar")):
        if matches(jar.name, exclusions["client_jars"]):
            continue
        register_mod(jar.name)
        copy_file(jar, output / "mods" / jar.name)
        counts["local"] += 1

    if not counts["managed"] or not (output / "scripts").is_dir():
        raise ValueError("Generated pack is missing managed mods or game scripts")
    # Baubles EX loads exact item registrations on both sides. Its render
    # definitions reference Minecraft client classes and must stay client-side.
    baubles_items = output / "config" / "baubles" / "items_data.json"
    if baubles_items.is_file():
        items = json.loads(baubles_items.read_text(encoding="utf-8-sig"))
        for item in items.values():
            item.pop("render", None)
        baubles_items.write_text(json.dumps(items, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    subprocess.run([packwiz, "refresh"], cwd=output, check=True)
    generated_index = read_toml(output / "pack.toml")["index"]
    index_bytes = pack_path(output, generated_index["file"]).read_bytes()
    if sha256(index_bytes).hexdigest() != generated_index["hash"]:
        raise ValueError("Refreshed index checksum does not match pack.toml")

    shutil.copytree(HERE / "launcher", destination, dirs_exist_ok=True)
    (destination / "BUILD.txt").write_text(
        f"dev commit: {revision}\nPack version: {pack['version']}\n"
        f"Managed mods: {counts['managed']}\nBundled local mods: {counts['local']}\n",
        encoding="utf-8",
    )
    # Explicitly list each file so admins can locate manual downloads when needed.
    lines = ["filename\tsha1\tcurseforge_project_id\tcurseforge_file_id"]
    for mod in sorted(used_metadata, key=lambda mod: mod["filename"].lower()):
        curse = mod.get("update", {}).get("curseforge", {})
        download = mod["download"]
        sha1 = download["hash"] if download["hash-format"] == "sha1" else ""
        lines.append(f"{mod['filename']}\t{sha1}\t{curse.get('project-id', '')}\t{curse.get('file-id', '')}")
    (destination / "mods-lock.tsv").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Server pack generated with {counts['managed']} managed and {counts['local']} bundled mods")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="dev minecraft directory")
    parser.add_argument("destination", type=Path, help="new output directory")
    parser.add_argument("--packwiz", default="packwiz")
    parser.add_argument("--revision", required=True, help="dev source Git commit")
    args = parser.parse_args()
    build(args.source.resolve(), args.destination.resolve(), args.packwiz, args.revision)


if __name__ == "__main__":
    main()
