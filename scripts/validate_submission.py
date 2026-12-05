#!/usr/bin/env python3
"""Read-only validation of the final six Markdown submission folders.
Run from any directory. Python 3.10+ and Git; no third-party packages.
Optional --check-lfs reports local LFS pointer files not hydrated by git lfs pull.
"""
from __future__ import annotations
import argparse
import json
import posixpath
import re
import subprocess
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
PACK = "для сдачи ЛР"
ARCHIVE = "Архив/Рабочий_проект"
SOURCE = "b4f1a80094ca2f1346dedbe2f15e7ec9b104fad5"
LINK = re.compile(r"(!?)\[[^\]\n]*\]\((<[^>\n]+>|[^)\n]+)\)")
LFS = b"version https://git-lfs.github.com/spec/v1"

def git(*args: str) -> bytes:
    return subprocess.check_output(["git", "-C", str(ROOT), *args])

def tree(ref: str) -> dict[str, str]:
    result = {}
    for entry in git("ls-tree", "-r", "-z", ref).split(b"\0"):
        if not entry:
            continue
        meta, path = entry.split(b"\t", 1)
        mode, typ, sha = meta.decode("ascii").split()
        if typ == "blob":
            result[path.decode("utf-8")] = sha
    return result

def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check-lfs", action="store_true")
    args = parser.parse_args()
    head = tree("HEAD")
    original = tree(SOURCE)
    errors = []
    missing_lfs = []
    archive = {p[len(ARCHIVE)+1:]: sha for p, sha in head.items()
               if p.startswith(ARCHIVE + "/")}
    if archive != original:
        errors.append("Archive differs from the original Git tree")
    total = links = images = 0
    for lab in range(1, 7):
        folder = f"{PACK}/ЛР{lab}"
        manifest = json.loads((ROOT / folder / "manifest.json").read_text(encoding="utf-8"))
        files = manifest["source_files"]
        if len(files) != manifest["files"]:
            errors.append(f"LR{lab}: manifest count mismatch")
        for item in files:
            path = f"{folder}/{item['path']}"
            sha = head.get(path)
            if not sha:
                errors.append(f"Missing tracked file: {path}")
            if archive.get(item["source"]) != item["source_blob"]:
                errors.append(f"Source SHA mismatch: {path}")
            if item["copy"] == "identical blob" and sha != item["source_blob"]:
                errors.append(f"Changed copied blob: {path}")
            local = ROOT / path
            if not local.is_file():
                errors.append(f"Missing local file: {path}")
            elif args.check_lfs and local.stat().st_size < 1024:
                with local.open("rb") as f:
                    if f.read(len(LFS)) == LFS:
                        missing_lfs.append(path)
        report = f"ЛР{lab}_Воротилов" + ("_Метелкин" if lab >= 4 else "") + ".md"
        text = (ROOT / folder / report).read_text(encoding="utf-8")
        count = 0
        for image, target in LINK.findall(text):
            target = target.strip("<>")
            parsed = urlsplit(target)
            if parsed.scheme or target.startswith("#"):
                continue
            path = posixpath.normpath(posixpath.join(folder, unquote(parsed.path)))
            links += 1
            if path not in head or not (ROOT / path).is_file():
                errors.append(f"LR{lab}: missing report link {path}")
            if image:
                count += 1
                if not path.startswith(folder + "/"):
                    errors.append(f"LR{lab}: nonlocal report image {path}")
        images += count
        total += len(files)
        print(f"LR{lab}: {len(files)} source files, {count} report images including logo")
    if missing_lfs:
        errors.extend(f"Unhydrated LFS pointer: {p}" for p in missing_lfs)
    print(f"Archive: {len(archive)} files; submission: {total}; report links: {links}; images incl. logos: {images}")
    for e in errors:
        print("[ERROR]", e)
    print("SUBMISSION CHECK " + ("FAIL" if errors else "PASS"))
    return int(bool(errors))

if __name__ == "__main__":
    raise SystemExit(main())
