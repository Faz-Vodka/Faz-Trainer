"""Generate the D4 2.6 launcher overlay from an exact 2.5.1 build 40 baseline.
Usage: python integration/launcher.py PATH_TO_DECODED_HOST NEW_OUTPUT_DIRECTORY
"""
from hashlib import sha256
from pathlib import Path
import json
import sys


def overlay(host, dest):
    data = json.loads(Path(__file__).with_name("launcher.json").read_text(encoding="utf-8"))
    folder = Path("smali/com/thegwchr/fuzzy")
    pending = {}
    for name, entry in data.items():
        if not name.endswith(".smali") or not name.isascii() or not all(c.isalnum() or c in "._$" for c in name):
            raise ValueError("Invalid launcher class name")
        source = (host / folder / name).read_bytes().replace(b"\r\n", b"\n")
        if sha256(source).hexdigest() != entry["before"]:
            raise ValueError(f"{name} differs from the expected 2.5.1 build 40 source. No files written.")
        lines = source.decode("utf-8").splitlines(keepends=True)
        for start, stop, insertion in reversed(entry["changes"]):
            lines[start:stop] = insertion
        result = "".join(lines).encode("utf-8")
        if sha256(result).hexdigest() != entry["after"]:
            raise ValueError(f"Output mismatch for {name}. No files written.")
        pending[name] = result
    dest.mkdir(parents=True, exist_ok=False)
    (dest / folder).mkdir(parents=True)
    for name, result in pending.items():
        (dest / folder / name).write_bytes(result)
    print(f"PASS {len(pending)} launcher classes written to {dest}")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    overlay(Path(sys.argv[1]), Path(sys.argv[2]))
