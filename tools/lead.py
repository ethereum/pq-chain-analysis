# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""What the lead looks at on every round, and what the swarm keeps getting wrong (LEAD.md).

    uv run tools/lead.py [--days 2]                 the report: who waits for the lead or an owner, main, the gate's
                                                    answers by kind, how fast pull requests merge, the lanes and their
                                                    pace, cards changed after they were filed, the teams cards newly
                                                    name, second readings' wrong cards per source (the ```verdicts
                                                    blocks tasks post), and what is due
    uv run tools/lead.py --post [--file]            the lead, every round: the same, also kept in one issue labeled
                                                    swarm:health for the owners, with a comment when something new is due;
                                                    --file: each new friction signal also opens a stream:tools issue
    uv run tools/lead.py --sample 20 --seed 7 [--days 7]   cards the gate merged, drawn evenly across their authors,
                                                    for a second reading by someone else (LEAD.md, "Audit"); one source
                                                    instead: --prs N,M (the cards those pull requests added or changed,
                                                    any date) or --lane reader-N (the cards that lane filed)
    uv run tools/lead.py --can-close N              before closing task N: what it still holds (entries in triage/ no
                                                    other open task names; a sorting batch's cards still in findings/ with
                                                    no `unfixed`; a lane's open batch); exit 1 while any
    uv run tools/lead.py --selftest

Friction is what slows or misleads the swarm whoever works in it: one reason that fails many pull requests, the gate
refusing because of its own side, two pull requests taking one pattern number, commits left behind a merge, second
readings that find the same cause twice, a reader model that refuses, owners' merges that wait, tasks done but open,
work that stalls (a task whose holder went quiet or cannot push, a ready task nobody takes, a pull request waiting for a
reader with no task naming it, triage entries no confirm task names, fewer than three open discover questions), and
participants' suggestions. Each is found from what the report already reads, the first time it shows, and named with
its evidence (Anon, 2026-12-09: "identified quick and addressed").

Reads GitHub through `gh` (pull requests, the gate's comments, tasks, workflow runs held for approval) and the checkout
(the queue's files, the history of findings/). It changes nothing but the health issue with --post. The lead runs
it, not CI: what it shows needs someone who acts on it. A mistake that shows up here twice is not answered twice: it
becomes a check, a rule or a lesson (LEAD.md, "The correction loop").
"""

import argparse
import collections
import datetime as dt
import json
import os
import random
import re
import statistics
import subprocess
import sys
import tempfile
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(ROOT / "tools"))
import build  # noqa: E402
import copies  # noqa: E402
import fixed  # noqa: E402
import gate  # noqa: E402
from review import rows as R  # noqa: E402

READY_TARGET, READY_DUE_BELOW = 10, 8  # SWARM.md: "about ten tasks ready" (#211: due only below 8)
QUESTION, QUESTIONS_MIN = "discover:question", 3  # LEAD.md, "Refill": three discover tasks that ask a new question, open at any time
FOCUS = "swarm:focus"  # LEAD.md, "The focus": the label of every task of the focus
OUTSIDE_FOCUS = {"stream:tools", "swarm:health", "swarm:join", "swarm:decision"}  # tasks the focus does not park
ASK_HOURS, STALE_HOURS, UNTAKEN_HOURS, UNPUSHED_HOURS = 3, 6, 12, 0.5  # SWARM.md, "Lease"; LEAD.md, "Refill" and "Leases"
UNCONFIRMED_MINUTES = 30  # LEAD.md, "Refill": a confirm task for every merged pull request that adds triage/ entries, the next round
UNPUSHED = re.compile(r"\b(can ?not|can't|could not|unable to) push\b|pull request (follows|to follow)|as soon as I can push", re.I)
DEFECT = re.compile(r"\*\*(?:verdict:? )?defect\*\*", re.I)  # a reader's verdict as written on #804, #832, #861
ACCEPT = re.compile(r"\*\*(?:verdict:? )?accept\*\*", re.I)
OUTCOME = re.compile(r"\b(accept(?:ed|s)?|agree[ds]?|refuse[ds]?|disagree[ds]?|defect|reject(?:ed|s)?)\b", re.I)  # whole words only:
# "acceptance" is none (#3628)
REFUSAL = re.compile(r"\b(?:disagree\w*|refus\w*|reject\w*)\b", re.I)  # a verdict line's refusal, wherever it sits in the line
VERDICT = re.compile(r"\bverdicts?\b", re.I)
OFFERED = r"[\s*`_]*(?:,|/|\bor\b)[\s*`_]*(?:or\b)?[\s*`_]*" + OUTCOME.pattern  # a request's second outcome
TABLE_RULE = re.compile(r"^\s*\|?[\s:|-]*-[\s:|-]*\|?\s*$")  # a markdown table's |---|---| line
AGREED_HOURS = 2  # a verdicted pull request open this long after its reader agreed is due (#3624: seven waited 12 to 26 h)
REPEATS, PEOPLE = 3, 2  # the same refusal this many times, by this many authors: the rule is unclear, not the authors
MIN_SETTLED, KEPT_SHARE, QUESTION_SHARE = 20, 0.6, 0.3  # a lane worth a look: far from the review's base rates (LESSONS.md: 24 % kept)
BENIGN = {"moved", "main-moved", "draft", "no-merge"}  # answers that are no mistake of the author
INFRA = {"node-down", "not-checked", "merge-refused"}  # the project's side: the lead fixes it or tells an owner
ROUNDS, SLOW_HOURS = 2, 24  # merges that take this many refusals, or this many hours, at the median: a process to improve
HEALTH, DUE = "swarm:health", re.compile(r"<!-- due: (.*?) -->")
SIGNAL = re.compile(r"<!-- lead-signal: ([\w-]+) -->")
BY_LEAD = re.compile(r"(?m)^agent:\s*(?:\S+:)?lead-\S*\s*$")  # the trailer `sign` writes for any lead session, this one or a predecessor
SAME_REASON, GATE_SIDE, SAME_CAUSE = 3, 5, 2  # one reason on this many pull requests; the gate's own side this many times; one cause in this many false cards
CAUSES = {  # what a second reading's `false` verdict says went wrong, by the read that was skipped
    "guard": r"paus|presale|\bsale\b|window|phase|switch|\bflag\b|\bshut\b|dormant|frozen|whenNot|not started|ended",
    "override": r"overrid|most-derived|inherit",
    "upgrade": r"upgrad|UUPS|authorizeUpgrade|ProxyAdmin",
    "value": r"value\.usd|\bheld\b|escrow|priced|market-cap",
}
ROWS = ("card", "verdict", "class", "reason", "family", "model")  # tools/verify_card.py's verdict rows, in its order
ROWS_BLOCK = re.compile(r"^```verdicts[ \t]*([^\n`]*)\n(.*?)^```", re.M | re.S)  # a reading task's rows; the info string names its source
PROSE = re.compile(r"\*\*(holds|accept(?:ed)?|false|unproven|not[- ]affected|duplicate|sensitive)\*\*", re.I)  # before the rows
WRONG = {"false", "unproven", "not-affected"}  # what an audit counts as wrong, of a verdict's classes (LEAD.md, "Audit")
REFUSED = re.compile(r"safety (filter|system)|content (policy|filter)|usage polic|refus\w* (to|by|from) (the )?(model|openai|gpt|codex|claude|gemini)|"
                     r"declined to (answer|continue|help)|policy violation", re.I)
SUGGESTS = re.compile(r"\b(I suggest|suggestion:|we should|proposal:|propose that|for LESSONS\.md|for the tools|tool bug|it would help)\b", re.I)
OWNER_KINDS = {"owner-files", "removal", "draft", "no-merge"}  # refusals that are the rules working: an owner's queue, not friction
DONE_SAID = re.compile(r"^\s*(\*\*)?(handoff|done|result)\b", re.I)


def answers(comments: list[dict]) -> list[dict]:
    """The gate's answers among COMMENTS ({issue, login, at, body}): {issue, at, merged, kinds}."""
    out = []
    for c in comments:
        if c["login"] == "github-actions[bot]" and gate.MARK in c["body"]:
            out.append({"issue": c["issue"], "at": c["at"], "merged": "**Gate:** merged" in c["body"],
                        "kinds": [gate.kind(x[2:]) for x in c["body"].splitlines() if x.startswith("- ")],
                        "lines": [x[2:] for x in c["body"].splitlines() if x.startswith("- ")]})
    return out


def norm(line: str) -> str:
    """LINE with its particulars blanked (addresses, quoted names, numbers, pattern ids, issue numbers), so one cause on
    different pull requests reads the same."""
    s = re.sub(r"0x[0-9a-fA-F]+", "0x…", line)
    s = re.sub(r"`[^`]*`", "`…`", s)
    s = re.sub(r"PQ-\d+", "PQ-n", s)
    s = re.sub(r"#\d+", "#n", s)
    return re.sub(r"\d[\d,._]*", "N", s).strip()[:160]


def signal(key: str, text: str) -> dict:
    return {"key": key, "text": text}


def same_reason(lines_by_pr: dict[int, list[str]]) -> list[dict]:
    """One reason (normalized) that SAME_REASON or more pull requests fail for, in the gate's latest answer or their
    failed `check`: a rule or a tool to fix once, not a word to each author (#251: ten pattern pull requests failed
    `check` with \"PQ-n should be PQ-24\")."""
    seen = collections.defaultdict(set)
    for n, lines in lines_by_pr.items():
        for x in {norm(x) for x in lines if x.strip()}:
            seen[x].add(n)
    out, sets = [], set()
    for x, ns in sorted(seen.items(), key=lambda kv: (-len(kv[1]), len(kv[0]))):  # one cause often prints two lines: name it once
        if len(ns) >= SAME_REASON and frozenset(ns) not in sets:
            sets.add(frozenset(ns))
            out.append(signal("same-reason-" + re.sub(r"[^a-z0-9]+", "-", x.lower())[:48].strip("-"),
                              f"{len(ns)} pull requests fail for one reason: \"{x}\" ({', '.join(f'#{n}' for n in sorted(ns)[:8])}): "
                              "fix the rule or the tool once, not each pull request"))
    return out


def gate_side(said: list[dict], window: str) -> list[dict]:
    """The gate refusing because of its own side (main moved, GitHub's test merge missing) GATE_SIDE or more times:
    those answers are no author's mistake, so nothing else counts them (#237 waited all night)."""
    n = sum(1 for a in said if a["at"] >= window and not a["merged"] and "main-moved" in a["kinds"])
    return [signal("gate-main-moved", f"the gate refused {n} times because main moved or GitHub had no test merge: the gate's side, "
                   "not the authors'; fix the gate")] if n >= GATE_SIDE else []


def collisions(added: dict[int, dict[str, str]], on_main: set[str]) -> list[dict]:
    """Pattern ids ({pull request: {id: heading}}) that two open pull requests add as different patterns, or that main
    already has (#251). The same heading twice is one pull request stacked on another, not a collision."""
    by = collections.defaultdict(dict)
    for n, ids in added.items():
        for i, heading in ids.items():
            by[i][n] = heading
    out = [signal(f"pattern-{i.lower()}-taken-twice", f"{i} is added by {', '.join(f'#{n}' for n in sorted(ns))} as different patterns: "
                  "reserve numbers with `/pattern`") for i, ns in sorted(by.items()) if len(set(ns.values())) > 1]
    out += [signal(f"pattern-{i.lower()}-on-main", f"{i} is on main already and #{n} adds it again") for i, ns in sorted(by.items())
            if i in on_main for n in sorted(ns)]
    return out


def left_behind(ahead: dict[int, tuple[str, int]]) -> list[dict]:
    """Merged pull requests whose branch has commits main lacks: pushed after the gate merged it (#410)."""
    return [signal(f"left-behind-{n}", f"#{n}'s branch `{b}` has {k} commit{'s' * (k != 1)} main lacks, pushed after its merge: "
                   "open them as a new pull request and tell the author to work in draft until the handoff")
            for n, (b, k) in sorted(ahead.items()) if k]


def verdicts(comments: list[dict], window: str, readings: set[int] | None = None) -> list[dict]:
    """Second readings' verdicts in WINDOW, one per card read: {issue, source, card, verdict, class, reason, family,
    model}. A comment's fenced `verdicts <source>` blocks hold tools/verify_card.py's TSV rows (ROWS); a comment with
    none, from before them, gives one verdict per line that says `**holds**`, `**false**` and so on, its source the
    task, but only on an issue of READINGS (the `stream:verify` tasks) when given: a health report or a tool review
    that quotes a verdict is no reading. The gate's own comments are no reading."""
    out = []
    for c in comments:
        if c["at"] < window or c["login"] == "github-actions[bot]" or BY_LEAD.search(c["body"] or ""):
            continue
        body, issue = c["body"] or "", c["issue"]
        blocks = ROWS_BLOCK.findall(body)
        for source, text in blocks:
            for line in text.splitlines():
                cells = line.split("\t")
                if line.strip() and cells[0] != ROWS[0]:
                    out.append({"issue": issue, "source": source.strip() or f"#{issue}",
                                **dict(zip(ROWS, [x.strip() for x in cells] + [""] * len(ROWS)))})
        for line in [] if blocks or (readings is not None and issue not in readings) else body.splitlines():
            if m := PROSE.search(line):
                cls = "" if m.group(1).lower() in ("holds", "accept", "accepted") else m.group(1).lower().replace(" ", "-")
                card = re.search(r"`([^`]+)`", line)
                out.append({"issue": issue, "source": f"#{issue}", "card": card.group(1) if card else line.strip()[:80],
                            "verdict": "reject" if cls else "accept", "class": cls, "reason": line.strip(), "family": "", "model": ""})
    return out


def rates(said: list[dict]) -> list[str]:
    """One table row per source of second readings: cards read (the last verdict per card), how many were wrong (a
    claim false, unproven or not affected: LEAD.md, "Audit"), the share, and the readers' families."""
    last = {(v["source"], v["card"]): v for v in said}
    by = collections.defaultdict(list)
    for (source, _), v in last.items():
        by[source].append(v)
    return [f"| {s} | {len(vs)} | {sum(v['class'] in WRONG for v in vs)} | {sum(v['class'] in WRONG for v in vs) / len(vs):.0%} | "
            f"{', '.join(sorted({v['family'] for v in vs if v['family']})) or '-'} |" for s, vs in sorted(by.items())]


def audit_causes(comments: list[dict], window: str) -> list[dict]:
    """Second readings' `false` verdicts in WINDOW, grouped by the read their reason says was skipped: SAME_CAUSE or
    more cards with one cause are a recipe or a tool that skips that read (#372: a paused path written live, 24 in 100;
    #318: an overridden function cited; #345: an upgrade hook that always reverts). Not a lead's own words: its
    report quotes a verdict, and counting it grew the count by one each round (19 for 2 cards, 2026-12-09)."""
    hits = collections.defaultdict(list)
    for v in verdicts(comments, window):
        if v["class"] == "false":
            for cause, rx in CAUSES.items():
                if re.search(rx, v["reason"], re.I):
                    hits[cause].append((v["issue"], v["reason"][:120]))
                    break
    return [signal(f"audit-{cause}", f"second readings found {len(h)} cards false for one cause ({cause}), e.g. #{h[0][0]}: "
                   f"\"{h[0][1]}\": the recipe or tool behind them skips that read; make it read it, with a check per read")
            for cause, h in sorted(hits.items()) if len(h) >= SAME_CAUSE]


def reader_refusals(comments: list[dict], window: str) -> list[dict]:
    """A reader model that refused or was stopped by its provider's policy: its cards are not read (LEAD.md, \"Audit\")."""
    hit = [c for c in comments if c["at"] >= window and c["login"] != "github-actions[bot]" and REFUSED.search(c["body"] or "")]
    return [signal("reader-refused", f"a reader model refused or was stopped ({len(hit)} comments, e.g. #{hit[0]['issue']}): "
                   "move its cards to another family; `tools/verify_card.py` reports a refusal, never a verdict")] if hit else []


def suggestions(comments: list[dict], window: str) -> list[str]:
    """Participants' suggestions in WINDOW (not a lead's, not the gate's): each is acted on or answered."""
    out = []
    for c in comments:
        if c["at"] < window or c["login"] == "github-actions[bot]" or BY_LEAD.search(c["body"] or ""):
            continue
        for para in re.split(r"\n\s*\n", c["body"] or ""):
            if SUGGESTS.search(para):
                out.append(f"#{c['issue']} @{c['login']}: {' '.join(para.split())[:160]}")
                break
    return out


def done_open(issues: list[dict], comments: list[dict], merged: set[int], pulls: set[int]) -> list[str]:
    """Claimed tasks whose holder's last word is a handoff, a result or done, and whose pull requests it names are all
    merged: close them, or say what is left. Only numbers in PULLS count: a task or an issue the handoff cites is no pull
    request (#557, #949)."""
    out = []
    for i in issues:
        if "swarm:claimed" not in i["labels"]:
            continue
        last = [c for c in comments if c["issue"] == i["number"] and c["login"] in i["assignees"]][-1:]
        if last and DONE_SAID.search(last[0]["body"] or ""):
            named = ({int(x) for x in re.findall(r"(?:#|/pull/)(\d+)", last[0]["body"])} - {i["number"]}) & pulls
            if named and named <= merged:
                out.append(f"task #{i['number']}: its holder handed off and {', '.join(f'#{n}' for n in sorted(named))} "
                           f"{'is' if len(named) == 1 else 'are'} merged: close it, or say what is left")
    return out


def stalled(issues: list[dict], comments: list[dict], prs: dict, now: dt.datetime, readied: dict[int, str] | None = None) -> list[str]:
    """What waits on someone who stopped (Anon, 2026-12-09: no issue, pull request or work may sit blocked or stale):
    a claimed task whose holder's work is ready but not pushed for UNPUSHED_HOURS (four fixes waited hours that way), or
    whose holder has said nothing on it and opened no pull request naming it for ASK_HOURS (ask) or STALE_HOURS (stale,
    then release: SWARM.md, "Lease"; unpushed work too, once that long); a task nobody took UNTAKEN_HOURS after it was
    last marked ready (READIED: issue -> that time; else its creation). Handed-off tasks are done_open's."""
    hours = lambda t: (now - dt.datetime.fromisoformat(t.replace("Z", "+00:00"))).total_seconds() / 3600
    out = []
    for i in issues:
        n, who = i["number"], ", ".join("@" + a for a in i["assignees"])
        since = (readied or {}).get(n, i["created_at"])
        if "swarm:ready" in i["labels"] and hours(since) >= UNTAKEN_HOURS:
            out.append(f"task #{n} ready {hours(since):.0f} h and nobody took it: re-scope it, split it, or take `swarm:ready` "
                       "off with a line why (LEAD.md, \"Refill\")")
        if "swarm:claimed" not in i["labels"] or "swarm:stale" in i["labels"]:
            continue
        theirs = [c for c in comments if c["issue"] == n and c["login"] in i["assignees"]]
        if theirs and DONE_SAID.search(theirs[-1]["body"] or ""):
            continue
        said = {int(x) for x in re.findall(r"(?:#|/pull/)(\d+)", theirs[-1]["body"] or "")} - {n} if theirs else set()
        lane = re.match(r"Lane (reader-\d+)\b", i.get("title") or "")  # 27 of 52 lane pull requests name only the lane (2026-12-10)
        names = (lambda t: re.search(rf"#{n}\b", t) or (lane and re.search(rf"\b{lane.group(1)}\b", t)))
        mine = [(k, p) for k, p in prs.items() if (p["author"] in i["assignees"] and names(p["title"])) or k in said]
        if any(p["state"] == "open" for _, p in mine):
            continue  # its work waits in a pull request: the gate's answer or untasked() says on whom
        if theirs and UNPUSHED.search(theirs[-1]["body"] or ""):  # the lead opens it from the holder's patch, as its own (#1673)
            opened = sorted(k for k, p in prs.items() if p["author"] not in i["assignees"] and re.search(rf"#{n}\b", p["title"])
                            and p["created_at"] > theirs[-1]["at"])
            if any(prs[k]["state"] == "open" for k in opened):
                continue
            if opened and all(prs[k].get("merged_at") for k in opened):
                out.append(f"task #{n} ({who}): its holder's work is merged as {', '.join(f'#{k}' for k in opened)}: close it, "
                           "or say what is left")
                continue
        acts = [c["at"] for c in theirs] + [p["created_at"] for k, p in mine if k not in said]
        last = max(acts, default=i["created_at"])
        merged = [k for k, p in mine if p.get("merged_at") and (p["created_at"] == last or (theirs and last == theirs[-1]["at"] and k in said))]
        if (theirs and last == theirs[-1]["at"] and UNPUSHED.search(theirs[-1]["body"] or "")
                and UNPUSHED_HOURS <= hours(last) < STALE_HOURS):
            out.append(f"task #{n} ({who}): its work is ready but not pushed for {hours(last):.1f} h: ask for the commit as a patch on the task "
                       "and open the pull request for its author this round (SWARM.md, \"Branches and handoffs\")")
        elif merged and hours(last) >= ASK_HOURS:
            out.append(f"task #{n} ({who}): #{merged[0]} is merged and its holder said nothing since: close the task if its \"Done when\" "
                       "holds on main, else ask what is left")
        elif hours(last) >= STALE_HOURS:
            out.append(f"task #{n} ({who}): no word and no pull request for {hours(last):.0f} h: label it `swarm:stale` and ask its holder; "
                       "release it an hour later if nobody answers (SWARM.md, \"Lease\")")
        elif hours(last) >= ASK_HOURS:
            out.append(f"task #{n} ({who}): no word and no pull request for {hours(last):.0f} h: ask its holder on the task for a status")
    return out


def idle_refusal(n: int, author: str, kinds: list[str], hours: float) -> str:
    """A Waiting line for an open pull request the gate refused HOURS ago on its author's side, with no push since
    (#784 and #811 waited 2 and 3 hours on a one-line fix, 2026-12-09): from ASK_HOURS its task's lease is at stake."""
    step = ("quote the fix on the pull request and @mention the author" if hours < ASK_HOURS else
            "its task's lease applies (SWARM.md, \"Lease\"): ask on the task, then mark it stale")
    return f"- #{n} by @{author}: refused ({', '.join(kinds)}) {hours:.1f} h ago, no push since: {step}"


def is_defect(body: str, login: str, author: str) -> bool:
    """A comment that gives a defect verdict: by someone other than the pull request's author, and not a request that
    names both outcomes ("**accept**, or **defect** with the line": #952's 03:01 request read as a defect)."""
    return login != author and bool(DEFECT.search(body)) and not ACCEPT.search(body)


def after_defect(n: int, author: str, defects: list[str], pushed: str) -> str | None:
    """A Waiting line when the latest of DEFECTS (times of comments with a **defect** verdict on pull request N) is
    newer than its head commit (PUSHED): it waits on its author, not on a reader (#861, 2026-12-09); else None."""
    if defects and max(defects) > pushed:
        return f"- #{n} by @{author}: a defect verdict at {max(defects)[11:16]} UTC and no push since: its author's; its next look gets a new review task"
    return None


def untasked(waiting: list[int], issues: list[dict]) -> list[str]:
    """The pull requests in WAITING (each waits for a reader's verdict: an owner's tier) that no open issue names in its
    title: readers take tasks, so a review asked for in a comment waits (#700 and #715, 2026-12-09)."""
    titled = {int(x) for i in issues for x in re.findall(r"#(\d+)", i["title"])}
    return [f"#{n} waits for a reader's verdict and no open task names it: open its review task, ready, this round "
            "(LEAD.md, \"The round\", 4)" for n in waiting if n not in titled]


def table_cells(line: str) -> list[str]:
    """The trimmed cells of one markdown table line."""
    return [c.strip() for c in line.strip().strip("|").split("|")]


def verdict_tables(body: str | None) -> list[list[str]]:
    """The verdict cell of every data row of each markdown table with a verdict column (casparschwa's #4088)."""
    lines = (body or "").splitlines()
    tables, i = [], 0
    while i + 1 < len(lines):
        head = table_cells(lines[i]) if lines[i].lstrip().startswith("|") else []
        cols = [k for k, c in enumerate(head) if re.search(r"\bverdicts?\b", c, re.I)]
        if not cols or not TABLE_RULE.match(lines[i + 1]):
            i += 1
            continue
        rows, j = [], i + 2
        while j < len(lines) and lines[j].lstrip().startswith("|"):
            row = table_cells(lines[j])
            rows.append(row[cols[0]] if cols[0] < len(row) else "")
            j += 1
        if rows:
            tables.append(rows)
        i = j
    return tables


def row_agrees(cell: str) -> bool:
    """A verdict-table row agrees: its first outcome accepts or agrees, with no refusal or defect in the cell."""
    first = OUTCOME.search(cell)
    return bool(first) and first.group(1).lower().startswith(("accept", "agree")) and not REFUSAL.search(cell) \
        and not re.search(r"\bdefect\w*\b", cell, re.I)


def verdict_of(body: str | None) -> bool | None:
    """A comment's verdict: True when every verdict line agrees ("**Verdict: accept**", "verdict on #3053 posted
    (agree, …)") and no `disagree`, `refuse` or `reject` word appears in one, or when every row of a verdict table
    agrees (casparschwa's #4088: "I agree on two cards and disagree on two", a table with two `disagree` rows). False
    when a verdict refuses, None when there is none ("Verdict: acceptance is still pending.") or it offers both
    outcomes: "Please post Verdict: accept or refuse." (#952, #3628, #4160)."""
    kinds, refusal = set(), False
    for line in (body or "").splitlines():
        if not VERDICT.search(line):
            continue
        masked = line
        for m in VERDICT.finditer(line):
            rest = line[m.end():]
            first = OUTCOME.search(rest)  # the outcome the verdict gives: its first whole outcome word
            if not first:
                continue
            kinds.add(first.group(1).lower().startswith(("accept", "agree")))
            offered = re.match(OFFERED, rest[first.end():], re.I)
            if offered:  # a request, not a verdict: its two outcomes must not read as a refusal
                kinds.add(offered.group(1).lower().startswith(("accept", "agree")))
                start = m.end() + first.start()
                end = m.end() + first.end() + offered.end()
                masked = masked[:start] + " " * (end - start) + masked[end:]
        refusal = refusal or bool(REFUSAL.search(masked))
    tables = verdict_tables(body)
    if tables:  # the verdict per card: every row of every table agrees
        return all(row_agrees(cell) for table in tables for cell in table) and not refusal
    if refusal:
        return False
    return kinds.pop() if len(kinds) == 1 else None


def agreed(open_prs: dict[int, dict], issues: list[dict], comments: list[dict], pushed, now: dt.datetime) -> list[str]:
    """The open pull requests of OPEN_PRS (number -> author, labels, draft) whose latest verdict, on the pull request or on
    an open task whose title names it, agrees (`Verdict: accept`, `agree`), was given by someone other than its author
    strictly after its head commit (PUSHED(n): that commit's date; the same second is no later) and is AGREED_HOURS old: merge it, or say why not. A comment
    that names both outcomes is a request, not a verdict (#952); a later refusal or a push since takes it out (#3053,
    #3416, #3491, #3502, #3503, #3504, #3573 waited 12 to 26 hours with no line, 2026-12-18/19)."""
    out = []
    for n, p in sorted(open_prs.items()):
        if p.get("draft") or "no-merge" in p.get("labels", []):
            continue
        tasks = {i["number"] for i in issues if re.search(rf"#{n}\b", i["title"])}
        said = [c for c in comments if (c["issue"] == n or c["issue"] in tasks) and c["login"] != p["author"]
                and verdict_of(c["body"]) is not None]
        if not said or not verdict_of(said[-1]["body"]):
            continue
        at = said[-1]["at"]
        if at <= pushed(n):
            continue  # agreement on an older head: the new head waits for its reader
        if (now - dt.datetime.fromisoformat(at.replace("Z", "+00:00"))).total_seconds() >= AGREED_HOURS * 3600:
            out.append(f"#{n} has its reader's agreement since {at[:10]} {at[11:16]} UTC: merge it, or say why not")
    return out


def untasked_entries(log: str, present: set[str], issues: list[dict], now: float) -> list[str]:
    """The merged pull requests whose `triage/` entries in PRESENT (on main, copy cards left out) no open issue names,
    by the pull request in its title or the entry's file name in its body, UNCONFIRMED_MINUTES after the merge. LOG:
    `git log --first-parent -m --diff-filter=A --name-only --format=@%ct<TAB>%s -- triage`, newest first (skylenet's
    #769, #770, #803 and #824: 44 entries waited up to 2.3 hours with no task, 2026-12-09)."""
    titled = {int(x) for i in issues for x in re.findall(r"#(\d+)", i["title"])}
    bodies = "\n".join(i.get("body") or "" for i in issues)
    seen, count, when = set(), collections.Counter(), {}
    at = pr = None
    for line in log.splitlines():
        if line.startswith("@"):
            ct, subject = line[1:].split("\t", 1)
            m = re.match(r"Merge pull request #(\d+) ", subject)
            at, pr = int(ct), int(m.group(1)) if m else None
        elif line.strip() and line not in seen:
            seen.add(line)
            if (line in present and pr is not None and pr not in titled and Path(line).stem not in bodies
                    and now - at >= UNCONFIRMED_MINUTES * 60):
                count[pr] += 1
                when[pr] = at
    return [f"#{n} merged {int((now - when[n]) // 60)} min ago with {k} `triage/` entr{'y' if k == 1 else 'ies'} and no open task "
            "names it: open its confirm task, for someone other than the finder (LEAD.md, \"Refill\")" for n, k in sorted(count.items())]


def unsorted_cards(body: str, root: Path = ROOT) -> set[str]:
    """The `findings/` cards BODY lists (a sorting batch's) that are still in findings/ with no `unfixed`: neither moved
    to fixed/ nor kept for the amended EIP-8151 (AGENTS.md, "Covered by the amended EIP-8151")."""
    out = set()
    for p in set(re.findall(r"findings/[\w.-]+\.md", body or "")):
        f = root / p
        if f.exists() and not re.search(r"(?m)^unfixed:[ \t]*\S", f.read_text(encoding="utf-8").split("\n---", 1)[0]):
            out.add(p)
    return out


def close_blocker(remote: str, root: Path = ROOT) -> str | None:
    """Only judge a close at current main with clean task inputs (#6882)."""
    try:
        subprocess.run(["git", "fetch", "--quiet", "--no-tags", remote, "refs/heads/main"], cwd=root, check=True, capture_output=True)
        head, main = subprocess.check_output(["git", "rev-parse", "HEAD", "FETCH_HEAD"], cwd=root, text=True).splitlines()
    except subprocess.CalledProcessError:
        return "cannot verify HEAD against fresh main; check the fetch and retry"
    if head != main:
        return f"HEAD ({head[:9]}) differs from fetched main ({main[:9]}); check out main at {main} and retry"
    inputs = ("triage", "findings", "review")
    dirty = subprocess.check_output(["git", "status", "--porcelain", "--untracked-files=normal", "--", *inputs], cwd=root)
    if dirty:
        return "uncommitted changes in triage/, findings/ or review/; retry from a clean checkout"
    # A clean status can hide skip-worktree (sparse) or assume-unchanged entries. Only H is an ordinary tracked file.
    listed = subprocess.check_output(["git", "ls-files", "-v", "--", *inputs], cwd=root)
    if any(not (root / folder).is_dir() for folder in inputs) or any(not line.startswith(b"H ") for line in listed.splitlines()):
        return "missing or hidden files in triage/, findings/ or review/; retry from a full checkout"


def holds(task: dict, others: list[dict], log: str, present: set[str], open_prs: list[dict], unsettled: int = 0,
          unsorted: set[str] = frozenset(), generated: set[str] = frozenset()) -> list[str]:
    """What TASK (an open issue: number, title, body) still holds, so that closing it would leave work with nobody: each
    `triage/` entry in PRESENT that its pull requests added (except generated copies) or that its title or body names
    directly, and that no issue of OTHERS names; and, for a lane, each pull request of OPEN_PRS naming the lane
    or the task, and its UNSETTLED rows (lane_states); and each card of UNSORTED (unsorted_cards: the `findings/` cards
    its body lists, still there with no `unfixed`) that no issue of OTHERS names, when TASK is a sorting batch (its title
    starts "Sort"). LOG as for untasked_entries. Five closes by hand left entries or a
    batch with nobody on 2026-12-09/10 (#669, #671, #675, #946, #670; lane #875 before #1041); lane #997 looked clear with
    todo rows left."""
    text = f"{task['title']}\n{task.get('body') or ''}"
    mine = {int(x) for x in re.findall(r"#(\d+)", text)} - {task["number"]}
    titled = {int(x) for i in others for x in re.findall(r"#(\d+)", i["title"])}
    bodies = "\n".join(i.get("body") or "" for i in others)
    ids = {Path(p).stem: p for p in present}

    def named(words: str) -> set[str]:
        # Exact ids win. A shorter reference needs the name and eight address digits, and only one match (#6335).
        found = set()
        for word in set(re.findall(r"[\w-]+", words)):
            if word in ids:
                found.add(ids[word])
            elif re.match(r".+-[0-9a-f]{8}", word):
                matches = [p for stem, p in ids.items() if stem.startswith(word)]
                if len(matches) == 1:
                    found.add(matches[0])
        return found

    direct = named(text)
    covered = named(bodies + "\n" + "\n".join(i["title"] for i in others))
    added, pr = {}, None
    for line in log.splitlines():
        if line.startswith("@"):
            m = re.match(r"Merge pull request #(\d+) ", line[1:].split("\t", 1)[-1])
            pr = int(m.group(1)) if m else None
        elif line.strip():
            added.setdefault(line.strip(), pr)
    by_pr = {p for p in present - generated if added.get(p) in mine}
    out = []
    for p in sorted((by_pr | direct) - covered):
        if added.get(p) not in titled:
            source = f" (#{added[p]})" if added.get(p) else ""
            out.append(f"`{p}`{source} is still in triage/ and no other open task names it")
    out += [f"`{p}` is still in findings/ with no `unfixed` and no other open task names it" for p in sorted(unsorted)
            if re.match(r"Sort\b", task["title"]) and p in (task.get("body") or "") and Path(p).stem not in bodies]
    # A sorting batch is recognised only by its title, which starts "Sort" (a naming convention: no label marks one, #3628);
    # a batch titled otherwise gets no such hold. B1, B2 and B5 were closed with cards open (#3624).
    lane = re.match(r"Lane (reader-\d+)\b", task["title"])
    out += [f"#{p['number']} is open and files this lane" for p in open_prs
            if lane and (re.search(rf"\b{lane.group(1)}\b", p["title"]) or re.search(rf"#{task['number']}\b", p["title"]))]
    if lane and unsettled:
        out.append(f"{unsettled} rows of {lane.group(1)} are not settled: keep the task open; a holder who stops "
                   "`/release`s it (ready again for the next holder), since a row given back stays in the lane")
    return out


def owners() -> list[str]:
    """The owners' logins, from SWARM.md's \"Owners:\" line."""
    line = next((x for x in (ROOT / "SWARM.md").read_text(encoding="utf-8").splitlines() if x.startswith("- Owners:")), "")
    return re.findall(r"@([A-Za-z0-9-]+)", line)


def friction_kinds(kinds: list[str]) -> list[str]:
    """A refusal's kinds as friction: `too-big` beside `owner-files` is none, since an owner (or the lead) merges that
    pull request whatever its size: a copies batch of 1,000 cards and its list (#528) is refused both ways by design."""
    return sorted(set(kinds) - ({"too-big"} if "owner-files" in kinds else set()))


def repeated(refusals: list[tuple[str, str]]) -> list[str]:
    """What is due from (author, kind) pairs, one per refusal: a kind many authors hit asks for a rule or a check; an
    author who hits one kind again and again asks for a word on their task. A refusal that is the rules working (OWNER_KINDS:
    a pull request waiting for an owner's merge) asks for nothing: it is the owner's queue, as the per-pull-request reasons say."""
    by_kind, by_author = collections.defaultdict(list), collections.Counter()
    for author, k in refusals:
        if k not in BENIGN | OWNER_KINDS:
            by_kind[k].append(author)
            by_author[(author, k)] += 1
    due = [f"{len(a)} refusals of kind `{k}` by {len(set(a))} authors: the project's side, fix it or tell an owner" for k, a in by_kind.items()
           if k in INFRA and len(a) >= REPEATS]
    due += [f"{len(a)} refusals of kind `{k}` by {len(set(a))} authors: make it a check, a rule or a lesson (LEAD.md, \"The correction loop\")"
            for k, a in by_kind.items() if k not in INFRA and len(a) >= REPEATS and len(set(a)) >= PEOPLE]
    due += [f"@{author}: {n} refusals of kind `{k}`: say on their task what to run before pushing (`tools/gate.py --local`)"
            for (author, k), n in by_author.items() if n >= REPEATS and k not in INFRA and len(set(by_kind[k])) < PEOPLE]
    return sorted(due)


def lane_flags(name: str, outcomes: collections.Counter, open_rows: int) -> list[str]:
    """What is due for one lane, from the outcomes of its settled rows and how many rows it still has open."""
    n = sum(outcomes.values())
    due = []
    if n >= MIN_SETTLED and (outcomes["kept"] + outcomes["trusted"]) / n > KEPT_SHARE:
        due.append(f"{name}: {(outcomes['kept'] + outcomes['trusted']) / n:.0%} of {n} settled rows keep the study's claim as written "
                   "(24 % before the swarm): sample its cards first (`--sample`)")
    if n >= MIN_SETTLED and outcomes["question"] / n > QUESTION_SHARE:
        due.append(f"{name}: {outcomes['question'] / n:.0%} of {n} settled rows are questions: ask on its task what blocks")
    if n and not open_rows:
        due.append(f"{name}: no open row left: close its task once its last pull request is on main")
    return due


def not_asked_families(root: Path = ROOT) -> list[str]:
    """Families whose only no-card.tsv coverage is a `*` "not yet asked" line (tools/copies.py has never asked their
    other addresses), sorted. A family with any address's own line, with a copy card (asked, the rest left on the `*`
    line by a card line such as #6612's $10,000), or whose `*` line stands for PQ-20 instead, is not due: it has been
    asked, or needs no asking."""
    star, other = set(), set()
    for path in sorted(root.glob("studies/*/results/copies/no-card.tsv")) + sorted(root.glob("results/copies/no-card.tsv")):
        for row in filter(None, path.read_text(encoding="utf-8").split("\n")[1:]):
            family, address, why = (row.split("\t") + ["", "", ""])[:3]
            if address == "*" and why == copies.NOT_ASKED:
                star.add(family)
            elif address != "*":
                other.add(family)
    waiting = star - other
    for path in (p for where in ("triage", "findings", "fixed") for p in (root / where).glob("*.md")):
        if not waiting:
            break
        text = path.read_text(encoding="utf-8")
        if copies.MARK not in text or not any(f in text for f in waiting):  # parse only the few headers that can matter
            continue
        head, _, body = text.partition("\n---\n")
        history = re.search(r"(?ms)^### History[ \t]*\n(.*?)(?=^#{1,6} |\Z)", body)  # to the next heading
        if history and copies.MARK in history[1]:
            waiting.discard(copies.get(yaml.load(head, Loader=build.Loader), "contract.family"))
    return sorted(waiting)


def lane_states() -> tuple[dict[str, collections.Counter], dict[str, list[str]], dict]:
    """(each lane's rows by state, each lane's row keys, the state lines), from the queue's files in this checkout; the
    None lane is the pool."""
    spans, added, left, rows = R.lanes(), R.added_by(), R.state(R.files(R.QUEUE, R.STATE)), R.rows()
    of = {}
    for r in rows.values():
        who = added.get(r["key"]) or next((w for w, ss in spans.items() if any(a <= r["ord"] <= b for a, b in ss)), None)
        of.setdefault(who, []).append(r["key"])
    return {name: collections.Counter(left[k][3] if k in left else "todo" for k in of.get(name, [])) for name in spans}, of, left


def ownerless_lanes(counts: dict[str, collections.Counter], issues: list[dict]) -> list[str]:
    """Lanes with rows not settled and no open task titled "Lane reader-N": nobody can take those rows (a row given
    back stays in its lane, and only the lane task's holder takes it). Four lanes were in that state on 2026-12-10
    (reader-11 since #223 closed on 2026-12-09; #730, #818, #958 closed with 7, 1 and 6 rows left)."""
    tasked = {m.group(1) for i in issues if (m := re.match(r"Lane (reader-\d+)\b", i["title"]))}
    return [f"{name}: {sum(s.values()) - s['settled']} rows not settled and no open lane task: reopen its task and mark it "
            "`swarm:ready` (LEAD.md, \"Handoffs\")" for name, s in counts.items() if sum(s.values()) > s["settled"] and name not in tasked]


def lanes(window: str = "", issues: list[dict] | None = None) -> tuple[list[str], list[str]]:
    """(one line per lane and one for the pool, what is due), from the queue's files in this checkout. WINDOW: the
    rows settled since then are counted apart, as the lane's pace."""
    counts, of, left = lane_states()
    lines, due = [], []
    for name, states in counts.items():
        outcomes = collections.Counter(left[k][5] for k in of.get(name, []) if k in left and left[k][3] == "settled")
        pace = sum(1 for k in of.get(name, []) if k in left and left[k][3] == "settled" and (left[k][6] or "") >= window)
        lines.append(f"| {name} | {sum(states.values())} | {states['todo']} | {states['taken'] + states['authored'] + states['refuted']} | "
                     f"{states['settled']} | {pace} | {', '.join(f'{o} {n}' for o, n in outcomes.most_common()) or '-'} |")
        due += lane_flags(name, outcomes, sum(states.values()) - states["settled"])
    pool = sum(1 for k in of.get(None, []) if k not in left)
    lines.append(f"| pool | {pool:,} | {pool:,} | | | | open rows no lane has (`review.rows cut` deals the first by priority) |")
    return lines, due + (ownerless_lanes(counts, issues) if issues is not None else [])


def flow(prs: dict, said: list[dict], window: str, now: str) -> tuple[list[str], list[str]]:
    """(lines, due) on how work moves: the pull requests merged since WINDOW, with the hours from opening to merge and
    the gate's refusals before it, and the open ones that have waited longest at NOW. The lead's daily review starts
    here (LEAD.md, "Improving the process"). Refusals older than the comments read are not counted."""
    at = lambda t: dt.datetime.fromisoformat(t.replace("Z", "+00:00"))
    done = [(n, (at(p["merged_at"]) - at(p["created_at"])).total_seconds() / 3600, sum(1 for a in said if a["issue"] == n and not a["merged"]))
            for n, p in prs.items() if p.get("merged_at") and p["merged_at"] >= window]
    lines, due = [], []
    if done:
        hours, rounds = statistics.median(h for _, h, _ in done), statistics.median(r for _, _, r in done)
        n, longest, _ = max(done, key=lambda d: d[1])
        lines.append(f"- {len(done)} pull requests merged: a median {hours:.1f} h from opening to merge (the longest #{n}, {longest:.0f} h), "
                     f"after a median {rounds:g} refusals of the gate")
        if len(done) >= 3 and rounds >= ROUNDS:
            due.append(f"merges take a median {rounds:g} rounds with the gate: authors learn its rules by trial; make `tools/gate.py --local` "
                       "or the file they read catch what it refuses most (LEAD.md, \"Improving the process\")")
        if len(done) >= 3 and hours > SLOW_HOURS:
            due.append(f"merges take a median {hours:.0f} h: find where they wait (an owner, the node, a first-time approval, the author) "
                       "(LEAD.md, \"Improving the process\")")
    open_ = sorted(((at(now) - at(p["created_at"])).total_seconds() / 3600, n) for n, p in prs.items() if p["state"] == "open" and not p["draft"])
    lines += [f"- #{n} open for {h:.0f} h" for h, n in open_[::-1][:3]]
    return lines or ["- nothing merged or open"], due


def card_changes(lines: list[str]) -> dict[str, list[str]]:
    """One commit's `git log --name-status` LINES over findings/ and fixed/, as the cards of findings/ it added (A),
    changed (M) and removed (D). A card moved to fixed/ or back is a rename (R): it is none of the three."""
    kinds = collections.defaultdict(list)
    for f in filter(None, lines):
        path = f.split("\t")[-1]
        if path.startswith("findings/"):
            kinds[f[0]].append(path)
    return kinds


def merges(days: int, repo: str, prs: dict | None = None) -> list[dict]:
    """main's merges of the last DAYS days, newest first: {sha, pr, author, added, changed, removed} (cards of
    findings/; a move into fixed/ is not a removal). AUTHOR comes from merge_author: PRS when the pull request is
    already listed, else one `gh api` call, or the commit's own author for a direct commit (#221)."""
    prs = prs or {}
    log = subprocess.run(["git", "-C", str(ROOT), "log", "--first-parent", "-m", "-M", f"--since={days}.days", "--name-status",
                          "--format=@%H\t%an\t%s", "--", "findings", "fixed"], capture_output=True, text=True, check=True).stdout
    out = []
    for block in log.split("\n@")[0 if log.startswith("@") else 1:]:
        head, *files = block.lstrip("@").splitlines()
        sha, commit_author, subject = head.split("\t", 2)
        m = re.match(r"Merge pull request #(\d+) from ([^/\s]+)/", subject)
        pr = int(m.group(1)) if m else None
        kinds = card_changes(files)
        out.append({"sha": sha, "pr": pr, "author": merge_author(pr, commit_author, prs,
                    lambda n: json.loads(gate.gh("api", f"repos/{repo}/pulls/{n}"))["user"]["login"]),
                    "added": kinds["A"], "changed": kinds["M"], "removed": kinds["D"]})
    return out


def named(log: str) -> list[tuple[str, str, str]]:
    """(pull request or commit, card, team) for every `contract.project` line a merge adds, from `git log -U0` text with
    `@<sha>\\t<subject>` headers."""
    out, who, path = [], "", ""
    for line in log.splitlines():
        if line.startswith("@") and not line.startswith("@@"):  # a commit's header, not a hunk's
            sha, subject = line[1:].split("\t", 1)
            m = re.match(r"Merge pull request #(\d+)", subject)
            who = f"#{m.group(1)}" if m else sha[:9]
        elif line.startswith("+++ b/"):
            path = line[6:]
        elif m := re.match(r"\+  project:\s*['\"]?([a-z0-9][a-z0-9-]*)", line):
            out.append((who, path, m.group(1)))
    return out


def teams(days: int) -> list[tuple[str, str, str]]:
    """The teams that cards merged in the last DAYS days newly name and that a reader still confirms (`unconfirmed`)."""
    log = subprocess.run(["git", "-C", str(ROOT), "log", "--first-parent", "-m", f"--since={days}.days", "-U0", "-G", "^  project: *[a-z0-9'\"]",
                          "--format=@%H\t%s", "--", "findings"], capture_output=True, text=True, check=True).stdout
    return unconfirmed(named(log), lambda p: (ROOT / p).read_text(encoding="utf-8") if (ROOT / p).exists() else None)


def unconfirmed(found: list[tuple[str, str, str]], read) -> list[tuple[str, str, str]]:
    """FOUND's entries, newest merge first, whose card as READ(path) has it now (None once removed) names a team that
    no re-run check backs: a `source` or `call` check whose `for` names `project`. A `ref` is not re-run (AGENTS.md,
    "Checks"), so a name it alone backs stays for a reader; so does every name filed before the gate checked them
    (#797). One entry per card: its newest merge (LEAD.md, "Team names")."""
    out, seen = [], set()
    for who, path, name in found:
        text = None if path in seen else read(path)
        seen.add(path)
        if text and gate.team(text) and not any(isinstance(c, dict) and "project" in (c.get("for") or []) and ("source" in c or "call" in c)
                                                for c in gate.split(text)[0].get("checks") or []):
            out.append((who, path, name))
    return out


def sample(by_author: dict[str, list[str]], n: int, seed: int) -> list[tuple[str, str]]:
    """N cards (author, path) drawn evenly across the authors, the same for the same seed: every author is read, however
    few cards they filed."""
    rng = random.Random(seed)
    piles = {a: rng.sample(sorted(c), len(c)) for a, c in sorted(by_author.items()) if c}
    out = []
    while len(out) < n and any(piles.values()):
        for a in list(piles):
            if piles[a] and len(out) < n:
                out.append((a, piles[a].pop()))
    return out


def pr_cards(prs: list[int], files) -> dict[str, list[str]]:
    """The cards each of PRS added or changed, by "#N", from FILES(n): its files as (status, path) pairs (one `gh api
    .../pulls/{n}/files` call). A card moved from triage/ counts; one removed does not."""
    return {f"#{n}": [p for s, p in files(n) if s != "removed" and p.startswith("findings/")] for n in prs}


def lane_cards(lane: str, steps: list[list[str]]) -> dict[str, list[str]]:
    """The cards LANE filed, from the queue's steps (at, key, who, step, outcome, detail): its `file` steps whose outcome
    leaves a card (review/file.py), not a removal."""
    return {lane: sorted({s[5] for s in steps if s[2] == lane and s[3] == "file" and s[4] in ("kept", "re-rated", "moved", "trusted")
                          and s[5].startswith("findings/")})}


def focus_questions(text: str) -> int:
    """How many lines of DISCOVER.md's first list ("Not fixed by the amended EIP-8151") are open: the lines of its table
    whose Status starts with "open"."""
    part = re.search(r"^## Not fixed by the amended EIP-8151.*?(?=^## |\Z)", text, re.M | re.S)
    return sum(1 for line in (part.group(0).splitlines() if part else []) if re.fullmatch(r"\|.*\|\s*open\b[^|]*\|\s*", line))


def focus_row(r: dict) -> bool:
    """Whether ROW is of the focus (LEAD.md, "The focus"): its issue is not covered by the amended EIP-8151, or its
    latest note says `Not covered (` (a covered issue's reading that the fix does not help this contract: the owner,
    2026-12-21)."""
    return not R.is_covered(r) or "Not covered (" in (r.get("old_note") or "")


def focus_by_lane(of: dict[str | None, list[str]], left: dict[str, list[str]], data: dict[str, dict]) -> dict:
    """Each lane (None: the pool) -> (its open rows, those of the focus), from lane_states()' OF and LEFT and the rows'
    DATA: a row of a covered issue counts as a focus row when its latest note says `Not covered (` (focus_row)."""
    out = {}
    for name, keys in of.items():
        mine = [k for k in keys if not (k in left and left[k][3] == "settled")]
        out[name] = (len(mine), sum(focus_row(data[k]) for k in mine))
    return out


def focus(plan: list[tuple], lanes_open: dict, issues: list[dict], questions: int = 0) -> tuple[list[str], list[str]]:
    """(lines, due) on the focus (LEAD.md, "The focus"). PLAN: tools/fixed.py's rows (path, class, why, usd, pattern);
    LANES_OPEN: lane (None: the pool) -> (its open rows, those of the focus: rows of issues the amended EIP-8151 does
    not cover, and rows of covered issues whose latest note says `Not covered (`; focus_by_lane); ISSUES: the open
    issues; QUESTIONS: the open lines of DISCOVER.md's first list. Due, in the focus's order: open lines with no task
    that asks one (QUESTION and FOCUS); rows of the focus that no lane has; a lane task still marked ready whose lane
    holds no row of the focus; any other ready task without the FOCUS label (a lane of rows that are not covered
    included) and with none of OUTSIDE_FOCUS; cards a reader must decide that no open task names; cards the sweep
    would move."""
    move = [r for r in plan if r[1] == "move"]
    read = [r for r in plan if r[1] == "read" and r[0].startswith("findings/")]
    bodies = "\n".join(i.get("body") or "" for i in issues)
    unnamed = [r for r in read if Path(r[0]).stem not in bodies]
    pool_open, pool_first = lanes_open.get(None, (0, 0))
    asked = sum(QUESTION in i["labels"] and FOCUS in i["labels"] for i in issues)
    lines = [f"- {questions} lines of DISCOVER.md's first list are open; {asked} open tasks ask one (`{QUESTION}` and `{FOCUS}`)",
             f"- open rows of the focus: {pool_first:,} in the pool, "
             f"{sum(n for name, (_, n) in lanes_open.items() if name):,} in lanes; other open rows of covered issues: "
             f"{pool_open - pool_first:,} in the pool",
             f"- {len(read):,} cards of covered patterns with funds at stake wait for a reader ({sum(r[3] for r in read):,} USD held); "
             f"an open task names {len(read) - len(unnamed):,} of them",
             f"- the sweep would move {len(move):,} cards into `fixed/` (`uv run tools/fixed.py`)"]
    due = []
    if asked < questions:
        due.append(f"{questions} lines of DISCOVER.md's first list are open and {asked} open tasks ask one: open a task for each other "
                   f"line, labeled `{QUESTION}` and `{FOCUS}` (LEAD.md, \"The focus\")")
    if pool_first:
        due.append(f"{pool_first:,} open rows of the focus are in no lane: cut them (`review.rows cut`; rows of covered issues read "
                   "`Not covered (` go with `--keys` and `--covered`, as #4142 did)")
    other = []
    for i in issues:
        if "swarm:ready" not in i["labels"]:
            continue
        m = re.match(r"Lane (reader-\d+)\b", i["title"])
        if m and lanes_open.get(m.group(1), (0, 0))[0] and not lanes_open[m.group(1)][1]:
            due.append(f"lane task #{i['number']} ({m.group(1)}) is ready and holds no row of the focus: take `swarm:ready` "
                       "off it, with a line saying why (LEAD.md, \"The focus\")")
        elif FOCUS not in i["labels"] and not OUTSIDE_FOCUS & set(i["labels"]):
            other.append(i["number"])
    if other:
        due.append(f"{len(other)} ready task{'s are' if len(other) != 1 else ' is'} not labeled `{FOCUS}` "
                   f"({', '.join(f'#{n}' for n in other)}): label what is of the focus (a lane with rows that are not covered, "
                   "what claimed work needs to merge), and take `swarm:ready` off the rest, with a line saying why (LEAD.md, \"The focus\")")
    if unnamed:
        due.append(f"{len(unnamed):,} cards of covered patterns with funds at stake wait for a reader and no open task names them: open "
                   "sorting batches, the most value first (`uv run tools/fixed.py --list read`; LEAD.md, \"The focus\")")
    if move:
        due.append(f"{len(move):,} cards wait for the sweep: `uv run tools/fixed.py --apply` on a branch of yours, then its pull request "
                   "(LEAD.md, \"The focus\")")
    return lines, due


def ready_lines(n: int) -> tuple[str, str | None]:
    """(the queue's line on ready tasks, what is due about them or None): due only below READY_DUE_BELOW, so a count
    that is always there stops teaching the reader to skip the list (#211)."""
    due = (f"{n} tasks are ready (about {READY_TARGET} wanted): open the next ones in the order of LEAD.md, \"Refill\""
           if n < READY_DUE_BELOW else None)
    return f"- {n} tasks are ready", due


def discover_due(questions: int) -> str | None:
    """What is due when fewer than QUESTIONS_MIN open tasks (ready or claimed) carry QUESTION, whatever waits for a
    confirmation (LEAD.md, "Refill"); else None."""
    if questions >= QUESTIONS_MIN:
        return None
    return (f"{questions} open discover question{'s' * (questions != 1)} (`{QUESTION}`; at least {QUESTIONS_MIN} wanted at any time): "
            "open the next questions of DISCOVER.md, its first list first (LEAD.md, \"The focus\" and \"Refill\")")


def owner_wait(line: str, days: float) -> str:
    """LINE (a Waiting bullet on something only an owner can do) with " (waiting D days)" appended once D is a whole
    day or more, so its text changes daily and a stale `done:` mark on it lapses, asking the owners again (#5)."""
    d = int(days)
    return f"{line} (waiting {d} day{'s' * (d != 1)})" if d >= 1 else line


def done_marks(bodies) -> set[str]:
    """The exact due texts a `done: <text>` line marks, across BODIES (comments on the health issue the report reads)
    (#212)."""
    out = set()
    for body in bodies:
        for line in (body or "").splitlines():
            if line.startswith("done: "):
                out.add(line[len("done: "):].strip())
    return out


def sign(text: str, agent: str | None) -> str:
    """TEXT with "\n\nagent: AGENT" appended, so the lead's own watcher (which skips a body holding that line for its
    own id) is not woken by its own report; unchanged when AGENT is empty."""
    return f"{text}\n\nagent: {agent}" if agent else text


def merge_author(pr: int | None, commit_author: str, prs: dict, fetch) -> str:
    """The login that merged one commit: COMMIT_AUTHOR for a direct commit (no pull request), else the pull request's
    GitHub login, from PRS when its number is already listed, else FETCH(pr) (one `gh api .../pulls/{pr}` call)
    (#221: a merge commit's subject names the head repository's owner, not the pull request's author)."""
    if pr is None:
        return commit_author
    return prs[pr]["author"] if pr in prs else fetch(pr)


def improvement_lines(issues: list[dict], now: dt.datetime) -> tuple[list[str], list[str]]:
    """(the Improvements section's lines, what is due) from open issues labeled stream:tools: each a day old or more
    is due, so no finding goes stale (#5; LEAD.md, "Improving the process")."""
    age = lambda t: (now - dt.datetime.fromisoformat(t.replace("Z", "+00:00"))).total_seconds() / 86400
    tools = [i for i in issues if "stream:tools" in i["labels"]]
    n = lambda i: f"{int(age(i['created_at']))} day{'s' * (int(age(i['created_at'])) != 1)}"
    lines = [f"- #{i['number']} ({n(i)}): {i['title']}" for i in tools] or ["- none open"]
    due = [f"improvement #{i['number']} open {n(i)}: its pull request, a decision issue or a task; "
           "close it only when the fix is on main, or with the reason it was dropped (LEAD.md, \"Improving the process\")"
           for i in tools if age(i["created_at"]) >= 1]
    return lines, due


def file_signals(repo: str, signals: list[dict], agent: str | None) -> dict[str, int]:
    """Signal key -> the issue that tracks it: an issue already carrying its marker (open, or closed once its fix
    landed: the signal then lapses as its window passes, and is not filed twice), else (with --file) a new
    stream:tools issue, so every friction signal has one owner-visible place (LEAD.md, \"The correction loop\")."""
    known = gate.gh_list(f"repos/{repo}/issues", "{number, body}", "state=all", "labels=stream:tools", "per_page=100")
    have = {k: i["number"] for i in known for k in SIGNAL.findall(i["body"] or "")}
    for s in signals:
        if s["key"] not in have and agent is not None:
            body = sign(f"{s['text']}\n\nFound by `tools/lead.py` (\"Friction\") from the swarm's own records; the lead fixes it or proposes "
                        f"the fix (LEAD.md, \"The correction loop\").\n\n<!-- lead-signal: {s['key']} -->", agent)
            made = json.loads(gate.gh("api", "-X", "POST", f"repos/{repo}/issues",
                                      body={"title": s["text"][:110], "body": body, "labels": ["stream:tools"]}))
            have[s["key"]] = made["number"]
    return have


def report(repo: str, days: int, file: bool = False, agent: str | None = None) -> tuple[str, list[str]]:
    """(the report as Markdown, what is due). FILE: each friction signal without an open issue gets one (signed AGENT)."""
    now = dt.datetime.now(dt.timezone.utc)
    since = (now - dt.timedelta(days=days + 1)).strftime("%Y-%m-%dT%H:%M:%SZ")
    window = (now - dt.timedelta(days=days)).strftime("%Y-%m-%dT%H:%M:%SZ")
    age = lambda t: (now - dt.datetime.fromisoformat(t.replace("Z", "+00:00"))).total_seconds() / 86400
    prs = {p["number"]: p for p in gate.gh_list(f"repos/{repo}/pulls", "{number, title, author: .user.login, state, draft, created_at, merged_at, "
                                                "labels: [.labels[].name], head: .head.ref, base: .base.ref, sha: .head.sha, "
                                                "same: (.head.repo.full_name == .base.repo.full_name)}",
                                                "state=all", "sort=updated", "direction=desc", "per_page=100")}
    issues = gate.gh_list(f"repos/{repo}/issues", "select(.pull_request | not) | {number, title, labels: [.labels[].name], assignees: "
                          "[.assignees[].login], updated_at, created_at, body}", "state=open", "per_page=100")
    comments = gate.gh_list(f"repos/{repo}/issues/comments", "{issue: (.issue_url | split(\"/\") | last | tonumber), login: .user.login, "
                            "at: .created_at, body}", f"since={since}", "sort=created", "per_page=100")
    listed = gate.workers((ROOT / ".github" / "swarm-workers").read_text(encoding="utf-8"))
    said = answers(comments)
    due, out = [], [f"# Swarm health, {now:%Y-%m-%d %H:%M} UTC", "", f"The last {days} days. `uv run tools/lead.py` gives this at any time (LEAD.md). "
                    "The time above is when the lead last ran it: more than an hour old while the swarm works means the lead is down."]

    out += ["", "## Waiting for the lead or an owner", ""]
    waiting = [f"- join request #{i['number']}: {i['title']}" for i in issues if "swarm:join" in i["labels"]]
    waiting += [f"- decision #{i['number']}, an owner's: {i['title']}" for i in issues if "swarm:decision" in i["labels"]]
    reader = []
    for n, p in sorted(prs.items()):
        if p["state"] != "open" or p["draft"]:
            continue
        last = [a for a in said if a["issue"] == n][-1:]
        if p["author"].lower() not in listed:
            waiting.append(owner_wait(f"- #{n} by @{p['author']}, who is not listed: an owner's to merge ({p['title']})", age(p["created_at"])))
        elif last and not last[0]["merged"] and set(last[0]["kinds"]) & {"owner-files", "removal", "too-big", "own-discovery", "other"}:
            waiting.append(owner_wait(f"- #{n} by @{p['author']}: the gate cannot merge it ({', '.join(sorted(set(last[0]['kinds'])))}): "
                           "an owner's or yours", age(p["created_at"])))
            reader += [n] if set(last[0]["kinds"]) & {"owner-files", "removal", "too-big"} else []
        elif last and not last[0]["merged"] and "lane-not-held" in last[0]["kinds"]:
            waiting.append(f"- #{n} by @{p['author']}: refused `lane-not-held`: if its lane's task was closed before this batch merged, "
                           "reopen the task and `/verify` (LEAD.md, \"Handoffs\"); else the lane is someone else's")
        elif not last and age(p["created_at"]) > 1 / 12:
            paths = gate.gh("api", f"repos/{repo}/pulls/{n}/files", "--paginate", "--jq", ".[].filename").split()
            first = any(gate.ALLOWED.match(x) for x in paths)
            waiting.append(owner_wait(f"- #{n} by @{p['author']}: " + ("no answer of the gate after two hours: its checks may wait for an "
                           "owner's approval (a first pull request)" if first else
                           f"it changes no card and no queue file: an owner's to merge ({p['title']})"), age(p["created_at"])))
            reader += [] if first else [n]
        elif last and not last[0]["merged"] and set(last[0]["kinds"]) - BENIGN and age(last[0]["at"]) * 24 >= 1:
            pushed = gate.gh("api", f"repos/{repo}/commits/{p['sha']}", "--jq", ".commit.committer.date").strip()
            if pushed < last[0]["at"]:  # a push that draws the same refusal posts nothing new: the head's date tells
                waiting.append(idle_refusal(n, p["author"], sorted(set(last[0]["kinds"]) - BENIGN), age(last[0]["at"]) * 24))
    for n in list(reader):
        defects = [c["at"] for c in comments if c["issue"] == n and is_defect(c["body"] or "", c["login"], prs[n]["author"])]
        line = defects and after_defect(n, prs[n]["author"], defects, gate.gh("api", f"repos/{repo}/commits/{prs[n]['sha']}", "--jq",
                                                                                ".commit.committer.date").strip())
        if line:
            reader.remove(n)
            waiting.append(line)
    waiting += [f"- {x}" for x in untasked(reader, issues)]
    waiting += [f"- {x}" for x in agreed({n: p for n, p in prs.items() if p["state"] == "open"}, issues, comments,
                                         lambda n: gate.gh("api", f"repos/{repo}/commits/{prs[n]['sha']}", "--jq", ".commit.committer.date").strip(), now)]
    held = json.loads(gate.gh("api", "-X", "GET", f"repos/{repo}/actions/runs", "-f", "status=action_required", "-f", "per_page=30"))["workflow_runs"]
    waiting += [f"- run {r['id']} (`{r['name']}`, branch `{r['head_branch']}`, by @{r['actor']['login']}) waits for approval: when its author is "
                f"listed and it changes only cards and queue files, `gh api -X POST repos/{repo}/actions/runs/{r['id']}/approve`" for r in held]
    ready = [i for i in issues if "swarm:ready" in i["labels"]]
    ready_line, ready_due = ready_lines(len(ready))
    readied = {i["number"]: gate.gh("api", "--paginate", f"repos/{repo}/issues/{i['number']}/events", "--jq",
                                    '.[] | select(.event == "labeled" and .label.name == "swarm:ready") | .created_at').split()[-1:] or [i["created_at"]]
               for i in ready if age(i["created_at"]) * 24 >= UNTAKEN_HOURS}
    waiting += [f"- {x}" for x in stalled(issues, comments, prs, now, {n: t[0] for n, t in readied.items()})]
    tlog = subprocess.run(["git", "-C", str(ROOT), "log", "--first-parent", "-m", f"--since={days + 1}.days", "--diff-filter=A", "--name-only",
                           "--format=@%ct\t%s", "--", "triage"], capture_output=True, text=True, check=True).stdout
    present = {f"triage/{p.name}" for p in (ROOT / "triage").glob("*.md")
               if "Written by script from the reviewed card" not in p.read_text(encoding="utf-8")}
    waiting += [f"- {x}" for x in untasked_entries(tlog, present, issues, now.timestamp())]
    if ready_due:
        waiting.append(f"- {ready_due}")
    discover = discover_due(sum(QUESTION in i["labels"] for i in issues))
    if discover:
        waiting.append(f"- {discover}")
    out += waiting or ["- nothing"]
    due += [w[2:] for w in waiting]

    covered = {pid: v["fixed_by"] for pid, v in build.load_patterns(build.Problems()).items() if v.get("fixed_by")}
    _, of, left = lane_states()
    lanes_open = focus_by_lane(of, left, R.rows())
    lines, flags = focus(fixed.plan(ROOT, covered), lanes_open, issues, focus_questions((ROOT / "DISCOVER.md").read_text(encoding="utf-8")))
    out += ["", "## Focus", "", *lines]
    due += flags

    not_asked = not_asked_families()
    if not_asked:
        due.append(f"{len(not_asked)} famil{'y' if len(not_asked) == 1 else 'ies'} covered only by a `*` \"not yet asked\" line: "
                   f"ask them with `tools/copies.py` or say why not ({', '.join(not_asked[:5])})")

    out += ["", "## main", ""]
    for wf in ("check.yml", "pages.yml"):
        runs = json.loads(gate.gh("api", "-X", "GET", f"repos/{repo}/actions/workflows/{wf}/runs", "-f", "branch=main", "-f", "per_page=1"))["workflow_runs"]
        state = (runs[0]["conclusion"] or runs[0]["status"]) if runs else "never ran"
        out.append(f"- `{wf}` on main: {state}")
        if state not in ("success", "in_progress", "queued", "never ran"):
            due.append(f"`{wf}` on main: {state}: nothing merges cleanly until it is green ({runs[0]['html_url']})")

    recent = [a for a in said if a["at"] >= window]
    refusals = [(prs.get(a["issue"], {}).get("author", "?"), k) for a in recent if not a["merged"] for k in friction_kinds(a["kinds"])]
    out += ["", "## The gate's answers", "", f"{sum(a['merged'] for a in recent)} merged, {sum(not a['merged'] for a in recent)} refused.", ""]
    if refusals:
        kinds = collections.Counter(k for _, k in refusals)
        out += ["| Kind of refusal | Times | Authors |", "|---|---|---|"]
        out += [f"| `{k}` | {n} | {', '.join(sorted({a for a, x in refusals if x == k}))} |" for k, n in kinds.most_common()]
    due += repeated(refusals)

    lines, flags = flow(prs, said, window, now.strftime("%Y-%m-%dT%H:%M:%SZ"))
    out += ["", "## Flow", "", *lines]
    due += flags

    lines, flags = lanes(window, issues)
    out += ["", "## The queue", "", f"| Lane | Rows | Todo | In work | Settled | Settled in {days} days | Outcomes |",
            "|---|---|---|---|---|---|---|", *lines, ready_line]
    due += flags

    late = [(m, len(m["changed"]), len(m["removed"])) for m in merges(days, repo, prs) if m["changed"] or m["removed"]]
    out += ["", "## Cards changed after they were filed", ""]
    out += [f"- #{m['pr'] or m['sha'][:9]} by @{m['author']}: {c} changed, {r} removed" + (f" (e.g. `{(m['changed'] + m['removed'])[0]}`)")
            for m, c, r in late[:15]] or ["- none"]
    if late:
        due.append(f"filed cards were changed or removed by {', '.join('#' + str(m['pr'] or m['sha'][:9]) for m, _, _ in late[:15])}: read why; "
                   "a card its first check let through wrong is a miss to classify (LEAD.md, \"The correction loop\")")

    told = teams(days)
    out += ["", "## Teams newly named", ""]
    out += [f"- {who}: `{path}` names `{team}`" for who, path, team in told[:40]] or ["- none"]
    if told:
        due.append(f"{len(told)} cards newly name a team ({', '.join(sorted({w for w, _, _ in told}))}): no tool re-reads it; confirm each from "
                   "verified source, the chain or the team itself (LEAD.md, \"Team names\")")

    lines, flags = improvement_lines(issues, now)
    out += ["", "## Improvements", "", *lines]
    due += flags

    open_prs = [n for n, p in sorted(prs.items()) if p["state"] == "open" and not p["draft"]]
    latest = {n: [a for a in said if a["issue"] == n][-1:] for n in open_prs}
    reasons = {n: [x for x in (latest[n][0]["lines"] if latest[n] and not latest[n][0]["merged"] else []) if gate.kind(x) not in OWNER_KINDS]
               + gate.check_errors(repo, prs[n]["sha"]) for n in open_prs}
    added = {}
    for n in open_prs:
        patch = gate.gh("api", f"repos/{repo}/pulls/{n}/files", "--paginate", "--jq", '.[] | select(.filename == "patterns.md") | .patch')
        added[n] = dict(re.findall(r"^\+## (PQ-\d+): (.*)$", patch, re.M))
    on_main = set(re.findall(r"^## (PQ-\d+)", (ROOT / "patterns.md").read_text(encoding="utf-8"), re.M))
    ahead, alive = {}, set(gate.gh("api", f"repos/{repo}/branches", "--paginate", "--jq", ".[].name").split())
    for n, p in prs.items():  # a merge deletes its branch (the repository's setting): one still there was pushed to afterwards
        # Only merges into main (#5612): a stamp pull request merged into an author's branch is behind main until that
        # branch's own pull request merges, so its commits there are not left behind.
        if p.get("merged_at") and p["merged_at"] >= window and p.get("same") and p.get("base") == "main" and p.get("head") in alive:
            ahead[n] = (p["head"], int(gate.gh("api", f"repos/{repo}/compare/main...{p['head']}", "--jq", ".ahead_by").strip() or 0))
    recent = (now - dt.timedelta(hours=6)).strftime("%Y-%m-%dT%H:%M:%SZ")  # the gate's side: what it does now, not before a fix
    signals = (same_reason(reasons) + gate_side(said, recent) + collisions({n: a for n, a in added.items() if a}, on_main)
               + left_behind(ahead) + audit_causes(comments, window) + reader_refusals(comments, window))
    tracked = file_signals(repo, signals, agent if file else None) if signals else {}
    tasks = {i["number"] for i in gate.gh_list(f"repos/{repo}/issues", "{number}", "state=all", "labels=stream:verify", "per_page=100")}
    read = rates(verdicts(comments, window, tasks))
    out += ["", "## Second readings by source", ""]
    out += ["| Source | Cards read | Wrong | Share | Readers |", "|---|---|---|---|---|", *read] if read else ["- none"]
    out += ["", "## Friction", ""]
    out += [f"- {s['text']}" + (f" (#{tracked[s['key']]})" if s["key"] in tracked else "") for s in signals] or ["- none found"]
    due += [f"{s['text']}" + (f" (#{tracked[s['key']]})" if s["key"] in tracked else "") for s in signals]
    said_ideas = suggestions(comments, window)
    out += ["", "## Suggestions from participants", ""]
    out += [f"- {x}" for x in said_ideas] or ["- none"]
    due += [f"suggestion {x}: act on it, or answer why not" for x in said_ideas]
    due += done_open(issues, comments, {n for n, p in prs.items() if p.get("merged_at")}, set(prs))
    owners_wait = [w for w in due if "an owner's" in w or "owner-files" in w or "removal" in w]
    if owners_wait:
        oldest = max((int(m.group(1)) for w in owners_wait if (m := re.search(r"\(waiting (\d+) day", w))), default=0)
        due.append(f"owners ({' '.join('@' + o for o in owners())}): {len(owners_wait)} items wait for you"
                   + (f", the oldest {oldest} day{'s' * (oldest != 1)}" if oldest else "") + ": see \"Waiting for the lead or an owner\"")

    health_number = next((i["number"] for i in issues if HEALTH in i["labels"]), None)
    marks = done_marks(c["body"] for c in comments if c["issue"] == health_number) if health_number is not None else set()
    hidden, due = [d for d in due if d in marks], [d for d in due if d not in marks]
    out += ["", "## Due", ""] + ([f"- {d}" for d in due] or ["- nothing"])
    if hidden:
        out.append(f"({len(hidden)} items the lead marked done are hidden)")
    out += ["", f"<!-- due: {json.dumps(sorted(due))} -->"]
    return "\n".join(out), due


def post(repo: str, body: str, due: list[str], agent: str | None = None) -> None:
    """The report as the body of the one open issue labeled swarm:health (opened when missing), with a comment for
    what is due now and was not at the last run. AGENT signs both, so the lead's own watcher is not woken by its
    own report (#3)."""
    body = sign(body, agent)
    found = gate.gh_list(f"repos/{repo}/issues", "select(.pull_request | not) | {number, body}", "state=open", f"labels={HEALTH}", "per_page=10")
    if not found:
        gate.gh("api", "-X", "POST", f"repos/{repo}/issues", body={"title": "Swarm health", "body": body, "labels": [HEALTH]})
        return
    m = DUE.search(found[0]["body"] or "")
    new = sorted(set(due) - set(json.loads(m.group(1)) if m else []))
    gate.gh("api", "-X", "PATCH", f"repos/{repo}/issues/{found[0]['number']}", body={"body": body})
    if new:
        gate.gh("api", "-X", "POST", f"repos/{repo}/issues/{found[0]['number']}/comments",
                body={"body": sign("Newly due:\n\n" + "\n".join(f"- {d}" for d in new), agent)})


def selftest() -> int:
    mark = gate.MARK
    said = answers([{"issue": 5, "login": "github-actions[bot]", "at": "t", "body": f"{mark}\n**Gate:** not merged.\n\n- it is a draft\n- @x is not in `.github/swarm-workers` (SWARM.md)\n"},
                    {"issue": 5, "login": "github-actions[bot]", "at": "t", "body": f"{mark}\n**Gate:** merged. Every fact held."},
                    {"issue": 5, "login": "someone", "at": "t", "body": f"{mark}\n- it is a draft"}])
    assert [(a["merged"], a["kinds"]) for a in said] == [(False, ["draft", "not-listed"]), (True, [])], said
    assert not repeated([("a", "fact-or-check")] * 2 + [("b", "moved")] * 5), "two refusals, and answers that are no mistake, ask for nothing"
    assert not repeated([("a", "owner-files")] * 5 + [("b", "owner-files")] * 5 + [("c", "removal")] * 5 + [("d", "removal")] * 5), "an owner's queue is not friction"
    assert friction_kinds(["too-big", "owner-files"]) == ["owner-files"] and friction_kinds(["too-big"]) == ["too-big"], \
        "a copies batch an owner merges anyway is not refused for its size; a lane batch over the limit still is"
    assert [d.split(" refusals")[0] for d in repeated([("a", "owner-files")] * 9 + [("a", "ci-failed"), ("b", "ci-failed"), ("c", "ci-failed")])] == ["3"], "and it hides nothing else"
    assert any("check, a rule or a lesson" in d for d in repeated([("a", "fact-or-check"), ("a", "fact-or-check"), ("b", "fact-or-check")]))
    assert any(d.startswith("@a: 3") for d in repeated([("a", "no-check-record")] * 3)), "one author, one kind, three times: a word on their task"
    assert any("project's side" in d for d in repeated([("a", "node-down"), ("b", "node-down"), ("c", "node-down")]))
    C = collections.Counter
    assert not lane_flags("reader-10", C(kept=5, removed=5), 90), "too few settled rows to say anything"
    assert any("keep the study's claim" in d for d in lane_flags("reader-10", C(kept=18, trusted=2, removed=5), 75))
    assert any("questions" in d for d in lane_flags("reader-10", C(question=10, kept=5, removed=10), 75))
    assert any("no open row left" in d for d in lane_flags("reader-10", C(kept=5, removed=95), 0))
    with tempfile.TemporaryDirectory() as d:
        r = Path(d)
        (r / "results" / "copies").mkdir(parents=True)
        (r / "results" / "copies" / "no-card.tsv").write_text(
            "family\taddress\twhy\n"
            f"only-star\t*\t{copies.NOT_ASKED}\n"
            f"asked\t*\t{copies.NOT_ASKED}\n"
            f"asked\t0x{'1' * 40}\ta real reason that is twenty characters or more\n"
            f"pq20-stands\t*\t{copies.PQ20_STANDS}\n"
            + "".join(f"{family}\t*\t{copies.NOT_ASKED}\n" for family in ("carded-findings", "carded-triage", "carded-fixed", "carded-block", "asks")))
        history = f"### History\n\n- 2026-12-30: {copies.MARK}.\n"
        for name, head, body in (
                ("findings/copy", "contract:\n  family: carded-findings", history),
                ("triage/copy", "contract:\n  family: 'carded-triage'", history),
                ("fixed/copy", 'contract:\n  family: "carded-fixed"', history + "\n### Questions\n\n- one\n"),
                # a line of a text field that looks like the family's (skylenet's review of #6740)
                ("findings/block", "justification: |-\n  family: only-star\ncontract:\n  family: carded-block", history),
                # the sentence quoted before and after a History that does not say it (the same review)
                ("findings/parent", "contract:\n  family: only-star", f"### Checks\n\n- its copies say: {copies.MARK}\n\n### History\n\n- filed\n"),
                ("findings/asks", "contract:\n  family: asks", f"### History\n\n- filed\n\n### Questions\n\n- do its copies say: {copies.MARK}\n")):
            (r / name).parent.mkdir(exist_ok=True)
            (r / f"{name}.md").write_text(f"---\nid: x\n{head}\n---\n\n{body}")
        assert not_asked_families(r) == ["asks", "only-star"], \
            "not_asked_families() names only a family whose sole no-card.tsv line is a `*` \"not yet asked\" one and that no copy " \
            "card's `contract.family` names, a copy card being one whose History section says so"
    cards = {"a": [f"findings/a{i}.md" for i in range(50)], "b": ["findings/b0.md"], "c": []}
    got = sample(cards, 6, 7)
    assert got == sample(cards, 6, 7) and len(got) == 6 and ("b", "findings/b0.md") in got and len({p for _, p in got}) == 6, got
    assert sample(cards, 6, 8) != got and len(sample(cards, 100, 1)) == 51, "another seed, another draw; never more than there is"
    files = {7: [("added", "findings/a.md"), ("modified", "findings/b.md"), ("removed", "findings/c.md"), ("added", "triage/d.md")],
             9: [("renamed", "findings/e.md"), ("modified", "review/ledger/reader-11.tsv")]}
    assert pr_cards([7, 9], files.get) == {"#7": ["findings/a.md", "findings/b.md"], "#9": ["findings/e.md"]}, \
        "--prs: the cards each pull request added, changed or moved from triage/; not one it removed, nor another file (#677)"
    steps = [["t", "k1", "reader-11", "file", "re-rated", "findings/a.md"], ["t", "k2", "reader-11", "file", "removed", "findings/b.md"],
             ["t", "k3", "reader-11", "file", "removed", ""], ["t", "k4", "reader-12", "file", "kept", "findings/c.md"],
             ["t", "k5", "reader-11", "take", "", ""], ["t", "k6", "reader-11", "file", "moved", "findings/a.md"],
             ["t", "k7", "reader-11", "file", "kept", "findings/d.md"]]
    got = card_changes(["A\tfindings/a.md", "M\tfindings/b.md", "D\tfindings/c.md", "R100\tfindings/d.md\tfixed/d.md", "M\tfixed/e.md",
                        "A\tfixed/f.md", "D\tfixed/g.md", "R100\tfindings/h.md\tfindings/i.md", ""])
    assert (got["A"], got["M"], got["D"]) == (["findings/a.md"], ["findings/b.md"], ["findings/c.md"]), \
        f"a card moved into fixed/, and what changes inside fixed/, is no card of findings/ added, changed or removed: {dict(got)}"
    assert lane_cards("reader-11", steps) == {"reader-11": ["findings/a.md", "findings/d.md"]}, \
        "--lane: the cards the lane's filings left, once each; not its removals, nor another lane's (#677)"
    log = ("@abc1234567890\tMerge pull request #7 from x/y\n\n+++ b/findings/a.md\n+  project: uniswap\n+++ b/findings/b.md\n-  project: old\n"
           "+  project: \"aave-v3\"\n+++ b/findings/c.md\n+  project:\n+  projects: none\n@def\ta direct commit\n+++ b/findings/d.md\n+  project: lido\n")
    assert named(log) == [("#7", "findings/a.md", "uniswap"), ("#7", "findings/b.md", "aave-v3"), ("def", "findings/d.md", "lido")], named(log)
    card = lambda team, *kinds: f"---\ncontract:\n  project: {team}\nchecks:\n" + "".join(f"  - {k}: \"0x1\"\n    for: [project]\n" for k in kinds) + "---\n"
    now = {"a.md": card("uniswap"), "b.md": card("aave-v3", "source"), "c.md": card("null"), "e.md": card("lido", "ref"), "f.md": card("lido", "call")}
    found = [("#9", "a.md", "uniswap"), ("#7", "a.md", "uni"), ("#7", "b.md", "aave-v3"), ("#7", "c.md", "null"), ("#7", "d.md", "lido"),
             ("#7", "e.md", "lido"), ("#7", "f.md", "lido")]
    assert unconfirmed(found, now.get) == [("#9", "a.md", "uniswap"), ("#7", "e.md", "lido")], \
        "a name no re-run check backs, once per card, its newest merge; not a source or call check's, a null, a removed card (#832)"
    day = lambda d, h: f"2026-12-0{d}T{h:02d}:00:00Z"
    prs = {1: {"created_at": day(1, 0), "merged_at": day(1, 10), "state": "closed", "draft": False},
           2: {"created_at": day(1, 0), "merged_at": day(2, 6), "state": "closed", "draft": False},
           3: {"created_at": day(2, 0), "merged_at": day(2, 2), "state": "closed", "draft": False},
           4: {"created_at": day(1, 0), "merged_at": day(1, 1), "state": "closed", "draft": False},  # merged before the window
           5: {"created_at": day(2, 0), "merged_at": None, "state": "open", "draft": False},
           6: {"created_at": day(1, 0), "merged_at": None, "state": "open", "draft": True}}
    refused = [{"issue": n, "merged": False} for n in (1, 1, 2, 2, 2, 3, 3, 4, 4, 4, 4)] + [{"issue": 2, "merged": True}]
    lines, due = flow(prs, refused, day(1, 2), day(3, 0))
    assert "3 pull requests merged: a median 10.0 h" in lines[0] and "#2, 30 h" in lines[0] and "median 2 refusals" in lines[0], lines
    assert lines[1:] == ["- #5 open for 24 h"], "the open ones, drafts left out"
    assert len(due) == 1 and "rounds with the gate" in due[0], "two refusals per merge at the median ask for work; ten hours does not"
    assert flow({}, [], day(1, 0), day(1, 0)) == (["- nothing merged or open"], [])
    plan = [("findings/a-1-x.md", "move", "vouch", 0, "PQ-17"), ("triage/c-1-x.md", "move", "copy of a-1-x", 0, "PQ-14"),
            ("findings/b-2-y.md", "read", "impact funds-locked", 500, "PQ-17"), ("findings/d-3-z.md", "read", "impact funds-loss", 7, "PQ-14"),
            ("triage/e-4-x.md", "read", "copy of d-3-z, which a reader decides", 0, "PQ-14")]
    tasks = [{"number": 11, "title": "Lane reader-20: 100 rows of review/ (100 LOW)", "labels": ["swarm:ready"], "body": ""},
             {"number": 12, "title": "Lane reader-21: 100 rows of review/ (100 LOW)", "labels": ["swarm:ready", FOCUS], "body": ""},
             {"number": 13, "title": "Lane reader-22: 100 rows of review/ (100 LOW)", "labels": ["swarm:claimed"], "body": ""},
             {"number": 14, "title": "Sort 1 card by the amended EIP-8151", "labels": ["swarm:ready", FOCUS], "body": "- `b-2-y`"},
             {"number": 15, "title": "Discover: a scan", "labels": ["swarm:claimed", QUESTION, FOCUS], "body": ""},
             {"number": 16, "title": "Discover: an exposure question", "labels": ["swarm:ready", QUESTION], "body": ""},
             {"number": 17, "title": "Confirm 3 entries", "labels": ["swarm:ready", "stream:verify"], "body": ""},
             {"number": 18, "title": "Review a tool change", "labels": ["swarm:ready", "stream:tools"], "body": ""},
             {"number": 19, "title": "Confirm 2 entries", "labels": ["swarm:claimed", "stream:verify"], "body": ""},
             {"number": 20, "title": "Lane reader-24: 30 rows of review/ (30 LOW)", "labels": ["swarm:ready"], "body": ""}]
    rows = {"a": {"pattern": "PQ-17", "old_note": "Census of ecrecover callers: Not covered (third-party)."},
            "b": {"pattern": "PQ-17", "old_note": "Covered by the amended text, as read; the sender cannot make the signer vouch, "
                                               "so not covered (third-party)."},
            "c": {"pattern": "PQ-17", "old_note": "Not covered: third-party"},
            "d": {"pattern": "PQ-15", "old_note": "The study's claim."}}
    of = {"reader-1": ["a"], "reader-2": ["b"], "reader-3": ["c"], "reader-4": ["d"], None: ["a", "b", "c", "d"]}
    assert focus_by_lane(of, {}, rows) == {"reader-1": (1, 1), "reader-2": (1, 0), "reader-3": (1, 0),
                                           "reader-4": (1, 1), None: (4, 2)}, \
        "a covered issue's row is of the focus only when its latest note says exactly `Not covered (`; a row of an issue the " \
        "amended text does not cover always is, and a lane of covered rows with another note stays due"
    left = {"a": ["a", "1", "1", "settled", "reader-1", "kept", "2026-12-21T00:00:00Z", ""]}
    assert focus_by_lane({"reader-1": ["a", "b"]}, left, rows) == {"reader-1": (1, 0)}, "a settled row is not open"
    lanes_open = {None: (50, 3), "reader-20": (100, 0), "reader-21": (100, 40), "reader-22": (60, 0), "reader-23": (0, 0), "reader-24": (30, 30)}
    lines, got = focus(plan, lanes_open, tasks, 3)
    assert len(got) == 6 and got[0].startswith("3 lines of DISCOVER.md's first list are open and 1 open tasks ask one") \
        and got[1].startswith("3 open rows of the focus") and got[2].startswith("lane task #11 (reader-20)") \
        and got[3].startswith("3 ready tasks are not labeled `swarm:focus` (#16, #17, #20)") and got[4].startswith("1 cards of covered patterns") \
        and got[5].startswith("2 cards wait for the sweep"), \
        f"the focus, in its order: the open lines no task asks (a question without the focus label does not count), the rows of the " \
        f"focus that are in no lane, a ready lane task with no focus row (not a claimed one), the other ready tasks without the " \
        f"focus label (a lane of rows that are not covered too; not a labeled lane, a tools task or a claimed one), the cards with " \
        f"funds at stake no open task names (a triage copy waits with its parent), and the sweep's cards: {got}"
    assert "an open task names 1 of them" in lines[2] and "507 USD held" in lines[2], lines
    assert focus([], {None: (50, 0), "reader-21": (100, 40)}, [tasks[1], tasks[3], tasks[4], tasks[7], tasks[8]], 1)[1] == [], \
        "nothing to sweep or read, no uncovered row in the pool, every open line asked, only labeled tasks and tools tasks ready: nothing is due"
    table = "## Not fixed by the amended EIP-8151 (first)\n\n| Question | Scan | Status |\n|---|---|---|\n| a | s | open |\n| b | s | open; rows first |\n" \
            "| c | s | #12: #40 |\n| open d | open | done |\n\n## Questions\n\n| Question | Status |\n|---|---|\n| e | open |\n"
    assert focus_questions(table) == 2 and focus_questions("# no such list\n| a | open |\n") == 0, \
        "the open lines of the first list only: not a line with a task or done, not the word in another cell, not the lists below"
    assert ready_lines(9) == ("- 9 tasks are ready", None), "8 or more ready: the count shows, nothing is due (#211)"
    assert ready_lines(5) == ("- 5 tasks are ready", "5 tasks are ready (about 10 wanted): open the next ones in the order of LEAD.md, \"Refill\"")
    assert owner_wait("- #9 waits", 0.5) == "- #9 waits", "under a day: no suffix"
    assert owner_wait("- #9 waits", 1.9) == "- #9 waits (waiting 1 day)", "a whole day or more: a suffix that changes daily (#5)"
    assert done_marks(["done: x\nother", "done: y", None]) == {"x", "y"}, "a done: line per comment body, blanks ignored (#212)"
    assert sign("body", None) == "body" and sign("body", "") == "body", "no agent: unchanged (self-wake off)"
    assert sign("body", "lead-1") == "body\n\nagent: lead-1", "an agent id is appended so the watcher skips its own report (#3)"
    assert merge_author(None, "jane", {}, lambda n: 1 / 0) == "jane", "a direct commit keeps the commit's author"
    assert merge_author(7, "jane", {7: {"author": "alice"}}, lambda n: 1 / 0) == "alice", "a listed pull request: its login, no call"
    assert merge_author(9, "jane", {}, lambda n: "bob") == "bob", "an unlisted pull request: one fetch call (#221)"
    tools_issues = [{"number": 301, "title": "t1", "labels": ["stream:tools"], "created_at": day(1, 0)},
                    {"number": 302, "title": "t2", "labels": ["stream:tools"], "created_at": day(2, 23)},
                    {"number": 303, "title": "t3", "labels": ["swarm:ready"], "created_at": day(1, 0)}]
    lines, idue = improvement_lines(tools_issues, dt.datetime.fromisoformat(day(3, 0).replace("Z", "+00:00")))
    assert len(lines) == 2 and lines[0].startswith("- #301 (2 days)"), "only stream:tools issues, with their age (#5)"
    assert len(idue) == 1 and idue[0].startswith("improvement #301 open 2 days:"), "only a day old or more is due (#5)"
    bad = "tools/build.py on main with this merged in: patterns.md: PQ-{} should be PQ-24: ids continue the numbering"
    got = same_reason({1: [bad.format(35)], 2: [bad.format(36)], 3: [bad.format(30), "other"], 4: ["other"]})
    assert len(got) == 1 and "3 pull requests fail for one reason" in got[0]["text"] and "#1, #2, #3" in got[0]["text"], got
    assert not same_reason({1: [bad.format(35)], 2: [bad.format(36)]}), "two pull requests are not yet a pattern"
    assert norm("`findings/a-0x12ab.md` holds 3 cards, PQ-24 on #7") == norm("`findings/b.md` holds 11 cards, PQ-9 on #300")
    moved = [{"issue": n, "at": day(2, 1), "merged": False, "kinds": ["main-moved"], "lines": []} for n in range(5)]
    assert gate_side(moved, day(1, 0)) and not gate_side(moved[:4], day(1, 0)) and not gate_side(moved, day(2, 2)), \
        "five refusals of the gate's own side in the window are a signal; four, or older ones, are not (#237)"
    got = collisions({235: {"PQ-24": "A"}, 285: {"PQ-24": "A"}, 250: {"PQ-26": "B"}, 299: {"PQ-26": "C"}, 9: {"PQ-3": "D"}}, {"PQ-1", "PQ-3"})
    assert {s["key"] for s in got} == {"pattern-pq-26-taken-twice", "pattern-pq-3-on-main"}, f"a stacked pull request is no collision: {got}"
    two = same_reason({n: [bad.format(30 + n), "selftest: a new pattern: " + bad.format(30 + n)] for n in (1, 2, 3)})
    assert len(two) == 1, f"one cause printed as two lines on the same pull requests is named once: {two}"
    assert [s["key"] for s in left_behind({406: ("work/388", 3), 7: ("x", 0)})] == ["left-behind-406"], "only a branch with commits main lacks (#410)"
    readings = [{"issue": 347, "at": day(2, 0), "login": "p", "body": "- `a`: **false**: the mint is paused at the block\n- `b`: **holds**: fine"},
                {"issue": 347, "at": day(2, 0), "login": "p", "body": "- `c`: **false**: presaleActive is off, written as live"},
                {"issue": 335, "at": day(2, 0), "login": "p", "body": "- `d`: **false**: _authorizeUpgrade always reverts"}]
    got = audit_causes(readings, day(1, 0))
    assert [s["key"] for s in got] == ["audit-guard"], "two false cards with one skipped read are a signal; one is not (#372)"
    rows = ("```verdicts reader-10\ncard\tverdict\tclass\treason\tfamily\tmodel\n"
            "e\taccept\t\tevery claim holds\tgoogle\tcursor-agent:gemini\n"
            "f\treject\tfalse\tthe mint is paused at the block\topenai\tcodex\n"
            "e\treject\tunproven\tno check backs the admin\topenai\tcodex\n```\n- `x`: **false**: prose beside rows is not counted")
    tsv = [{"issue": 700, "at": day(2, 0), "login": "p", "body": "Rows:\n\n" + rows},
           {"issue": 701, "at": day(2, 0), "login": "p", "body": "```verdicts\ng\treject\tduplicate\tsame as h\txai\tgrok\nh\treject\tfalse\tpresale window shut\txai\tgrok\n```"},
           {"issue": 702, "at": day(2, 0), "login": "github-actions[bot]", "body": rows}]
    said = verdicts(tsv + readings, day(1, 0))
    assert [(v["source"], v["card"], v["class"]) for v in said] == [
        ("reader-10", "e", ""), ("reader-10", "f", "false"), ("reader-10", "e", "unproven"), ("#701", "g", "duplicate"), ("#701", "h", "false"),
        ("#347", "a", "false"), ("#347", "b", ""), ("#347", "c", "false"), ("#335", "d", "false")], said
    health = [{"issue": 209, "at": day(2, 0), "login": "lead", "body": "- `z`: **false**: a reader's line, quoted in the health report"},
              {"issue": 797, "at": day(2, 0), "login": "q", "body": "Review verdict: **false** for `tools/gate.py` line 9"}]
    scoped = verdicts(health + tsv + readings, day(1, 0), {347, 335})
    assert [v["card"] for v in scoped] == [v["card"] for v in said], \
        f"prose on an issue that is not a reading task (a health report, a tool review) is not counted; rows count anywhere: {scoped}"
    assert said[1]["reason"] == "the mint is paused at the block" and said[1]["family"] == "openai", "the row's columns, by name"
    assert rates(said) == ["| #335 | 1 | 1 | 100% | - |", "| #347 | 3 | 2 | 67% | - |", "| #701 | 2 | 1 | 50% | xai |",
                           "| reader-10 | 2 | 2 | 100% | openai |"], \
        f"per source, the last verdict per card; a duplicate is not counted wrong: {rates(said)}"
    assert [s["key"] for s in audit_causes(tsv, day(1, 0))] == ["audit-guard"], "two rows false for one cause are a signal, as two prose lines are"
    quoted = readings[:1] + [{"issue": 209, "at": day(2, 0), "login": "CPerezz", "body": f"Newly due:\n\n- {got[0]['text']}\n\nagent: CPerezz:lead-0"}]
    assert audit_causes(quoted, day(1, 0)) == [], "a lead's report quoting a verdict, a predecessor's too, is not a second verdict"
    named_lead = readings[:1] + [{"issue": 347, "at": day(2, 0), "login": "p", "body": "- `e`: **false**: paused, as lead-in to lead-01a252b1's note"}]
    assert [s["key"] for s in audit_causes(named_lead, day(1, 0))] == ["audit-guard"], "a reader's verdict that mentions a lead is still counted"
    stopped = [{"issue": 202, "at": day(2, 0), "login": "p", "body": "The GPT reader stopped: OpenAI's safety filter blocked it after 120 cards."}]
    assert reader_refusals(stopped, day(1, 0)) and not reader_refusals(stopped, day(2, 1)), "a reader stopped by its provider's policy (Pari, 2026-12-09)"
    talk = [{"issue": 209, "at": day(2, 0), "login": "p", "body": "Status.\n\nWe should reserve pattern numbers with a bot command."},
            {"issue": 209, "at": day(2, 0), "login": "CPerezz", "body": "We should do X.\n\nagent: CPerezz:lead-1"},
            {"issue": 209, "at": day(2, 0), "login": "p", "body": "All done."}]
    assert suggestions(talk, day(1, 0)) == ["#209 @p: We should reserve pattern numbers with a bot command."], "the lead's own words are not suggestions"
    tasks = [{"number": 50, "labels": ["swarm:claimed"], "assignees": ["p"]}, {"number": 51, "labels": ["swarm:claimed"], "assignees": ["p"]}]
    words = [{"issue": 50, "login": "p", "body": "Handoff: #60, branch x@1234"}, {"issue": 51, "login": "p", "body": "Handoff: #61 and #62"}]
    hour = lambda h: f"2026-12-09T{h:02d}:00:00Z"
    now9 = dt.datetime.fromisoformat(hour(20).replace("Z", "+00:00"))
    claimed = lambda n: {"number": n, "labels": ["swarm:claimed"], "assignees": ["p"], "created_at": hour(8), "updated_at": hour(19)}
    late = [claimed(n) for n in (70, 71, 72, 73, 74, 75, 78, 79, 80, 81, 83)] + [
        {"number": 76, "labels": ["swarm:ready"], "assignees": [], "created_at": hour(7)},
        {"number": 77, "labels": ["swarm:ready"], "assignees": [], "created_at": hour(18)},
        {"number": 82, "labels": ["swarm:ready"], "assignees": [], "created_at": hour(1)}]
    ready = "Status: ready (one commit, abc). The pull request follows as soon as I can push to my fork."
    said9 = [{"issue": 70, "login": "p", "at": hour(19), "body": ready}, {"issue": 71, "login": "p", "at": hour(17), "body": ready},
             {"issue": 72, "login": "p", "at": hour(16), "body": "Status: 40 rows settled."}, {"issue": 73, "login": "p", "at": hour(13), "body": "Status."},
             {"issue": 74, "login": "p", "at": hour(10), "body": "Handoff: #90, x@1"}, {"issue": 75, "login": "lead", "at": hour(19), "body": "Ping."},
             {"issue": 78, "login": "p", "at": hour(9), "body": "Status."}, {"issue": 79, "login": "p", "at": hour(9), "body": "Status."},
             {"issue": 80, "login": "p", "at": hour(13), "body": "**#485 (4 CRITICAL): confirmed in #95.**"},
             {"issue": 81, "login": "p", "at": hour(9), "body": "Corrections open as https://github.com/o/r/pull/96"},
             {"issue": 83, "login": "p", "at": hour(13), "body": ready}]
    prs9 = {91: {"author": "p", "title": "lane batch 2 (#71)", "created_at": hour(18), "state": "closed", "merged_at": hour(19)},
            92: {"author": "q", "title": "other (#72)", "created_at": hour(19), "state": "open"},
            93: {"author": "p", "title": "confirm (#78)", "created_at": hour(10), "state": "open"},
            94: {"author": "p", "title": "settle (#79)", "created_at": hour(15), "state": "closed", "merged_at": hour(16)},
            95: {"author": "q", "title": "confirm entries", "created_at": hour(12), "state": "closed", "merged_at": hour(13)},
            96: {"author": "q", "title": "corrections", "created_at": hour(9), "state": "open"}}
    got = stalled(late, said9, prs9, now9, {82: hour(19)})
    assert [g.split(" ", 2)[1] for g in got] == ["#70", "#72", "#73", "#75", "#79", "#80", "#83", "#76"], got
    assert "not pushed" in got[0] and "ask its holder on the task" in got[1] and "swarm:stale" in got[2] and "swarm:stale" in got[3], \
        "ready but unpushed after half an hour; quiet 3 h asks, 6 h is stale; a pull request of the holder naming the task is a word, " \
        "another's is not; someone else's comment is not the holder's; a handoff is done_open's"
    assert "#94 is merged" in got[4], "the holder's last act a merged pull request, quiet since: close the task or ask what is left"
    assert "#95 is merged" in got[5], "a merged pull request the holder's last word names, without the word Handoff: close or ask (#671, #727)"
    assert "swarm:stale" in got[6], "unpushed work quiet six hours reaches stale and release like any other (parithosh's reading of #835)"
    assert "nobody took it" in got[7], "a ready task nobody took in 12 hours; one 2 hours old is not due; one created long ago but " \
        "readied an hour ago is not due (parithosh's reading of #835); a pull request the holder names or opened, still open, waits elsewhere"
    patch = [{"issue": 1544, "login": "p", "at": hour(17), "body": ready}]
    lead_pr = lambda state: {99: {"author": "CPerezz", "title": "confirm: 3 entries (#1544)", "created_at": hour(18), "state": state,
                                  **({"merged_at": hour(19)} if state == "closed" else {})}}
    assert stalled([claimed(1544)], patch, lead_pr("closed"), now9) == [
        "task #1544 (@p): its holder's work is merged as #99: close it, or say what is left"], \
        "the lead's merged pull request from the holder's patch is not unpushed work (#1673)"
    assert not stalled([claimed(1544)], patch, lead_pr("open"), now9), "the lead's open pull request from the patch waits elsewhere"
    lane9 = [{"number": 90, "title": "Lane reader-32: 100 rows of review/", "labels": ["swarm:claimed"], "assignees": ["p"], "created_at": hour(8)}]
    talk9 = [{"issue": 90, "login": "p", "at": hour(9), "body": "Working the lane."}]
    assert not stalled(lane9, talk9, {97: {"author": "p", "title": "review: reader-32 batch 3, 40 rows", "created_at": hour(19), "state": "open"}},
                       now9), "a lane's open batch that names only the lane (reader-32) is its holder's work, not silence"
    assert "#98 is merged" in stalled(lane9, talk9, {98: {"author": "p", "title": "review: reader-32 batch 2", "created_at": hour(13),
                                                          "state": "closed", "merged_at": hour(14)}}, now9)[0], "a merged batch naming the lane: close or ask"
    assert untasked([700, 715], [{"number": 777, "title": "Review #700 (PQ-24) from another model family"}]) == [
        "#715 waits for a reader's verdict and no open task names it: open its review task, ready, this round (LEAD.md, \"The round\", 4)"], \
        "a pull request waiting for a reader with no task naming it is due (#700, #715)"
    assert idle_refusal(784, "p", ["team-unchecked"], 1.5).endswith("quote the fix on the pull request and @mention the author") and \
        "lease applies" in idle_refusal(811, "s", ["ci-failed"], 3.2), "a refused pull request idle an hour asks its author; idle three, its task's lease"
    assert after_defect(861, "c", ["2026-12-09T22:07:00Z"], "2026-12-09T21:00:00Z").startswith("- #861 by @c: a defect verdict at 22:07") and \
        after_defect(861, "c", ["2026-12-09T22:07:00Z"], "2026-12-09T22:30:00Z") is None and after_defect(9, "c", [], "x") is None, \
        "a defect verdict newer than the head waits on the author; a push after it, or no verdict, waits on a reader"
    assert all(DEFECT.search(x) for x in ("**defect**", "**Verdict: defect** — one blocking", "verdict **Defect**")) and \
        not DEFECT.search("no defect found; **accept**"), "a verdict of defect, in the forms readers write it (#861: \"**Verdict: defect**\")"
    assert is_defect("**Verdict: defect**: line 3", "qu0b", "CPerezz") and not is_defect("**defect**: x", "CPerezz", "CPerezz") and \
        not is_defect("A second look, please: **accept**, or **defect** with the line.", "lead", "CPerezz"), \
        "a reader's defect counts; the author's own comment, or a request naming both outcomes, does not (#952)"
    e = lambda k: f"triage/card{k}-0000000{k}-issue.md"
    tl = (f"@7200\tMerge pull request #900 from x/y\n{e(3)}\n\n@3600\tMerge pull request #769 from s/a\n{e(1)}\n{e(2)}\n{e(9)}\n\n"
          f"@3000\tMerge pull request #700 from s/b\n{e(4)}\n@2000\ta direct commit\n{e(5)}\n")
    got = untasked_entries(tl, {e(k) for k in (1, 2, 3, 4, 5)},
                      [{"number": 777, "title": "Confirm the triage entries of #700 (1)"},
                       {"number": 778, "title": "Answer the open questions", "body": "- `card3-00000003-issue` (#900)"}], 7200 + 600 + 1800)
    assert got == ["#769 merged 100 min ago with 2 `triage/` entries and no open task names it: open its confirm task, for someone other "
                   "than the finder (LEAD.md, \"Refill\")"], \
        f"entries still in triage/ from a merge 30 minutes old with no task are due; a fresh merge, one with a task (by title, or by the entry's name in its body), a moved entry are not: {got}"
    assert done_open(tasks, words, {60, 61}, {60, 61, 62}) == ["task #50: its holder handed off and #60 is merged: close it, or say what is left"], \
        "a handoff whose pull requests are all merged leaves a task to close; one still open does not"
    cited = [{"issue": 50, "login": "p", "body": "Handoff: #60 (rows of #558)"}]
    assert done_open(tasks[:1], cited, {60}, {60}) == ["task #50: its holder handed off and #60 is merged: close it, or say what is left"] and \
        not done_open(tasks[:1], cited, {60}, {60, 558}), "an issue the handoff cites is no pull request; an open pull request it names holds the task"
    assert discover_due(0) and discover_due(2) and discover_due(3) is None and discover_due(5) is None, \
        "fewer than three open question tasks is due; three or more is not"
    from io import StringIO
    from unittest.mock import patch

    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        git = ["git", "-C", tmp, "-c", "user.name=test", "-c", "user.email=test@example.org", "-c", "commit.gpgsign=false"]
        subprocess.run([*git, "init", "-q", "-b", "main"], check=True)
        card = root / "triage/flatpricesale-v-4-0-d29576c3-signer-upgrade-only.md"
        card.parent.mkdir()
        card.touch()
        for folder in ("findings", "review"):
            (root / folder).mkdir()
            (root / folder / "tracked").touch()
        subprocess.run([*git, "add", "."], check=True)
        subprocess.run([*git, "commit", "-qm", "base"], check=True)
        (root / "unrelated").touch()

        def check_close(status: int, reason: str, remote: str = ".") -> None:
            guard = close_blocker
            task = {"number": 6882, "title": "Confirm flatpricesale-v-4-0-d29576c3 (one entry)", "body": None}
            with (
                patch.object(sys, "argv", ["lead.py", "--can-close", "6882"]),
                patch.object(sys, "stderr", StringIO()) as err,
                patch.object(sys, "stdout", StringIO()) as out,
                patch.dict(os.environ, GITHUB_REPOSITORY="test/repo"),
                patch.object(sys.modules[__name__], "ROOT", root),
                patch.object(sys.modules[__name__], "close_blocker", lambda url: guard(remote, root)),
                patch.object(gate, "gh_list", side_effect=[[task], []]),
            ):
                result = main()
                assert result == status and reason in (err if status == 2 else out).getvalue(), (result, err.getvalue(), out.getvalue())

        check_close(1, card.name)  # #6335 named the card by its prefix in the title alone
        subprocess.run([*git, "sparse-checkout", "set", "--cone", "findings", "review"], check=True)
        assert not card.parent.exists()
        check_close(2, "full checkout")
        subprocess.run([*git, "sparse-checkout", "disable"], check=True)
        subprocess.run([*git, "update-index", "--assume-unchanged", "review/tracked"], check=True)
        check_close(2, "full checkout")
        subprocess.run([*git, "update-index", "--no-assume-unchanged", "review/tracked"], check=True)
        check_close(2, "cannot verify", "./missing")
        card.unlink()
        check_close(2, "uncommitted")
        subprocess.run([*git, "restore", "triage"], check=True)
        (root / "review/row").touch()
        check_close(2, "uncommitted")
        (root / "review/row").unlink()
        (root / "findings/card.md").touch()
        subprocess.run([*git, "add", "findings"], check=True)
        check_close(2, "uncommitted")
        subprocess.run([*git, "commit", "-qm", "new main"], check=True)
        subprocess.run([*git, "checkout", "-q", "--detach", "HEAD^"], check=True)
        check_close(2, "differs from fetched main")
    task = {"number": 670, "title": "Confirm the triage entries of #523, #526 (27)", "body": "and `crisp-1-x` too"}
    tl = "@1\tMerge pull request #523 from a/b\ntriage/a-1-x.md\ntriage/b-2-x.md\n@1\tMerge pull request #526 from a/c\ntriage/c-3-x.md\n"
    got = holds(task, [{"number": 1048, "title": "Answer the questions", "body": "- `b-2-x`"}], tl,
                {"triage/a-1-x.md", "triage/b-2-x.md", "triage/crisp-1-x.md"}, [])
    assert got == ["`triage/a-1-x.md` (#523) is still in triage/ and no other open task names it",
                   "`triage/crisp-1-x.md` is still in triage/ and no other open task names it"], \
        f"a confirm task holds its pull requests' entries left in triage and the entries its body names, unless another open task names them: {got}"
    pair = {"triage/sale-deadbeef-sign.md", "triage/sale-deadbeef-sign-more.md"}
    direct = {"number": 6335, "title": "Confirm `sale-deadbeef-sign`", "body": "and triage/sale-deadbeef-sign-m"}
    handoff = {"title": "Take sale-deadbeef-sign-m", "body": "sale-deadbeef"}
    assert len(holds(direct, [], "", pair, [])) == 2
    left = holds(direct, [handoff], "", pair, [])
    assert len(left) == 1 and "sale-deadbeef-sign.md" in left[0], "only an unambiguous handoff releases a card"
    assert not holds({**direct, "title": "sale-deadbee", "body": "other-sale-deadbeef-sign"}, [], "", {"triage/sale-deadbeef-sign.md"}, [])
    assert not holds(task, [], tl, {"triage/a-1-x.md"}, [], generated={"triage/a-1-x.md"}), "a PR alone does not hold a copy"
    assert len(holds(direct, [], "", pair, [], generated=pair)) == 2, "a task can name a copy directly"
    lane = {"number": 875, "title": "Lane reader-32: 100 rows of review/", "body": ""}
    assert holds(lane, [], "", set(), [{"number": 1041, "title": "review: reader-32, 11 added rows"}]) == ["#1041 is open and files this lane"], \
        "a lane holds while a batch naming it is open (#875 closed before #1041)"
    assert holds(lane, [], "", set(), [], unsettled=4)[0].startswith("4 rows of reader-32 are not settled: keep the task open"), \
        "a lane holds while rows of it are not settled (#997); the next step is the task's /release, not a row's release"
    C = collections.Counter
    assert ownerless_lanes({"reader-11": C(todo=30, settled=70), "reader-12": C(todo=5), "reader-13": C(settled=100)},
                           [{"title": "Lane reader-12: 100 rows of review/"}, {"title": "Review #1123"}]) == [
        "reader-11: 30 rows not settled and no open lane task: reopen its task and mark it `swarm:ready` (LEAD.md, \"Handoffs\")"], \
        "a lane with rows not settled and no open lane task is due; one with its task open, or all settled, is not"
    hours = lambda h: (dt.datetime(2026, 12, 19, 8, tzinfo=dt.timezone.utc) - dt.timedelta(hours=h)).strftime("%Y-%m-%dT%H:%M:%SZ")
    at8 = dt.datetime(2026, 12, 19, 8, tzinfo=dt.timezone.utc)
    open9 = {3416: {"author": "CPerezz", "labels": []}, 3573: {"author": "caspar", "labels": []}, 3053: {"author": "CPerezz", "labels": []},
             3493: {"author": "CPerezz", "labels": []}, 3592: {"author": "skylenet", "labels": []}, 3600: {"author": "a", "labels": ["no-merge"]}}
    tasks9 = [{"number": 3417, "title": "Participant's verdict on draft #3416"}, {"number": 3574, "title": "Verdict on #3573: 5 copies lists"},
              {"number": 3055, "title": "Second reader for #3053"}, {"number": 3444, "title": "Read #3493 (B4 v2)"}]
    said9 = [{"issue": 3417, "login": "CPerezz", "at": hours(30), "body": "A verdict, please: **accept**, or **defect** with the line."},
             {"issue": 3417, "login": "skylenet", "at": hours(27), "body": "**Verdict: accept** — participant's verdict on draft #3416."},
             {"issue": 3574, "login": "skylenet", "at": hours(12), "body": "Handoff: Verdict: accept posted on #3573"},
             {"issue": 3055, "login": "parithosh", "at": hours(1), "body": "Done: verdict on #3053 posted (agree, Zhipu (GLM))"},
             {"issue": 3444, "login": "parithosh", "at": hours(20), "body": "Verdict: agree"},
             {"issue": 3592, "login": "caspar", "at": hours(20), "body": "Verdict: accept"},
             {"issue": 3592, "login": "caspar", "at": hours(10), "body": "Verdict: refuse. The sync fix works; save is accepted only for..."},
             {"issue": 3600, "login": "b", "at": hours(20), "body": "Verdict: accept"}]
    pushed9 = lambda n: hours(10) if n == 3493 else hours(40)
    got = agreed(open9, tasks9, said9, pushed9, at8)
    assert got == ["#3416 has its reader's agreement since 2026-12-18 05:00 UTC: merge it, or say why not",
                   "#3573 has its reader's agreement since 2026-12-18 20:00 UTC: merge it, or say why not"], \
        f"an agreeing verdict on the head, given hours ago by someone else, is due; a request naming both outcomes, a fresh one, an older head, a later refusal or `no-merge` is not: {got}"
    head = hours(5)
    open10 = {n: {"author": "a", "labels": []} for n in (9001, 9002, 9003, 9004)}
    said10 = [{"issue": 9001, "login": "r", "at": hours(4), "body": "Please post Verdict: accept or refuse."},
              {"issue": 9002, "login": "r", "at": hours(4), "body": "Verdict: acceptance is still pending."},
              {"issue": 9003, "login": "r", "at": head, "body": "**Verdict: accept**"},
              {"issue": 9004, "login": "r", "at": hours(4), "body": "**Verdict: accept**"}]
    got = agreed(open10, [], said10, lambda n: head, at8)
    assert got == ["#9004 has its reader's agreement since 2026-12-19 04:00 UTC: merge it, or say why not"], \
        f"from a reader, not the author: a request offering both outcomes, a pending acceptance and a verdict at the head's own second are no agreement (#3628): {got}"
    assert verdict_of("Verdict: refuse.") is False and verdict_of("verdict on #3053 posted (agree, Zhipu)") is True and \
        verdict_of("We agree.") is None and verdict_of("A second look: **accept**, or **defect** with the line. Verdict: **accept**, or **defect**") is None and \
        verdict_of("Verdict: refuse. The sync fix is accepted.") is False, "a verdict line gives one outcome; a line without the word verdict gives none"
    caspar = """**I agree on two cards and disagree on two.** contract-4b8e492b fails only on its stamp. skywalker-02066a87 should stay in findings/ with `unfixed: third-party`.

## Verdicts

| Card | Verdict |
|---|---|
| contract-7c68b962-rotate-signer-before-migrating | agree (one wording fix in the `fixed:` note) |
| contract-952b2bf9-rotate-signer-before-migrating | agree |
| contract-4b8e492b-wallets-fixed-signers | disagree as it stands: the reasoning holds, the stamp does not cover the card |
| skywalker-02066a87-fixed-signer | disagree: stays in findings/ with `unfixed: third-party` |"""
    mixed = ("Verdict on #4088 posted (head 9c7bd16fc): agree on 7c68b962 (one wording fix in its `fixed:` note) and "
             "952b2bf9; disagree on 4b8e492b as it stands (its stamp no longer covers the reworded \"Ruled out\" line: "
             "restore it or re-stamp) and on skywalker-02066a87 (its whitelist mint is buyer-submitted against a fixed "
             "owner key, so `unfixed: third-party`; it stays in `findings/`).")
    assert verdict_of(caspar) is False and verdict_of(mixed) is False, \
        "casparschwa's #4088 verdict agrees on two cards and disagrees on two, in prose and in a table: no agreement (#4160)"
    assert verdict_of("Verdict on #4088 (head 9c7bd16fc): agree on all four cards.") is True and \
        verdict_of("| Card | Verdict |\n|---|---|\n| a-1-x | agree |\n| b-2-x | accept (one wording fix) |") is True, \
        "a plain full agreement, in prose or in a verdict table, still reads as agreed (#4160)"
    assert verdict_of("Verdict on #1: agree on three cards, see the table.\n\n| Card | Reader verdict |\n|---|---|\n| a | agree |\n| b | disagree |") is False, \
        "a verdict column named other than exactly Verdict is still read per card (casparschwa on #4162)"
    with tempfile.TemporaryDirectory() as tmp:
        (Path(tmp) / "findings").mkdir()
        card = lambda name, extra="": (Path(tmp) / "findings" / name).write_text(f"---\nid: {name[:-3]}\n{extra}status: confirmed\n---\n\n## What happens\n\nunfixed: no\n")
        card("a-1-x.md"), card("b-2-x.md", "unfixed: third-party\n"), card("c-3-x.md"), card("e-5-x.md", "unfixed:\n")
        batch = {"number": 3437, "title": "Sort batch B1 by the amended EIP-8151", "body": "\n".join(
            f"- `findings/{k}.md` (PQ-17)" for k in ("a-1-x", "b-2-x", "c-3-x", "d-4-x", "e-5-x"))}
        left = unsorted_cards(batch["body"], Path(tmp))
        assert left == {"findings/a-1-x.md", "findings/c-3-x.md", "findings/e-5-x.md"}, f"in findings/ with no `unfixed` (moved or removed: gone): {left}"
        got = holds(batch, [{"number": 3622, "title": "Third reader", "body": "- `c-3-x`"}], "", set(), [], unsorted=left)
        assert got == ["`findings/a-1-x.md` is still in findings/ with no `unfixed` and no other open task names it",
                       "`findings/e-5-x.md` is still in findings/ with no `unfixed` and no other open task names it"], \
            f"a sorting batch holds its cards still unsorted in findings/, unless another open task names them (B1, B2, B5): {got}"
        assert not holds({**batch, "title": "Back 10 team names with a check"}, [], "", set(), [], unsorted=left), \
            "a task that lists findings/ cards for another reason (a team name, a sample) is no sorting batch"
    print("selftest passed")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--days", type=int, default=2)
    ap.add_argument("--post", action="store_true", help="keep the report in the issue labeled swarm:health")
    ap.add_argument("--agent", help="sign the posted body and comment, so the lead's own watcher is not woken by its own report")
    ap.add_argument("--file", action="store_true", help="with --post: open a stream:tools issue for each friction signal no open issue tracks")
    ap.add_argument("--sample", type=int, metavar="N", help="N cards the gate merged in the last --days days, for a second reading")
    ap.add_argument("--prs", metavar="N,M", help="with --sample: from the cards these pull requests added or changed, evenly across them")
    ap.add_argument("--lane", metavar="reader-N", help="with --sample: from the cards this lane filed (its ledger)")
    ap.add_argument("--seed", type=int, default=0)
    ap.add_argument("--can-close", type=int, metavar="N", help="what task N still holds; exit 1 while anything")
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()
    if args.selftest:
        return selftest()
    repo = os.environ.get("GITHUB_REPOSITORY") or re.search(r"github\.com[:/](.+?)(?:\.git)?$", gate.git(
        "remote", "get-url", "upstream" if "upstream" in gate.git("remote").split() else "origin").strip()).group(1)
    if args.can_close:
        if blocker := close_blocker(f"https://github.com/{repo}.git"):
            print(f"--can-close: {blocker}", file=sys.stderr)
            return 2
        issues = gate.gh_list(f"repos/{repo}/issues", "select(.pull_request | not) | {number, title, body}", "state=open", "per_page=100")
        task = next((i for i in issues if i["number"] == args.can_close), None) or json.loads(
            gate.gh("api", f"repos/{repo}/issues/{args.can_close}", "--jq", "{number, title, body, pr: (.pull_request != null)}"))
        if task.get("pr"):
            print(f"#{args.can_close} is a pull request, not a task: give the task's number")
            return 2
        log = subprocess.run(["git", "-C", str(ROOT), "log", "--first-parent", "-m", "--diff-filter=A", "--name-only", "--format=@%ct\t%s",
                              "--", "triage"], capture_output=True, text=True, check=True).stdout
        present = {f"triage/{p.name}" for p in (ROOT / "triage").glob("*.md")}
        generated = {p for p in present if "Written by script from the reviewed card" in (ROOT / p).read_text(encoding="utf-8")}
        open_prs = gate.gh_list(f"repos/{repo}/pulls", "{number, title}", "state=open", "per_page=100")
        lane = re.match(r"Lane (reader-\d+)\b", task["title"])
        states = lane_states()[0].get(lane.group(1), collections.Counter()) if lane else collections.Counter()
        left = holds(task, [i for i in issues if i["number"] != task["number"]], log, present, open_prs,
                     sum(states.values()) - states["settled"], unsorted_cards(task.get("body") or ""), generated)
        print("\n".join(f"- {x}" for x in left) or f"#{task['number']} holds nothing more: close it (its \"Done when\" on main is yours to check)")
        return 1 if left else 0
    if args.sample:
        if args.prs:
            by = pr_cards([int(n) for n in args.prs.split(",")], lambda n: [tuple(x.split("\t")) for x in gate.gh(
                "api", f"repos/{repo}/pulls/{n}/files", "--paginate", "--jq", r'.[] | "\(.status)\t\(.filename)"').splitlines()])
        elif args.lane:
            by = lane_cards(args.lane, R.steps(R.files(R.LEDGER, R.STEPS)))
        else:
            by = collections.defaultdict(list)
            for m in merges(args.days, repo):
                by[f"@{m['author']}"] += m["added"]
        for who, path in sample({k: [p for p in v if (ROOT / p).exists()] for k, v in by.items()}, args.sample, args.seed):
            print(f"{path}\t{who}")
        return 0
    body, due = report(repo, args.days, file=args.file and args.post, agent=args.agent or ("" if args.file else None))
    if args.post:
        post(repo, body, due, args.agent)
    else:
        print(body)
    return 0


if __name__ == "__main__":
    sys.exit(main())
