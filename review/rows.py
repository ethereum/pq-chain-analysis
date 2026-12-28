"""The queue: the open rows, who holds which, and every step taken on them.

    ... -m review.rows status                          counts by old rating and state, and who holds what
    ... -m review.rows lanes                           each lane (lanes.tsv) and the state of its rows; the rows no lane has
    ... -m review.rows cut [--n 100] [--to reader-N]   the lead: a new lane of the N open rows that come first, and its
                                                       lane issue's title and body (SWARM.md); it stops at the rows of
                                                       issues the amended EIP-8151 covers (--covered: an owner's word)
    ... -m review.rows cut --keys FILE [--to reader-N] the lead: a new lane of the open rows FILE names (one key a line:
                                                       a recipe's cards that a check accepted), each with its group
    ... -m review.rows take --who NAME [--n 5] [--wave N]   claim the next rows of your lane, the first by the same
                                                       order; copies (wave 5) only with --wave 5
    ... -m review.rows take --who NAME --keys KEY,KEY  claim these rows, if they are yours to claim
    ... -m review.rows release KEY --who NAME          give back a row you hold that has no draft in this clone
    ... -m review.rows requeue KEY[,KEY] --who NAME --note TEXT   a settled row back to todo for a full review; its
                                                       filed card stays until the review files the row again
    ... -m review.rows show KEY                        the row (its old claim), its state and its steps
    ... -m review.rows add KEY --who NAME --note TEXT [--from KEY]   a row found in review: a copy in use, or another
                                                       issue of an address; NAME claims it once the addition is on main
    ... -m review.rows copies --who NAME [--dry]       the lead: rows for the copies of filed cards in data/copies.tsv.gz
    ... -m review.rows sync --who NAME [--ref REF]     after merging main: the other readers' rows and steps from REF
                                                       (upstream/main, or origin/main without an `upstream` remote),
                                                       yours as this clone has them; then save
    ... -m review.rows save --who NAME                 write your part of the queue's files and held/ (before a commit)
    ... -m review.rows check                           what CI asks of the committed queue files

A row is one contract under one root issue; its key is <issue>|<address> (for a first-study row, first/<finding id>).
The rows are in data/rows.jsonl.gz (the open rows when the review was handed over) and in the added-row files.
The working database is work/state.db. It is built from those files and from the state and step files when it is
missing, so that a fresh clone continues where the last commit left off: commit them with every filing.
queue.tsv (the rows that left todo), ledger.tsv (every step) and added.jsonl (rows added in review) hold everything
done before the swarm, and the work of anyone without a lane. A reader with a lane in lanes.tsv writes its own files
instead, state/<lane>.tsv, ledger/<lane>.tsv (its agents' steps included) and added/<lane>.jsonl, and `save` writes
nothing else, so two readers' pull requests never touch the same file.
No row can be claimed by two readers, in one clone or in several: lanes.tsv gives each queue position (`ord`) to at
most one lane, a reader claims only todo rows of its own lane and rows it added in review, and a row another reader
holds stays theirs in every clone. The open rows no lane has are the pool: `cut` deals them, the first by `priority`
(rows of issues the amended EIP-8151 does not cover, then the study's rating, then what the address holds, then how
much it is called), with the rows that belong together.
"""

import argparse
import collections
import csv
import gzip
import json
import re
import shutil
import sqlite3
import subprocess
import sys
from bisect import bisect_right
from datetime import datetime, timezone
from pathlib import Path

from . import DATA, HERE, ISSUES, REGISTRY, WORK, key_dir

STATES = ("todo", "taken", "authored", "refuted", "settled")
RANK = {"CRITICAL": 0, "HIGH": 1, "MEDIUM": 2, "LOW": 3}
COPY_WAVE = 5  # the copies' wave: `take --wave 5` takes only them
SCHEMA = """CREATE TABLE IF NOT EXISTS rows (key TEXT PRIMARY KEY, src TEXT, issue TEXT, address TEXT, wave INT, ord INT,
    state TEXT DEFAULT 'todo', who TEXT, taken_at TEXT, settled_at TEXT, outcome TEXT, reason TEXT, rank INT);
CREATE TABLE IF NOT EXISTS ledger (key TEXT, at TEXT, who TEXT, step TEXT, outcome TEXT, detail TEXT);
CREATE INDEX IF NOT EXISTS ledger_key ON ledger (key);
CREATE TABLE IF NOT EXISTS adders (key TEXT PRIMARY KEY, who TEXT);"""
QUEUE, LEDGER, ADDED = HERE / "queue.tsv", HERE / "ledger.tsv", HERE / "added.jsonl"  # shared: before the swarm, and no lane
STATE, STEPS, ADDS = HERE / "state", HERE / "ledger", HERE / "added"  # a lane's own files: <lane>.tsv, <lane>.jsonl
HELD, LANES = HERE / "held", HERE / "lanes.tsv"
FIRST_LANE = 10  # reader-1 to reader-9 were handed out before the swarm (2026-12-08): no new lane takes their names
SUB = ("author", "refuter")  # ledger steps an agent takes under its own name (a-…, r-…): filed under the row's holder
QUEUE_HEAD, LEDGER_HEAD = "key\twave\tord\tstate\twho\toutcome\tsettled_at\treason\n", "at\tkey\twho\tstep\toutcome\tdetail\n"
_ROWS: dict = {}


def now() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def num(v) -> float:
    try:
        return float(v or 0)
    except (TypeError, ValueError):
        return 0.0


_COVERED: set[str] | None = None


def covered() -> set[str]:
    """The patterns the amended EIP-8151 covers: those patterns.md gives a `**Fixed by:**` line (AGENTS.md, "Severity").
    Read as text, once: this module uses the standard library only."""
    global _COVERED
    if _COVERED is None:
        text = (REGISTRY / "patterns.md").read_text(encoding="utf-8")
        _COVERED = {m.group(1) for m in re.finditer(r"^## (PQ-\d+): .*?(?=^## |\Z)", text, re.M | re.S) if "\n**Fixed by:**" in m.group(0)}
    return _COVERED


