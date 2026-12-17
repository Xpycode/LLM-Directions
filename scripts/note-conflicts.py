#!/usr/bin/env python3
# note-conflicts.py — find cookbook patterns that *may* contradict each other.
#
# Usage:
#   note-conflicts.py                  # scan the cookbook next to this repo
#   note-conflicts.py /path/to/master   # scan another Directions master
#   note-conflicts.py --min-shared 1    # lower the overlap threshold (default 2)
#
# Exit codes:
#   0 — no candidate pairs
#   1 — candidate pairs found (a reading list, NOT a verdict)
#   2 — error (no cookbook dir, nothing parseable)
#
# Behavior:
#   - Candidates = pairs of cookbook patterns whose **Tags:** lines share >= threshold tags.
#   - Files without a **Tags:** line fall back to tokens from their H1/H2 title.
#   - A shared tag means "same topic or API", never "contradicts". An agent or human
#     reads both files and decides; this script only narrows the reading list.

import re
import sys
from pathlib import Path

MIN_SHARED_DEFAULT = 2
STOPWORDS = {
    "the", "and", "with", "for", "from", "via", "into", "onto", "without",
    "your", "you", "how", "when", "why", "not", "but", "one", "two", "app",
    "using", "use", "make", "making", "add", "adding", "macos", "ios",
}


def parse_master(arg: str) -> Path:
    if arg:
        return Path(arg).expanduser().resolve()
    return Path(__file__).resolve().parent.parent


def parse_pattern(path: Path):
    text = path.read_text(encoding="utf-8", errors="replace")
    title = ""
    tags = set()

    m = re.search(r"^#{1,2}\s+(.+)$", text, re.MULTILINE)
    if m:
        title = m.group(1).strip()

    m = re.search(r"^\*\*Tags:\*\*\s*(.+)$", text, re.MULTILINE | re.IGNORECASE)
    if m:
        tags = {t.strip().lower() for t in m.group(1).split(",") if t.strip()}
    elif title:
        # Fallback: significant tokens from the title, so old untagged files still pair.
        tokens = re.split(r"[^A-Za-z0-9+#]+", title.lower())
        tags = {t for t in tokens if len(t) > 2 and t not in STOPWORDS}

    if not title and not tags:
        return None
    return (path.name, title, tags)


def main() -> int:
    args = sys.argv[1:]
    min_shared = MIN_SHARED_DEFAULT
    master = None
    i = 0
    while i < len(args):
        a = args[i]
        if a == "--min-shared":
            if i + 1 >= len(args):
                print("error: --min-shared needs a number", file=sys.stderr)
                return 2
            min_shared = int(args[i + 1])
            i += 2
            continue
        if a.startswith("--min-shared="):
            min_shared = int(a.split("=", 1)[1])
        elif a.startswith("-"):
            print(f"error: unknown flag {a}", file=sys.stderr)
            return 2
        else:
            master = a
        i += 1

    root = parse_master(master)
    cookbook = root / "cookbook"
    if not cookbook.is_dir():
        print(f"error: no cookbook dir at {cookbook}", file=sys.stderr)
        return 2

    patterns = []
    for p in sorted(cookbook.glob("*.md")):
        parsed = parse_pattern(p)
        if parsed:
            patterns.append(parsed)
    if not patterns:
        print("error: no parseable cookbook patterns", file=sys.stderr)
        return 2

    pairs = []
    for i in range(len(patterns)):
        for j in range(i + 1, len(patterns)):
            shared = patterns[i][2] & patterns[j][2]
            if len(shared) >= min_shared:
                pairs.append((len(shared), sorted(shared), patterns[i], patterns[j]))

    if not pairs:
        print("no candidate pairs — notes do not overlap above the threshold")
        return 0

    pairs.sort(key=lambda p: -p[0])
    print(f"{len(pairs)} candidate pair(s) — read them; shared tags mean same topic, "
          "not a contradiction:\n")
    for count, shared, a, b in pairs:
        print(f"  {a[0]} × {b[0]} — shared ({count}): {', '.join(shared)}")
        print(f"      {a[1]}")
        print(f"      {b[1]}\n")
    return 1


if __name__ == "__main__":
    sys.exit(main())
