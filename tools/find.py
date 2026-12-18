# /// script
# requires-python = ">=3.10"
# dependencies = []
# ///
"""Where an address already stands in the registry: findings/, fixed/, triage/ and the study's queue (review/).

    uv run tools/find.py ADDRESS [ADDRESS ...]

Scans the YAML header of every findings/*.md, fixed/*.md and triage/*.md as raw text (no YAML parsing). One line per
hit: address, folder, id, status, severity (a flow row's own `rating` in a root-issue entry), pattern(s), title. A hit
in fixed/ is a card the amended EIP-8151 covers (AGENTS.md, "A finding"): filed already, and no longer a finding.
Then one line per row of review/ for the address: its key, its state (with its outcome once settled), who holds it
or the lane that has it (`pool`: no lane yet), and the rating the study gave it, which no one has reviewed.
Exit 1 if an address has no hit at all.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FIELD = {k: re.compile(rf"^{k}:[ \t]*(.*)$", re.M) for k in ("id", "status", "severity", "title")}
PATTERNS = re.compile(r"^patterns?:[ \t]*(.*)$", re.M)
RATING = re.compile(r"\brating:\s*([A-Za-z]+)")


def field(rx: re.Pattern, head: str) -> str:
    m = rx.search(head)
    return m.group(1).strip().strip("'\"") if m else ""


def scan(addresses: list[str]) -> dict[str, list[dict]]:
    """{address: [{folder, file, id, status, severity, patterns: [..], title}]}; addresses lowercase."""
    want = [a.lower() for a in addresses]
    rx = {a: re.compile(rf"address:\s*[\"']?{a}[\"']?") for a in want}  # YAML quotes either way, or none
    hits = {a: [] for a in want}
    for folder in ("findings", "fixed", "triage"):
        for f in sorted((ROOT / folder).glob("*.md")):
            text = f.read_text(errors="replace")
            end = text.find("\n---\n", 3)  # the header: between the first and the second ---
            head = (text if end < 0 else text[:end]).lower()
            found = [a for a in want if a in head]
            if not found:
                continue
            head = text[: len(head)]  # original case for the fields
            low = head.lower()
            base = {"folder": folder, "file": f.name, "id": field(FIELD["id"], head) or f.stem, "status": field(FIELD["status"], head),
                    "severity": field(FIELD["severity"], head), "patterns": re.findall(r"PQ-\d+", field(PATTERNS, head)), "title": field(FIELD["title"], head)}
            for a in found:
                seen = set()
                for m in rx[a].finditer(low):
                    line = low[low.rfind("\n", 0, m.start()) + 1: (low.find("\n", m.end()) + 1 or len(low) + 1) - 1]
                    r = RATING.search(line) if line.lstrip().startswith("- {") else None
                    sev = r.group(1).upper() if r else base["severity"]
                    if sev not in seen:
                        seen.add(sev)
                        hits[a].append({**base, "severity": sev})
    return hits


def rows(addresses: list[str]) -> dict[str, list[tuple]]:
    """{address: [(key, state, holder or lane, the study's rating)]} from the queue's files; addresses lowercase."""
    sys.path.insert(0, str(ROOT))
    from review import rows as R  # the standard library only
    left, spans, added = R.state(R.files(R.QUEUE, R.STATE)), R.lanes(), R.added_by()
    out = {a.lower(): [] for a in addresses}
    for r in R.rows().values():
        if r["address"] in out:
            s = left.get(r["key"])
            lane = added.get(r["key"]) or next((w for w, ss in spans.items() if any(a <= r["ord"] <= b for a, b in ss)), "pool")
            out[r["address"]].append((r["key"], f"{s[3]} {s[5]}".strip() if s else "todo", s[4] if s and s[4] else lane, r.get("old_sev") or ""))
    return out


if __name__ == "__main__":
    args = sys.argv[1:]
    if not args or any(not re.fullmatch(r"0x[0-9a-fA-F]{40}", a) for a in args):
        sys.exit("usage: find.py 0xADDRESS [0xADDRESS ...]")
    missing, queue = False, rows(args)
    for a, hs in scan(args).items():
        if not hs and not queue[a]:
            print(f"{a}\t(no hit)")
            missing = True
        for h in hs:
            print("\t".join([a, h["folder"] + "/", h["id"], h["status"], h["severity"], ",".join(h["patterns"]), h["title"]]))
        for key, state, who, sev in queue[a]:
            print("\t".join([a, "review/", key, state, who, f"the study's rating: {sev or 'none'}"]))
    sys.exit(1 if missing else 0)