def is_covered(r: dict) -> bool:
    """Whether the amended EIP-8151 covers the row's issue: such a row comes after every other, and `cut` stops at it."""
    return (r.get("pattern") or ISSUES.get(r.get("issue"))) in covered()


def priority(r: dict) -> tuple:
    """Which open row comes first: a row of an issue the amended EIP-8151 does not cover (the owner, 2026-12-17), then
    the study's rating, then what the address holds, then how much it is called, then its position. Value and use
    order the work; they never rate it (AGENTS.md)."""
    return (is_covered(r), RANK.get(r.get("old_sev"), 4), -num(r.get("value_usd")), -num(r.get("txs")), r["ord"])


def groups(rs: list[dict]) -> list[list[dict]]:
    """Rows one reader takes together: the rows of one address (two root issues can be one pattern, and one card), of
    one code family (the code is read once), and of one card name (file.py tells such ids apart only in one clone)."""
    parent: dict = {}

    def find(x):
        while parent.setdefault(x, x) != x:
            parent[x] = x = parent[parent[x]]
        return x
    for r in rs:
        a = find(("address", r["address"]))
        for other in (("family", r.get("family")), ("card", (r.get("name"), r["address"][:10], r["issue"]))):
            if other[1]:
                parent[find(other)] = a
    out: dict = {}
    for r in rs:
        out.setdefault(find(("address", r["address"])), []).append(r)
    return list(out.values())


def files(shared: Path, folder: Path, ref: str | None = None) -> dict[str, str]:
    """The text of the shared file (name "") and of each lane's file in FOLDER (name: the lane), in the working tree or
    at REF through git."""
    if ref is None:
        out = {"": shared.read_text()} if shared.exists() else {}
        return out | ({p.stem: p.read_text() for p in sorted(folder.iterdir())} if folder.exists() else {})
    def git(*a):
        return subprocess.run(["git", "-C", str(REGISTRY), *a], capture_output=True, text=True, check=True).stdout
    rel, out = shared.relative_to(REGISTRY).as_posix(), {}
    if git("ls-tree", "--name-only", ref, rel).strip():
        out[""] = git("show", f"{ref}:{rel}")
    rel = folder.relative_to(REGISTRY).as_posix()
    return out | {Path(p).stem: git("show", f"{ref}:{p}") for p in git("ls-tree", "--name-only", ref, f"{rel}/").split()}


def where(name: str, shared: Path, folder: Path, suffix: str = ".tsv") -> str:
    return shared.relative_to(REGISTRY).as_posix() if not name else (folder / f"{name}{suffix}").relative_to(REGISTRY).as_posix()


def state(texts: dict[str, str]) -> dict[str, list[str]]:
    """Each line of the state files by key. A key in two files is corruption: it stops everything."""
    out, seen = {}, {}
    for name, text in texts.items():
        for f in (x.split("\t") for x in text.splitlines()[1:] if x):
            if f[0] in seen:
                sys.exit(f"{where(seen[f[0]], QUEUE, STATE)} and {where(name, QUEUE, STATE)} both hold {f[0]}: a row has one "
                         "line, in one file. The queue is corrupt: stop and tell the owner.")
            seen[f[0]], out[f[0]] = name, f
    return out


def steps(texts: dict[str, str]) -> list[list[str]]:
    return [x.split("\t") for text in texts.values() for x in text.splitlines()[1:] if x]


def rows() -> dict[str, dict]:
    """Every row's data (its old claim, untrusted), by key."""
    if not _ROWS:
        with gzip.open(DATA / "rows.jsonl.gz", "rt") as f:
            _ROWS.update((r["key"], r) for r in map(json.loads, f))
        for text in files(ADDED, ADDS).values():
            _ROWS.update((r["key"], r) for r in map(json.loads, filter(str.strip, text.splitlines())))
    return _ROWS


def row(key: str) -> dict:
    r = rows().get(key)
    if r is None:
        sys.exit(f"no row {key}")
    return r


def flat(v) -> str:
    return re.sub(r"[\t\r\n]+", " ", str(v)) if v is not None else ""


def load(c: sqlite3.Connection) -> None:
    """A new database: every row as todo, then the state and the steps of the last commit."""
    c.execute("BEGIN IMMEDIATE")
    c.executemany("INSERT INTO rows (key, src, issue, address, wave, ord, rank) VALUES (?, ?, ?, ?, ?, ?, ?)",
                  [(r["key"], r["src"], r["issue"], r["address"], r["wave"], r["ord"], RANK.get(r.get("old_sev"), 4)) for r in rows().values()])
    if HELD.exists():  # rows settled and not yet filed (a removal waiting for its second refuter): their work comes back
        for folder in HELD.iterdir():
            for sub in ("out", "refute1"):
                if (folder / sub).exists() and not (WORK / sub / folder.name).exists():
                    shutil.copytree(folder / sub, WORK / sub / folder.name)
    for key, wave, ord_, state_, who, outcome, settled_at, reason in state(files(QUEUE, STATE)).values():
        # a row another reader holds stays theirs here too; a row of yours whose work is not in this clone comes back
        # as yours, and `release` gives it back to your lane
        c.execute("UPDATE rows SET wave = ?, ord = ?, state = ?, who = ?, outcome = ?, settled_at = ?, reason = ? WHERE key = ?",
                  (int(wave), int(ord_), state_, who or None, outcome or None, settled_at or None, reason or None, key))
    c.executemany("INSERT INTO ledger VALUES (?, ?, ?, ?, ?, ?)",
                  [(k, at, who, step, outcome or None, detail or None) for at, k, who, step, outcome, detail in steps(files(LEDGER, STEPS))])
    c.execute("COMMIT")


def db() -> sqlite3.Connection:
    WORK.mkdir(parents=True, exist_ok=True)
    new = not (WORK / "state.db").exists()
    c = sqlite3.connect(WORK / "state.db", timeout=60, isolation_level=None)
    c.executescript(SCHEMA)
    if new:
        load(c)
    return c


