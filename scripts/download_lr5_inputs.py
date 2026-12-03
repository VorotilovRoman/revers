"""Download the exact LR5 input package from Git (including Git LFS).
Python >=3.10; Git and Git LFS installed. No third-party Python packages.
"""
from pathlib import Path
import hashlib
import json
import os
import shutil
import subprocess
import tempfile
import sys

# EDIT HERE. Use a new directory if the downloaded inputs were edited.
DESTINATION = Path(r"D:\LR5_inputs")
REPOSITORY = "https://github.com/VorotilovRoman/revers.git"
REF = "main"  # can be a branch or exact commit reachable from origin
MANIFEST = "scan/lr5/input_manifest.json"
REPORT = "download_report.json"

def git(cwd, *args, capture=True):
    env = dict(os.environ, GIT_LFS_SKIP_SMUDGE="1")
    return subprocess.run(
        ["git", *args], cwd=cwd, env=env, check=True,
        stdout=subprocess.PIPE if capture else None
    ).stdout

def safe(root, name):
    p = Path(name)
    if p.is_absolute() or p.drive or ".." in p.parts:
        raise ValueError(f"Unsafe manifest path: {name}")
    target = root / p
    if not target.resolve().is_relative_to(root.resolve()):
        raise ValueError(f"Path escapes destination: {name}")
    return target

def digest(path, algorithm="sha256"):
    h = hashlib.new(algorithm)
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024*1024), b""):
            h.update(chunk)
    return h.hexdigest()

def blob_hash(data):
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()

def pointer(data):
    if not data.startswith(b"version https://git-lfs.github.com/spec/v1\n"):
        return None
    fields = dict(line.split(" ", 1) for line in data.decode("ascii").splitlines() if " " in line)
    oid = fields["oid"]
    if not oid.startswith("sha256:") or len(oid) != 71:
        raise ValueError("Unsupported LFS pointer")
    return oid[7:], int(fields["size"])

def main():
    dest = DESTINATION.expanduser().resolve()
    dest.mkdir(parents=True, exist_ok=True)
    report = {"repository": REPOSITORY, "ref": REF, "destination": str(dest),
              "files": [], "errors": []}
    try:
        git(dest, "--version")
        git(dest, "lfs", "version")
        with tempfile.TemporaryDirectory(prefix="lr5_git_") as tmp:
            root = Path(tmp)
            git(root, "init", "-q")
            git(root, "remote", "add", "origin", REPOSITORY)
            git(root, "-c", "protocol.version=2", "fetch", "--depth=1", "origin", REF, capture=False)
            commit = git(root, "rev-parse", "FETCH_HEAD").decode().strip()
            report["commit"] = commit
            manifest = json.loads(git(root, "show", f"{commit}:{MANIFEST}").decode("utf-8"))
            if manifest["schema"] != 1:
                raise ValueError("Unsupported manifest schema")
            items = manifest["files"] + [{"path": p} for p in manifest["support_files"]]
            if len({x["path"] for x in items}) != len(items):
                raise ValueError("Duplicate manifest paths")
            report["expected_files"] = len(items)
            report["source_commit"] = manifest["source_commit"]
            # Populate Git index for LFS checkout without checking out unrelated files.
            git(root, "update-ref", "refs/heads/lr5-input", commit)
            git(root, "symbolic-ref", "HEAD", "refs/heads/lr5-input")
            git(root, "read-tree", commit)
            for pos, item in enumerate(items, 1):
                name = item["path"]
                print(f"[{pos}/{len(items)}] {name}", flush=True)
                try:
                    target = safe(dest, name)
                    src = safe(root, name)
                    src.parent.mkdir(parents=True, exist_ok=True)
                    data = git(root, "show", f"{commit}:{name}")
                    blob = blob_hash(data)
                    if "git_blob" in item and (blob != item["git_blob"] or len(data) != item["git_size"]):
                        raise ValueError("Input changed since manifest; update manifest deliberately")
                    ptr = pointer(data)
                    expected, size = ptr if ptr else (hashlib.sha256(data).hexdigest(), len(data))
                    if target.exists():
                        if not target.is_file() or target.stat().st_size != size or digest(target) != expected:
                            raise FileExistsError("Different destination file; use a new folder")
                        status = "already_verified"
                    else:
                        if ptr:
                            # Stream pointer through the standard LFS smudge filter.
                            env = dict(os.environ)
                            env.pop("GIT_LFS_SKIP_SMUDGE", None)
                            env.pop("GIT_LFS_SKIP_DOWNLOAD_ERRORS", None)
                            with src.open("wb") as out:
                                subprocess.run(["git", "-c", "lfs.fetchinclude=", "-c", "lfs.fetchexclude=",
                                                "-c", "lfs.skipdownloaderrors=false",
                                                "lfs", "smudge", "--", name], cwd=root, env=env,
                                               input=data, stdout=out, check=True)
                        else:
                            src.write_bytes(data)
                        if src.stat().st_size != size or digest(src) != expected:
                            raise ValueError("Downloaded content hash/size mismatch (possibly LFS pointer)")
                        target.parent.mkdir(parents=True, exist_ok=True)
                        # Exclusive creation avoids overwriting data even if another process races.
                        created = False
                        try:
                            with src.open("rb") as inp, target.open("xb") as out:
                                created = True
                                shutil.copyfileobj(inp, out, 1024*1024)
                            if target.stat().st_size != size or digest(target) != expected:
                                raise ValueError("Destination verification failed")
                        except Exception:
                            if created:
                                target.unlink(missing_ok=True)
                            raise
                        status = "downloaded"
                    report["files"].append({"path": name, "size": size, "sha256": expected,
                                            "git_blob": blob, "lfs": bool(ptr), "status": status})
                    src.unlink(missing_ok=True)
                except Exception as exc:
                    report["errors"].append({"path": name, "error": str(exc)})
                    print(f"ERROR: {name}: {exc}", file=sys.stderr)
    except Exception as exc:
        report["errors"].append({"error": str(exc)})
    report["success"] = not report["errors"] and len(report["files"]) == report.get("expected_files", -1)
    (dest / REPORT).write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"Verified: {len(report['files'])}; errors: {len(report['errors'])}; report: {dest / REPORT}")
    return 0 if report["success"] else 1

if __name__ == "__main__":
    sys.exit(main())
