#!/usr/bin/env python3
import argparse
import datetime
import gzip
import hashlib
import io
import json
import pathlib
import re
import shutil
import subprocess
import sys
import tarfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
KINDS = {"Added": "added", "Changed": "changed", "Fixed": "fixed", "Removed": "removed", "Security": "fixed"}
LINUX_FILES = ["packaging/linux/install.sh", "packaging/linux/io.github.SteveBenner.BloodType.desktop",
               "packaging/linux/io.github.SteveBenner.BloodType.svg", "packaging/file-manager/ubuntu.sh",
               "packaging/file-manager/send_via_bloodtype.py", "docs/file-manager-menu.md", "skills/blood-type/SKILL.md",
               "THIRD-PARTY.md", "LICENSE", "README.md"]


def versions_after(version, since):
    known = re.findall(r"^## \[(\d+\.\d+\.\d+)\]", (ROOT / "CHANGELOG.md").read_text(), re.M)
    if not since:
        return [version]
    if version not in known or since not in known or known.index(since) <= known.index(version):
        sys.exit(f"CHANGELOG.md has no {since} before {version}")
    return known[known.index(version):known.index(since)]


def notes_of(version):
    text = (ROOT / "CHANGELOG.md").read_text()
    entry = re.search(rf"^## \[{re.escape(version)}\][^\n]*\n(.*?)(?=^## \[|\Z)", text, re.S | re.M)
    if not entry:
        sys.exit(f"CHANGELOG.md has no entry for {version}")
    notes = []
    for title, body in re.findall(r"^### (\w+)\n(.*?)(?=^### |\Z)", entry.group(1), re.S | re.M):
        for item in re.findall(r"^- (.*?)(?=^- |\Z)", body, re.S | re.M):
            plain = re.sub(r"[`*]", "", " ".join(item.split()))
            notes.append({"kind": KINDS.get(title, "changed"), "text": plain})
    return notes, bool(re.search(r"^### Security$", entry.group(1), re.M)), entry.group(1).strip()


def linux_package(program, version, out):
    base = f"blood-type-{version}-linux-x64"
    files = [(program, "blood-type", 0o755)]
    files += [(ROOT / name, name, 0o755 if name.endswith(".sh") else 0o644) for name in LINUX_FILES]
    files += [(path, f"packaging/licenses/{path.name}", 0o644) for path in sorted((ROOT / "packaging/licenses").glob("*.txt"))]
    path = out / f"{base}.tar.gz"
    with open(path, "wb") as raw, gzip.GzipFile(fileobj=raw, mode="wb", mtime=0, filename="") as packed:
        with tarfile.open(fileobj=packed, mode="w") as tar:
            for source, name, mode in files:
                data = pathlib.Path(source).read_bytes()
                info = tarfile.TarInfo(f"{base}/{name}")
                info.size, info.mode = len(data), mode
                tar.addfile(info, io.BytesIO(data))
    return path


def main():
    ask = argparse.ArgumentParser(description="Make the files of a BloodType release and sign them.")
    ask.add_argument("--linux", required=True, help="the program blood-type built for Linux x64")
    ask.add_argument("--macos", required=True, help="BloodType.app, packed with ditto as a zip")
    ask.add_argument("--key", required=True, help="the Ed25519 release key, a PEM file kept outside the repository")
    ask.add_argument("--openssl", default="openssl", help="OpenSSL 3 or newer")
    ask.add_argument("--since", default="", help="the version published before, to also tell what changed between the two")
    ask.add_argument("--out", required=True, help="a new folder")
    want = ask.parse_args()

    version = (ROOT / "VERSION").read_text().strip()
    told = {one: notes_of(one) for one in versions_after(version, want.since)}
    notes = [note for found, _, _ in told.values() for note in found]
    security = any(found for _, found, _ in told.values())
    text = told[version][2] if len(told) == 1 else "\n\n".join(f"## {one}\n\n{found[2]}" for one, found in told.items())
    out = pathlib.Path(want.out).resolve()
    out.mkdir(parents=True)

    mac = out / f"blood-type-{version}-macos-arm64.zip"
    shutil.copyfile(want.macos, mac)
    packages = [("linux-x64", linux_package(want.linux, version, out)), ("macos-arm64", mac)]
    now = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
    files = [{"system": system, "name": path.name, "bytes": path.stat().st_size,
              "sha256": hashlib.sha256(path.read_bytes()).hexdigest()} for system, path in packages]
    release = {"schema": "blood-type.release/v1", "version": version, "published_at": now,
               "security": security, "notes": notes, "files": files}
    manifest, signature = out / "release.json", out / "release.json.sig"
    manifest.write_text(json.dumps(release, indent=2, ensure_ascii=False) + "\n")
    subprocess.run([want.openssl, "pkeyutl", "-sign", "-rawin", "-inkey", want.key, "-in", manifest, "-out", signature], check=True)
    if signature.stat().st_size != 64:
        sys.exit("the signature has the wrong size")
    (out / "SHA256SUMS").write_text("".join(f"{file['sha256']}  {file['name']}\n" for file in files))
    (out / "notes.md").write_text(text + "\n")
    for path in sorted(out.iterdir()):
        print(f"{path.stat().st_size:>10}  {path.name}")


main()