# What the committed queue never says, whatever a reader's database still holds: where a private lead was written, or the
# owner's name. Both were scrubbed from main on 2026-12-06; a database built before that still has the old text, and save
# writes the whole ledger from it. The patterns match the old notes as they were written.
PRIVATE = [(re.compile(a), b) for a, b in (
    (r"Held for the owner: see review\d*/work/disclosures/[\w.-]+-lead\.md(?: and review\d*/work/disclosures/[\w.-]+-lead\.md)* \(reader-2's clone\)\.",
     "Held for the owner (reader-2's clone)."),
    (r"Held with its PQ-14 row for a private lead ;", "Held with its PQ-14 row;"),
    (r"Held (?:with its PQ-14 row )?for a private lead(?:[^.]|\.(?=md\b|json\b))*\.\s*", "Held. "),
    (r"Held for the owner: the same address is held under the private lead file a private note; ", "Held for the owner; "),
    (r"PR #59's verifier withheld this card \(sensitive\)\.", "PR #59's verifier held this card back."),
    (r"\s*A separate private lead is filed for the owner \.", ""),
    (r";?\s*a fault usable today needs the owner's attention; not investigated or described[^;.]*", ""),
    (r"\s*Author of 0x83434336 wrote review\d*/work/disclosures/[\w.-]+-lead\.md about it: hold as a question if it applies\.", ""),
    (r"; lead noted in review\d*/work/disclosures/[\w.-]+-lead\.md, reader-2's clone, attacker infrastructure", ": attacker infrastructure"),
    (r" \(a refuter's disclosure lead on it is in review\d*/work/disclosures/[\w.-]+-lead\.md\)", ""),
    (r"review\d*/work/disclosures/\S+?(?=[.,;)]?(?:\s|$))", "another note"),
    (r"\bAnon's\b", "the study lead's"))]
# a note that described a wallet's fault, published for a few hours on 2026-12-06: its line keeps only the step
REWORDED = {("2026-12-02T22:25:05Z", "wallets-fixed-signers|0xa062a9056e358c03527bb4ceec3b2ae430cd77ec", "reader-1", "reader"):
            "Sent back to the author (2026-12-02)."}


NEUTRAL = "Not settled here; released unsettled."


def clean(note: str | None, neutral: bool = False) -> str | None:
    """A note as the committed queue may carry it (PRIVATE)."""
    if neutral:
        return NEUTRAL
    if not note:
        return note
    out = note
    for rx, sub in PRIVATE:
        out = rx.sub(sub, out)
    out = re.sub(r"(^|[.:;!?]\s+|\()Anon\b", lambda m: m.group(1) + ("The study lead" if m.group(1).strip() in ("", ".", "!", "?") else "the study lead"), out)
    out = re.sub(r"\bAnon\b", "the study lead", out)
    return out.rstrip() if out != note else note


def put(path: Path, head: str, lines: list[str], lane: bool) -> None:
    """One queue file with its lines; a lane's file with none goes."""
    if lines or not lane:
        path.parent.mkdir(exist_ok=True)
        path.write_text(head + "".join(x + "\n" for x in lines))
    else:
        path.unlink(missing_ok=True)


def save(who: str) -> str:
    """WHO's part of the queue, from this clone's database: its own state and step files when WHO has a lane, else the
    shared files (the rows and steps of everyone without a lane); and in held/ the work of WHO's rows settled and not
    filed yet, which a fresh clone files from. Nothing of another reader is written or removed, so two pull requests
    never change the same file. Nothing is written either while the tree holds steps this database never read (a pull
    without sync, or a second session under WHO's name): saving would revert them."""
    c = db()
    named = set(lanes())
    lane = who in named
    own = (lambda w: w == who) if lane else (lambda w: w not in named)
    q, steps_file = (STATE / f"{who}.tsv", STEPS / f"{who}.tsv") if lane else (QUEUE, LEDGER)
    known = set(c.execute("SELECT at, key, who, step FROM ledger"))
    unread = [x for x in (steps({"": steps_file.read_text()}) if steps_file.exists() else []) if tuple(x[:4]) not in known]
    if unread:
        sys.exit(f"{steps_file.relative_to(REGISTRY)} holds {len(unread)} steps this clone never read (first: {unread[0][1]}, "
                 f"{unread[0][3]} at {unread[0][0]}): run review.rows sync --who {who} before saving")
    # A later reader verdict replaces the neutral settlement. Its time and rowid also bound the scrub, so a
    # reopened round keeps its own notes even before its next reader verdict (including steps in the same second).
    neutral = {k: (at, rid) for k, at, rid in c.execute("""
        WITH latest AS (SELECT key, at, rowid AS rid, outcome, detail,
            row_number() OVER (PARTITION BY key ORDER BY at DESC, rowid DESC) AS n FROM ledger WHERE step = 'reader')
        SELECT key, at, rid FROM latest WHERE n = 1 AND
        (trim(detail) = ? OR (outcome = 'question' AND lower(trim(detail, '. ')) = 'a check cannot settle it'))""", (NEUTRAL,))}
    put(q, QUEUE_HEAD, ["\t".join(flat(x) for x in r[:7] +
        (clean(r[7], r[0] in neutral and r[3] == 'settled' and r[5] == 'question'),)) for r in c.execute(
        "SELECT key, wave, ord, state, who, outcome, settled_at, reason FROM rows WHERE state != 'todo' ORDER BY ord, key") if own(r[4])], lane)
    taken, holder = [], {}
    for r in c.execute("SELECT at, key, who, step, outcome, detail, rowid FROM ledger ORDER BY key, at, rowid"):
        if r[3] not in SUB:
            holder[r[1]] = r[2]
        if own(holder.get(r[1], r[2]) if r[3] in SUB else r[2]):
            scrub = r[1] in neutral and (r[0], r[6]) <= neutral[r[1]]
            taken.append(r[:4] + ("question" if scrub and r[3] in SUB else r[4],
                                 clean(REWORDED.get(r[:4], r[5]), scrub), r[6]))
    put(steps_file, LEDGER_HEAD, ["\t".join(flat(x) for x in r[:6])
                                  for r in sorted(taken, key=lambda r: (r[0], r[1], r[6]))], lane)
    added = ADDS / f"{who}.jsonl" if lane else ADDED
    if added.exists():
        lines = []
        for line in added.read_text().splitlines():
            if not line.strip():
                lines.append(line)
                continue
            r = json.loads(line)
            note = clean(r.get("old_note"), r["key"] in neutral)
            if note != r.get("old_note"):
                r["old_note"] = note
                line = json.dumps(r)
            lines.append(line)
        added.write_text("".join(line + "\n" for line in lines))
        _ROWS.clear()
    mine = {key_dir(k) for k, w in c.execute("SELECT key, who FROM rows WHERE who IS NOT NULL") if own(w)}
    for d in list(HELD.iterdir()) if HELD.exists() else []:
        if d.name in mine:
            shutil.rmtree(d)
    # a question is never filed, and a question held for a private lead must never reach this public repository; a row
    # set aside unreviewed is never filed either: only rows that will be filed keep their work in held/
    waiting = [k for k, w in c.execute("""
        WITH last AS (SELECT key, step, row_number() OVER (PARTITION BY key ORDER BY at DESC, rowid DESC) AS n FROM ledger)
        SELECT r.key, r.who FROM rows r JOIN last l ON l.key = r.key AND l.n = 1
        WHERE r.state = 'settled' AND l.step != 'file' AND COALESCE(r.outcome, '') NOT IN ('question', 'unreviewed')""") if own(w)]
    for k in waiting:
        for sub in ("out", "refute1"):
            src = WORK / sub / key_dir(k)
            if src.exists():
                shutil.copytree(src, HELD / key_dir(k) / sub, ignore=shutil.ignore_patterns("*.reopened-*"))
    return (f"wrote {q.relative_to(HERE)} and {steps_file.relative_to(HERE)}; {len(waiting)} settled row(s) of {who} not filed yet "
            f"kept in {HELD.name}/")


