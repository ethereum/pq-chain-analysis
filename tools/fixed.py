#!/usr/bin/env python3
# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml>=6"]
# ///
"""fixed/: the cards the amended EIP-8151 covers, and the sweep that moves them there (AGENTS.md, "Covered by the
amended EIP-8151").

    uv run tools/fixed.py               what the sweep would move, what waits for a reader, by pattern
    uv run tools/fixed.py --list move   the paths the sweep would move, one per line
    uv run tools/fixed.py --list read   the cards a reader decides, the most value first: path, USD held, and how many
                                        copy cards of triage/ wait on it
    uv run tools/fixed.py --apply       move every card of class `move` into fixed/ (run tools/build.py, then commit)
    uv run tools/fixed.py --selftest

A pattern is covered when patterns.md gives it a `**Fixed by:**` line: a warm signer (the price change) or a vouch.
Each card of a covered pattern in findings/ is in one class:
- stay: it says `unfixed`, a reader's finding that the amended text does not cover this contract;
- move: nothing is at stake on it (its impact is `liveness`), so the pattern's rule is enough;
- read: it says funds are locked or lost (or says no impact). A reader decides, and moves it by hand with a `reviews`
  entry whose note starts `fixed:`, or keeps it with `unfixed`. The sweep never moves one of these.
A copy card of triage/ (written by tools/copies.py from a reviewed card) follows that card: it moves once its parent
is in fixed/, and waits while its parent is read.
"""

from __future__ import annotations

import argparse
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import build  # noqa: E402

COPY = "Written by script from the reviewed card of the same code"  # tools/copies.py MARK: in the History of every copy card
FIELD = {k: re.compile(rf"^{k}:[ \t]*['\"]?([^\s'\"#]*)", re.M) for k in ("pattern", "impact", "unfixed")}
USD = re.compile(r"^value:\n(?:  .*\n)*?  usd:[ \t]*(\d+)", re.M)
RELATED = re.compile(r"^related:[ \t]*(?:\[([^\]]*)\]|\n((?:- .*\n?)+))", re.M)  # on one line, or one `- id` per line


def header(text: str) -> str:
    end = text.find("\n---\n", 4)
    return text if end < 0 else text[:end + 1]


def field(name: str, head: str) -> str:
    m = FIELD[name].search(head)
    return m.group(1) if m else ""


def related(head: str) -> list[str]:
    m = RELATED.search(head)
    items = [] if not m else m.group(1).split(",") if m.group(1) is not None else [x[2:] for x in m.group(2).splitlines()]
    return [x.strip().strip("'\"") for x in items if x.strip()]


def place(head: str, covered: dict[str, str]) -> tuple[str, str]:
    """(class, why) of a card of findings/, from its header: `stay`, `move` or `read` (the module's docstring)."""
    by = covered.get(field("pattern", head))
    if not by:
        return "stay", "its pattern is not covered"
    if field("unfixed", head):
        return "stay", f"unfixed: {field('unfixed', head)}"
    impact = field("impact", head)
    if impact == "liveness":
        return "move", by
    return "read", f"impact {impact or 'not established'}"


def plan(root: Path, covered: dict[str, str]) -> list[tuple[str, str, str, int, str]]:
    """(path, class, why, value.usd, pattern) for every card of a covered pattern in findings/ and every copy card of
    triage/ whose parent is such a card or already in fixed/."""
    out, cls = [], {}
    for f in sorted((root / "findings").glob("*.md")):
        head = header(f.read_text(encoding="utf-8"))
        pid = field("pattern", head)
        if pid in covered:
            c, why = place(head, covered)
            cls[f.stem] = c
            usd = USD.search(head)
            out.append((f"findings/{f.name}", c, why, int(usd.group(1)) if usd else 0, pid))
    moved = {f.stem for f in (root / "fixed").glob("*.md")}
    for f in sorted((root / "triage").glob("*.md")):
        text = f.read_text(encoding="utf-8")
        head = header(text)
        pid, parents = field("pattern", head), related(head)
        if pid not in covered or COPY not in text or len(parents) != 1:
            continue
        parent = parents[0]
        if parent in moved or cls.get(parent) == "move":
            out.append((f"triage/{f.name}", "move", f"copy of {parent}", 0, pid))
        elif cls.get(parent) == "read":
            out.append((f"triage/{f.name}", "read", f"copy of {parent}, which a reader decides", 0, pid))
    return out


def summary(rows: list[tuple[str, str, str, int, str]]) -> list[str]:
    """One line per pattern and class, then the totals: what the report and the lead read."""
    n: dict = {}
    for path, c, _, usd, pid in rows:
        k = (pid, c, path.split("/")[0])
        n[k] = (n.get(k, (0, 0))[0] + 1, n.get(k, (0, 0))[1] + usd)
    lines = [f"{pid:6} {c:5} {folder + '/':10} {count:>7,} cards, {usd:>16,} USD held"
             for (pid, c, folder), (count, usd) in sorted(n.items(), key=lambda x: (int(x[0][0][3:]), x[0][1], x[0][2]))]
    for c in ("move", "read", "stay"):
        got = [r for r in rows if r[1] == c]
        if got:
            lines.append(f"{c}: {len(got):,} cards ({sum(1 for r in got if r[0].startswith('triage/')):,} of them copy cards of triage/), "
                         f"{sum(r[3] for r in got):,} USD held")
    return lines


