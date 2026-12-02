"""Bring incoming dev files into the game directory without masking local edits."""

import argparse
from fnmatch import fnmatch
import hashlib
import os
from pathlib import Path
import subprocess
import sys
import tempfile


def git(repo, *args, **kwargs):
    return subprocess.run(["git", "-C", repo, *args], check=True, **kwargs)


def blob_id(path, algorithm):
    if path.is_symlink() or path.resolve() != path:
        raise ValueError(f"Cannot safely sync through a link: {path}")
    if not path.exists():
        return None
    if not path.is_file():
        raise ValueError(f"Expected a regular game file: {path}")
    with path.open("rb") as source:
        size = os.fstat(source.fileno()).st_size
        digest = hashlib.new(algorithm, f"blob {size}\0".encode("ascii"))
        return hashlib.file_digest(source, lambda: digest).hexdigest()


def write_blob(repo, path, oid):
    path.parent.mkdir(parents=True, exist_ok=True)
    temp = None
    try:
        with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as out:
            temp = Path(out.name)
            git(repo, "cat-file", "blob", oid, stdout=out)
        temp.replace(path)
    finally:
        if temp is not None:
            temp.unlink(missing_ok=True)


def reconcile(repo, instance, base, target, directories, excluded_config):
    if base == target:
        return
    paths = ["minecraft/icon.png", *(f"minecraft/{name}/" for name in directories)]
    algorithm = git(repo, "rev-parse", "--show-object-format", capture_output=True, text=True).stdout.strip()
    changed = git(repo, "diff", "--raw", "--no-abbrev", "--no-renames", "--no-ext-diff",
                  "-z", base, target, "--", *paths, capture_output=True).stdout
    parts = changed.split(b"\0")[:-1]
    updates = []
    conflicts = []
    seen = set()

    for info, raw_name in zip(parts[::2], parts[1::2], strict=True):
        name = raw_name.decode("utf-8").removeprefix("minecraft/")
        segments = name.split("/")
        if segments[0] == "config" and any(fnmatch(segments[-1], pattern) for pattern in excluded_config):
            continue
        if any(part in {"", ".", ".."} or "\\" in part or ":" in part for part in segments):
            raise ValueError(f"Unsafe game path: {name!r}")
        path = instance.joinpath(*segments)
        if path in seen:
            raise ValueError(f"Incoming paths differ only by case; resolve them before syncing: {name}")
        seen.add(path)
        old_mode, new_mode, old_oid, new_oid, _status = info[1:].decode("ascii").split()
        if any(mode not in {"000000", "100644", "100755"} for mode in (old_mode, new_mode)):
            raise ValueError(f"Cannot sync a non-regular file: {name}")
        before = old_oid if old_mode != "000000" else None
        after = new_oid if new_mode != "000000" else None
        if before == after:
            continue
        local = blob_id(path, algorithm)
        if local == after:
            continue
        if local is None or local == before:
            updates.append((path, local, after))
        else:
            conflicts.append(name)

    if conflicts:
        print("Both the game instance and dev changed these files:", file=sys.stderr)
        for name in conflicts:
            print(f"  {name}", file=sys.stderr)
        print("Back up your edits, reconcile these files with the pulled pack, then run the sync again.", file=sys.stderr)
        return False

    for path, local, after in updates:
        if blob_id(path, algorithm) != local:
            raise ValueError(f"Game file changed during sync: {path}")
        if after is None:
            path.unlink()
        else:
            write_blob(repo, path, after)
    print(f"Updated {len(updates)} game files from dev.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repo", type=Path)
    parser.add_argument("instance", type=Path)
    parser.add_argument("base")
    parser.add_argument("target")
    parser.add_argument("--dirs", nargs="+", required=True)
    parser.add_argument("--exclude-config", nargs="*", default=[])
    args = parser.parse_args()
    try:
        result = reconcile(args.repo, args.instance.resolve(strict=True), args.base, args.target,
                           args.dirs, args.exclude_config)
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        print(f"Could not sync incoming dev files: {error}", file=sys.stderr)
        return 1
    return 2 if result is False else 0


if __name__ == "__main__":
    sys.exit(main())