def log(c: sqlite3.Connection, key: str, who: str, step: str, outcome: str | None = None, detail: str | None = None) -> None:
    c.execute("INSERT INTO ledger VALUES (?, ?, ?, ?, ?, ?)", (key, now(), who, step, outcome, detail))


def lanes() -> dict[str, list[tuple[int, int]]]:
    """Each lane's queue positions, from lanes.tsv: one inclusive `ord` range per line (who, first, last). A file that
    gives one position to two lanes stops every command."""
    out, spans = {}, []
    for line in LANES.read_text().splitlines()[1:] if LANES.exists() else []:
        if not line.strip():
            continue
        who, first, last = line.split("\t")
        if int(first) > int(last):
            sys.exit(f"lanes.tsv: {who} {first}-{last} is empty")
        out.setdefault(who, []).append((int(first), int(last)))
        spans.append((int(first), int(last), who))
    top = (-1, "")  # the highest position seen so far, and whose
    for first, last, who in sorted(spans):
        if first <= top[0] and who != top[1]:
            sys.exit(f"lanes.tsv: {who} {first}-{last} overlaps {top[1]}: no position may belong to two lanes; nobody works "
                     "until the file is fixed")
        top = max(top, (last, who))
    return out


def added_by() -> dict[str, str]:
    """The lane that added each row a lane's reader added in review (review/added/<lane>.jsonl): such a row is its lane's."""
    return {json.loads(x)["key"]: name for name, text in files(ADDED, ADDS).items() if name for x in filter(str.strip, text.splitlines())}


def pool(c: sqlite3.Connection) -> list[dict]:
    """The open rows no lane has: todo, outside every lane's positions, and not added by a lane's reader."""
    merged: list[list[int]] = []
    for a, b in sorted(s for spans in lanes().values() for s in spans):
        if merged and a <= merged[-1][1] + 1:
            merged[-1][1] = max(merged[-1][1], b)
        else:
            merged.append([a, b])
    starts, theirs = [a for a, _ in merged], added_by()

    def dealt(o: int) -> bool:
        i = bisect_right(starts, o) - 1
        return i >= 0 and o <= merged[i][1]
    return [rows()[k] for k, o in c.execute("SELECT key, ord FROM rows WHERE state = 'todo'").fetchall() if not dealt(o) and k not in theirs]


def claimable(who: str) -> tuple[str, list]:
    """The SQL condition, with its parameters, for the rows WHO may claim: todo rows of its lane, and rows it added whose
    addition reached main (`adders`, written by sync): two readers who add the same row in their clones claim neither until
    one of the two additions is merged, and then only its adder does."""
    # the lane's ranges as one JSON parameter: a lane cut by name (`cut --keys`) can have thousands of ranges, and one
    # `ord BETWEEN` term per range passed SQLite's limit of 1,000 on an expression's depth
    return ("state = 'todo' AND (EXISTS (SELECT 1 FROM json_each(?) AS span WHERE ord BETWEEN json_extract(span.value, '$[0]') "
            "AND json_extract(span.value, '$[1]')) OR key IN (SELECT key FROM adders WHERE who = ?))",
            [json.dumps(lanes().get(who, [])), who])


def hold(c: sqlite3.Connection, key: str, who: str) -> bool:
    """Whether WHO holds KEY (claimed and not settled), claiming it first when it is a todo row WHO may claim."""
    where, params = claimable(who)
    if c.execute(f"UPDATE rows SET state = 'taken', who = ?, taken_at = ? WHERE key = ? AND {where}", [who, now(), key] + params).rowcount:
        log(c, key, who, "take")
    return c.execute("SELECT 1 FROM rows WHERE key = ? AND who = ? AND state != 'settled'", (key, who)).fetchone() is not None


def advance(key: str, state: str, who: str, step: str, outcome: str | None = None, detail: str | None = None) -> None:
    """Move a row forward and write its step. Called by the submit, refute and sheet tools."""
    c = db()
    c.execute("BEGIN IMMEDIATE")
    c.execute("UPDATE rows SET state = ?, outcome = COALESCE(?, outcome), reason = COALESCE(?, reason), settled_at = ? WHERE key = ?",
              (state, outcome if state == "settled" else None, detail if state == "settled" else None, now() if state == "settled" else None, key))
    log(c, key, who, step, outcome, detail)
    c.execute("COMMIT")