def listing(rows: list[tuple[str, str, str, int, str]], c: str) -> list[str]:
    """The cards of class C, the most value first. `move`: their paths. `read`: the cards of findings/ a reader decides,
    each as path, USD held and the copy cards of triage/ that wait on it (those copies are not listed themselves)."""
    got = sorted((r for r in rows if r[1] == c), key=lambda r: (-r[3], r[0]))
    if c != "read":
        return [r[0] for r in got]
    waits: dict[str, int] = {}
    for r in got:
        if r[0].startswith("triage/"):
            parent = r[2].removeprefix("copy of ").split(",")[0]  # plan(): "copy of <parent>, which a reader decides"
            waits[parent] = waits.get(parent, 0) + 1
    return [f"{r[0]}\t{r[3]}\t{waits.get(Path(r[0]).stem, 0)}" for r in got if r[0].startswith("findings/")]


def apply(root: Path, rows: list[tuple[str, str, str, int, str]]) -> int:
    """Move every card of class `move` into fixed/ and stage the renames; how many moved."""
    (root / "fixed").mkdir(exist_ok=True)
    moving = [r[0] for r in rows if r[1] == "move"]
    for path in moving:
        target = root / "fixed" / Path(path).name
        if target.exists():
            sys.exit(f"fixed/{target.name} exists already: {path} is a second file of that id, left where it is; nothing staged")
        (root / path).rename(target)
    if moving:
        subprocess.run(["git", "-C", str(root), "add", "-A", "--", "findings", "triage", "fixed"], check=True)
    return len(moving)


def selftest() -> int:
    covered = {"PQ-14": "warm-signer", "PQ-17": "vouch"}
    card = lambda pattern, impact, more="": f"---\nid: x\npattern: {pattern}\n{more}impact: {impact}\nvalue:\n  usd: 7\n  basis: held\n---\n"
    cases = [
        (card("PQ-17", "liveness"), ("move", "vouch"), "a covered pattern with nothing at stake moves"),
        (card("PQ-14", "liveness"), ("move", "warm-signer"), "by the price change too"),
        (card("PQ-17", "funds-locked"), ("read", "impact funds-locked"), "locked funds wait for a reader"),
        (card("PQ-14", "funds-loss"), ("read", "impact funds-loss"), "lost funds wait for a reader"),
        (card("PQ-17", ""), ("read", "impact not established"), "no impact waits for a reader"),
        (card("PQ-17", "liveness", "unfixed: third-party\n"), ("stay", "unfixed: third-party"), "a reader's `unfixed` stays, whatever the impact"),
        (card("PQ-15", "liveness"), ("stay", "its pattern is not covered"), "a pattern with no `Fixed by` line stays"),
        (card("PQ-17", "liveness").replace("impact:", "notes: 'impact: funds-loss'\nimpact:"), ("move", "vouch"), "only the header's own field counts"),
    ]
    bad = [f"{what}: {place(header(t), covered)}" for t, want, what in cases if place(header(t), covered) != want]
    if USD.search(card("PQ-17", "liveness")).group(1) != "7":
        bad.append("value.usd is not read")
    for head, want in (("related: [a-1-x]\n", ["a-1-x"]), ("related:\n- a-1-x\n", ["a-1-x"]), ("related: ['a', \"b\"]\n", ["a", "b"]),
                       ("related: []\n", []), ("related:\n- a\n- b\nimpact: liveness\n", ["a", "b"]), ("impact: liveness\n", [])):
        if related(head) != want:
            bad.append(f"related of {head!r}: {related(head)}")
    rows = [("findings/a.md", "read", "impact funds-locked", 5, "PQ-17"), ("findings/b.md", "read", "impact funds-loss", 9, "PQ-14"),
            ("triage/c.md", "read", "copy of a, which a reader decides", 0, "PQ-17"), ("triage/d.md", "read", "copy of a, which a reader decides", 0, "PQ-17"),
            ("findings/e.md", "move", "vouch", 0, "PQ-17"), ("triage/f.md", "move", "copy of e", 0, "PQ-17")]
    if listing(rows, "read") != ["findings/b.md\t9\t0", "findings/a.md\t5\t2"] or listing(rows, "move") != ["findings/e.md", "triage/f.md"]:
        bad.append(f"--list: the cards to read with their value and waiting copies, the most value first, and every path the sweep "
                   f"moves: {listing(rows, 'read')}, {listing(rows, 'move')}")
    print("\n".join(bad) if bad else "fixed.py selftest: ok")
    return 1 if bad else 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--list", choices=("move", "read"), help="the cards of one class, the most value first (read: path, USD held, copies waiting)")
    ap.add_argument("--apply", action="store_true", help="move every card of class `move` into fixed/ and stage it")
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()
    if args.selftest:
        return selftest()
    p = build.Problems()
    covered = {pid: v["fixed_by"] for pid, v in build.load_patterns(p, ROOT / "patterns.md").items() if v.get("fixed_by")}
    if p:
        sys.exit("\n".join(p))
    rows = plan(ROOT, covered)
    if args.list:
        print("\n".join(listing(rows, args.list)))
        return 0
    if args.apply:
        print(f"moved {apply(ROOT, rows):,} cards into fixed/ and staged them: run `uv run tools/build.py`, then commit")
        return 0
    print("\n".join(summary(rows)) or "no card of a covered pattern in findings/")
    return 0


if __name__ == "__main__":
    sys.exit(main())
