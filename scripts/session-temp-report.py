"""Measure explicitly reviewed project paths at session close. All sizes are decimal GB."""

import argparse
from pathlib import Path
import shutil
import subprocess
import sys


GB = 1_000_000_000


def report(available, measured):
    total = sum(size for size, path in measured)
    if total < GB and available >= 20 * GB:
        return
    print(f"Filesystem available {available / GB:.2f} GB. "
          f"Reviewed temporary files {total / GB:.2f} GB.")
    for size, path in sorted(measured, reverse=True)[:3]:
        print(f"{size / GB:.3f} GB  {path}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    parser.add_argument("candidates", nargs="*", type=Path)
    args = parser.parse_args()
    root = args.project.resolve(strict=True)
    if not root.is_dir():
        parser.error("project must be a directory")
    accepted = []
    for candidate in args.candidates:
        path = candidate.resolve(strict=True)
        if not candidate.is_absolute() or candidate != path or root not in path.parents:
            parser.error(f"expected a canonical path inside the project: {candidate}")
        if any(other == path or other in path.parents or path in other.parents for other in accepted):
            parser.error(f"duplicate or overlapping candidate: {path}")
        accepted.append(path)
    measured = []
    if accepted:
        # One du invocation counts shared hard links once across the candidate set.
        output = subprocess.check_output(["du", "-sk", *accepted], text=True)
        for line in output.splitlines():
            blocks, path = line.split("\t", 1)
            measured.append((int(blocks) * 1024, path))
    report(shutil.disk_usage(root).free, measured)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        sys.exit(f"Temporary file measurement incomplete: {error}")