def cmd_status(_):
    c = db()
    names = {v: k for k, v in RANK.items()} | {4: "other"}
    print("old rating  " + "  ".join(f"{s:>8}" for s in STATES))
    for (rk,) in c.execute("SELECT DISTINCT rank FROM rows ORDER BY rank"):
        n = dict(c.execute("SELECT state, count(*) FROM rows WHERE rank = ? GROUP BY state", (rk,)).fetchall())
        print(f"{names[rk]:>10}  " + "  ".join(f"{n.get(s, 0):>8,}" for s in STATES))
    for who, state, n in c.execute("SELECT who, state, count(*) FROM rows WHERE who IS NOT NULL AND state != 'settled' GROUP BY 1, 2 ORDER BY 1, 2"):
        print(f"  {who}: {n:,} {state}")
    for outcome, n in c.execute("SELECT outcome, count(*) FROM rows WHERE state = 'settled' GROUP BY 1 ORDER BY 2 DESC"):
        print(f"  settled as {outcome}: {n:,}")


def cmd_take(args):
    where, params = claimable(args.who)
    c = db()
    c.execute("BEGIN IMMEDIATE")
    if args.keys:
        asked = args.keys.split(",")
        keys = [k for k in asked if c.execute(f"SELECT 1 FROM rows WHERE key = ? AND {where}", [k] + params).fetchone()]
        for k in sorted(set(asked) - set(keys)):
            print(f"not taken: {k} is not a todo row of your lane or one you added", file=sys.stderr)
    else:
        wave = " AND wave = ?" if args.wave else f" AND wave != {COPY_WAVE}"  # copies get one author: their own run
        keys = sorted((k for (k,) in c.execute(f"SELECT key FROM rows WHERE {where}{wave}", params + ([args.wave] if args.wave else []))),
                      key=lambda k: priority(rows()[k]))[:args.n]
    for k in keys:
        c.execute("UPDATE rows SET state = 'taken', who = ?, taken_at = ? WHERE key = ?", (args.who, now(), k))
        log(c, k, args.who, "take")
    c.execute("COMMIT")
    print("\n".join(keys) if keys else f"nothing to take: {args.who} has no todo row in its lane (review/lanes.tsv) or among the rows it added")


def cmd_release(args):
    if (WORK / "out" / key_dir(args.key) / "draft.json").exists():
        sys.exit("it has a draft: settle it, or send it back with sheet settle --as redo")
    c = db()
    # only its holder gives a row back: one claimed in this clone, or one whose work is not here (a fresh clone)
    if not c.execute("UPDATE rows SET state = 'todo', who = NULL, taken_at = NULL WHERE key = ? AND who = ? AND state IN ('taken', 'authored', 'refuted')",
                     (args.key, args.who)).rowcount:
        sys.exit(f"{args.key} is not a row {args.who} holds")
    log(c, args.key, args.who, "release")
    print(f"released {args.key}")

def cmd_requeue(args):
    c = db()
    for key in args.keys.split(","):
        n = c.execute("UPDATE rows SET state = 'todo', who = NULL, taken_at = NULL, outcome = NULL, reason = NULL, settled_at = NULL"
                      " WHERE key = ? AND state = 'settled' AND who = ?", (key, args.who)).rowcount
        if not n:
            sys.exit(f"{key} is not a row {args.who} settled: only the reader who settled a row requeues it")
        (WORK / "out" / key_dir(key) / "stamped.json").unlink(missing_ok=True)  # a recipe's stamp backs one settle, not a redo
        (HELD / key_dir(key) / "out" / "stamped.json").unlink(missing_ok=True)  # and the copy save() keeps for a fresh clone
        log(c, key, args.who, "requeue", None, args.note[:500])
        print(f"requeued {key}")



def cmd_show(args):
    print(json.dumps(row(args.key), indent=1))
    c = db()
    print(c.execute("SELECT state, who, taken_at, outcome, reason FROM rows WHERE key = ?", (args.key,)).fetchone())
    for line in c.execute("SELECT at, who, step, outcome, detail FROM ledger WHERE key = ? ORDER BY at", (args.key,)):
        print("  ", line)


def cmd_add(args):
    """A row found in review: a copy of a row's code in use at another address, or another issue of an address."""
    issue, address = args.key.split("|")
    if not (issue in ISSUES or issue.startswith("first/")) or not re.fullmatch(r"0x[0-9a-f]{40}", address):
        sys.exit("KEY is <root issue>|<lowercase address>, with a root issue of review/__init__.py ISSUES or first/<finding id>")
    c = db()
    if c.execute("SELECT 1 FROM rows WHERE key = ?", (args.key,)).fetchone():
        sys.exit(f"{args.key} is already a row")
    parent = row(args.src) if args.src else {}
    copy = issue == parent.get("issue")  # a copy keeps its parent's study and finders; a new issue is the EIP-8151 study's
    last = c.execute("SELECT COALESCE(MAX(ord), 0) FROM rows").fetchone()[0]
    r = {"key": args.key, "src": "review", "issue": issue, "pattern": ISSUES.get(issue) or parent.get("pattern"), "address": address,
         "study": (parent.get("study") if copy else None) or "eip-8151-impact", "family": parent.get("family") if copy else None,
         "copies": 1, "old_sev": parent.get("old_sev"), "sources": parent.get("sources") if copy else None, "old_note": f"Added in review: {args.note}",
         "wave": parent.get("wave") or 1, "ord": last + 1, "who": args.who}
    c.execute("INSERT INTO rows (key, src, issue, address, wave, ord, rank) VALUES (?, ?, ?, ?, ?, ?, ?)",
              (args.key, "review", issue, address, r["wave"], last + 1, RANK.get(r["old_sev"], 4)))
    log(c, args.key, args.who, "add", None, args.note[:500])
    path = ADDS / f"{args.who}.jsonl" if args.who in lanes() else ADDED
    path.parent.mkdir(exist_ok=True)
    with open(path, "a") as f:
        f.write(json.dumps(r) + "\n")
    _ROWS.clear()
    print(f"added {args.key}")


