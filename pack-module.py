#!/usr/bin/env python3
"""Rewrite a Magisk module zip with sane permission bits and verify its .sha256 files.

Gradle's Zip task stores every entry as 0644, including the shell entrypoints. Magisk 29+
execve()s the module scripts, so a 0644 service.sh is simply skipped at boot - the module
looks installed and does nothing, with no log line anywhere. This fixes the bits and then
checks every file against the .sha256 that the build wrote next to it.

    python3 pack-module.py <in.zip> <out.zip>

Exit code 0 means: bits fixed and every .sha256 matched.
"""

import hashlib
import os
import sys
import zipfile

EXECUTABLES = {
    "service.sh",
    "action.sh",
    "uninstall.sh",
    "customize.sh",
    "post-fs-data.sh",
    "late-load.sh",
    "hotinstall.sh",
    "daemon",
    "cli",
    "zygisk-ctl.sh",
    "META-INF/com/google/android/update-binary",
}
MODE_EXEC = 0o100755
MODE_DIR = 0o40755
MODE_FILE = 0o100644


def repack(src: str, dst: str) -> None:
    with zipfile.ZipFile(src) as zin, zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zout:
        for info in zin.infolist():
            data = zin.read(info.filename)
            if info.is_dir():
                mode = MODE_DIR
            elif info.filename in EXECUTABLES:
                mode = MODE_EXEC
            else:
                mode = MODE_FILE
            entry = zipfile.ZipInfo(info.filename, date_time=info.date_time)
            entry.compress_type = zipfile.ZIP_DEFLATED
            entry.external_attr = mode << 16
            zout.writestr(entry, data)


def verify(path: str) -> int:
    """Check each <file>.sha256 against the file it names, as the module does at install."""
    bad = 0
    with zipfile.ZipFile(path) as z:
        names = set(z.namelist())
        for name in sorted(names):
            if not name.endswith(".sha256"):
                continue
            target = name[: -len(".sha256")]
            if target not in names:
                print(f"  missing {target} for {name}")
                bad += 1
                continue
            expected = z.read(name).decode().split()[0].strip()
            actual = hashlib.sha256(z.read(target)).hexdigest()
            if expected != actual:
                print(f"  MISMATCH {target}")
                bad += 1
    return bad


def main() -> int:
    if len(sys.argv) != 3:
        print(__doc__.strip().splitlines()[0])
        print("usage: pack-module.py <in.zip> <out.zip>")
        return 2
    src, dst = sys.argv[1], sys.argv[2]
    if not os.path.isfile(src):
        print(f"no such file: {src}")
        return 2
    repack(src, dst)
    bad = verify(dst)
    size = os.path.getsize(dst)
    digest = hashlib.sha256(open(dst, "rb").read()).hexdigest()
    print(f"{dst}  {size} B")
    print(f"sha256 {digest}")
    if bad:
        print(f"{bad} sha256 check(s) failed")
        return 1
    print("all .sha256 checks passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