def cmd_copies(args):
    """Rows for the copies of filed cards (the owner's rule of 2026-11-24): each address of data/copies.tsv.gz (board/value.py
    export: over $1,000, no card or row of its own, not a Safe, an EIP-7702 account or a pair of Uniswap V2 or a fork)
    whose code family has a format 2 card gets a row per card of that family, naming it in `copy_of`. A copy whose family
    has no card yet waits for one: run this again after filing."""
    import yaml
    cards, carded = {}, set()
    for p in sorted((REGISTRY / "findings").glob("*.md")):
        text = p.read_text()
        if not re.search(r"^format: 2$", text, re.M):
            continue
        carded.add(re.search(r"^  address: ['\"]?(0x[0-9a-fA-F]{40})", text, re.M).group(1).lower())
        if re.search(r"^  family: ", text, re.M):
            head = yaml.safe_load(text.split("\n---", 1)[0])
            cards.setdefault(head["contract"]["family"], []).append((p.stem, head))
    c = db()
    held = {k.split("|")[1] for (k,) in c.execute("SELECT key FROM rows")}  # addresses with a row of their own
    last = c.execute("SELECT COALESCE(MAX(ord), 0) FROM rows").fetchone()[0]
    new, waiting, seen = [], set(), set()
    with gzip.open(DATA / "copies.tsv.gz", "rt") as f:
        for line in csv.DictReader(f, delimiter="\t"):
            address, family, usd = line["address"], line["family"], int(line["usd"])
            if address in carded or address in held:
                continue
            if family not in cards:
                waiting.add(address)
                continue
            for cid, head in sorted(cards[family], key=lambda ch: RANK.get(ch[1].get("severity"), 4)):  # one row per issue: its most severe card
                own = str(head["contract"]["address"]).lower()
                issue = re.split(rf"-{own[2:10]}[0-9a-f]*-", cid, maxsplit=1)[-1]
                key = f"first/{cid}|{address}" if head.get("study") != "eip-8151-impact" else f"{issue}|{address}"
                if key in seen:
                    continue
                seen.add(key)
                copies = head["contract"].get("copies") or 1
                new.append({"key": key, "src": "review", "issue": key.split("|")[0], "pattern": head.get("pattern"), "address": address,
                            "study": head.get("study"), "family": family, "copies": copies, "old_sev": head.get("severity"),
                            "sources": head.get("sources"), "copy_of": cid, "wave": COPY_WAVE, "ord": last + len(new) + 1, "who": args.who,
                            "old_note": f"Copy of findings/{cid}.md: this address runs the same code, one of {copies:,}, and holds "
                                        f"${usd:,} (board/value.py, 2026-11-20). Read that card first: it describes the code's fault; "
                                        "this card is this address's own."})
    print(f"{len(new)} rows for {len({r['address'] for r in new})} copies; {len(waiting)} copies wait for their family's card")
    if args.dry:
        return
    for r in new:
        c.execute("INSERT INTO rows (key, src, issue, address, wave, ord, rank) VALUES (?, ?, ?, ?, ?, ?, ?)",
                  (r["key"], "review", r["issue"], r["address"], COPY_WAVE, r["ord"], RANK.get(r["old_sev"], 4)))
        log(c, r["key"], args.who, "add", None, f"copy of {r['copy_of']}")
    path = ADDS / f"{args.who}.jsonl" if args.who in lanes() else ADDED
    path.parent.mkdir(exist_ok=True)
    with open(path, "a") as f:
        f.writelines(json.dumps(r, default=str) + "\n" for r in new)
    _ROWS.clear()


def cmd_lanes(_):
    c = db()
    theirs = added_by()
    for who, spans in lanes().items():
        n = collections.Counter()
        for first, last in spans:
            n.update(dict(c.execute("SELECT state, count(*) FROM rows WHERE ord BETWEEN ? AND ? GROUP BY state", (first, last)).fetchall()))
        keys = [k for k, w in theirs.items() if w == who]
        n.update(s for (s,) in c.execute(f"SELECT state FROM rows WHERE key IN ({', '.join('?' * len(keys))})", keys))
        print(f"{who:>10}  " + "  ".join(f"{s} {n.get(s, 0):>6,}" for s in STATES) + f"   {len(spans):,} ranges of positions, {len(keys):,} rows added")
    print(f"{'pool':>10}  todo {len(pool(c)):>6,}   the open rows no lane has: `review.rows cut` deals them, the first by priority")


def cmd_cut(args):
    """A new lane: the open rows no lane has that come first (`priority`), each with the rows that belong with it
    (`groups`), N rows or a few more. The lead's step before opening a lane issue (SWARM.md): adds the lane to lanes.tsv
    and writes the issue's title and body to work/lanes/<name>.md. A row's state is this clone's: merge main and run
    `review.rows sync` first. It stops at the first group whose rows are all of issues the amended EIP-8151 covers, so
    a lane may come out shorter than N, and none is cut from covered rows alone (LEAD.md, "The focus"), unless
    --covered says an owner asked for it."""
    c = db()
    used = set(lanes()) | {w for (w,) in c.execute("SELECT who FROM ledger UNION SELECT who FROM rows WHERE who IS NOT NULL")}
    numbered = [int(w.split("-")[1]) for w in used if re.fullmatch(r"reader-\d+", w)]
    name = args.to or f"reader-{max(numbered + [FIRST_LANE - 1]) + 1}"
    if name in used or not re.fullmatch(r"reader-\d+", name) or int(name.split("-")[1]) < FIRST_LANE:
        sys.exit(f"{name}: the new lane needs a name reader-N, N from {FIRST_LANE}, that no lane has and nobody has used")
    picked: list[dict] = []
    if args.keys:  # named rows, each with the rows that belong with it; never a row a lane already has
        want = set(filter(None, map(str.strip, Path(args.keys).read_text().splitlines())))
        picked = [r for g in groups(pool(c)) if want & {x["key"] for x in g} for r in g]
        missing = sorted(want - {r["key"] for r in picked})
        if missing:
            sys.exit(f"{len(missing):,} of the keys are not open rows outside the lanes, e.g. {missing[0]}")
    left = sorted(groups(pool(c)), key=lambda g: min(map(priority, g))) if not args.keys else []
    for g in left:
        if len(picked) >= args.n or (min(map(priority, g))[0] and not args.covered):
            break
        picked += g
    if not picked:
        sys.exit(f"the {sum(map(len, left)):,} open rows outside the lanes are all of issues the amended EIP-8151 covers: no lane of them "
                 "is cut (LEAD.md, \"The focus\"); with an owner's word, --covered" if left else "no open row is outside the lanes")
    runs: list[list[int]] = []
    for o in sorted(r["ord"] for r in picked):
        if runs and o == runs[-1][1] + 1:
            runs[-1][1] = o
        else:
            runs.append([o, o])
    lines = [ln for ln in LANES.read_text().splitlines()[1:] if ln.strip()] if LANES.exists() else []
    LANES.write_text("who\tfirst\tlast\n" + "".join(ln + "\n" for ln in lines + [f"{name}\t{a}\t{b}" for a, b in runs]))
    lanes()  # refuse a file that gives a position to two lanes
    ranks = collections.Counter(r.get("old_sev") or "unrated" for r in picked)
    mix = ", ".join(f"{ranks[k]:,} {k}" for k in (*RANK, "unrated") if ranks[k])
    title = f"Lane {name}: {len(picked):,} rows of review/ ({mix})"
    out = WORK / "lanes" / f"{name}.md"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(f"""{title}

### Goal

Every row of lane `{name}` is settled and filed: {len(picked):,} open rows ({mix}; their addresses hold \
{sum(num(r.get('value_usd')) for r in picked):,.0f} USD in all), each a reviewed card, a removal, or a question for the \
owners, as `review/README.md` says.

### Scope owned

```text
the rows of lane {name} in review/lanes.tsv ({len(runs):,} ranges of queue positions)
rows added in review under {name}
```

### Out of scope

```text
every other lane's rows
cards filed before the hand-over of 2026-11-22 (list any you believe wrong for the owners)
tools/, review/*.py, AGENTS.md, patterns.md, lanes.tsv
```

### Done when

On `main`, after `$R review.rows sync --who {name}`: `$R review.rows lanes` shows `{name}` with todo, taken, authored and \
refuted all 0, and `$R review.rows status` lists no row held by `{name}`: every row filed through a pull request the \
gate merged.

### Base branch or SHA

main

### Size

M

### Needs

- [X] An archive node or endpoint (state at old blocks)

### Context and links

Work as `{name}` (your `--who` and gateway name); read SWARM.md, `review/README.md` and LESSONS.md before starting. \
`$R review.rows take --who {name}` gives the rows in order: rows of issues the amended EIP-8151 does not cover first \
(SWARM.md, "Focus"), then the study's rating, then what the address holds, then how much it is called. File in batches \
of up to 100 cards, one open pull request at a time; `uv run tools/gate.py --local` says before you push what the gate \
would refuse.
""")
    print(f"{name}: {len(picked):,} rows ({mix}) in {len(runs):,} ranges; lanes.tsv extended; issue title (first line) and "
          f"body in {out.relative_to(REGISTRY)}")


def cmd_sync(args):
    """After merging main: what other clones did, from REF. A row's state follows whichever side took its latest step
    (the ledger's times), so a reader's own work stays and another's arrives; a row added on both sides keeps REF's
    record, the one that reached main first, and belongs to the reader named there (`adders`). Then save. Run it after
    every pull or merge of main, before review.file. The tree must hold REF (merged, never rebased): the files of the
    other readers are then main's, and this clone writes only its own."""
    git = lambda *a: subprocess.run(["git", "-C", str(REGISTRY), *a], capture_output=True, text=True)
    ref = args.ref or ("upstream/main" if "upstream" in git("remote").stdout.split() else "origin/main")
    if git("merge-base", "--is-ancestor", ref, "HEAD").returncode:
        sys.exit(f"this clone has not merged {ref} (or has no such ref): git merge {ref}, never rebase, then sync again")
    c = db()
    ref_ledger = steps(files(LEDGER, STEPS, ref))
    seen = set(c.execute("SELECT at, key, who, step FROM ledger"))
    new = [x for x in ref_ledger if tuple(x[:4]) not in seen]
    foreign = [x for x in new if x[2] == args.who]
    if foreign and not args.adopt:
        sys.exit(f"{ref} has {len(foreign)} steps under {args.who} that this clone never took (first: {foreign[0][1]}, "
                 f"{foreign[0][3]} at {foreign[0][0]}): another session uses your name. Stop and say so on your task. (A database "
                 "rebuilt from an older commit than your last merged pull request does this too: only then, sync --adopt.)")
    first = {}  # each added row's first record on REF: the shared file's, then the lanes' by name
    for name, text in sorted(files(ADDED, ADDS, ref).items()):
        for line in filter(str.strip, text.splitlines()):
            first.setdefault(json.loads(line)["key"], (name, line))
    mine = args.who if args.who in lanes() else ""
    path = ADDS / f"{mine}.jsonl" if mine else ADDED
    if path.exists():  # a row this clone added that main already has under another name is theirs: its line goes
        put(path, "", [x for x in filter(str.strip, path.read_text().splitlines()) if first.get(json.loads(x)["key"], (mine,))[0] == mine], bool(mine))
    _ROWS.clear()
    known = {k for (k,) in c.execute("SELECT key FROM rows")}
    missing = [r for k, r in rows().items() if k not in known]
    last = dict(c.execute("SELECT key, MAX(at) FROM ledger GROUP BY key"))
    theirs = {}
    for at, k, *_ in new:
        theirs[k] = max(theirs.get(k, ""), at)
    later = {k for k, at in theirs.items() if at > (last.get(k) or "")}  # REF took this row's latest step
    ref_state = state(files(QUEUE, STATE, ref))
    c.execute("BEGIN IMMEDIATE")
    c.executemany("INSERT INTO rows (key, src, issue, address, wave, ord, rank) VALUES (?, ?, ?, ?, ?, ?, ?)",
                  [(r["key"], r["src"], r["issue"], r["address"], r["wave"], r["ord"], RANK.get(r.get("old_sev"), 4)) for r in missing])
    # Main may have corrected a step without changing its identity. Keep that correction, including empty cells;
    # local-only steps and their order stay intact.
    c.executemany("UPDATE ledger SET outcome = ?, detail = ? WHERE at = ? AND key = ? AND who = ? AND step = ?",
                  [(o or None, d or None, at, k, who, step) for at, k, who, step, o, d in ref_ledger])
    c.executemany("INSERT INTO ledger VALUES (?, ?, ?, ?, ?, ?)", [(k, at, who, step, o or None, d or None) for at, k, who, step, o, d in new])
    for k in later:
        if k in ref_state:
            _, wave, ord_, state_, who, outcome, settled_at, reason = ref_state[k]
            c.execute("UPDATE rows SET wave = ?, ord = ?, state = ?, who = ?, outcome = ?, settled_at = ?, reason = ? WHERE key = ?",
                      (int(wave), int(ord_), state_, who or None, outcome or None, settled_at or None, reason or None, k))
        else:  # released or requeued there
            c.execute("UPDATE rows SET state = 'todo', who = NULL, taken_at = NULL, outcome = NULL, reason = NULL, settled_at = NULL WHERE key = ?", (k,))
    c.execute("DELETE FROM adders")
    c.executemany("INSERT INTO adders VALUES (?, ?)", [(k, json.loads(x)["who"]) for k, (_, x) in first.items() if json.loads(x).get("who")])
    c.execute("COMMIT")
    print(f"from {ref}: {len(missing)} added rows, {len(new)} steps, {len(later)} rows whose latest step is there; {save(args.who)}")


def cmd_check(_):
    """What CI asks of the committed queue on every pull request: lanes.tsv gives no position to two lanes, no row has
    two state lines, and a lane's files speak only for that lane: its own rows, under its own name. So no pull request,
    whatever tool or mistake wrote it, changes what another reader holds. Every finder session in families.tsv names
    a registered model family or says unknown. Reads the files; builds no database."""
    from verify_card import FAMILIES

    every, data, bad, added = lanes(), rows(), [], {}
    with (HERE / "families.tsv").open(encoding="utf-8", newline="") as f:
        for line, row in enumerate(csv.DictReader(f, delimiter="\t"), 2):
            family = (row.get("family") or "").strip()
            if family.lower() != "unknown" and not any(re.match(rx, family, re.I) for _, rx in FAMILIES):
                bad.append(f"review/families.tsv:{line}: {row.get('agent')}: family {family!r} is neither in verify_card.FAMILIES nor unknown")
    for name, text in files(ADDED, ADDS).items():
        for r in map(json.loads, filter(str.strip, text.splitlines())):
            if name and r.get("who") != name:
                bad.append(f"{where(name, ADDED, ADDS, '.jsonl')} adds {r['key']} under the name {r.get('who')!r}")
            added.setdefault(r["key"], name)
    texts = files(QUEUE, STATE)
    for name, text in texts.items():
        at = where(name, QUEUE, STATE)
        for f in (x.split("\t") for x in text.splitlines()[1:] if x):
            if len(f) != 8 or f[0] not in data or f[3] not in STATES[1:]:
                bad.append(f"{at}: not the state line of a row: {f[0]}")
            elif name and not (f[4] == name and (added.get(f[0]) == name or any(a <= int(f[2]) <= b for a, b in every.get(name, [])))):
                bad.append(f"{at} holds {f[0]} for {f[4] or 'nobody'}: not a row of lane {name}")
            elif not name and f[4] in every:
                bad.append(f"{at} holds {f[0]}, a row of lane {f[4]}: a lane's rows go in its own file")
    state(texts)  # stops on a row with two lines
    for name, text in files(LEDGER, STEPS).items():
        for f in (x.split("\t") for x in text.splitlines()[1:] if x):
            if len(f) != 6:
                bad.append(f"{where(name, LEDGER, STEPS)}: not a step: {f[:2]}")
            elif name and f[2] != name and f[3] not in SUB:
                bad.append(f"{where(name, LEDGER, STEPS)} holds a step of {f[2]} on {f[1]}")
    bad += [f"{p.relative_to(REGISTRY)}: lanes.tsv has no lane {p.stem}" for d in (STATE, STEPS, ADDS) if d.exists()
            for p in sorted(d.iterdir()) if p.stem not in every]
    print("\n".join(bad[:50]) if bad else f"queue files: ok ({len(every):,} lanes)")
    sys.exit(1 if bad else 0)


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    sub.add_parser("status")
    sub.add_parser("lanes")
    t = sub.add_parser("take")
    t.add_argument("--who", required=True)
    t.add_argument("--n", type=int, default=5)
    t.add_argument("--wave", type=int)
    t.add_argument("--keys")
    r = sub.add_parser("release")
    r.add_argument("key")
    r.add_argument("--who", required=True)
    q = sub.add_parser("requeue")
    q.add_argument("keys")
    q.add_argument("--who", required=True)
    q.add_argument("--note", required=True)
    s = sub.add_parser("show")
    s.add_argument("key")
    a = sub.add_parser("add")
    a.add_argument("key")
    a.add_argument("--note", required=True)
    a.add_argument("--from", dest="src")
    a.add_argument("--who", required=True)
    sv = sub.add_parser("save")
    sv.add_argument("--who", required=True)
    cu = sub.add_parser("cut")
    cu.add_argument("--n", type=int, default=100)
    cu.add_argument("--to")
    cu.add_argument("--keys", help="a file of row keys, one a line: a lane of those open rows instead of the first --n")
    cu.add_argument("--covered", action="store_true", help="also deal rows of issues the amended EIP-8151 covers: only on an owner's word")
    sub.add_parser("check")
    cp = sub.add_parser("copies")
    cp.add_argument("--who", required=True)
    cp.add_argument("--dry", action="store_true")
    sy = sub.add_parser("sync")
    sy.add_argument("--who", required=True)
    sy.add_argument("--ref", help="default: upstream/main, or origin/main without an `upstream` remote")
    sy.add_argument("--adopt", action="store_true", help="take REF's steps under your name: only for a database rebuilt from an older commit")
    args = ap.parse_args()
    if args.cmd == "save":
        return print(save(args.who))
    {"status": cmd_status, "lanes": cmd_lanes, "cut": cmd_cut, "take": cmd_take, "release": cmd_release, "requeue": cmd_requeue,
     "show": cmd_show, "add": cmd_add, "copies": cmd_copies, "sync": cmd_sync, "check": cmd_check}[args.cmd](args)


if __name__ == "__main__":
    main()
