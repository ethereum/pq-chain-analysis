# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""Merge an approved participant's pull request once its files are sound: the gate CI runs after the `check` job
(.github/workflows/gate.yml). No model judges here: whoever files a card has checked it first, and the card records
that check (SWARM.md, "Acceptance rules"; tools/verify_card.py).

    uv run tools/gate.py --local [--as LOGIN] [--ref REF]   before you push: the same rules on this clone's commits
                                                            since main (REF: upstream/main, else origin/main)
    uv run tools/gate.py PR [--dry]       CI: check the pull request, and say on it what stops it (--dry: print only)
    uv run tools/gate.py PR --merge SHA   CI: main's rules on a batch of independent merges, then the merges in order
    uv run tools/gate.py --selftest       the merge rules on made-up pull requests

A pull request is merged when all of these hold; otherwise a comment says what does not, and an owner decides:
- it is open, not a draft, and not labeled `no-merge`;
- its author is listed in .github/swarm-workers on main;
- it changes only cards (findings/), the queue (triage/, review/state/, review/ledger/, review/added/, review/held/)
  and decompiled code (code/*.sol): plain files, at most 400, with at most 100 cards; of a card in fixed/ it changes
  only what the card does not claim (its related cards, reviews, sources, History), and it moves none in or out;
- the lane files it changes are those of a lane its author holds: an open task labeled `swarm:claimed`, opened by an
  owner and assigned to the author, whose title names the lane;
- it removes no card and no triage entry without a card for the same contract;
- every card it adds to findings/ comes from the queue: it replaces a triage entry for the same contract that is on
  main, under the same file name, or its contract is a row of the study's queue on main (review/data/rows.jsonl.gz,
  review/added/); a discovery reaches findings/ only via triage/ (a card moved back out of fixed/ was already here, and
  an owner merges that move);
- every card it adds to findings/, and every card whose claims it changes, records a check of those claims as they
  are now (a `reviews` entry written by tools/verify_card.py); a card that enters findings/ needs one made with a node.
  On a card already on main, a `family` and `copies` that are exactly its family's published list change no claim;
- a discovery (a card that came through triage/: its contract is no row of review/) is `confirmed` or `reproduced`
  only by a pull request of someone other than the participant whose pull request filed it; its finder may move it
  into findings/ as a `candidate`, which the site shows as not yet confirmed;
- it names no address of a row set aside as unreviewed (studies/eip-8151-impact/results/not-reviewed.tsv) unless the
  same pull request takes that row off the list and requeues it in its lane (AGENTS.md, "A finding");
- every card and triage entry it adds or changes passes tools/verify.py on the archive node (its facts and checks
  re-read at its block); a read that could not run is tried 3 times, 5 minutes apart;
- the `check` and `site` jobs passed on its head commit;
- main's tools/build.py and the queue's own check (review.rows check) pass on main as it is at that moment with the
  pull request merged in (built locally with `git merge-tree`, not GitHub's own test merge, which can stay stale
  when main moves). A batch shares one build. If it fails, each pull request gets its own turn against fresh main.
Then it is approved and merged, and the site is published (pages.yml); check.yml runs on the new main. When the merged
pull request's base is another branch (a stamp into another open pull request's branch), main did not move: check.yml
runs on that branch instead, so its new head gets its `check` and `site` jobs, and the merge job sends a `gate-parent`
repository_dispatch with the parent's number, which starts the parent's gate. That merge is a push by GITHUB_TOKEN,
which starts no workflow by itself. The pull
request's files are data: nothing from them runs. A comment `/verify` by its author or an owner runs the gate again.
Each distinct answer of the gate is a comment of its own, so a pull request keeps its history (tools/lead.py counts
the refusals by kind: what the swarm keeps getting wrong becomes a rule, a check or a lesson).
"""

import argparse
import csv
import functools
import gzip
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import build  # noqa: E402
import new_finding as nf  # noqa: E402
import verify  # noqa: E402
from verify_card import FAMILIES, checked, claims, essence, flaky, recorded as claim_hashes, split, stamped  # noqa: E402

WORK = Path(os.environ.get("RUNNER_TEMP") or tempfile.gettempdir()) / "pq-gate"
REPLAYS = verify.load_replays(verify.REPLAYS_DEFAULT) if verify.REPLAYS_DEFAULT.exists() else {}  # the study's published replay record
# what a pull request may change and still merge without an owner: cards, the queue, decompiled code
ALLOWED = re.compile(r"^(findings/[^/]+\.md|triage/[^/]+\.md|code/[^/]+\.sol|review/(state|ledger)/[^/]+\.tsv|review/added/[^/]+\.jsonl"
                     r"|review/held/.+)$")
FIXED = re.compile(r"^fixed/[^/]+\.md$")  # a card the amended EIP-8151 covers: only what it does not claim changes without an owner
LANE_FILE = re.compile(r"^review/(?:state|ledger|added)/([^/]+)\.(?:tsv|jsonl)$")  # a lane's own queue file -> the lane
SET_ASIDE = "studies/eip-8151-impact/results/not-reviewed.tsv"  # the rows set aside unreviewed (AGENTS.md, "A finding")
WATCHED = re.compile(r"^(?:findings|fixed|triage)/[^/]+\.md$|^(?:studies/[^/]+/)?results/copies/[^/]+$")
COPIES_LIST = re.compile(r"^(?:studies/[^/]+/)?results/copies/([^/]+)\.[^.]+$")  # a published list of copies -> its family
STATE_FILE = re.compile(r"^review/state/([^/]+)\.tsv$")
LEDGER_FILE = re.compile(r"^review/ledger/([^/]+)\.tsv$")
ADDED_ROWS = re.compile(r"^review/added(?:\.jsonl|/[^/]+\.jsonl)$")  # rows added in review, shared or a lane's
CARD_OUTCOMES = {"kept", "re-rated", "moved", "trusted", "covered"}  # a row settled as a card (review/README.md)
MAX_FILES, MAX_CARDS = 400, 100  # one pull request: 100 cards (SWARM.md) with their code and queue files
MAX_LOG_WINDOWS = 2000  # eth_getLogs requests the gate makes for one pull request's `logs` checks
TRIES, PAUSE = 3, 300  # a node or a site that does not answer: 3 tries, 5 minutes apart
NODE = "127.0.0.1:8545"  # the archive node, through gate.yml's SSH forward
MAINTAINERS = [m for m in os.environ.get("MAINTAINERS", "").split(",") if m]
MARK = "<!-- pq-gate -->"
WAITING = "every check holds: waiting for its turn to merge"
STALE = 2  # finish(): GitHub refused as not cleanly mergeable while the gate's own merge is clean; merge_one() judges again
REQUEUES, REQUEUED = 3, "main moved: the gate runs again"  # new gate runs one head gets when main moves under its merge
KINDS = [  # a refusal's line -> its kind, the first that matches (kind): what tools/lead.py counts
    ("draft", r"^it is a draft"), ("no-merge", r"labeled `no-merge`"), ("not-listed", r"is not in `\.github/swarm-workers`"),
    ("too-big", r"more than the gate reads|at most \d+ in one pull request|requests to the node"),
    ("owner-files", r"only an owner merges"), ("not-plain-files", r"plain files"), ("lane-not-held", r"holds no|does not hold"),
    ("removal", r"^it removes"), ("not-from-queue", r"only from the queue"), ("no-check-record", r"records no check"),
    ("ci-failed", r"jobs? failed|did not finish|no `check` run"), ("node-down", r"archive node did not answer"),
    ("block-ahead", r"has not reached"), ("not-checked", r"not checked after"), ("fact-or-check", r"^`(findings|triage)/"),
    ("conflict", r"conflicts with main"), ("moved", r"pull request moved"), ("main-moved", r"main moved|no merge of it"),
    ("build", r"tools/build\.py on main"), ("queue-files", r"the queue's files"), ("merge-refused", r"GitHub refused the merge"),
    ("own-discovery", r"someone other than"), ("other-family", r"another model family"),
    ("set-aside", r"set aside as unreviewed"),
    ("team-unchecked", r"names a team"),
    ("missing-whose", r"empty `value\.whose`"), ("unrecorded-replay", r"`replay` check"),
]
TEAM_CHECKS = ("source", "ref", "call")  # a check that can show a team's name: its verified line, its own pages, the chain


def kind(line: str) -> str:
    return next((k for k, rx in KINDS if re.search(rx, line)), "other")


PROBLEM_LINE = re.compile(r"^(([\w-]+/)*[\w.-]+\.(md|py|tsv|jsonl|yml)(:\d+)?( [\w.\[\]-]+)?|selftest): \S")  # build.py, the selftests


def check_errors(repo: str, sha: str) -> list[str]:
    """The problem lines of a failed `check` run on SHA (build.py and the selftests print `<where>: <what>`), from the
    job's log; [] when `check` did not fail or its log cannot be read."""
    ids = gh("api", f"repos/{repo}/commits/{sha}/check-runs", "--jq",
             '.check_runs[] | select(.name == "check" and .conclusion == "failure") | .id').split()
    if not ids:
        return []
    try:
        log = gh("api", f"repos/{repo}/actions/jobs/{ids[0]}/logs", "--allow-escape-sequences")
    except GhError:
        return []
    return [x for x in (re.sub(r"^\S+Z ", "", y) for y in log.splitlines()) if PROBLEM_LINE.match(x)][:20]


def failed_why(bad: list[str], lines: list[str]) -> str:
    """The refusal for failed required jobs, with up to five of `check`'s problem lines on lines of their own (not
    bullets: the refusal's kind stays `ci-failed`), so the author needs no log (#811: a `ref` without a full commit hash
    waited 50 minutes behind a bare "the check job failed")."""
    return f"the {', '.join(bad)} job failed" + "".join(f"\n  `{x[:300]}`" for x in lines[:5])


class GhError(RuntimeError):
    """A `gh` call failed; str() is the command and the last lines of its stderr, so a failure shows GitHub's own
    reason in the job log and in tools/lead.py's traceback (#210)."""


TRANSIENT = re.compile(r"HTTP 5\d\d|No server is currently available")  # GitHub's answers during an outage
RETRY_PAUSE = 30  # seconds before a read is asked again, doubled each time


def gh(*args: str, body: dict | None = None) -> str:
    """`gh ARGS`. A read (`gh api` with no body, GET) that GitHub answers with an outage is asked up to three times: one
    outage at 12:00 on 2026-12-10 crashed two gate runs on a read and left #1212 without a verdict for two hours. A write
    is asked once, since GitHub may have done it."""
    read = body is None and args[:1] == ("api",) and (args[args.index("-X") + 1] == "GET" if "-X" in args
                                                      else not {"-f", "-F"} & set(args))
    tries = 3 if read else 1
    for n in range(tries):
        try:
            return subprocess.run(["gh", *args] + (["--input", "-"] if body is not None else []), check=True,
                                  capture_output=True, text=True, input=json.dumps(body) if body is not None else None).stdout
        except subprocess.CalledProcessError as e:
            if n + 1 < tries and TRANSIENT.search(e.stderr or ""):
                time.sleep(RETRY_PAUSE * 2 ** n)
                continue
            tail = "\n".join((e.stderr or "").strip().splitlines()[-5:])
            raise GhError(f"gh {' '.join(args)}: {tail or f'exit {e.returncode}'}") from e


def gh_list(path: str, jq: str, *fields: str) -> list:
    """Every item of a paginated list, through a jq projection. FIELDS: query parameters, as key=value."""
    args = [x for f in fields for x in ("-f", f)]
    return [json.loads(x) for x in gh("api", "-X", "GET", path, *args, "--paginate", "--jq", f".[] | {jq} | @json").splitlines() if x]


def git(*args: str) -> str:
    return subprocess.run(["git", "-C", str(ROOT), *args], check=True, capture_output=True, text=True, errors="replace").stdout


def fetch(ref: str, head: str = "") -> str:
    """Fetch REF from origin and give its commit (also FETCH_HEAD): at depth 1 in CI's shallow checkout, whole in a full
    clone, whose history a shallow fetch would cut off at that commit. When REF is `pull/N/head` and GitHub has no such
    ref (#4817 had `refs/pull/N/merge` only), the merge ref's second parent, if it is HEAD, the head GitHub's API names
    (FETCH_HEAD is then the merge commit); "" when neither gives HEAD."""
    shallow = git("rev-parse", "--is-shallow-repository").strip() == "true"
    try:
        git("fetch", "--quiet", "--no-tags", *(["--depth", "1"] if shallow else []), "origin", ref)
    except subprocess.CalledProcessError:
        if not (head and (pr := re.fullmatch(r"pull/(\d+)/head", ref))):
            raise
        try:  # depth 2 in a shallow checkout: the merge commit and its parents
            git("fetch", "--quiet", "--no-tags", *(["--depth", "2"] if shallow else []), "origin", f"pull/{pr[1]}/merge")
            second = git("rev-parse", "--verify", "--quiet", "FETCH_HEAD^2").strip()
        except subprocess.CalledProcessError:
            return ""
        return second if second == head else ""
    return git("rev-parse", "FETCH_HEAD").strip()


def workers(text: str) -> set[str]:
    """The logins of .github/swarm-workers, lowercased: one per line, `#` starts a comment."""
    return {re.sub(r"#.*", "", x).strip().lower() for x in text.splitlines()} - {""}


def address(text: str) -> str:
    return str((split(text)[0].get("contract") or {}).get("address") or "").lower()


def team(text: str) -> str:
    """A card's or triage entry's `contract.project`, "" when empty."""
    return str((split(text)[0].get("contract") or {}).get("project") or "").strip()


def team_checked(text: str) -> bool:
    """Whether a check names `project` in its `for` and is of a kind that can show a name (TEAM_CHECKS)."""
    return any(isinstance(c, dict) and "project" in (c.get("for") or []) and any(k in c for k in TEAM_CHECKS)
               for c in split(text)[0].get("checks") or [])


def level(text: str) -> str:
    """A card's `status`: candidate, confirmed, reproduced, duplicate."""
    return str(split(text)[0].get("status") or "")


def severity(text: str) -> str:
    """A card's `severity`, uppercase."""
    return str(split(text)[0].get("severity") or "").upper()


def families_named(text: object) -> set[str]:
    """Every model family TEXT names (canonical names from verify_card.FAMILIES)."""
    s = str(text or "")
    return {name for name, rx in FAMILIES if re.search(rx, s, re.I)}


def typed_family(who: object) -> str:
    """The canonical family a `who` line types after its last ", "; "" when the registry does not name it."""
    s = str(who or "")
    if ", " not in s:
        return ""
    said = s.rpartition(", ")[2].strip()
    return next((name for name, rx in FAMILIES if re.match(rx, said, re.I)), "")


SESSIONS = ROOT / "review" / "families.tsv"  # agent ID, family, who vouches for it, date: one row per finder session


@functools.cache
def sessions(path: Path = SESSIONS) -> dict[str, str]:
    """Agent ID -> family, read as a `who` line types it, from the sessions table at PATH (a header, then tab-separated
    rows)."""
    lines = path.read_text(encoding="utf-8").splitlines()[1:] if path.exists() else []
    rows = [r for r in (line.split("\t") for line in lines) if len(r) > 1 and r[0].strip()]
    return {r[0].strip(): f for r in rows if (f := typed_family(f"{r[0].strip()}, {r[1].strip()}"))}


def source_families(text: str, table: dict[str, str] | None = None) -> set[str]:
    """Every family the `sources` of TEXT name, from the whole line and any family typed after its last comma; an
    entry that names none takes its agent ID's (the first word of `who`) from the sessions TABLE."""
    table = sessions() if table is None else table
    out = set()
    for e in split(text)[0].get("sources") or []:
        if not isinstance(e, dict):
            continue
        who = str(e.get("who") or "")
        # an agent ID before the first comma can contain a family word; the source's own words come after it
        m = re.match(r"^\S+:", who)
        if m:
            who = who[m.end():]
        named = families_named(who) | ({f} if (f := typed_family(e.get("who"))) else set())
        if not named and (f := table.get(re.split(r"[\s,]", str(e.get("who") or "").strip(), maxsplit=1)[0])):
            named = {canonical} if (canonical := typed_family(f"session, {f}")) else set()
        out |= named
    return out


def review_families(text: str) -> set[str]:
    """The families of the `reviews` of TEXT that checked its current claims: the model verify_card.py ran when its
    note names one, else the family typed after the last comma of its `who`."""
    out = set()
    valid = claim_hashes(text)
    for e in split(text)[0].get("reviews") or []:
        if not isinstance(e, dict) or str(e.get("claims") or "") not in valid:
            continue
        note = str(e.get("note") or "")
        m = re.match(r"^tools/verify_card\.py, (.*?): ", note)
        if m and m.group(1).strip() != "another model, from --prepare":
            model = m.group(1).strip()
            if model == "tools/verify.py":
                continue
            fams = families_named(model)
            if fams:
                out |= fams
                continue
        if f := typed_family(e.get("who")):
            out.add(f)
    return out


def first_author(repo: str, path: str, ref: str = "HEAD", root: Path = ROOT, pr_author=None) -> str:
    """The login whose pull request first put on main (REF) a triage entry or card for the contract and issue of PATH
    (a file on REF): the oldest merge on main's first-parent line that added `triage/` or `findings/*-<first 8 hex of
    the address>-<issue>.md` for that address, whatever renames and rewrites came since; "" when that cannot be told.
    Not GitHub's commits of PATH and their pull requests: GitHub links no pull request to the commit that filed the
    three Fluid vault entries of #1511, so the rule read their confirmers' moves as own discoveries (#1724).
    PR_AUTHOR: a pull request's number -> its author's login (default: GitHub's)."""
    run = lambda *a: subprocess.run(["git", "-C", str(root), *a], capture_output=True, text=True, errors="replace").stdout
    who = pr_author or (lambda n: json.loads(gh("api", f"repos/{repo}/pulls/{n}"))["user"]["login"])
    addr, stem = address(run("show", f"{ref}:{path}")), Path(path).stem
    at = stem.find(f"-{addr[2:10]}-") if re.fullmatch(r"0x[0-9a-f]{40}", addr) else -1
    if at < 0:
        return ""
    name = f"*-{addr[2:10]}-{stem[at + 10:]}.md"
    log = run("log", "--first-parent", "--diff-merges=first-parent", "--diff-filter=A", "--format=%x00%H %s", "--name-only", ref,
              "--", f"triage/{name}", f"findings/{name}")
    for entry in reversed(log.split("\x00")[1:]):  # oldest first
        head, *added = [x for x in entry.splitlines() if x]
        sha, subject = head.split(" ", 1)
        if not any(address(run("show", f"{sha}:{p}")) == addr for p in added):
            continue  # another contract whose address starts the same
        if m := re.match(r"Merge pull request #(\d+) from ", subject):
            return who(int(m.group(1)))
        pulls = json.loads(gh("api", f"repos/{repo}/commits/{sha}/pulls"))  # an owner's commit straight on main
        return pulls[0]["user"]["login"] if pulls else ""
    return ""


def queue(ref: str = "HEAD") -> set[str]:
    """The addresses of the study's queue as REF (main) has it: the rows of review/data/rows.jsonl.gz and those added in
    review (review/added.jsonl and each lane's review/added/). A row the pull request itself adds is no row yet."""
    rows = subprocess.run(["git", "-C", str(ROOT), "show", f"{ref}:review/data/rows.jsonl.gz"], check=True, capture_output=True).stdout
    texts = [gzip.decompress(rows).decode()]
    texts += [git("show", f"{ref}:{p}") for p in git("ls-tree", "-r", "--name-only", ref, "review/added.jsonl", "review/added/").split()]
    return {json.loads(x)["address"].lower() for t in texts for x in t.splitlines() if x.strip()}


def lanes_held(repo: str, login: str) -> set[str]:
    """The lanes whose task LOGIN holds: the open issues labeled `swarm:claimed` and assigned to them that an owner
    opened (every owner, when MAINTAINERS is not given: a clone's preflight), by the lane their title names."""
    tasks = gh_list(f"repos/{repo}/issues", "select(.pull_request | not) | {title, by: .user.login}", "state=open", f"assignee={login}",
                    "labels=swarm:claimed", "per_page=100")
    return {x for t in tasks if not MAINTAINERS or t["by"] in MAINTAINERS for x in re.findall(r"\breader-\d+\b", t["title"])}


def parent_pr(repo: str, base: str) -> str:
    """The open pull request whose head branch is BASE, when a stamp pull request merged into another pull request's
    branch; "" for main or when no open pull request has that head. The merge is a push by GITHUB_TOKEN, which starts
    no workflow, so the gate starts the parent's run itself (gate.yml's `repository_dispatch`)."""
    if base == "main":
        return ""
    owner = repo.split("/")[0]
    out = gh("api", "-X", "GET", f"repos/{repo}/pulls", "-f", "state=open", "-f", f"head={owner}:{base}",
             "--jq", ".[].number | tostring")
    return out.split()[0] if out.split() else ""


def recorded(text: str) -> str | None:
    """verify_card.checked, for a text that may be no card at all."""
    try:
        return checked(text)
    except Exception:
        return None


def same_claims(a: str, b: str, lists=None) -> bool:
    """Whether B, a card on main as A, claims what A did. A `family` and `copies` that are exactly the family's published
    list (LISTS: published()) claim nothing of their own: the list, an owner's file, says them."""
    try:
        if claims(a) == claims(b):
            return True
        c = split(b)[0].get("contract") or {}
        listed = lists(str(c.get("family") or "")) if lists else ()
        return (str(c.get("address") or "").lower() in listed and c.get("copies") == len(listed)
                and essence(a, copies=False) == essence(b, copies=False))
    except Exception:
        return False


def published(*refs: str):
    """family -> the addresses of its published list of copies (results/copies/, or a study's), as every one of REFS that
    has the list has it; empty when none has it, or two differ."""
    at = [(ref, {Path(p).stem: p for p in git("ls-tree", "-r", "--name-only", ref, "results/copies", "studies").splitlines()
                 if re.fullmatch(r"(?:studies/[^/]+/)?results/copies/[^/]+\.txt", p)}) for ref in refs]

    @functools.lru_cache(maxsize=None)
    def lists(family: str) -> frozenset:
        got = {frozenset(git("show", f"{ref}:{paths[family]}").lower().split()) for ref, paths in at if family in paths}
        return got.pop() if len(got) == 1 else frozenset()
    return lists


def set_aside_rows(text: str) -> dict[str, str]:
    """The rows of not-reviewed.tsv: `issue|address` -> address (lowercase)."""
    out = {}
    for r in csv.DictReader(text.splitlines(), delimiter="\t"):
        addr = str(r.get("address") or "").lower()
        if re.fullmatch(r"0x[0-9a-f]{40}", addr) and r.get("issue"):
            out[f"{r['issue']}|{addr}"] = addr
    return out


def names_addresses(text: str, want: set[bytes]) -> set[str]:
    """The 0x addresses (lowercase) that TEXT names, read as the owner's UNREVIEWED-IDLE-ONLY reads a card: lowercase
    the whole text, then test every 40-character window of every run of 40 or more hex characters against WANT (the
    addresses without `0x`, as bytes). One pass catches every case, a 64-hex storage word with leading zero padding,
    and mentions in notes, checks, related or a list."""
    low = text.encode("utf-8").lower()
    return {"0x" + w[i:i + 40].decode() for m in re.finditer(rb"[0-9a-f]{40,}", low) for w in (m.group(),)
            for i in range(len(w) - 39) if w[i:i + 40] in want}


def state_lines(text: str) -> dict[str, tuple[str, str]]:
    """key -> (state, outcome) of a lane's review/state/<lane>.tsv."""
    out = {}
    for line in text.splitlines()[1:]:
        f = line.split("\t")
        if len(f) >= 6:
            out[f[0]] = (f[3], f[5])
    return out


def requeues(text: str, key: str) -> int:
    """How many `requeue` steps a lane's review/ledger/<lane>.tsv holds for KEY."""
    return sum(1 for line in text.splitlines()[1:] if (f := line.split("\t")) and len(f) >= 4 and f[1] == key and f[3] == "requeue")


def row_family(line: str) -> tuple[str, str] | None:
    """(key, family) of a row of review/data/rows.jsonl.gz or review/added*.jsonl, None when it names no family."""
    try:
        r = json.loads(line)
    except json.JSONDecodeError:
        return None
    addr, family = str(r.get("address") or "").lower(), r.get("family")
    if not re.fullmatch(r"0x[0-9a-f]{40}", addr) or not family or not r.get("issue"):
        return None
    return f"{r['issue']}|{addr}", str(family)


def set_aside_families(ref: str, rows: dict[str, str]) -> tuple[dict[str, set[str]], dict[str, str]]:
    """(family -> the set-aside rows of that family, row key -> family) at REF, from the study's rows
    (review/data/rows.jsonl.gz) and the rows added in review (review/added.jsonl, review/added/)."""
    family_rows, key_family, texts = {}, {}, []
    try:
        raw = subprocess.run(["git", "-C", str(ROOT), "show", f"{ref}:review/data/rows.jsonl.gz"],
                             check=True, capture_output=True).stdout
        texts.append(gzip.decompress(raw).decode())
    except subprocess.CalledProcessError:
        pass
    for p in git("ls-tree", "-r", "--name-only", ref, "review/added.jsonl", "review/added").splitlines():
        try:
            texts.append(git("show", f"{ref}:{p}"))
        except subprocess.CalledProcessError:
            pass
    for text in texts:
        for line in text.splitlines():
            if (rf := row_family(line)):
                key_family[rf[0]] = rf[1]
                if rf[0] in rows:
                    family_rows.setdefault(rf[1], set()).add(rf[0])
    return family_rows, key_family


def set_aside_named(changed: dict[str, str], old_state: dict[str, str], rows: dict[str, str],
                    family_rows: dict[str, set[str]], key_family: dict[str, str]) -> dict[str, set[str]]:
    """The set-aside rows a pull request names, key -> the changed files that name each. CHANGED: path -> text as the
    merged tree has it, for every file the pull request adds or changes that can name one (a card, a triage entry, a
    copies list), plus not-reviewed.tsv and the lane state and ledger files it changes; OLD_STATE: path -> main's text
    of the changed lane state files. A row is named by its address anywhere in a card, triage entry or copies list (as
    UNREVIEWED-IDLE-ONLY reads it), by a new copies list of its code family, or by a row of its code family newly
    settled as a card."""
    by_address = {}
    for key, addr in rows.items():
        by_address.setdefault(addr, set()).add(key)
    want = {a[2:].encode() for a in by_address}
    named = {}
    for p, text in changed.items():
        if WATCHED.match(p):
            for addr in names_addresses(text, want):
                for key in by_address[addr]:
                    named.setdefault(key, set()).add(p)
    for p in changed:
        if m := COPIES_LIST.match(p):
            for key in family_rows.get(m.group(1), ()):
                named.setdefault(key, set()).add(p)
    for p, text in changed.items():
        if not STATE_FILE.match(p):
            continue
        before = state_lines(old_state.get(p, ""))
        for key, (state, outcome) in state_lines(text).items():
            was = before.get(key)
            if state == "settled" and outcome in CARD_OUTCOMES and not (was and was[0] == "settled" and was[1] in CARD_OUTCOMES):
                for other in family_rows.get(key_family.get(key, ""), ()):
                    named.setdefault(other, set()).add(p)
    return named


def set_aside_why(named: dict[str, set[str]], changed: dict[str, str], old: dict[str, str]) -> list[str]:
    """The refusals for the set-aside rows NAMED (set_aside_named), unless the same pull request takes each off
    not-reviewed.tsv, removes its settled line from the lane's review/state/<lane>.tsv and adds a `requeue` step to
    the lane's review/ledger/<lane>.tsv. CHANGED as for set_aside_named; OLD: path -> main's text of not-reviewed.tsv
    and of every lane's state and ledger file."""
    if not named:
        return []
    lane_of = {}
    for p, text in old.items():
        if m := STATE_FILE.match(p):
            for line in text.splitlines()[1:]:
                key = line.split("\t", 1)[0]
                if key in named:
                    lane_of.setdefault(key, m.group(1))
    listed_after = set_aside_rows(changed.get(SET_ASIDE, old.get(SET_ASIDE, "")))
    why = []
    for key in sorted(named):
        lane = lane_of.get(key)
        state_path = f"review/state/{lane}.tsv" if lane else "review/state/<lane>.tsv"
        ledger_path = f"review/ledger/{lane}.tsv" if lane else "review/ledger/<lane>.tsv"
        todo = []
        if key in listed_after:
            todo.append(f"take the row off `{SET_ASIDE}`")
        if lane:
            state_after = changed.get(state_path, old.get(state_path, ""))
            if any(line.split("\t", 1)[0] == key for line in state_after.splitlines()[1:]):
                todo.append(f"remove its settled line from `{state_path}`")
            if requeues(changed.get(ledger_path, old.get(ledger_path, "")), key) <= requeues(old.get(ledger_path, ""), key):
                todo.append(f"add a `requeue` step to `{ledger_path}`")
        else:  # no lane's state holds the row on main: name the three files all the same
            todo = [f"take the row off `{SET_ASIDE}`", f"remove its settled line from `{state_path}`",
                    f"add a `requeue` step to `{ledger_path}`"]
        if todo:
            why.append(f"it names `{key}` (or a row of its code family), a row set aside as unreviewed: in this pull "
                       f"request take the row off `{SET_ASIDE}`, remove its settled line from `{state_path}` and add a "
                       f"`requeue` step to `{ledger_path}` (still to do: " + ", ".join(todo) + ") (AGENTS.md, \"A finding\"): "
                       + ", ".join(f"`{p}`" for p in sorted(named[key])[:5]))
    return why


def set_aside_check(files: list[dict], new: dict[str, str], new_ref: str, old_ref: str) -> list[str]:
    """The set-aside refusals of one pull request: FILES as GitHub lists them, NEW the cards and triage entries it adds
    or changes as NEW_REF (its head) has them, OLD_REF main. Reads the copies lists, not-reviewed.tsv and the lane
    files it needs from git."""
    changed = dict(new)
    for f in files:
        p = f["filename"]
        if f["status"] == "removed" or p in changed:
            continue
        if COPIES_LIST.match(p) or p == SET_ASIDE or STATE_FILE.match(p) or LEDGER_FILE.match(p) or ADDED_ROWS.match(p):
            try:
                changed[p] = git("show", f"{new_ref}:{p}")
            except subprocess.CalledProcessError:
                pass
    try:
        listed = git("show", f"{old_ref}:{SET_ASIDE}")
    except subprocess.CalledProcessError:
        return []
    rows = set_aside_rows(listed)
    if not rows:
        return []
    family_rows, key_family = ({}, {})
    if any(COPIES_LIST.match(p) or STATE_FILE.match(p) or ADDED_ROWS.match(p) for p in changed):
        family_rows, key_family = set_aside_families(old_ref, rows)
        for p, text in changed.items():  # a row this pull request adds can be the one settled as a card
            if ADDED_ROWS.match(p):
                for line in text.splitlines():
                    if (rf := row_family(line)):
                        key_family[rf[0]] = rf[1]
                        if rf[0] in rows:
                            family_rows.setdefault(rf[1], set()).add(rf[0])
    old_state = {}
    for p in changed:
        if STATE_FILE.match(p):
            try:
                old_state[p] = git("show", f"{old_ref}:{p}")
            except subprocess.CalledProcessError:
                old_state[p] = ""
    named = set_aside_named(changed, old_state, rows, family_rows, key_family)
    if not named:
        return []
    old = {SET_ASIDE: listed, **old_state}
    for p in git("ls-tree", "-r", "--name-only", old_ref, "review/state", "review/ledger").splitlines():
        if p not in old:
            try:
                old[p] = git("show", f"{old_ref}:{p}")
            except subprocess.CalledProcessError:
                pass
    return set_aside_why(named, changed, old)


def blockers(author: str, draft: bool, labels: set[str], files: list[dict], new: dict[str, str], old: dict[str, str],
             allowed: set[str], rows: set[str], held: set[str] | None = None, count: int | None = None, finder=None,
             replays: dict | None = None, lists=None) -> list[str]:
    """Why the gate must not merge, from the pull request's files alone. FILES as GitHub lists them (status, filename,
    previous_filename); NEW: path -> text as the pull request leaves it, for every card and triage entry it adds or
    changes; OLD: path -> text on main, for every card and triage entry it removes, renames or changes; ROWS: the
    addresses of the study's queue on main (queue()); HELD: the lanes whose task the author holds (lanes_held(); None:
    not asked, and the lane rule is not applied); COUNT: how many files GitHub says the pull request changes; FINDER:
    a path on main -> the login whose pull request first filed its contract and issue there (first_author; None: the
    discovery rule is not applied); REPLAYS: tx -> {run: ok}, the public record of the fork engine's runs (default:
    REPLAYS); LISTS: the published lists of copies (published(); None: none)."""
    why = []
    if draft:
        why.append("it is a draft")
    if "no-merge" in labels:
        why.append("it is labeled `no-merge`")
    if author.lower() not in allowed:
        why.append(f"@{author} is not in `.github/swarm-workers` (SWARM.md, \"Joining\")")
    if (count is not None and count != len(files)) or len(files) > MAX_FILES:
        why.append(f"it changes {max(count or 0, len(files)):,} files, more than the gate reads ({MAX_FILES}): split it")
    paths = sorted({p for f in files for p in (f["filename"], f.get("previous_filename")) if p})
    # a card of fixed/ may change what it does not claim (review.file links a new card to it); it enters or leaves
    # fixed/, or changes its claims there, only by an owner's merge
    booked = {f["filename"] for f in files if f["status"] == "modified" and FIXED.match(f["filename"])
              and f["filename"] in new and f["filename"] in old and same_claims(old[f["filename"]], new[f["filename"]], lists)}
    outside = [p for p in paths if not ALLOWED.match(p) and p not in booked]
    if outside:
        why.append("it changes files only an owner merges: " + ", ".join(f"`{p}`" for p in outside[:10]) + (" and more" if len(outside) > 10 else ""))
    cards = {p: t for p, t in new.items() if p.startswith("findings/")}
    if len(cards) > MAX_CARDS:
        why.append(f"it adds or changes {len(cards)} cards: at most {MAX_CARDS} in one pull request (SWARM.md); split it")
    if held is not None:
        lanes = {m.group(1) for p in paths if (m := LANE_FILE.match(p))}
        if lanes - held:
            why.append(f"it changes the queue files of {', '.join(sorted(lanes - held))}, a lane @{author} does not hold: a lane's files change "
                       "only in the pull requests of whoever holds its task (open, labeled `swarm:claimed`, assigned to them)")
        elif not held and any(p.startswith("review/held/") for p in paths):
            why.append(f"it changes `review/held/`, and @{author} holds no lane (an open task labeled `swarm:claimed`, assigned to them)")
    # the path each changed file had on main (changed in place, renamed inside its folder, or moved from findings/ or
    # triage/ into fixed/), and its text there
    was = {p: p for p in new if p in old}
    was.update({f["filename"]: f["previous_filename"] for f in files
                if f["status"] == "renamed" and f["filename"] in new and f.get("previous_filename") in old
                and (f["previous_filename"].split("/")[0] == f["filename"].split("/")[0]
                     or (FIXED.match(f["filename"]) and f["previous_filename"].startswith(("findings/", "triage/"))))})
    before = {p: old[q] for p, q in was.items()}
    moved = {p for p, t in before.items() if address(t) != address(new[p])}  # the file is now about another contract
    kept, anywhere = {address(t) for t in cards.values()}, {address(t) for p, t in new.items() if not FIXED.match(p)}
    # a move into fixed/ keeps the card (an owner's merge, refused above), so it removes nothing
    into_fixed = {was[p] for p in before if FIXED.match(p) and was[p] != p and p not in moved}
    gone = ({f.get("previous_filename") or f["filename"] for f in files if f["status"] in ("removed", "renamed")} - into_fixed) | moved
    orphans = sorted(p for p in gone if (p.startswith("findings/") and address(old.get(p, "")) not in kept)
                     or (p.startswith("triage/") and address(old.get(p, "")) not in anywhere))
    if orphans:
        why.append("it removes cards or triage entries and leaves their contract without one (a removal waits for two readers "
                   "who agree, one of another model family: SWARM.md, \"Needs a human go\"): "
                   + ", ".join(f"`{p}`" for p in orphans[:10]))
    # where a card that enters findings/ stood on main under the same name: its triage entry, or its card in fixed/ that an
    # owner's merge moves back out (#4944)
    came = {(Path(p).stem, address(old[p])): p for p in gone if p.startswith(("triage/", "fixed/")) and p in old}
    entering = {p for p in cards if p not in before or p in moved}  # not this contract's card on main
    back = {p for p in entering if came.get((Path(p).stem, address(cards[p])), "").startswith("fixed/")}
    direct = sorted(p for p in entering if (Path(p).stem, address(cards[p])) not in came and address(cards[p]) not in rows)
    if direct:
        why.append("a card enters findings/ only from the queue (a triage entry for its contract already on main, under the same file "
                   "name, or a row of review/ on main): " + ", ".join(f"`{p}`" for p in direct[:10]))
    unchecked = sorted(p for p, t in cards.items() if (recorded(t) != "node" if p in entering else
                                                         not same_claims(before[p], t, lists) and not recorded(t)))
    if unchecked:
        why.append("a card that enters findings/ (checked with a node), or whose claims change, records no check of its claims as they "
                   "are now: run `uv run tools/verify_card.py --card FILE --stamp WHO` on each (SWARM.md, \"Acceptance rules\"): "
                   + ", ".join(f"`{p}`" for p in unchecked[:10]))
    unowned = sorted(p for p, t in cards.items() if level(t) in ("confirmed", "reproduced")
                     and (p in entering or not same_claims(before[p], t, lists))
                     and str((split(t)[0].get("value") or {}).get("usd")) != "0"  # holds nothing: `whose` has nothing to describe (#2282)
                     and not str((split(t)[0].get("value") or {}).get("whose") or "").strip())
    if unowned:
        why.append("a confirmed or reproduced card that enters findings/ or changes its claims holds value (`value.usd` is not 0) "
                   "and has empty `value.whose`: fill `whose` (whose money that value is, by its `basis`), backed by a check whose "
                   "`for` names `whose`, or keep the card a candidate with the question: "
                   + ", ".join(f"`{p}`" for p in unowned[:10]))
    record = REPLAYS if replays is None else replays
    unrun = sorted((p, c["id"]) for p, t in cards.items() if level(t) in ("confirmed", "reproduced")
                   and (p in entering or not same_claims(before[p], t, lists))
                   for c in split(t)[0].get("checks") or []
                   if isinstance(c, dict) and c.get("replay") and c.get("run") not in record.get(str(c["replay"]).lower(), {}))
    if unrun:
        why.append("a confirmed or reproduced card that enters findings/ or changes its claims has a `replay` check that no public record "
                   "holds a run of (`tools/verify.py` reports it as not re-run, so nobody can check it): keep the card a candidate, or drop "
                   "the claim it backs: " + ", ".join(f"`{p}` (check `{i}`)" for p, i in unrun[:10]))
    # a team name this pull request sets or changes, on a card or a triage entry: what it was on main (the same file, or
    # the triage entry a card enters from), against what it is now (LEAD.md, "Team names")
    prior = {p: before[p] if p in before else old.get(f"triage/{Path(p).stem}.md", "") if p in entering else "" for p in new}
    named = sorted(p for p, t in new.items() if team(t) and team(t) != (team(prior[p]) if prior[p] else "") and not team_checked(t))
    if named:
        why.append("a card or triage entry that newly names a team (`contract.project`) carries no check whose `for` names `project`: "
                   "a `source` check of the verified line that names the team, a `ref` to the team's own repository or documentation, "
                   "or a `call` that names it on chain (LEAD.md, \"Team names\"): " + ", ".join(f"`{p}`" for p in named[:10]))
    if finder is not None:
        # a discovery this pull request confirms: where it stood on main (its triage entry, or its card while a candidate)
        # a card moved back out of fixed/ keeps the confirmation it had there
        stood = {p: old[f"fixed/{Path(p).stem}.md"] if p in back else before.get(p) if p not in entering else None for p in cards}
        origins = {p: f"fixed/{Path(p).stem}.md" if p in back else f"triage/{Path(p).stem}.md" if p in entering else was[p]
                   for p, t in cards.items() if level(t) in ("confirmed", "reproduced") and address(t) not in rows
                   and (stood[p] is None or level(stood[p]) == "candidate")}
        own = sorted(p for p, origin in origins.items() if finder(origin).lower() in ("", author.lower()))
        if own:
            why.append("a discovery is `confirmed` only by a pull request of someone other than the participant who filed it: move your "
                       "own as `status: candidate` (the site shows it as not yet confirmed) and leave the confirmation to another "
                       "participant's check (SWARM.md, \"Acceptance rules\"): " + ", ".join(f"`{p}`" for p in own[:10]))
    # a card set to confirmed or reproduced at HIGH or CRITICAL needs a review from another model family than every
    # family its sources name; a card with no recorded family counts as unknown
    unread = []
    for p, t in sorted(cards.items()):
        if level(t) not in ("confirmed", "reproduced") or severity(t) not in ("HIGH", "CRITICAL"):
            continue
        if p not in entering and level(before[p]) == level(t) and severity(before[p]) in ("HIGH", "CRITICAL"):
            continue
        src, rev = source_families(t), review_families(t)
        if not src or not rev - src:
            unread.append(f"`{p}` (sources: {', '.join(sorted(src)) or 'unknown'}; reviews: {', '.join(sorted(rev)) or 'unknown'})")
    if unread:
        why.append("a card set to `confirmed` or `reproduced` at HIGH or CRITICAL needs a `reviews` entry from another model "
                   "family than every family its `sources` name (SWARM.md, \"Acceptance rules\"); a card with no recorded family "
                   "counts as unknown: record the finder's family in a `sources` entry's `who` (or its session's row in "
                   "`review/families.tsv`), and the reader's family in a "
                   "`reviews` entry's `who` as `verify_card.py --stamp \"agent ID, model family\"` writes it: " + ", ".join(unread[:10]))
    return why


def texts(files: list[dict], new_ref: str, old_ref: str) -> tuple[dict[str, str], dict[str, str]]:
    """(NEW, OLD) for blockers(): every card and triage entry FILES add or change as NEW_REF has it, and every one they
    remove, rename or change as OLD_REF (main) has it."""
    new, old = {}, {}
    for f in files:
        path, prev = f["filename"], f.get("previous_filename")
        for p in (prev, path) if f["status"] != "added" else ():
            if p and p.startswith(("findings/", "triage/", "fixed/")):
                try:
                    old[p] = git("show", f"{old_ref}:{p}")
                except subprocess.CalledProcessError:
                    pass
        if f["status"] != "removed" and path.startswith(("findings/", "triage/", "fixed/")) and path.endswith(".md"):
            new[path] = git("show", f"{new_ref}:{path}")
    return new, old


def odd_modes(ref: str, files: list[dict]) -> list[str]:
    """The files of FILES that REF does not hold as plain files: a symlink, an executable, a submodule."""
    paths = [f["filename"] for f in files if f["status"] != "removed"][:MAX_FILES]
    return sorted(x.split("\t", 1)[1] for x in git("ls-tree", "-r", ref, "--", *paths).splitlines() if not x.startswith("100644 ")) if paths else []


def log_windows(new: dict[str, str]) -> int:
    """How many eth_getLogs requests the `logs` checks of these files take: one per verify.LOG_WINDOW blocks."""
    n = 0
    for t in new.values():
        head = split(t)[0]
        for c in head.get("checks") or []:
            last = c.get("to") or head.get("block") if isinstance(c, dict) else None
            if isinstance(last, int) and "logs" in c and isinstance(c.get("from"), int):
                n += max(0, last - c["from"]) // verify.LOG_WINDOW + 1
    return n


def forward() -> None:
    """Open the SSH forward to the archive node through devops' Warpgate bastion (gate.yml leaves the key in
    NODE_SSH_KEY_FILE); a no-op when open. Only that key is offered: failed logins can lock the bastion's CI user."""
    if os.environ.get("NODE_SSH_KEY_FILE"):
        try:
            subprocess.run(["ssh", "-i", os.environ["NODE_SSH_KEY_FILE"], "-o", "IdentitiesOnly=yes", "-o", "BatchMode=yes",
                            "-o", "ExitOnForwardFailure=yes", "-o", "ServerAliveInterval=30", "-f", "-N", "-L",
                            f"{NODE}:127.0.0.1:8545", os.environ["NODE_SSH"]],
                           capture_output=True, timeout=60)
        except subprocess.TimeoutExpired:
            pass  # the bastion did not answer: health() says so


def health(blocks: list[int], address_: str) -> tuple[str | None, bool]:
    """(what failed, worth another try): None when the node is mainnet, synced, past every file's block and keeps state
    at the oldest. A block the chain has not reached is the file's mistake: no other try."""
    try:
        if nf.rpc("eth_chainId", []) != "0x1":
            return "the node is not on mainnet", True
        try:
            syncing = nf.rpc("eth_syncing", [])
        except RuntimeError:  # a gateway that does not pass the question on: the head and the old balance below still tell
            syncing = False
        if syncing is not False:
            return "the node is syncing", True
        head = int(nf.rpc("eth_blockNumber", []), 16)
        if head < max(blocks):
            return f"a file is pinned to block {max(blocks):,}, which the chain has not reached (the node is at {head:,})", False
        nf.rpc("eth_getBalance", [address_, hex(min(blocks))])
    except BaseException as e:  # new_finding.rpc exits on a node it cannot reach
        return f"{type(e).__name__}: {str(e)[:200]}", True
    return None, False


def facts(new: dict[str, str], tries: int = TRIES) -> dict[str, str]:
    """Path -> why, for every card and triage entry whose facts or checks the node contradicts, or that could still not
    be read after TRIES rounds (the reason then starts with "not checked"). Each round reads again only the files whose
    reads could not run, after one pause for all of them."""
    folder = WORK / f"files-{os.getpid()}"  # its own: two gates run at once in two clones (CPerezz:01a257f1, #920)
    shutil.rmtree(folder, ignore_errors=True)
    folder.mkdir(parents=True)
    ctx = {"value": False, "names": True, "no_facts": False, "sources": WORK / "sources", "replays": REPLAYS}
    out, todo = {}, sorted(new)
    for attempt in range(tries):
        again = []
        for path in todo:
            f = folder / Path(path).name
            f.write_text(new[path], encoding="utf-8")
            try:
                rows = verify.verify_file(f, ctx)
            except Exception as e:  # the node did not answer while the file's facts were read
                rows = [("its facts", verify.FAIL, f"could not run: {type(e).__name__}: {str(e)[:100]}")]
            fails = [(w, x) for w, s, x in rows if s == verify.FAIL]
            stuck = [(w, x) for w, x in fails if flaky(w, x)]
            out.pop(path, None)
            if stuck:
                again.append(path)
                out[path] = f"not checked after {tries} tries, {PAUSE // 60} minutes apart: {stuck[0][0]}: {stuck[0][1]}"
            elif fails:
                out[path] = f"{fails[0][0]}: {fails[0][1]}"
        todo = again
        if not todo or attempt + 1 == tries:
            break
        print(f"{len(todo)} files with a read that could not run (first: {todo[0]}: {out[todo[0]]}); trying again in {PAUSE // 60} minutes", flush=True)
        time.sleep(PAUSE)
        forward()
    return out


def merge_tree(repo_root: Path, base: str, head: str) -> tuple[list[str], str | None]:
    """(conflicting files, tree id): the result of merging HEAD into BASE in REPO_ROOT's git directory, computed locally
    with `git merge-tree --write-tree` (git 2.38+): no wait on GitHub's own test merge, which can stay stale when main
    moves (issue #237). A conflict gives the files and no tree id; a failure of git itself (history missing) raises."""
    r = subprocess.run(["git", "-C", str(repo_root), "merge-tree", "--write-tree", "--name-only", base, head],
                       capture_output=True, text=True)
    lines = r.stdout.splitlines()
    if r.returncode not in (0, 1) or not lines or not re.fullmatch(r"[0-9a-f]{40}", lines[0]):  # git itself failed: it prints no tree
        raise RuntimeError(f"git merge-tree {base[:12]} {head[:12]}: {r.stderr.strip()[-300:]}")
    return (lines[1:lines.index("")] if "" in lines else lines[1:]) if r.returncode else [], (lines[0] if not r.returncode else None)


def conflict_why(files: list[str]) -> str:
    return (f"it conflicts with main in {', '.join(f'`{f}`' for f in files[:10])}: merge main into your branch (never rebase), "
            "keep both sides' changes where they do not contradict, run `review.rows sync`, and push")


def export(tree: str, to: Path) -> None:
    """What tools/build.py and the queue's check read of TREE, written under TO (emptied first): its cards (those of
    fixed/ too, once the tree has any), queue, studies, code, patterns and templates, with this checkout's tools/ and
    review/*.py: the rules are main's, whatever the tree holds."""
    shutil.rmtree(to, ignore_errors=True)
    to.mkdir(parents=True)
    has_fixed = git("ls-tree", "--name-only", tree, "fixed").strip()
    tar = subprocess.run(["git", "-C", str(ROOT), "archive", tree, "findings", "triage", "studies", "code", "patterns.md", "templates", "review",
                          *(["fixed"] if has_fixed else [])], check=True, capture_output=True).stdout
    subprocess.run(["tar", "-x", "-C", str(to)], input=tar, check=True)
    shutil.copytree(ROOT / "tools", to / "tools")
    for p in (ROOT / "review").glob("*.py"):
        shutil.copy(p, to / "review" / p.name)


def merged(repo: str, n: int, head: str) -> tuple[str | None, list[str], str]:
    """(why not, problems, main): what main's tools/build.py and the queue's check find in a local merge of the pull
    request's head into main as it is now (commit MAIN, fetched fresh so a concurrent merge is never judged stale),
    built with merge_tree(). `why not` when the pull request moved since its checks, or the merge conflicts."""
    pr = json.loads(gh("api", f"repos/{repo}/pulls/{n}"))
    main = fetch("main")
    if pr["head"]["sha"] != head or pr["state"] != "open" or fetch(f"pull/{n}/head", head) != head:
        return "the pull request moved while the gate ran: the gate runs again on its new commit", [], main
    conflicts, tree = merge_tree(ROOT, main, head)
    if conflicts:
        return conflict_why(conflicts), [], main
    return None, check_tree(tree), main


def check_tree(tree: str) -> list[str]:
    tree_dir = WORK / "tree"
    export(tree, tree_dir)
    b = subprocess.run([sys.executable, str(tree_dir / "tools" / "build.py")], cwd=tree_dir, capture_output=True, text=True, timeout=1200)
    q = subprocess.run([sys.executable, "-m", "review.rows", "check"], cwd=tree_dir, capture_output=True, text=True, timeout=600)
    problems = [f"tools/build.py on main with this merged in: {x[:300]}" for x in
                ([x for x in b.stdout.splitlines() if ": " in x] or [b.stdout.strip()[-300:] or b.stderr.strip()[-300:]])[:10]] if b.returncode else []
    problems += [f"the queue's files on main with this merged in: {x[:300]}" for x in
                 (q.stdout.strip().splitlines() or [q.stderr.strip()[-300:]])[:10]] if q.returncode else []
    return problems


def wait_checks(repo: str, head: str, names=("check", "site"), minutes: int = 90, absent: int = 10) -> str | None:
    """None once each required job has passed on the head commit, else what is wrong."""
    for i in range(minutes * 2):
        out = gh("api", f"repos/{repo}/commits/{head}/check-runs", "--paginate", "--jq", ".check_runs[] | [.name, .status, .conclusion] | @json")
        runs = [json.loads(x) for x in out.splitlines() if x]
        if all(any(nm == x and c == "success" for nm, _, c in runs) for x in names):
            return None
        bad = [x for x in names if any(nm == x for nm, _, _ in runs) and all(nm != x or (st == "completed" and c != "success") for nm, st, c in runs)]
        if bad:
            return failed_why(bad, check_errors(repo, head) if "check" in bad else [])
        if i >= absent * 2 and not any(nm in names for nm, _, _ in runs):
            return (f"no `check` run on this commit after {absent} minutes (GitHub runs no workflow on a pull request that "
                    "conflicts with main, nor on a first pull request before an owner approves it); comment `/verify` once it has run")
        time.sleep(30)
    return f"the {', '.join(names)} jobs did not finish within {minutes} minutes"


def comment(repo: str, n: int, text: str, force: bool = False) -> None:
    """A comment of the gate on the pull request, unless its last one says the same (FORCE: post it anyway, so an
    explicit `/verify` always gets an answer, even one the gate already gave: issue #237)."""
    body = f"{MARK}\n{text}"
    if not force:
        last = [c["body"] for c in gh_list(f"repos/{repo}/issues/{n}/comments", "{login: .user.login, body}", "per_page=100")
                if c["login"] == "github-actions[bot]" and MARK in c["body"]][-1:]
        if last == [body]:
            return
    gh("api", "-X", "POST", f"repos/{repo}/issues/{n}/comments", body={"body": body})


def run_url() -> str:
    """The page of this workflow run (one per gate run: its `gate` and `merge` jobs share it), or "" outside CI."""
    rid = os.environ.get("GITHUB_RUN_ID")
    return f"{os.environ.get('GITHUB_SERVER_URL', 'https://github.com')}/{os.environ['GITHUB_REPOSITORY']}/actions/runs/{rid}" if rid else ""


def status(repo: str, head: str, state: str, text: str) -> None:
    body = {"state": state, "context": "gate", "description": text[:140]}
    if url := run_url():
        body["target_url"] = url  # which gate run said it: superseded() tells runs apart by it
    gh("api", "-X", "POST", f"repos/{repo}/statuses/{head}", body=body)


def superseded(statuses: list[dict], ours: str) -> bool:
    """Whether a newer gate run took up the same head commit after run OURS: STATUSES as GitHub lists a commit's
    statuses, newest first. Each gate run's `gate` job posts a status first thing, so a run is newer than ours when
    its first `gate` status is later than ours. Without our own status (or outside CI), nothing is superseded."""
    first: dict[str, str] = {}
    for s in reversed(statuses):  # oldest first
        if s.get("context") == "gate" and s.get("target_url"):
            first.setdefault(s["target_url"], s["created_at"])
    return bool(ours) and ours in first and any(t > first[ours] for u, t in first.items() if u != ours)


def refuse(repo: str, n: int, head: str, why: list[str], force: bool = False) -> None:
    comment(repo, n, "\n".join(["**Gate:** not merged.", ""] + [f"- {x}" for x in why] +
                               ["", "Fix it and push, or comment `/verify` to run the gate again. `uv run tools/gate.py --local` says "
                                "before a push what the gate would refuse. What the gate cannot merge waits for an owner."]), force=force)
    status(repo, head, "failure", why[0])


def requeue(repo: str, n: int, head: str, statuses: list[dict], why: str, force: bool = False) -> bool:
    """When main moved under a merge whose checks hold: one new gate run for the same head (gate.yml's
    workflow_dispatch), said on the pull request, unless REQUEUES were already queued for this head (counted from its
    statuses, as GitHub lists them). False when it queued none: the caller refuses (issue #1489)."""
    done = sum(1 for s in statuses if s.get("context") == "gate" and (s.get("description") or "").startswith(REQUEUED))
    if done >= REQUEUES:
        return False
    try:
        gh("workflow", "run", "gate.yml", "-R", repo, "--ref", "main", "-f", f"pr={n}")
    except GhError:
        return False
    status(repo, head, "pending", f"{REQUEUED} ({done + 1} of {REQUEUES})")
    comment(repo, n, f"**Gate:** not merged yet: {why}. Every check held; the gate runs again on this commit by itself "
                     f"({done + 1} of {REQUEUES}), and nobody needs to comment `/verify`.", force=force)
    return True


def node_checks(new: dict[str, str], tries: int = TRIES) -> list[str]:
    """What the archive node contradicts in these cards and triage entries, or why it could not be asked."""
    if log_windows(new) > MAX_LOG_WINDOWS:
        return [f"its `logs` checks take {log_windows(new):,} requests to the node, more than the gate makes for one pull request "
                f"({MAX_LOG_WINDOWS:,}): narrow their ranges, or an owner merges it"]
    blocks = [b for b in (split(t)[0].get("block") for t in new.values()) if isinstance(b, int)] or [0]
    for attempt in range(tries):
        forward()
        down, again = health(blocks, address(next(iter(new.values()))) or "0x" + "0" * 40)
        if not down or not again or attempt + 1 == tries:
            break
        time.sleep(PAUSE)
    if down:
        return [down if not again else f"the archive node did not answer ({tries} tries, {PAUSE // 60} minutes apart): {down}; "
                "comment `/verify` once it is back"]
    return [f"`{p}`: {x}" for p, x in sorted(facts(new, tries).items())]


def run(n: int, dry: bool) -> int:
    """The checks of one pull request (gate.yml's `gate` job): a refusal is said on the pull request; a pull request that
    passes is handed to the `merge` job (its head commit, in the job's `head` output)."""
    repo = os.environ.get("GITHUB_REPOSITORY") or gh("repo", "view", "--json", "nameWithOwner", "-q", ".nameWithOwner").strip()
    pr = json.loads(gh("api", f"repos/{repo}/pulls/{n}"))
    author, head = pr["user"]["login"], pr["head"]["sha"]
    said, by = os.environ.get("COMMENT", "").split(), os.environ.get("COMMENT_BY", "")
    if said and not (said[0] == "/verify" and (by == author or by in MAINTAINERS)):
        return 0
    if pr["state"] != "open":
        return 0
    if said and os.environ.get("COMMENT_ID") and not dry:
        subprocess.run(["gh", "api", "-X", "POST", f"repos/{repo}/issues/comments/{os.environ['COMMENT_ID']}/reactions",
                        "-f", "content=eyes"], capture_output=True)
    if not dry:
        status(repo, head, "pending", "checking")  # a run that dies leaves this, not an older answer
    files = gh_list(f"repos/{repo}/pulls/{n}/files", "{status, filename, previous_filename}", "per_page=100")
    if not (got := fetch(f"pull/{n}/head", head)):
        why = (f"the gate cannot fetch this pull request's head `{head[:12]}`: GitHub gives it neither as `pull/{n}/head` "
               f"nor as the second parent of `pull/{n}/merge`; comment `/verify` to try again, or an owner merges it")
        if dry:
            print(f"- {why}")
            return 0
        comment(repo, n, f"**Gate:** not merged: {why}.", force=bool(said))
        status(repo, head, "failure", "the gate cannot fetch the head commit")
        return 0
    if got != head:
        return 0  # a push since this run started: the gate runs again on the new commit
    new, old = texts(files, head, "HEAD")  # by hash: after the merge ref, FETCH_HEAD is not the head
    why = blockers(author, pr["draft"], {x["name"] for x in pr.get("labels") or []}, files, new, old,
                   workers((ROOT / ".github" / "swarm-workers").read_text(encoding="utf-8")), queue(), lanes_held(repo, author), pr["changed_files"],
                   lambda p: first_author(repo, p), lists=published("HEAD", head))
    why += set_aside_check(files, new, head, "HEAD")
    if len(files) <= MAX_FILES and (odd := odd_modes(head, files)):
        why.append("it holds files that are not plain files (a symlink, an executable): " + ", ".join(f"`{p}`" for p in odd[:10]))
    if conflicts := merge_tree(ROOT, fetch("main"), head)[0]:  # GitHub runs no check
        why.insert(0, conflict_why(conflicts))                  # on a conflicting pull request, so say so rather than wait
    if not why:
        late = wait_checks(repo, head)  # gate.yml starts when the check workflow ends: both jobs have a result by then
        why += [late] if late else []
    if not why and new:
        why += node_checks(new)
    if dry:
        print("\n".join(f"- {x}" for x in why) or "every check holds: the merge step would judge it against main")
        return 0
    if why:
        refuse(repo, n, head, why, force=bool(said))
        return 0
    # Statuses belong to commits, which can be shared by several pull requests, even with different bases.
    status(repo, head, "pending", f"{WAITING} (#{n} into main)" if pr["base"]["ref"] == "main" else WAITING)
    if os.environ.get("GITHUB_OUTPUT"):
        with open(os.environ["GITHUB_OUTPUT"], "a", encoding="utf-8") as f:
            f.write(f"head={head}\n")
    return 0


def gate_statuses(repo: str, head: str) -> list[dict]:
    return gh_list(f"repos/{repo}/commits/{head}/statuses", "select(.context == \"gate\") | "
                   "{context, target_url, created_at, description, state, login: .creator.login}", "per_page=100")


def waiting(repo: str, n: int, statuses: list[dict]) -> str:
    """Only the gate's own handoff for this PR on this commit, never another PR sharing its head or a dead run."""
    if not statuses:
        return ""
    s = statuses[0]
    url = s.get("target_url") or ""
    prefix = run_url().rpartition("/")[0] + "/"
    if (s.get("login") != "github-actions[bot]" or s.get("state") != "pending" or
            s.get("description") != f"{WAITING} (#{n} into main)" or not url.startswith(prefix) or
            not url[len(prefix):].isdigit() or superseded(statuses, url)):
        return ""
    if url != run_url():
        jobs = json.loads(gh("api", f"repos/{repo}/actions/runs/{url[len(prefix):]}/jobs"))["jobs"]
        if not (any(j["name"] == "gate" and j["conclusion"] == "success" for j in jobs) and
                any(j["name"] == "merge" and j["status"] in ("pending", "queued", "waiting") for j in jobs)):
            return ""
    return url


def dependencies(main: str, tree: str) -> set[str]:
    """Disjoint paths alone could let one PR supply another's missing card, code or queue row, or hide a duplicate.
    Reserve both sides of moves, including the old and new keys used by build.cross_check and queue()."""
    keys = set()
    changes = iter(git("diff", "--no-renames", "--name-status", "-z", main, tree).split("\0"))
    for change, path in zip(changes, changes):
        keys.add(path)
        if ADDED_ROWS.match(path) or STATE_FILE.match(path):
            # A lane file can hold thousands of unrelated rows. Reserve only changed lines, including deletions.
            before = Counter() if change == "A" else Counter(git("show", f"{main}:{path}").splitlines())
            after = Counter() if change == "D" else Counter(git("show", f"{tree}:{path}").splitlines())
            for line in (before - after) | (after - before):
                if not line.strip():
                    continue
                if ADDED_ROWS.match(path):
                    keys.add(json.loads(line)["address"].lower())
                elif (key := line.split("\t", 1)[0]) != "key":
                    keys.add(key.rsplit("|", 1)[1].lower())
            continue
        if not path.startswith(("triage/", "findings/", "fixed/")):
            continue
        keys.add(Path(path).stem)
        for ref in ([tree] if change == "A" else [main] if change == "D" else [main, tree]):
            f, body = split(git("show", f"{ref}:{path}"))
            if not isinstance(f.get("contract"), dict) or not isinstance(f.get("related") or [], list):
                return set()  # leave a malformed merge for the ordinary build to diagnose
            c = f["contract"]
            keys.add(str(c.get("address")).lower())
            keys.update(str(r) for r in f.get("related") or [])
            if f.get("duplicate_of"):
                keys.add(str(f["duplicate_of"]))
            if parent := build.COPY_OF.search(body):
                keys.add(parent[1])
            if c.get("code") == "decompiled":
                keys.add(str(c.get("code_url")))
    return keys


def eligible(pr: dict, head: str, allowed: set[str]) -> bool:
    return (pr["state"] == "open" and pr["head"]["sha"] == head and pr["base"]["ref"] == "main" and
            not blockers(pr["user"]["login"], pr["draft"], {x["name"] for x in pr["labels"]}, [], {}, {}, allowed, set()))


def batch(repo: str, n: int, head: str, allowed: set[str]) -> tuple[str, list[tuple[int, str, str, str]]]:
    """Build local merge commits in order. Each must make exactly the same change as merging that head alone."""
    main = base = fetch("main")
    group, used = [], set()
    pulls = gh_list(f"repos/{repo}/pulls", "{number, head: .head.sha}", "state=open", "base=main", "per_page=100", "sort=updated")
    for p in [{"number": n, "head": head}, *pulls[:30]]:
        number, sha = p["number"], p["head"]
        if group and number == n:
            continue
        url = waiting(repo, number, gate_statuses(repo, sha)) if group else run_url()
        if not url or (group and url == run_url()):
            continue
        pr = json.loads(gh("api", f"repos/{repo}/pulls/{number}"))
        if not eligible(pr, sha, allowed) or fetch(f"pull/{number}/head", sha) != sha:
            if not group:
                break
            continue
        conflicts, tree = merge_tree(ROOT, main, sha)
        if conflicts:
            if not group:
                break  # the normal single path names the conflicting files
            continue
        keys = dependencies(main, tree)
        if not keys or keys & used:
            if not group:
                break
            continue
        if group:
            conflicts, combined = merge_tree(ROOT, base, sha)
            if conflicts or git("diff", "--raw", "--no-abbrev", "--no-renames", base, combined) != git(
                    "diff", "--raw", "--no-abbrev", "--no-renames", main, tree):
                continue
            tree = combined
        group.append((number, sha, url, tree))
        used.update(keys)
        if len(group) == 4:  # leave time for individual builds in the hour-long merge job
            break
        base = git("-c", "user.name=gate", "-c", "user.email=gate@localhost", "commit-tree", tree,
                   "-p", base, "-p", sha, "-m", f"test merge #{number}").strip()
    return main, group


def merge(n: int, head: str) -> int:
    """The merge of a pull request whose checks hold at HEAD (gate.yml's `merge` job, which runs one at a time): main's
    rules on a local merge into main as it is now, then the merge, unless main moved meanwhile (an owner's merge):
    then once more. When main moved three times, or GitHub refuses the merge because main moved, the gate runs again
    on the same head (requeue), up to REQUEUES times. When GitHub refuses it as not cleanly mergeable while the gate's own
    merge-tree of the head on main is clean, GitHub's mergeability was stale: the gate tries again, TRIES times, PAUSE
    apart, and names conflicting files only when its own merge-tree finds them (#7135). A merge job that waited its turn while a newer gate run took up
    the same pull request, or while the pull request moved, ends at once: the newer run answers (issue #312)."""
    repo = os.environ.get("GITHUB_REPOSITORY") or gh("repo", "view", "--json", "nameWithOwner", "-q", ".nameWithOwner").strip()
    allowed = workers((ROOT / ".github" / "swarm-workers").read_text(encoding="utf-8"))
    verify = os.environ.get("COMMENT", "").split()[:1] == ["/verify"]  # always answer an explicit `/verify` (#237)
    statuses = gate_statuses(repo, head)
    if superseded(statuses, run_url()):
        print("a newer gate run took up this pull request: it answers, and merges it if its checks hold; this run ends")
        return 0
    if not run_url() or waiting(repo, n, statuses) != run_url():
        return merge_one(repo, n, head, allowed, statuses, verify)
    try:
        main, group = batch(repo, n, head, allowed)
    except Exception as e:  # only batch assembly is optional: no approval or merge has been attempted yet
        print(f"Cannot assemble a batch ({type(e).__name__}: {e}); checking #{n} alone")
        group = []
    if len(group) < 2:
        return merge_one(repo, n, head, allowed, statuses, verify, run_url())
    print("Checking together:", ", ".join(f"#{number}" for number, *_ in group), flush=True)
    try:
        problems = check_tree(group[-1][3])
    except Exception as e:  # an export failure or timeout is no verdict on any member
        problems = [f"{type(e).__name__}: {e}"]
    if problems:
        print("Combined checks failed; checking one at a time:", *problems, sep="\n", flush=True)
    result = 0
    for number, sha, url, tree in group:
        current = gate_statuses(repo, sha)
        if waiting(repo, number, current) != url:
            break  # the remaining jobs still have their own turns
        if problems:
            result |= merge_one(repo, number, sha, allowed, current, verify if number == n else True, url)
            continue
        pr = json.loads(gh("api", f"repos/{repo}/pulls/{number}"))
        if not eligible(pr, sha, allowed) or gh("api", f"repos/{repo}/branches/main", "--jq", ".commit.sha").strip() != main:
            if number == n:
                return merge_one(repo, n, head, allowed, current, verify, url)
            break
        result = finish(repo, number, sha, pr, current, verify if number == n else True)
        if result == STALE:
            result = merge_one(repo, number, sha, allowed, current, verify if number == n else True, url, stale=1)
            break
        if result or number == group[-1][0]:
            break
        # A refused merge, an owner's push or a different merge result invalidates the rest of the batch.
        tip = json.loads(gh("api", f"repos/{repo}/branches/main"))["commit"]
        if [p["sha"] for p in tip["parents"]] != [main, sha] or tip["commit"]["tree"]["sha"] != tree:
            break
        main = tip["sha"]
    return result


def merge_one(repo: str, n: int, head: str, allowed: set[str], statuses: list[dict], verify: bool, url: str = "",
              stale: int = 0) -> int:
    """Judge the pull request against main as it is now and merge it. STALE, GitHub's refusal of a merge the gate's own
    merge finds clean, waits PAUSE and judges it all again from the pull request's labels to the build on a fresh main,
    up to TRIES times (#7135): main or the pull request can change during the wait."""
    while True:
        if stale:
            print(f"GitHub's mergeability was stale: the merge is clean here; judging again in {PAUSE // 60} minutes "
                  f"({stale} of {TRIES})", flush=True)
            time.sleep(PAUSE)
            statuses = gate_statuses(repo, head)
            if superseded(statuses, run_url()):
                return 0  # a newer gate run took up this pull request during the wait: it answers
        result = judge_and_finish(repo, n, head, allowed, statuses, verify, url, stale)
        if result != STALE:
            return result
        stale += 1


def judge_and_finish(repo: str, n: int, head: str, allowed: set[str], statuses: list[dict], verify: bool, url: str,
                     stale: int) -> int:
    for _ in range(3):
        pr = json.loads(gh("api", f"repos/{repo}/pulls/{n}"))
        if pr["state"] != "open" or pr["head"]["sha"] != head or (url and pr["base"]["ref"] != "main"):
            return 0  # closed, or pushed to since its checks: the gate runs again on the new commit
        why = blockers(pr["user"]["login"], pr["draft"], {x["name"] for x in pr.get("labels") or []}, [], {}, {}, allowed, set())
        if not why:
            conflict, problems, main = merged(repo, n, head)
            why = [conflict] if conflict else problems
        if url:
            if waiting(repo, n, gate_statuses(repo, head)) != url:
                return 0
            if not why and not eligible(json.loads(gh("api", f"repos/{repo}/pulls/{n}")), head, allowed):
                continue  # re-read a late label, draft or push before approving
        if why:
            if url:
                print(f"Individual check: #{n} failed:", *why, sep="\n", flush=True)
            refuse(repo, n, head, why, force=verify)
            return 0
        if gh("api", f"repos/{repo}/branches/main", "--jq", ".commit.sha").strip() == main:
            break
    else:
        if not requeue(repo, n, head, statuses, "main moved three times while this was judged against it", verify):
            refuse(repo, n, head, ["main moved three times while this was judged against it: comment `/verify` to try again"], force=verify)
        return 0
    return finish(repo, n, head, pr, statuses, verify, stale)


def finish(repo: str, n: int, head: str, pr: dict, statuses: list[dict], verify: bool, stale: int = 0) -> int:
    """Approve and merge, once: 0 merged or left to a newer run, 1 refused, STALE when GitHub refused it as not cleanly
    mergeable while the gate's own merge-tree of the head on main is clean (STALE times before this one)."""
    gh("pr", "review", str(n), "-R", repo, "--approve", "--body", "The gate's checks hold: see its comment.")
    base = str((pr.get("base") or {}).get("ref") or "main")
    try:
        gh("pr", "merge", str(n), "-R", repo, "--merge", "--match-head-commit", head)
    except GhError as e:
        if json.loads(gh("api", f"repos/{repo}/pulls/{n}"))["head"]["sha"] != head:
            return 0  # pushed to while main's rules ran: GitHub judges the new head (its checks pending), and the gate runs on it
        if (("Base branch was modified" in str(e) or "base branch policy prohibits" in str(e))
                and requeue(repo, n, head, statuses, "GitHub refused the merge of this commit for a moment (main moved, or its checks were being re-read)", verify)):
            return 0
        if "cannot be cleanly created" not in str(e):
            refuse(repo, n, head, [f"every check holds, but GitHub refused the merge: {str(e)[:300]}"], force=verify)
            return 1
        # GitHub's test merge can stay stale after a batch of merges (#7106): the gate's own merge decides
        fetch(f"pull/{n}/head", head)
        conflicts, _ = merge_tree(ROOT, fetch(base), head)
        if conflicts:
            refuse(repo, n, head, [conflict_why(conflicts)], force=verify)
            return 1
        if stale == TRIES:
            refuse(repo, n, head, [f"every check holds and it merges cleanly here, but GitHub refused the merge {TRIES + 1} times, "
                                   f"{PAUSE // 60} minutes apart: GitHub's mergeability was stale; comment `/verify` to try again"], force=verify)
            return 1
        return STALE
    # a merge by the workflow's token is a push that starts no workflow, so the gate starts what it would have. Into
    # main: the site (pages.yml) and check.yml on the new main. Into another branch (a stamp into another pull request's
    # branch, which is in this repository): main did not move, so only check.yml on that branch, whose new head then gets
    # the `check` and `site` jobs wait_checks() asks for, and the parent's gate (gate.yml's repository_dispatch)
    if base == "main":
        for wf in ("pages.yml", "check.yml"):
            gh("workflow", "run", wf, "-R", repo, "--ref", "main")
    else:
        gh("workflow", "run", "check.yml", "-R", repo, "--ref", base)
        if parent := parent_pr(repo, base):
            gh("api", "-X", "POST", f"repos/{repo}/dispatches",
               body={"event_type": "gate-parent", "client_payload": {"pr": int(parent)}})
    comment(repo, n, "**Gate:** merged. Every fact and check held on the node, and main's rules pass with this merged in."
                     + (f" GitHub's mergeability was stale: it refused the merge {stale} time{'s' if stale > 1 else ''} while "
                        "the merge was clean here, and the gate tried again." if stale else ""))
    status(repo, head, "success", "merged")
    return 0


def local(login: str | None, ref: str | None) -> int:
    """Before a push: the gate's rules on this clone's commits since REF, as far as a clone can tell. Prints what would
    stop the merge and what it could not judge; exit 1 when something would stop it."""
    ref = ref or ("upstream/main" if "upstream" in git("remote").split() else "origin/main")
    files = []
    for line in git("diff", "--name-status", "-M", git("merge-base", ref, "HEAD").strip(), "HEAD").splitlines():
        st, *paths = line.split("\t")
        files.append({"status": {"A": "added", "D": "removed", "M": "modified", "R": "renamed", "C": "copied"}.get(st[0], "changed"),
                      "filename": paths[-1], "previous_filename": paths[0] if len(paths) > 1 else None})
    new, old = texts(files, "HEAD", ref)
    skipped, held, finder = [], None, None
    try:
        login = login or gh("api", "user", "--jq", ".login").strip()
        repo = re.search(r"github\.com[:/](.+?)(?:\.git)?$", git("remote", "get-url", ref.split("/")[0]).strip()).group(1)
        held, finder = lanes_held(repo, login), lambda p: first_author(repo, p, ref)
    except (OSError, subprocess.CalledProcessError, GhError, AttributeError):
        skipped.append("whether you hold the lane whose files you change, and who filed the discoveries you confirm (needs `gh`, logged in)"
                       + ("" if login else "; whether you are listed (--as LOGIN)"))
    why = blockers(login or "", False, set(), files, new, old, workers(git("show", f"{ref}:.github/swarm-workers")) if login else {""},
                   queue(ref), held, finder=finder, lists=published(ref, "HEAD"))
    why += set_aside_check(files, new, "HEAD", ref)
    if odd := odd_modes("HEAD", files):
        why.append("it holds files that are not plain files (a symlink, an executable): " + ", ".join(f"`{p}`" for p in odd[:10]))
    for what, cmd in (("tools/build.py", [sys.executable, str(ROOT / "tools" / "build.py")]),
                      ("the queue's files (review.rows check)", [sys.executable, "-m", "review.rows", "check"])):
        r = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True)
        why += [f"{what}: {x[:300]}" for x in (r.stdout.strip().splitlines() or [r.stderr.strip()[-300:]])[:10]] if r.returncode else []
    if new and os.environ.get("ETH_RPC_URL"):
        why += node_checks(new, tries=1)
    elif new:
        skipped.append(f"the facts and checks of {len(new)} cards or triage entries on a node (no ETH_RPC_URL): the gate reads them all again")
    if dirty := git("status", "--porcelain", "--", "findings", "fixed", "triage", "code", "review").strip().splitlines():
        skipped.append(f"{len(dirty)} uncommitted changes under findings/, fixed/, triage/, code/ or review/: the rules read your commits (and "
                       "tools/build.py your files as they are)")
    skipped += ["the `check` and `site` jobs, and main as it is when your turn to merge comes: GitHub's side"]
    print(f"{len(files)} files changed since {ref}, {len(new)} cards or triage entries" + (f", as @{login}" if login else ""))
    print("\n".join(["would stop the merge:"] + [f"- {x}" for x in why]) if why else "nothing here would stop the merge")
    print("\n".join(["not judged here:"] + [f"- {x}" for x in skipped]))
    return 1 if why else 0


def selftest() -> int:
    """The merge rules (blockers) on made-up pull requests."""
    named_example = (ROOT / "templates/examples/findings/etherdelta-8d12a197-order-signature.md").read_text(encoding="utf-8")
    example = named_example.replace("\n  project: etherdelta\n", "\n  project:\n")  # the cases below name no team; those after them do
    assert example != named_example, "selftest is out of date: the example card's project line"
    row = "0x8d12a197cb00d4747a1fe03395095ce2a5cc6819"  # the example card's contract, a row of the queue here
    ok_ = {"reason": "every claim holds"}
    card = stamped(example, "someone, DeepSeek", ok_, "test")
    files_only = stamped(example, "someone, DeepSeek", ok_, "test", node=False)
    other = stamped(example.replace(row, "0x" + "1" * 40), "someone, DeepSeek", ok_, "test")  # a study's card for a contract that is no row
    found = example.replace(row, "0x" + "1" * 40).replace("\nstudy: top-callers-classification\n", "\nstudy:\n")  # a discovery, unchecked
    alone = stamped(found, "someone, DeepSeek", ok_, "test")
    waiting = stamped(found.replace("status: confirmed", "status: candidate"), "someone, DeepSeek", ok_, "test")  # checked by its own finder
    rerated = card.replace("severity: HIGH", "severity: MEDIUM")
    booked = card.replace("\nrelated: []\n", "\nrelated: [some-other-card]\n")
    assert rerated != card and booked != card, "selftest is out of date: the example card's severity and related lines"
    missing_whose = example.replace("  whose: users\n", "  whose:\n")
    assert missing_whose != example, "selftest is out of date: the example card's whose line"
    unowned = stamped(missing_whose, "someone, DeepSeek", ok_, "test")
    unowned_changed = stamped(missing_whose.replace("severity: HIGH", "severity: MEDIUM"), "someone, DeepSeek", ok_, "test")
    same_family = stamped(example, "someone, Claude", ok_, "test")
    other_family = stamped(example, "someone, DeepSeek", ok_, "test")
    unknown_review = stamped(example, "someone", ok_, "test")
    no_family_src = example.replace("  who: hand classification (Claude Opus agents reading verified source and bytecode)\n",
                                    "  who: hand classification\n")
    assert no_family_src != example, "selftest is out of date: the example card's source who line"
    no_family = stamped(no_family_src, "someone", ok_, "test")
    no_family_claude = stamped(no_family_src, "someone, Claude", ok_, "test")
    two_family_src = example.replace("  who: hand classification (Claude Opus agents reading verified source and bytecode)\n",
                                     "  who: Claude and GPT agents reading verified source\n")
    assert two_family_src != example, "selftest is out of date: the example card's source who line"
    two_family_gpt = stamped(two_family_src, "someone, GPT", ok_, "another model, from --prepare")
    two_family_deepseek = stamped(two_family_src, "someone, DeepSeek", ok_, "another model, from --prepare")
    claude_id_deepseek = stamped(example, "claude-lab:T-1, DeepSeek", ok_, "another model, from --prepare")
    tool_claude_deepseek = stamped(example, "someone, DeepSeek", ok_, "claude-sonnet-5-5")
    tool_codex_claude = stamped(example, "someone, Claude", ok_, "codex")
    medium_claude = stamped(example.replace("severity: HIGH", "severity: MEDIUM"), "someone, Claude", ok_, "test")
    old_other = stamped(example.replace("severity: HIGH", "severity: MEDIUM"), "someone, DeepSeek", ok_, "another model, from --prepare")
    older_other_up = stamped(old_other.replace("severity: MEDIUM", "severity: HIGH").replace("status: confirmed", "status: candidate"),
                             "someone, Claude", ok_, "another model, from --prepare")
    now_other_old = stamped(old_other.replace("severity: MEDIUM", "severity: HIGH"), "someone, Claude", ok_, "another model, from --prepare")
    booked_other = stamped(example.replace("related: []", "related: [some-other-card]"), "someone, Claude", ok_, "test")
    critical_repro = example.replace("status: confirmed", "status: reproduced").replace("severity: HIGH", "severity: CRITICAL")
    assert critical_repro != example, "selftest is out of date: the example card's status or severity lines"
    ok = {"someone"}
    f = lambda status, path, prev=None: {"status": status, "filename": path, "previous_filename": prev}
    lane = [f("modified", "review/state/reader-10.tsv"), f("modified", "review/ledger/reader-10.tsv")]
    cases = [
        ("a lane's filing", [f("added", "findings/a.md"), *lane], {"findings/a.md": card}, {}, None),
        ("an author not in the list", [f("added", "findings/a.md")], {"findings/a.md": card}, {}, "not in `.github/swarm-workers`"),
        ("a change of the tools", [f("modified", "tools/build.py")], {}, {}, "only an owner merges"),
        ("a change of patterns.md", [f("modified", "patterns.md"), f("added", "triage/x.md")], {"triage/x.md": alone}, {}, "only an owner merges"),
        ("the allowlist itself", [f("modified", ".github/swarm-workers")], {}, {}, "only an owner merges"),
        ("the lanes", [f("modified", "review/lanes.tsv")], {}, {}, "only an owner merges"),
        ("another lane's files", [f("added", "findings/a.md"), f("modified", "review/state/reader-11.tsv")], {"findings/a.md": card}, {}, "does not hold"),
        ("a discovery filed in the queue", [f("added", "triage/x.md")], {"triage/x.md": example.replace(row, "0x" + "1" * 40)}, {}, None),
        ("a discovery moved from the queue", [f("renamed", "findings/x.md", "triage/x.md")], {"findings/x.md": alone}, {"triage/x.md": alone}, None),
        ("a discovery moved and rewritten", [f("removed", "triage/x.md"), f("added", "findings/x.md")],
         {"findings/x.md": alone}, {"triage/x.md": alone}, None),
        ("a discovery straight into findings/", [f("added", "findings/x.md")], {"findings/x.md": alone}, {}, "only from the queue"),
        ("a study's card for a contract that is no row", [f("added", "findings/y.md")], {"findings/y.md": other}, {}, "only from the queue"),
        ("a discovery from a triage entry not on main", [f("added", "triage/x.md"), f("added", "findings/x.md")],
         {"triage/x.md": alone, "findings/x.md": alone}, {}, "only from the queue"),
        ("a triage entry replaced by a card for another contract", [f("removed", "triage/x.md"), f("added", "findings/x.md")],
         {"findings/x.md": alone}, {"triage/x.md": card}, "only from the queue"),
        ("a triage entry removed alone", [f("removed", "triage/x.md")], {}, {"triage/x.md": alone}, "it removes"),
        ("a triage entry renamed", [f("renamed", "triage/y.md", "triage/x.md")], {"triage/y.md": alone}, {"triage/x.md": alone}, None),
        ("a card removed, its contract left without one", [f("removed", "findings/a.md")], {}, {"findings/a.md": card}, "it removes"),
        ("a card replaced by one for the same contract", [f("removed", "findings/a.md"), f("added", "findings/b.md")],
         {"findings/b.md": card}, {"findings/a.md": card}, None),
        ("a card renamed", [f("renamed", "findings/b.md", "findings/a.md")], {"findings/b.md": example}, {"findings/a.md": example}, None),
        ("a card replaced by one for another contract", [f("removed", "findings/a.md"), f("added", "findings/b.md")],
         {"findings/b.md": other}, {"findings/a.md": card}, "it removes"),
        ("a card rewritten for another contract", [f("modified", "findings/a.md")], {"findings/a.md": other}, {"findings/a.md": card}, "it removes"),
        ("a card that enters with no recorded check", [f("added", "findings/a.md"), *lane], {"findings/a.md": example}, {}, "records no check"),
        ("a card that enters with a check made without a node", [f("added", "findings/a.md"), *lane], {"findings/a.md": files_only}, {}, "records no check"),
        ("a card whose claims changed after its check", [f("modified", "findings/a.md")], {"findings/a.md": rerated}, {"findings/a.md": card}, "records no check"),
        ("a card whose claims changed, checked again without a node", [f("modified", "findings/a.md")],
         {"findings/a.md": stamped(example.replace("severity: HIGH", "severity: MEDIUM"), "someone, DeepSeek", ok_, "test", node=False)}, {"findings/a.md": example}, None),
        ("a card whose bookkeeping changed", [f("modified", "findings/a.md")], {"findings/a.md": booked}, {"findings/a.md": example}, None),
        ("a fixed card whose bookkeeping changed", [f("modified", "fixed/a.md")], {"fixed/a.md": booked}, {"fixed/a.md": example}, None),
        ("a fixed card whose claims changed", [f("modified", "fixed/a.md")], {"fixed/a.md": rerated}, {"fixed/a.md": card}, "only an owner merges"),
        ("a card moved into fixed/", [f("renamed", "fixed/a.md", "findings/a.md")], {"fixed/a.md": card}, {"findings/a.md": card}, "only an owner merges"),
        ("a card moved out of fixed/", [f("renamed", "findings/a.md", "fixed/a.md")], {"findings/a.md": card}, {"fixed/a.md": card}, "only an owner merges"),
        ("a card added to fixed/", [f("added", "fixed/a.md")], {"fixed/a.md": card}, {}, "only an owner merges"),
        ("a card removed from fixed/", [f("removed", "fixed/a.md")], {}, {"fixed/a.md": card}, "only an owner merges"),
        ("a triage entry removed beside its contract's fixed card", [f("removed", "triage/x.md"), f("modified", "fixed/a.md")],
         {"fixed/a.md": alone.replace("\nrelated: []\n", "\nrelated: [some-other-card]\n")}, {"triage/x.md": alone, "fixed/a.md": alone}, "it removes"),
        ("decompiled code and a held row's work", [f("added", "code/abc.sol"), f("added", "review/held/0xab-x/out/draft.json"), *lane], {}, {}, None),
        ("a held row's work without a lane", [f("added", "review/held/0xab-x/out/draft.json")], {}, {}, "holds no lane"),
        ("more cards than one pull request takes", [f("added", f"findings/c{i}.md") for i in range(MAX_CARDS + 1)],
         {f"findings/c{i}.md": card for i in range(MAX_CARDS + 1)}, {}, "at most"),
    ]
    wrong = []
    for status in ("confirmed", "reproduced"):
        for empty in ("  whose:\n", "", '  whose: ""\n', '  whose: "  "\n'):
            text = stamped(missing_whose.replace("status: confirmed", f"status: {status}").replace("  whose:\n", empty),
                           "someone, DeepSeek", ok_, "test")
            cases.append((f"an entering {status} card with empty whose ({empty!r})", [f("added", "findings/a.md")],
                          {"findings/a.md": text}, {}, "empty `value.whose`"))
    cases += [
        ("changed claims with empty whose", [f("modified", "findings/a.md")],
         {"findings/a.md": unowned_changed}, {"findings/a.md": unowned}, "empty `value.whose`"),
        ("a candidate confirmed with empty whose", [f("modified", "findings/a.md")],
         {"findings/a.md": unowned}, {"findings/a.md": missing_whose.replace("status: confirmed", "status: candidate")}, "empty `value.whose`"),
        ("a triage card entering with empty whose", [f("renamed", "findings/a.md", "triage/a.md")],
         {"findings/a.md": unowned}, {"triage/a.md": missing_whose}, "empty `value.whose`"),
        ("a candidate entering with empty whose", [f("added", "findings/a.md")],
         {"findings/a.md": stamped(missing_whose.replace("status: confirmed", "status: candidate"), "someone, DeepSeek", ok_, "test")}, {}, None),
        ("a triage entry with empty whose", [f("added", "triage/a.md")], {"triage/a.md": missing_whose}, {}, None),
        ("a confirmed card that holds nothing, entering with empty whose", [f("added", "findings/a.md")],
         {"findings/a.md": stamped(missing_whose.replace("  usd: 36707185\n", "  usd: 0\n"), "someone, DeepSeek", ok_, "test")}, {}, None),
        ("bookkeeping with empty whose", [f("modified", "findings/a.md")],
         {"findings/a.md": unowned.replace("related: []", "related: [some-other-card]")}, {"findings/a.md": unowned}, None),
        ("renaming with empty whose", [f("renamed", "findings/b.md", "findings/a.md")],
         {"findings/b.md": unowned}, {"findings/a.md": unowned}, None),
        ("an untouched card with empty whose", [f("added", "code/a.sol")], {}, {"findings/a.md": unowned}, None),
        ("a HIGH card confirmed with only its sources' family in reviews", [f("added", "findings/a.md")],
         {"findings/a.md": same_family}, {}, "another model family"),
        ("a HIGH card confirmed with a review from another family", [f("added", "findings/a.md")],
         {"findings/a.md": other_family}, {}, None),
        ("a CRITICAL card reproduced with only its sources' family in reviews", [f("added", "findings/a.md")],
         {"findings/a.md": stamped(critical_repro, "someone, Claude", ok_, "test")}, {}, "another model family"),
        ("a CRITICAL card reproduced with a review from another family", [f("added", "findings/a.md")],
         {"findings/a.md": stamped(critical_repro, "someone, DeepSeek", ok_, "test")}, {}, None),
        ("a HIGH card confirmed with no recorded family", [f("added", "findings/a.md")],
         {"findings/a.md": no_family}, {}, "counts as unknown"),
        ("a HIGH card confirmed whose reviews record no family", [f("added", "findings/a.md")],
         {"findings/a.md": unknown_review}, {}, "verify_card.py --stamp"),
        ("a candidate confirmed with only its sources' family in reviews", [f("modified", "findings/a.md")],
         {"findings/a.md": same_family},
         {"findings/a.md": stamped(example.replace("status: confirmed", "status: candidate"), "someone, Claude", ok_, "test")},
         "another model family"),
        ("a confirmed HIGH card whose status stays confirmed and reviews record no family", [f("modified", "findings/a.md")],
         {"findings/a.md": stamped(example.replace("related: []", "related: [some-other-card]"), "someone", ok_, "test")},
         {"findings/a.md": unknown_review}, None),
        ("a MEDIUM card confirmed with only its sources' family in reviews", [f("added", "findings/a.md")],
         {"findings/a.md": stamped(example.replace("severity: HIGH", "severity: MEDIUM"), "someone, Claude", ok_, "test")}, {}, None),
        ("a candidate HIGH card with only its sources' family in reviews", [f("added", "findings/a.md")],
         {"findings/a.md": stamped(example.replace("status: confirmed", "status: candidate"), "someone, Claude", ok_, "test")}, {}, None),
        ("a confirmed MEDIUM card re-rated HIGH with only its sources' family in reviews", [f("modified", "findings/a.md")],
         {"findings/a.md": same_family}, {"findings/a.md": medium_claude}, "another model family"),
        ("a HIGH card confirmed with no family in sources and a known review family", [f("added", "findings/a.md")],
         {"findings/a.md": no_family_claude}, {}, "another model family"),
        ("a HIGH card confirmed with an agent ID that names another family", [f("added", "findings/a.md")],
         {"findings/a.md": claude_id_deepseek}, {}, None),
        ("a HIGH card confirmed from sources naming two families, reviewed in one", [f("added", "findings/a.md")],
         {"findings/a.md": two_family_gpt}, {}, "another model family"),
        ("a HIGH card confirmed from sources naming two families, reviewed in another", [f("added", "findings/a.md")],
         {"findings/a.md": two_family_deepseek}, {}, None),
        ("a HIGH card confirmed by the tool's own Claude reader stamped DeepSeek", [f("added", "findings/a.md")],
         {"findings/a.md": tool_claude_deepseek}, {}, "another model family"),
        ("a HIGH card confirmed by the tool's own codex reader stamped Claude", [f("added", "findings/a.md")],
         {"findings/a.md": tool_codex_claude}, {}, None),
        ("a candidate confirmed after an older other-family review of different claims", [f("modified", "findings/a.md")],
         {"findings/a.md": now_other_old}, {"findings/a.md": older_other_up}, "another model family"),
        ("a confirmed HIGH card moved out of fixed/ with only its sources' family in reviews", [f("renamed", "findings/a.md", "fixed/a.md")],
         {"findings/a.md": same_family}, {"fixed/a.md": same_family}, "another model family"),
        ("a confirmed HIGH card whose bookkeeping changed with only its sources' family in reviews", [f("modified", "findings/a.md")],
         {"findings/a.md": booked_other}, {"findings/a.md": same_family}, None),
        ("a confirmed HIGH card re-rated MEDIUM with only its sources' family in reviews", [f("modified", "findings/a.md")],
         {"findings/a.md": medium_claude}, {"findings/a.md": same_family}, None),
    ]
    # a source that names only its session takes the family of the sessions table; a typed family wins over it
    session_src = example.replace("  who: hand classification (Claude Opus agents reading verified source and bytecode)\n",
                                  "  who: someone:T-1 (a scan)\n")
    assert session_src != example, "selftest is out of date: the example card's source who line"
    with tempfile.TemporaryDirectory() as d:
        (Path(d) / "families.tsv").write_text("agent\tfamily\tvouched_by\tdate\nsomeone:T-1\tGLM\tsomeone\t2026-12-25\n"
                                             "someone:T-2\tErgo\tsomeone\t2026-12-25\n"
                                             "someone:T-3\tunknown\tsomeone\t2026-12-25\n", encoding="utf-8")
        table = sessions(Path(d) / "families.tsv")
    for name, got, want in [
        ("the sessions table read", table, {"someone:T-1": "zhipu"}),
        ("a source with no family and a row", source_families(session_src, table), {"zhipu"}),
        ("a source whose table names an alias", source_families(session_src, {"someone:T-1": "GLM"}), {"zhipu"}),
        ("a source whose table names a harness", source_families(session_src, {"someone:T-1": "Ergo"}), set()),
        ("a source whose table says unknown", source_families(session_src, {"someone:T-1": "unknown"}), set()),
        ("a review whose stamp says unknown", review_families(stamped(example, "someone, unknown", ok_, "another model, from --prepare")), set()),
        ("a source with a typed family and a row", source_families(session_src.replace("someone:T-1 (a scan)", "someone:T-1, Claude"), table),
         {"anthropic"}),
        ("a source with no family and no row", source_families(session_src, {}), set()),
        ("a source whose agent ID only starts with a row's", source_families(session_src.replace("someone:T-1 (a scan)", "someone:T-10"), table),
         set()),
    ]:
        if got != want:
            wrong.append(f"{name}: {got}, not {want}")
    cases.append(("a HIGH card confirmed from a session in neither its sources nor the sessions table", [f("added", "findings/a.md")],
                  {"findings/a.md": stamped(session_src, "someone, DeepSeek", ok_, "test")}, {}, "counts as unknown"))
    cases.append(("a CRITICAL card confirmed with an unknown review family", [f("added", "findings/a.md")],
                  {"findings/a.md": stamped(critical_repro, "someone, unknown", ok_, "another model, from --prepare")}, {}, "another model family"))
    for fam in ("Ergo", "Reader Agent", "Kimi", "MiniMax", "Meta", "Mistral", "Nemotron", "", "reader", "unknown"):
        source = session_src.replace("someone:T-1 (a scan)", f"someone:T-1, {fam}")
        if typed_family(f"someone, {fam}") or source_families(source, {}):
            wrong.append(f"{fam!r} counts as a source family outside the registry")
        cases.append((f"a HIGH card confirmed from a source typed {fam!r}", [f("added", "findings/a.md")],
                      {"findings/a.md": stamped(source, "someone, Claude", ok_, "test")}, {}, "counts as unknown"))
        cases.append((f"a HIGH card confirmed with a review from {fam}", [f("added", "findings/a.md")],
                      {"findings/a.md": stamped(example, f"someone, {fam}", ok_, "another model, from --prepare")}, {}, "another model family"))
    for alias, canonical in (("Claude Opus", "anthropic"), ("GPT-5", "openai"), ("Gemini", "google"), ("Grok", "xai"),
                             ("DeepSeek", "deepseek"), ("Qwen", "qwen"), ("GLM", "zhipu")):
        source = session_src.replace("someone:T-1 (a scan)", f"someone:T-1, {alias}")
        review = stamped(example, f"someone, {alias}", ok_, "another model, from --prepare")
        if typed_family(f"someone, {alias}") != canonical or source_families(source, {}) != {canonical} or review_families(review) != {canonical}:
            wrong.append(f"{alias} did not count as {canonical} in its stamp, source and review")
    for name, files, new, old, expect in cases:
        why = blockers("someone" if "not in the list" not in name else "stranger", False, set(), files, new, old, ok, {row},
                       {"reader-10"} if "without a lane" not in name else set(), finder=lambda p: "its-finder")
        if (expect is None and why) or (expect is not None and not any(expect in w for w in why)):
            wrong.append(f"{name}: {why}")
        wrong += [f"{name}: a refusal of no kind: {w}" for w in why if kind(w) == "other"]
    # a row set aside as unreviewed (studies/eip-8151-impact/results/not-reviewed.tsv): a card, a triage entry, a copies
    # list or a row of its code family settled as a card names it, and the same pull request must take the row off the
    # list and requeue it in its lane (AGENTS.md, "A finding")
    sa_addr = "0x" + "ab" * 20
    sa_key = f"signed-shortcut-lost|{sa_addr}"
    sa_family = "f0" * 16
    other_family = "e1" * 16  # a family with no set-aside row: the family rule cannot mask the address rule
    sa_list = f"address\tissue\tset_aside\n{sa_addr}\tsigned-shortcut-lost\t2026-12-10\n"
    sa_state = ("key\twave\tord\tstate\twho\toutcome\tsettled_at\treason\n"
                f"{sa_key}\t4\t1\tsettled\treader-10\tunreviewed\t2026-12-10T00:00:00Z\tSet aside unreviewed.\n")
    sa_ledger = "at\tkey\twho\tstep\toutcome\tdetail\n"
    sa_old = {SET_ASIDE: sa_list, "review/state/reader-10.tsv": sa_state, "review/ledger/reader-10.tsv": sa_ledger}
    sa_rows = set_aside_rows(sa_list)
    sa_families = {sa_family: {sa_key}}
    other_key = f"signed-shortcut-lost|0x{'cd' * 20}"
    sa_keys = {sa_key: sa_family, other_key: sa_family}
    sa_entry = alone.replace("0x" + "1" * 40, sa_addr)  # a discovery's triage entry naming the set-aside address
    assert sa_entry != alone and sa_addr in sa_entry, "selftest is out of date: the example card's address"
    sa_requeue = sa_ledger + f"2026-12-25T10:00:00Z\t{sa_key}\treader-10\trequeue\t\tSet aside no more.\n"
    sa_state_gone = "key\twave\tord\tstate\twho\toutcome\tsettled_at\treason\n"
    sa_list_gone = "address\tissue\tset_aside\n"
    sa_proxy = alone.replace("  proxy_of:\n", f"  proxy_of: {sa_addr}\n")
    assert sa_proxy != alone and sa_addr in sa_proxy, "selftest is out of date: the example card's proxy_of line"
    sa_note = alone + "\n### Checks\n" + sa_addr.upper() + "\n"
    sa_word = alone + "\n### Checks\n0x" + "0" * 24 + sa_addr[2:] + "\n"
    sa_other_card = sa_state + f"{other_key}\t4\t2\tsettled\treader-10\tkept\t2026-12-25T10:00:00Z\tA card.\n"
    def sa_check(changed, old=sa_old, fams=sa_families, kfams=sa_keys):
        old_state = {p: old.get(p, "") for p in changed if STATE_FILE.match(p)}
        named = set_aside_named(changed, old_state, sa_rows, fams, kfams)
        return set_aside_why(named, changed, old)
    for name, changed, old, fams, kfams, expect in [
        ("a triage entry naming a set-aside address", {"triage/x.md": sa_entry}, sa_old, sa_families, sa_keys,
         "set aside as unreviewed"),
        ("the same with its row requeued", {"triage/x.md": sa_entry, SET_ASIDE: sa_list_gone,
                                            "review/state/reader-10.tsv": sa_state_gone,
                                            "review/ledger/reader-10.tsv": sa_requeue}, sa_old, sa_families, sa_keys, None),
        ("a triage entry naming it through proxy_of", {"triage/x.md": sa_proxy}, sa_old, sa_families, sa_keys,
         "set aside as unreviewed"),
        ("an unrelated triage entry", {"triage/x.md": alone}, sa_old, sa_families, sa_keys, None),
        ("a set-aside address only in a Checks note, upper case", {"triage/x.md": sa_note}, sa_old, sa_families, sa_keys,
         "set aside as unreviewed"),
        ("a set-aside address inside a 32-byte storage word", {"triage/x.md": sa_word}, sa_old, sa_families, sa_keys,
         "set aside as unreviewed"),
        ("a new copies list of a set-aside row's family", {f"results/copies/{sa_family}.txt": "0x" + "cd" * 20 + "\n"},
         sa_old, sa_families, sa_keys, "set aside as unreviewed"),
        ("a set-aside address only in an added copies list", {f"results/copies/{other_family}.txt": sa_addr + "\n"},
         sa_old, sa_families, sa_keys, "set aside as unreviewed"),
        ("a set-aside row requeued in only one of the three files", {"triage/x.md": sa_entry, SET_ASIDE: sa_list_gone},
         sa_old, sa_families, sa_keys, "set aside as unreviewed"),
        ("a set-aside row requeued in only two of the three files",
         {"triage/x.md": sa_entry, SET_ASIDE: sa_list_gone, "review/state/reader-10.tsv": sa_state_gone},
         sa_old, sa_families, sa_keys, "set aside as unreviewed"),
        ("a set-aside row still on the list with its state and ledger steps done",
         {"triage/x.md": sa_entry, "review/state/reader-10.tsv": sa_state_gone, "review/ledger/reader-10.tsv": sa_requeue},
         sa_old, sa_families, sa_keys, "set aside as unreviewed"),
        ("a set-aside row's settled line still in its lane with the list and ledger steps done",
         {"triage/x.md": sa_entry, SET_ASIDE: sa_list_gone, "review/ledger/reader-10.tsv": sa_requeue},
         sa_old, sa_families, sa_keys, "set aside as unreviewed"),
        ("a row of a set-aside row's family settled as a card", {"review/state/reader-10.tsv": sa_other_card},
         sa_old, sa_families, sa_keys, "set aside as unreviewed"),
    ]:
        why = sa_check(changed, old, fams, kfams)
        if (expect is None and why) or (expect is not None and not any(expect in w for w in why)):
            wrong.append(f"{name}: {why}")
        wrong += [f"{name}: a refusal of no kind: {w}" for w in why if kind(w) == "other"]
    if set_aside_named({"triage/x.md": sa_entry}, {}, sa_rows, sa_families, sa_keys) != {sa_key: {"triage/x.md"}}:
        wrong.append("set_aside_named() does not name the set-aside row a triage entry names")
    # a card that names its family's published list, with its count, claims nothing new; any other change does
    unlisted = "\n  copies: 1\n  family:\n"
    assert card.count(unlisted) == 1, "selftest is out of date: the example card's copies and family lines"
    names = lambda text, n=2: text.replace(unlisted, f"\n  copies: {n}\n  family: f0\n")
    two = lambda family: {row, "0x" + "2" * 40} if family == "f0" else set()
    for name, folder, text, lists, expect in [
        ("a card that names its published list", "findings", names(card), two, None),
        ("a fixed card that names its published list", "fixed", names(card), two, None),
        ("a card that names a family with no published list", "findings", names(card), lambda family: set(), "records no check"),
        ("a card whose count is not its list's", "findings", names(card, 3), two, "records no check"),
        ("a card that names a list its address is not in", "findings", names(card), lambda family: {"0x" + "2" * 40, "0x" + "3" * 40},
         "records no check"),
        ("a card that names its list and changes its rating", "findings", names(card).replace("severity: HIGH", "severity: MEDIUM"), two,
         "records no check"),
        ("a fixed card that names its list and changes its rating", "fixed", names(card).replace("severity: HIGH", "severity: MEDIUM"), two,
         "only an owner merges"),
    ]:
        why = blockers("someone", False, set(), [f("modified", f"{folder}/a.md")], {f"{folder}/a.md": text}, {f"{folder}/a.md": card}, ok, {row},
                       lists=lists)
        if (expect is None and why) or (expect is not None and not any(expect in w for w in why)):
            wrong.append(f"{name}: {why}")
    tx = "0x" + "ab" * 32
    run = f'checks:\n- id: replayed\n  replay: "{tx}"\n  run: eip8151\n  ok: false\n  says: the trade fails with code at the signer\n  for: [notes]\n'
    replayed = stamped(example.replace("checks:\n", run, 1), "someone, DeepSeek", ok_, "test")
    assert replayed != card, "selftest is out of date: the example card's checks line"
    replayed_changed = stamped(example.replace("checks:\n", run, 1).replace("severity: HIGH", "severity: MEDIUM"), "someone, DeepSeek", ok_, "test")
    replayed_booked = replayed.replace("\nrelated: []\n", "\nrelated: [some-other-card]\n")
    replayed_candidate = stamped(example.replace("checks:\n", run, 1).replace("status: confirmed", "status: candidate"), "someone, DeepSeek", ok_, "test")
    for name, files, new, old, record, expect in [
        ("a confirmed card entering with a replay no record holds", [f("added", "findings/a.md"), *lane], {"findings/a.md": replayed}, {}, {}, "`replay` check"),
        ("... whose transaction the record holds, another run", [f("added", "findings/a.md"), *lane], {"findings/a.md": replayed}, {}, {tx: {"today": True}}, "`replay` check"),
        ("... whose run the record holds", [f("added", "findings/a.md"), *lane], {"findings/a.md": replayed}, {}, {tx: {"eip8151": False}}, None),
        ("a candidate entering with a replay no record holds", [f("added", "findings/a.md"), *lane], {"findings/a.md": replayed_candidate}, {}, {}, None),
        ("a confirmed card whose claims change, replay unrecorded", [f("modified", "findings/a.md")],
         {"findings/a.md": replayed_changed}, {"findings/a.md": replayed}, {}, "`replay` check"),
        ("a confirmed card whose bookkeeping changes, replay unrecorded", [f("modified", "findings/a.md")],
         {"findings/a.md": replayed_booked}, {"findings/a.md": replayed}, {}, None),
    ]:
        why = blockers("someone", False, set(), files, new, old, ok, {row}, {"reader-10"}, finder=lambda p: "its-finder", replays=record)
        if (expect is None and why) or (expect is not None and not any(expect in w for w in why)):
            wrong.append(f"{name}: {why}")
        wrong += [f"{name}: a refusal of no kind: {w}" for w in why if kind(w) == "other"]
    move = [f("renamed", "findings/x.md", "triage/x.md")]
    for name, files, new, old, finder, expect in [
        ("its finder confirms a discovery", move, {"findings/x.md": alone}, {"triage/x.md": found}, "Someone", "someone other than"),
        ("its finder files a discovery as a candidate", move, {"findings/x.md": waiting}, {"triage/x.md": found}, "someone", None),
        ("its finder confirms it later", [f("modified", "findings/x.md")], {"findings/x.md": alone}, {"findings/x.md": waiting}, "someone", "someone other than"),
        ("someone else confirms it later", [f("modified", "findings/x.md")], {"findings/x.md": alone}, {"findings/x.md": waiting}, "its-finder", None),
        ("a discovery nobody is known to have filed", move, {"findings/x.md": alone}, {"triage/x.md": found}, "", "someone other than"),
        ("a lane's card confirmed by whoever filed it as a candidate", [f("modified", "findings/a.md")],
         {"findings/a.md": card}, {"findings/a.md": stamped(example.replace("status: confirmed", "status: candidate"), "someone, DeepSeek", ok_, "test")}, "someone", None),
    ]:
        why = blockers("someone", False, set(), files, new, old, ok, {row}, set(), finder=lambda p: finder)
        if (expect is None and why) or (expect is not None and not any(expect in w for w in why)):
            wrong.append(f"{name}: {why}")
    # who filed a discovery, from main's history (first_author), as for fluidvaultt1-e6214008 (#1724): skylenet filed it
    # (#1511), CPerezz's correction renamed and rewrote it so that git sees a new file (#1646), then moved it (#1651)
    d = Path(tempfile.mkdtemp(prefix="pq-gate-finder-"))
    try:
        def g(*a):
            return subprocess.run(["git", "-C", str(d), *a], check=True, capture_output=True, text=True).stdout
        def pull(n: int, login: str, writes: dict[str, str | None]) -> None:
            g("switch", "-q", "-c", f"pr{n}", "main")
            for p, t in writes.items():
                (d / p).parent.mkdir(parents=True, exist_ok=True)
                (d / p).write_text(t) if t is not None else (d / p).unlink()
            g("add", "-A")
            g("commit", "-q", "-m", f"pull request {n}")
            g("switch", "-q", "main")
            g("merge", "-q", "--no-ff", f"pr{n}", "-m", f"Merge pull request #{n} from {login}/work-{n}")
        g("init", "-q", "-b", "main")
        g("config", "user.email", "a@example.com")
        g("config", "user.name", "a")
        g("commit", "-q", "--allow-empty", "-m", "base")
        x = "fluidvaultt1-11111111-oracle-committee-price"
        stub = found.split("\n---\n", 1)[0] + "\n---\n" + "".join(f"the finder's line {i}\n" for i in range(300))
        pull(1511, "skylenet", {"triage/fluidvault-11111111-oracle-committee-price.md": stub})
        pull(1646, "ethereum", {"triage/fluidvault-11111111-oracle-committee-price.md": None, f"triage/{x}.md": found})
        y = "fluidvaultt1-22222222-oracle-committee-price"
        pull(1700, "ethereum", {f"triage/{y}.md": found.replace("0x" + "1" * 40, "0x" + "2" * 40)})
        if "R" in g("diff", "--name-status", "-M", "pr1511", "pr1646"):
            wrong.append("selftest is out of date: the correction must be too big for git to see a rename")
        authors = {1511: "skylenet", 1646: "CPerezz", 1700: "CPerezz"}
        for name, who, path, expect in [
            ("someone else confirms a discovery whose entry they rewrote", "CPerezz", x, None),
            ("its finder confirms a discovery that someone else rewrote", "skylenet", x, "someone other than"),
            ("its finder confirms a discovery nobody else touched", "CPerezz", y, "someone other than"),
        ]:
            confirmed = alone.replace("0x" + "1" * 40, "0x" + ("1" if path == x else "2") * 40)
            why = blockers(who, False, set(), [f("renamed", f"findings/{path}.md", f"triage/{path}.md")], {f"findings/{path}.md": confirmed},
                           {f"triage/{path}.md": g("show", f"main:triage/{path}.md")}, {who.lower()}, {row}, set(),
                           finder=lambda p: first_author("o/r", p, "main", d, authors.get))
            if (expect is None and why) or (expect is not None and not any(expect in w for w in why)):
                wrong.append(f"{name}: {why}")
    finally:
        shutil.rmtree(d, ignore_errors=True)
    # team names: a card or triage entry that sets or changes `contract.project` carries a check of the name
    def teamed(text: str, name: str, check: str = "") -> str:
        out = text.replace("\n  project:\n", f"\n  project: {name}\n", 1).replace("\nchecks:\n", "\nchecks:\n" + check, 1)
        assert out != text, "selftest is out of date: the example card's project or checks line"
        return out
    src = ('- id: team\n  source: "0x8d12a197cb00d4747a1fe03395095ce2a5cc6819"\n  file: "EtherDelta.sol"\n  line: 1\n  has: "EtherDelta"\n'
           '  says: "the verified source names the team"\n  for: [project]\n')
    ref = '- id: team\n  ref: "https://github.com/example/team/blob/0123456789abcdef0123456789abcdef01234567/README.md"\n  says: "the team lists this address"\n  for: [project]\n'
    wrong_kind = src.replace('  source: "0x8d12a197cb00d4747a1fe03395095ce2a5cc6819"\n  file: "EtherDelta.sol"\n  line: 1\n  has: "EtherDelta"\n',
                             '  bytecode: "0x8d12a197cb00d4747a1fe03395095ce2a5cc6819"\n  has: "6060"\n')
    not_for = src.replace("for: [project]", "for: [notes]")
    team_entry = example.replace(row, "0x" + "1" * 40)  # a discovery's triage entry
    lane_card = lambda name, check="": stamped(teamed(example, name, check), "someone, DeepSeek", ok_, "test")
    for name, files, new, old, expect in [
        ("a lane's card that names a team with no check of it", [f("added", "findings/a.md"), *lane], {"findings/a.md": lane_card("etherdelta")}, {}, "names a team"),
        ("a lane's card that names a team with a source check of it", [f("added", "findings/a.md"), *lane],
         {"findings/a.md": lane_card("etherdelta", src)}, {}, None),
        ("a lane's card that names a team with a ref to its own pages", [f("added", "findings/a.md"), *lane],
         {"findings/a.md": lane_card("etherdelta", ref)}, {}, None),
        ("a team backed by a check of a kind that cannot show a name", [f("added", "findings/a.md"), *lane],
         {"findings/a.md": lane_card("etherdelta", wrong_kind)}, {}, "names a team"),
        ("a team check whose `for` names something else", [f("added", "findings/a.md"), *lane],
         {"findings/a.md": lane_card("etherdelta", not_for)}, {}, "names a team"),
        ("a triage entry that names a team with no check of it", [f("added", "triage/x.md")], {"triage/x.md": teamed(team_entry, "etherdelta")}, {}, "names a team"),
        ("a triage entry that names a team with a check of it", [f("added", "triage/x.md")], {"triage/x.md": teamed(team_entry, "etherdelta", src)}, {}, None),
        ("a card whose team changes with no check of the new one", [f("modified", "findings/a.md")],
         {"findings/a.md": lane_card("other-team")}, {"findings/a.md": lane_card("etherdelta")}, "names a team"),
        ("a card whose team stays as it was", [f("modified", "findings/a.md")],
         {"findings/a.md": stamped(teamed(example, "etherdelta").replace("severity: HIGH", "severity: MEDIUM"), "someone, DeepSeek", ok_, "test")},
         {"findings/a.md": lane_card("etherdelta")}, None),
        ("a card whose team is emptied", [f("modified", "findings/a.md")], {"findings/a.md": card}, {"findings/a.md": lane_card("etherdelta")}, None),
        ("a discovery moved from the queue with the team its entry had", move,
         {"findings/x.md": stamped(teamed(found, "etherdelta"), "someone, DeepSeek", ok_, "test")}, {"triage/x.md": teamed(found, "etherdelta")}, None),
        ("a discovery moved from the queue with a team its entry did not have", move,
         {"findings/x.md": stamped(teamed(found, "etherdelta"), "someone, DeepSeek", ok_, "test")}, {"triage/x.md": found}, "names a team"),
    ]:
        why = blockers("someone", False, set(), files, new, old, ok, {row}, {"reader-10"}, finder=lambda p: "its-finder")
        if (expect is None and why) or (expect is not None and not any(expect in w for w in why)):
            wrong.append(f"{name}: {why}")
        wrong += [f"{name}: a refusal of no kind: {w}" for w in why if kind(w) == "other"]
    # a move into fixed/ (a sorting batch's): an owner's merge, but no removal, and no team it did not name before
    tofixed = lambda src: [f("renamed", "fixed/a.md", src)]
    for name, files, new, old, expect in [
        ("a card moved into fixed/ is no removal", tofixed("findings/a.md"), {"fixed/a.md": booked}, {"findings/a.md": card}, None),
        ("a triage entry moved into fixed/ is no removal", tofixed("triage/a.md"), {"fixed/a.md": alone}, {"triage/a.md": alone}, None),
        ("a card moved into fixed/ with the team it had", tofixed("findings/a.md"),
         {"fixed/a.md": lane_card("etherdelta").replace("\nrelated: []\n", "\nrelated: [some-other-card]\n")},
         {"findings/a.md": lane_card("etherdelta")}, None),
        ("a card moved into fixed/ with a team it did not have", tofixed("findings/a.md"),
         {"fixed/a.md": lane_card("etherdelta")}, {"findings/a.md": card}, "names a team"),
        ("a card moved into fixed/ for another contract", tofixed("findings/a.md"), {"fixed/a.md": other}, {"findings/a.md": card}, "it removes"),
    ]:
        why = blockers("someone", False, set(), files, new, old, ok, {row}, {"reader-10"}, finder=lambda p: "its-finder")
        rest = [w for w in why if "only an owner merges" not in w]
        if len(why) == len(rest) or (expect is None and rest) or (expect is not None and not any(expect in w for w in rest)):
            wrong.append(f"{name}: {why}")
    # a move back out of fixed/ (#4944): an owner's merge, but a card main already had, with the confirmation it had there
    for name, new, old, expect in [
        ("a confirmed discovery moved back out of fixed/", alone, alone, None),
        ("a discovery confirmed as it moves back out of fixed/", alone, waiting, "a discovery is"),
        ("another contract's card in place of the one in fixed/", alone, card, "only from the queue"),
    ]:
        why = blockers("someone", False, set(), [f("renamed", "findings/a.md", "fixed/a.md")], {"findings/a.md": new}, {"fixed/a.md": old},
                       ok, set(), {"reader-10"}, finder=lambda p: "someone")
        rest = [w for w in why if "only an owner merges" not in w]
        if len(why) == len(rest) or (expect is None and rest) or (expect is not None and not any(expect in w for w in rest)):
            wrong.append(f"{name}: {why}")
    if not blockers("someone", True, set(), [], {}, {}, ok, set()) or not blockers("someone", False, {"no-merge"}, [], {}, {}, ok, set()):
        wrong.append("a draft or a no-merge pull request is not stopped")
    if not blockers("someone", False, set(), [f("added", "code/a.sol")], {}, {}, ok, set(), count=2):
        wrong.append("a pull request with files GitHub did not list is not stopped")
    if not blockers("someone", False, set(), [f("added", f"code/{i}.sol") for i in range(MAX_FILES + 1)], {}, {}, ok, set()):
        wrong.append("a pull request with more files than the gate reads is not stopped")
    if workers("# who\nAlice  # first\n\nbob\n") != {"alice", "bob"}:
        wrong.append("workers() misreads the list")
    first = json.loads(gzip.decompress((ROOT / "review/data/rows.jsonl.gz").read_bytes()).split(b"\n", 1)[0])["address"]
    if first not in queue() or "0x" + "1" * 40 in queue():
        wrong.append("queue() misreads the study's rows")
    wide = example.replace("\nchecks:\n", "\nchecks:\n- id: wide\n  logs: \"0x" + "1" * 40 + "\"\n  topic: \"0x" + "2" * 64 + "\"\n  from: 1\n  to: 30001\n  min: 1\n", 1)
    if wide == example or log_windows({"a": wide}) - log_windows({"a": example}) != 4:
        wrong.append("log_windows() miscounts a `logs` check's requests")
    d = Path(tempfile.mkdtemp(prefix="pq-gate-merge-tree-"))
    try:
        def g(*a):
            subprocess.run(["git", "-C", str(d), *a], check=True, capture_output=True, text=True)
        def sha():
            return subprocess.run(["git", "-C", str(d), "rev-parse", "HEAD"], capture_output=True, text=True).stdout.strip()
        g("init", "-q", "-b", "main")
        g("config", "user.email", "a@example.com")
        g("config", "user.name", "a")
        (d / "f.txt").write_text("base\n")
        g("add", "f.txt")
        g("commit", "-q", "-m", "base")
        base = sha()
        (d / "f.txt").write_text("main change\n")
        g("commit", "-q", "-am", "main change")
        main_sha = sha()
        g("switch", "-q", "-c", "clean", base)
        (d / "g.txt").write_text("clean change\n")
        g("add", "g.txt")
        g("commit", "-q", "-m", "clean change")
        clean_sha = sha()
        g("switch", "-q", "-c", "conflict", base)
        (d / "f.txt").write_text("conflicting change\n")
        g("commit", "-q", "-am", "conflicting change")
        conflict_sha = sha()
        c, tree = merge_tree(d, main_sha, clean_sha)
        if c or not tree or len(tree) != 40:
            wrong.append(f"merge_tree() on a clean merge: {(c, tree)}")
        c2, tree2 = merge_tree(d, main_sha, conflict_sha)
        if c2 != ["f.txt"] or tree2 is not None:
            wrong.append(f"merge_tree() on a conflict does not name the file: {(c2, tree2)}")
        if "conflicts with main in `f.txt`" not in conflict_why(c2):
            wrong.append(f"a conflict's refusal does not say so: {conflict_why(c2)}")
        try:
            merge_tree(d, main_sha, "0" * 40)
            wrong.append("merge_tree() took a failure of git (an unknown commit) for a conflict")
        except RuntimeError:
            pass
    finally:
        shutil.rmtree(d, ignore_errors=True)
    real_run, real_pause = subprocess.run, RETRY_PAUSE
    globals()["RETRY_PAUSE"] = 0
    def fail_run(*a, **k):
        raise subprocess.CalledProcessError(1, a[0], output="", stderr="one\ntwo\nTHREE\nfour\nfive\nsix\nHTTP 503: rate limited")
    subprocess.run = fail_run
    try:
        gh("api", "whatever")
        wrong.append("gh() did not raise on a failed call")
    except GhError as e:
        if "rate limited" not in str(e) or "one" in str(e) or "two" in str(e):
            wrong.append(f"gh() error message does not carry the last lines of stderr: {e}")
    finally:
        subprocess.run = real_run
    tries = []
    def flaky_run(cmd, **k):
        tries.append(cmd)
        if len(tries) < 3 or "POST" in cmd or "nope" in cmd:
            raise subprocess.CalledProcessError(1, cmd, output="", stderr="HTTP 404: Not Found" if "nope" in cmd else
                                                "gh: No server is currently available to service your request.")
        return subprocess.CompletedProcess(cmd, 0, stdout="ok", stderr="")
    subprocess.run = flaky_run
    try:
        if gh("api", "-X", "GET", "repos/o/r/issues", "-f", "state=open") != "ok" or len(tries) != 3:
            wrong.append(f"gh() did not ask a read again through GitHub's outage answers: {len(tries)} tries")
        for args, what in ((("api", "-X", "POST", "repos/o/r/issues/1/comments"), "a write"),
                           (("api", "repos/o/r/issues/1", "-f", "state=closed"), "a write by fields"),
                           (("api", "nope"), "a read GitHub refused")):
            tries.clear()
            try:
                gh(*args)
                wrong.append(f"gh() did not raise on {what}")
            except GhError:
                if len(tries) != 1:
                    wrong.append(f"gh() asked {what} {len(tries)} times, not once")
    finally:
        subprocess.run, globals()["RETRY_PAUSE"] = real_run, real_pause
    calls, fresh_main = {}, "d" * 40
    real_fetch, real_gh2, real_merge_tree = fetch, gh, merge_tree
    globals()["fetch"] = lambda ref, head="": {"main": fresh_main, "pull/7/head": "c" * 40}[ref]
    globals()["gh"] = lambda *a, **k: json.dumps({"head": {"sha": "c" * 40}, "state": "open"})
    def fake_merge_tree(repo_root, base, head):
        calls["merge_tree"] = (base, head)
        return ["f.txt"], None  # a conflict: merged() returns before touching the archive
    globals()["merge_tree"] = fake_merge_tree
    try:
        _, _, main_seen = merged("o/r", 7, "c" * 40)
        if main_seen != fresh_main or calls.get("merge_tree", (None,))[0] != fresh_main:
            wrong.append(f"merged() merges against a main fetched once at job start, not fresh each call: {main_seen}, {calls}")
    finally:
        globals()["fetch"], globals()["gh"], globals()["merge_tree"] = real_fetch, real_gh2, real_merge_tree
    why = failed_why(["check"], [x for x in ("triage/a.md checks[3]: ref must be a link that carries a full commit hash", "1 problem(s)",
                                             "  add-problem-matchers: true", "findings/b.md: title too long") if PROBLEM_LINE.match(x)])
    if why.count("\n  `") != 2:
        wrong.append(f"build.py's problem lines (`<file> <field>: <what>` and `<file>: <what>`) are not the ones quoted: {why!r}")
    if "`triage/a.md checks[3]: ref must" not in why or [kind(x[2:]) for x in f"- {why}".splitlines() if x.startswith("- ")] != ["ci-failed"]:
        wrong.append(f"a failed check does not quote its problem lines, or they change the refusal's kind: {why!r}")
    r1, r2 = "https://github.com/o/r/actions/runs/1", "https://github.com/o/r/actions/runs/2"
    st = lambda url, t, context="gate": {"context": context, "target_url": url, "created_at": f"2026-12-09T00:{t:02d}:00Z"}
    for ours, statuses, want, case in [  # statuses newest first, as GitHub lists them
        (r1, [st(r1, 10), st(r1, 5)], False, "only our own run"),
        (r1, [st(r2, 30), st(r2, 20), st(r1, 10), st(r1, 5)], True, "a newer run checked the same head"),
        (r1, [st(r1, 30), st(r2, 20), st(r1, 5)], True, "our run spoke last, but a newer run started after it"),
        (r2, [st(r1, 30), st(r2, 20), st(r1, 10)], False, "an older run's merge answered after our run started"),
        (r1, [st(r2, 30, "check"), st(r1, 5)], False, "another context"),
        (r1, [{"context": "gate", "target_url": None, "created_at": "2026-12-09T00:30:00Z"}, st(r1, 5)], False, "a status with no run"),
        (r2, [st(r1, 30)], False, "no status of our own run"),
    ]:
        if superseded(statuses, ours) != want:
            wrong.append(f"superseded() on {case}: {not want}")
    if superseded([st(r2, 20), st(r1, 10)], ""):
        wrong.append("superseded() outside CI (no run) ends the merge")
    seen, env_before = [], {k: os.environ.get(k) for k in ("GITHUB_RUN_ID", "GITHUB_REPOSITORY", "GITHUB_SERVER_URL")}
    os.environ.update({"GITHUB_RUN_ID": "1", "GITHUB_REPOSITORY": "o/r", "GITHUB_SERVER_URL": "https://github.com"})
    def fake_gh(*a, **k):
        seen.append(a[1] if len(a) > 1 else a[0])
        if a[:4] == ("api", "-X", "GET", "repos/o/r/commits/" + "c" * 40 + "/statuses"):
            return "\n".join(json.dumps(x) for x in [st(r2, 20), st(r1, 10)])
        raise AssertionError(f"merge() went on after a newer run: gh {a}")
    globals()["gh"] = fake_gh
    try:
        if merge(7, "c" * 40) != 0 or len(seen) != 1:
            wrong.append(f"merge() does not end at once when a newer gate run took up the pull request: {seen}")
    except AssertionError as e:
        wrong.append(str(e))
    finally:
        globals()["gh"] = real_gh2
        for k, v in env_before.items():
            os.environ.pop(k, None) if v is None else os.environ.__setitem__(k, v)
    # when main moves under a merge whose checks hold, the gate queues itself again for the same head, a few times
    # (issue #1489); GitHub's other refusals still refuse
    real = {k: globals()[k] for k in ("gh", "gh_list", "merged", "workers")}
    env_before = {k: os.environ.get(k) for k in ("GITHUB_RUN_ID", "GITHUB_REPOSITORY", "COMMENT")}
    for k in env_before:
        os.environ.pop(k, None)
    os.environ["GITHUB_REPOSITORY"] = "o/r"
    queued = lambda k: {"context": "gate", "target_url": f"r{k}", "created_at": f"2026-12-09T00:0{k}:00Z",
                        "description": f"main moved: the gate runs again ({k} of 3)"}
    for case, before, moves, refusal, want_run, want_exit in [
        ("main moved three times", [], True, None, True, 0),
        ("main moved three times on its third new run", [queued(1), queued(2), queued(3)], True, None, False, 0),
        ("GitHub: Base branch was modified", [queued(1)], False, "GraphQL: Base branch was modified. Review and try the merge again.", True, 0),
        ("GitHub refused for another reason", [], False, "GraphQL: Pull request is not mergeable", False, 1),
    ]:
        calls = []
        def fake_gh(*a, body=None, moves=moves, refusal=refusal):
            calls.append((a, body))
            if a[:2] == ("api", "repos/o/r/pulls/7"):
                return json.dumps({"head": {"sha": "c" * 40}, "state": "open", "user": {"login": "alice"}, "draft": False, "labels": []})
            if a[:2] == ("api", "repos/o/r/branches/main"):
                return ("e" if moves else "d") * 40
            if a[:2] == ("pr", "merge") and refusal:
                raise GhError(f"gh pr merge 7: {refusal}")
            return ""
        globals().update(gh=fake_gh, gh_list=lambda path, *x, before=before: before if path.endswith("/statuses") else [],
                         merged=lambda repo, n, head: (None, [], "d" * 40), workers=lambda text: {"alice"})
        try:
            code = merge(7, "c" * 40)
            ran = [a for a, _ in calls if a[:3] == ("workflow", "run", "gate.yml")]
            failed = [b["description"] for _, b in calls if b and b.get("state") == "failure"]
            if bool(ran) != want_run or (ran and "pr=7" not in ran[0]) or bool(failed) == want_run or code != want_exit:
                wrong.append(f"merge() on {case}: new gate run {ran}, refused {failed}, exit {code}")
        except Exception as e:
            wrong.append(f"merge() on {case}: {type(e).__name__}: {e}")
        finally:
            globals().update(real)
    for k, v in env_before.items():
        os.environ.pop(k, None) if v is None else os.environ.__setitem__(k, v)
    # GitHub can refuse a merge as "cannot be cleanly created" while its test merge is stale after a batch of merges
    # (#7106): when the gate's own merge-tree of the same head on main is clean, it tries again, a few minutes apart, and
    # says so; only a real conflict names the files (#7135)
    real = {k: globals()[k] for k in ("gh", "gh_list", "merged", "workers", "fetch", "merge_tree", "PAUSE")}
    env_before = {k: os.environ.get(k) for k in ("GITHUB_RUN_ID", "GITHUB_REPOSITORY", "COMMENT")}
    for k in env_before:
        os.environ.pop(k, None)
    os.environ["GITHUB_REPOSITORY"] = "o/r"
    stale_no = "GraphQL: Pull Request is not mergeable: the merge commit cannot be cleanly created. (mergePullRequest)"
    for case, refusals, local, want_merges, want_exit, want_text in [
        ("GitHub stale once, clean here", 1, [], 2, 0, "GitHub's mergeability was stale"),
        ("GitHub stale every time, clean here", 9, [], TRIES + 1, 1, "GitHub refused the merge 4 times"),
        ("a real conflict", 1, ["findings/a.md", "triage/b.md"], 1, 1, "conflicts with main in `findings/a.md`, `triage/b.md`"),
    ]:
        calls, left = [], [refusals]
        def fake_gh(*a, body=None, left=left):
            calls.append((a, body))
            if a[:2] == ("api", "repos/o/r/pulls/7"):
                return json.dumps({"head": {"sha": "c" * 40}, "state": "open", "user": {"login": "alice"}, "draft": False,
                                   "labels": [], "base": {"ref": "main"}})
            if a[:2] == ("api", "repos/o/r/branches/main"):
                return "d" * 40
            if a[:2] == ("pr", "merge") and left[0]:
                left[0] -= 1
                raise GhError(f"gh pr merge 7: {stale_no}")
            return ""
        globals().update(gh=fake_gh, gh_list=lambda *a, **k: [], merged=lambda repo, n, head: (None, [], "d" * 40),
                         workers=lambda text: {"alice"}, fetch=lambda ref, head="": head or "d" * 40,
                         merge_tree=lambda root, base, head, local=local: (local, None if local else "e" * 40), PAUSE=0)
        try:
            code = merge(7, "c" * 40)
            merges = sum(1 for a, _ in calls if a[:2] == ("pr", "merge"))
            said = " ".join(str(b.get("body", "")) for _, b in calls if b) + " ".join(
                " ".join(map(str, a)) for a, _ in calls if a[:2] in (("issue", "comment"), ("pr", "comment")))
            failed = [b["description"] for _, b in calls if b and b.get("state") == "failure"]
            done = [b for _, b in calls if b and b.get("state") == "success"]
            if failed and kind(failed[0]) != ("conflict" if local else "merge-refused"):
                wrong.append(f"merge() on {case}: refusal kind {kind(failed[0])}")
            if code != want_exit or merges != want_merges or want_text not in said or bool(done) != (want_exit == 0) \
                    or bool(failed) == (want_exit == 0):
                wrong.append(f"merge() on {case}: exit {code}, {merges} merges, refused {failed}, merged {bool(done)}, said {said[:300]!r}")
        except Exception as e:
            wrong.append(f"merge() on {case}: {type(e).__name__}: {e}")
        finally:
            globals().update(real)
    for k, v in env_before.items():
        os.environ.pop(k, None) if v is None else os.environ.__setitem__(k, v)
    # during the wait after a stale refusal, main or the pull request can change: the gate judges it all again before
    # the next merge write, so a duplicate card that main gained or a late `no-merge` label stops it (#7143's review)
    real = {k: globals()[k] for k in ("gh", "gh_list", "merged", "workers", "fetch", "merge_tree", "PAUSE")}
    env_before = {k: os.environ.get(k) for k in ("GITHUB_RUN_ID", "GITHUB_REPOSITORY", "COMMENT")}
    for k in env_before:
        os.environ.pop(k, None)
    os.environ["GITHUB_REPOSITORY"] = "o/r"
    dup = "tools/build.py on main with this merged in: findings/b.md: the same contract and pattern as findings/a.md"
    for case, late_label, want_kind in [("main gains a duplicate card during the wait", False, "build"),
                                        ("a no-merge label comes during the wait", True, "no-merge")]:
        calls, state = [], {"writes": 0, "judged": 0}
        def fake_gh(*a, body=None, state=state, late_label=late_label):
            calls.append((a, body))
            if a[:2] == ("api", "repos/o/r/pulls/7"):
                labels = [{"name": "no-merge"}] if late_label and state["writes"] else []
                return json.dumps({"head": {"sha": "c" * 40}, "state": "open", "user": {"login": "alice"}, "draft": False,
                                   "labels": labels, "base": {"ref": "main"}})
            if a[:2] == ("api", "repos/o/r/branches/main"):
                return ("f" if state["judged"] > 1 else "d") * 40
            if a[:2] == ("pr", "merge"):
                state["writes"] += 1
                if state["writes"] == 1:
                    raise GhError("gh pr merge 7: GraphQL: Pull Request is not mergeable: the merge commit cannot be cleanly created.")
            return ""
        def fake_merged(repo, n, head, state=state, late_label=late_label):
            state["judged"] += 1
            if state["judged"] > 1 and not late_label:
                return None, [dup], "f" * 40  # main moved to a commit with a second card for the same contract
            return None, [], ("f" if state["judged"] > 1 else "d") * 40
        globals().update(gh=fake_gh, gh_list=lambda *a, **k: [], merged=fake_merged, workers=lambda text: {"alice"},
                         fetch=lambda ref, head="": head or "d" * 40, merge_tree=lambda root, base, head: ([], "e" * 40), PAUSE=0)
        try:
            merge(7, "c" * 40)
            failed = [b["description"] for _, b in calls if b and b.get("state") == "failure"]
            done = [b for _, b in calls if b and b.get("state") == "success"]
            if state["writes"] != 1 or done or not failed or kind(failed[0]) != want_kind:
                wrong.append(f"merge() when {case}: {state['writes']} merge writes, merged {bool(done)}, refused {failed}")
        except Exception as e:
            wrong.append(f"merge() when {case}: {type(e).__name__}: {e}")
        finally:
            globals().update(real)
    for k, v in env_before.items():
        os.environ.pop(k, None) if v is None else os.environ.__setitem__(k, v)
    # a stamp pull request merged into another open pull request's branch runs check.yml once on that branch (its new
    # head's `check` and `site`) and starts that parent's gate once; a merge into main starts the site and check.yml on
    # main and dispatches nothing: the merge is a push by GITHUB_TOKEN, which starts no workflow
    real = {k: globals()[k] for k in ("gh", "gh_list", "merged", "workers")}
    env_before = {k: os.environ.get(k) for k in ("GITHUB_RUN_ID", "GITHUB_REPOSITORY", "COMMENT")}
    for k in env_before:
        os.environ.pop(k, None)
    os.environ["GITHUB_REPOSITORY"] = "o/r"
    for base, parent, want, runs in [("work/parent", "42\n", [42], [("check.yml", "work/parent")]),
                                     ("work/orphan", "", [], [("check.yml", "work/orphan")]),
                                     ("main", "", [], [("pages.yml", "main"), ("check.yml", "main")])]:
        calls = []
        def fake_gh(*a, body=None, base=base, parent=parent):
            calls.append((a, body))
            if a[:2] == ("api", "repos/o/r/pulls/7"):
                return json.dumps({"head": {"sha": "c" * 40}, "state": "open", "user": {"login": "alice"},
                                   "draft": False, "labels": [], "base": {"ref": base}})
            if a[:3] == ("api", "-X", "GET") and a[3] == "repos/o/r/pulls":
                return parent
            if a[:2] == ("api", "repos/o/r/branches/main"):
                return "d" * 40
            return ""
        globals().update(gh=fake_gh, gh_list=lambda *a, **k: [], merged=lambda repo, n, head: (None, [], "d" * 40),
                         workers=lambda text: {"alice"})
        try:
            code = merge(7, "c" * 40)
            sent = [b for a, b in calls if a[:3] == ("api", "-X", "POST") and a[3] == "repos/o/r/dispatches"]
            started = [(a[2], a[6]) for a, _ in calls if a[:2] == ("workflow", "run") and a[3:6] == ("-R", "o/r", "--ref")]
            if code != 0 or [b["client_payload"]["pr"] for b in sent] != want or any(b["event_type"] != "gate-parent" for b in sent):
                wrong.append(f"merge() on a stamp into {base}: dispatches {sent}, exit {code}")
            if started != runs:  # the new head needs `check` and `site` (wait_checks), each started once, on its branch
                wrong.append(f"merge() into {base} starts workflows {started}, not {runs}")
        except Exception as e:
            wrong.append(f"merge() on a stamp into {base}: {type(e).__name__}: {e}")
        finally:
            globals().update(real)
    for k, v in env_before.items():
        os.environ.pop(k, None) if v is None else os.environ.__setitem__(k, v)
    # GitHub can have refs/pull/N/merge and no refs/pull/N/head (#4817): fetch() takes the merge ref's second parent
    # when it is the head GitHub's API names, in CI's shallow checkout and in a full clone, which stays full
    real_root, tmp = ROOT, Path(tempfile.mkdtemp())
    env = dict(os.environ, GIT_AUTHOR_NAME="t", GIT_AUTHOR_EMAIL="t@t", GIT_COMMITTER_NAME="t", GIT_COMMITTER_EMAIL="t@t")
    sh = lambda *a, cwd=tmp / "w": subprocess.run(["git", *a], cwd=cwd, env=env, check=True, capture_output=True, text=True).stdout.strip()
    try:
        sh("init", "-q", "--bare", "-b", "main", str(tmp / "o"), cwd=tmp)
        sh("init", "-q", "-b", "main", str(tmp / "w"), cwd=tmp)
        for name in ("a", "b"):
            (tmp / "w" / name).write_text(name)
            sh("add", name)
            sh("commit", "-q", "-m", name)
        base = sh("rev-parse", "HEAD~1")
        pr_head = sh("rev-parse", "HEAD")
        sh("checkout", "-q", "-b", "side", base)
        (tmp / "w" / "c").write_text("c")
        sh("add", "c")
        sh("commit", "-q", "-m", "c")
        # Real cards on branches off the same main. Stand in for GitHub and the expensive checks, not git merge-tree.
        examples = ROOT / "templates/examples/findings"
        cards = {7: "etherdelta-8d12a197-order-signature", 8: "contract-6880f6fd-fixed-gas-recovery",
                 9: "bridge-5427fefa-rotate-signer-before-migrating"}
        paths = {num: f"findings/{cid}.md" for num, cid in cards.items()}
        def snapshot(files, parent=None):
            sh("read-tree", "--empty")
            for path, text in files.items():
                dest = tmp / "w" / path
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_text(text, encoding="utf-8")
                sh("add", path)
            return sh("commit-tree", sh("write-tree"), *(["-p", parent] if parent else []), "-m", "fixture")
        start = snapshot({})
        branches = {num: snapshot({path: (examples / Path(path).name).read_text(encoding="utf-8")}, start)
                    for num, path in paths.items()}
        overlap = snapshot({paths[7]: example}, start)
        twin = snapshot({"triage/another-id.md": named_example.replace(cards[7], "another-id")}, start)
        real = {k: globals()[k] for k in ("ROOT", "gh", "gh_list", "fetch", "check_tree")}
        env_before = {k: os.environ.get(k) for k in ("GITHUB_RUN_ID", "GITHUB_REPOSITORY", "GITHUB_SERVER_URL", "COMMENT")}
        os.environ.update(GITHUB_RUN_ID="1", GITHUB_REPOSITORY="o/r", GITHUB_SERVER_URL="https://github.com", COMMENT="")
        (tmp / "w" / ".github").mkdir()
        (tmp / "w" / ".github/swarm-workers").write_text("alice\n")
        def fake_list(path, *args):
            if path.endswith("/pulls"):
                return [{"number": num, "head": sha} for num, sha in heads.items() if num != 7]
            if path.endswith("/statuses"):
                num = next(num for num, sha in heads.items() if sha in path)
                marker = 7 if case == "shared head" else num
                if num == 8 and case == "new run" and builds:
                    return [dict(st(r2 + "0", 20), description="checking"), st(r2, 10)]
                return [dict(st(f"https://github.com/o/r/actions/runs/{num - 6}", 10), login="github-actions[bot]", state="pending",
                             description=f"{WAITING} (#{marker} into main)")]
            return []
        def fake_gh(*a, body=None):
            if a[0] == "api" and a[1].endswith("/jobs"):
                return json.dumps({"jobs": [{"name": "gate", "conclusion": "success"}, {"name": "merge", "status": "pending"}]})
            if a[0] == "api" and a[1].startswith("repos/o/r/pulls/"):
                num = int(a[1].split("/")[-1])
                labels = [{"name": "no-merge"}] if num == 8 and case == "late label" and builds else []
                sha = branches[9] if num == 8 and case == "pushed" and builds else heads[num]
                return json.dumps({"state": "open", "head": {"sha": sha}, "base": {"ref": "main"},
                                   "user": {"login": "alice"}, "draft": num == 8 and case == "draft", "labels": labels})
            if a[:2] == ("api", "repos/o/r/branches/main"):
                return tip["sha"] if "--jq" in a else json.dumps({"commit": tip})
            if a[:2] == ("pr", "merge"):
                num = int(a[2])
                assert a[-2:] == ("--match-head-commit", heads[num])
                if case == "refused" and num == 8:
                    raise GhError("Pull request is not mergeable")
                landed.append(num)
                tree = sh("merge-tree", "--write-tree", tip["sha"], heads[num])
                commit = sh("commit-tree", tree, "-p", tip["sha"], "-p", heads[num], "-m", "merged")
                tip.update(sha=commit, parents=[{"sha": tip["sha"]}, {"sha": heads[num]}],
                           commit={"tree": {"sha": base if case == "unexpected tree" else tree}})
            if body and "not merged" in body.get("body", ""):
                refused.append(a[3])
            return ""
        def fake_build(tree):
            names = sh("ls-tree", "-r", "--name-only", tree).splitlines()
            builds.append([num for num, path in paths.items() if path in names])
            if len(builds) == 1:
                if case == "timeout":
                    raise subprocess.TimeoutExpired("build.py", 1200)
                if case == "main moved":
                    tip["sha"] = branches[9]
            return ["tools/build.py on main with this merged in: card failed"] if case == "bad build" and paths[8] in names else []
        globals().update(ROOT=tmp / "w", gh=fake_gh, gh_list=fake_list, check_tree=fake_build,
                         fetch=lambda ref, head="": tip["sha"] if ref == "main" else heads[int(ref.split("/")[1])])
        try:
            # Removing a card and adding it under another id must share its address, even with no common paths.
            addr = address(named_example)
            if dependencies(branches[7], start) & dependencies(start, twin) != {addr}:
                wrong.append("a deleted card and a new id for the same contract share no address key")
            unchanged = address((examples / Path(paths[8]).name).read_text(encoding="utf-8"))
            for path in ("review/added.jsonl", "review/added/reader-1.jsonl", "review/state/reader-1.tsv"):
                def rows_for(addresses):
                    if path.endswith(".jsonl"):
                        return "".join(json.dumps({"key": f"issue|{a}", "address": a}) + "\n" for a in addresses)
                    return "key\twave\tord\tstate\twho\toutcome\tsettled_at\treason\n" + "".join(
                        f"issue|{a}\t1\t1\tclaimed\treader-1\t\t\t\n" for a in addresses)
                full = snapshot({path: rows_for([unchanged, addr.upper()])})
                reduced = snapshot({path: rows_for([unchanged])})
                for a, b in ((full, reduced), (reduced, full)):
                    keys = dependencies(a, b)
                    if keys & dependencies(start, branches[7]) != {addr} or unchanged in keys:
                        wrong.append(f"{path} did not reserve just the changed row's address: {keys}")
            for case, checks, want in [
                ("pass", [[7, 8]], [7, 8]), ("bad build", [[7, 8], [7], [7, 8]], [7]),
                ("timeout", [[7, 8], [7], [7, 8]], [7, 8]), ("main moved", [[7, 8], [7, 9]], [7]),
                ("refused", [[7, 8, 9]], [7]), ("shared head", [[7]], [7]), ("draft", [[7]], [7]),
                ("late label", [[7, 8]], [7]), ("pushed", [[7, 8]], [7]), ("new run", [[7, 8]], [7]),
                ("overlap", [[7]], [7]), ("same address", [[7]], [7]), ("missing history", [[7]], [7]),
                ("unexpected tree", [[7, 8]], [7]),
            ]:
                heads = {7: branches[7], 8: {"overlap": overlap, "same address": twin, "missing history": "f" * 40}.get(case, branches[8])}
                if case == "refused":
                    heads[9] = branches[9]  # the third merge must not run after the second was refused
                tip, builds, landed, refused = {"sha": start}, [], [], []
                if (merge(7, heads[7]) != int(case == "refused") or builds != checks or landed != want or
                        refused != (["repos/o/r/issues/8/comments"] if case in ("bad build", "refused") else [])):
                    wrong.append(f"batch {case}: built {builds}, merged {landed}, refused {refused}")
        finally:
            sh("read-tree", "HEAD")
            globals().update(real)
            for k, v in env_before.items():
                os.environ.pop(k, None) if v is None else os.environ.__setitem__(k, v)
        sh("merge", "-q", "--no-edit", pr_head)  # the merge ref: main's side first, the pull request's head second
        sh("push", "-q", str(tmp / "o"), f"{base}:refs/heads/main", "HEAD:refs/pull/7/merge", f"{pr_head}:refs/pull/8/head")
        for clone in ("full", "shallow"):
            sh("clone", "-q", *(["--depth", "1"] if clone == "shallow" else []), f"file://{tmp / 'o'}", clone, cwd=tmp)
            globals()["ROOT"] = tmp / clone
            for ref, named, want, case in [
                ("pull/7/head", pr_head, pr_head, "no head ref, the merge ref's second parent is the named head"),
                ("pull/7/head", base, "", "no head ref, the merge ref's second parent is not the named head"),
                ("pull/9/head", pr_head, "", "no head ref and no merge ref"),
                ("pull/8/head", pr_head, pr_head, "a head ref"),
            ]:
                try:
                    got = fetch(ref, named)
                    if got != want or (want and git("show", f"{want}:b") != "b"):
                        wrong.append(f"fetch() in a {clone} clone, {case}: {got!r}, not {want!r} with its files")
                except subprocess.CalledProcessError as e:
                    wrong.append(f"fetch() in a {clone} clone, {case}: raised {e.stderr.strip()[-200:]}")
            if clone == "full" and git("rev-parse", "--is-shallow-repository").strip() != "false":
                wrong.append("fetch() made a full clone shallow")
        try:
            fetch("pull/9/merge", pr_head)
            wrong.append("fetch() of a missing ref that is no pull request's head did not raise")
        except subprocess.CalledProcessError:
            pass
    finally:
        globals()["ROOT"] = real_root
        shutil.rmtree(tmp, ignore_errors=True)
    # ... and when it cannot, run() says so in one line on the pull request and fails its status, without a traceback
    real = {k: globals()[k] for k in ("gh", "gh_list", "fetch", "comment", "status")}
    env_before = {k: os.environ.get(k) for k in ("GITHUB_REPOSITORY", "COMMENT", "COMMENT_BY")}
    for k in env_before:
        os.environ.pop(k, None)
    os.environ["GITHUB_REPOSITORY"] = "o/r"
    said, states = [], []
    globals().update(gh=lambda *a, **k: json.dumps({"head": {"sha": "c" * 40}, "state": "open", "user": {"login": "alice"},
                                                    "draft": False, "labels": []}),
                     gh_list=lambda *a, **k: [], fetch=lambda ref, head="": "",
                     comment=lambda repo, n, text, force=False: said.append(text),
                     status=lambda repo, head, state, text: states.append(state))
    try:
        if globals()["run"](7, False) != 0 or len(said) != 1 or len(said[0].splitlines()) != 1 or "cannot fetch" not in said[0] \
                or states != ["pending", "failure"]:
            wrong.append(f"run() on a head it cannot fetch: comments {said}, statuses {states}")
    except Exception as e:
        wrong.append(f"run() on a head it cannot fetch: {type(e).__name__}: {e}")
    finally:
        globals().update(real)
        for k, v in env_before.items():
            os.environ.pop(k, None) if v is None else os.environ.__setitem__(k, v)
    print("\n".join(wrong) if wrong else "selftest passed")
    return 1 if wrong else 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("pr", nargs="?", type=int)
    ap.add_argument("--dry", action="store_true", help="with PR: print the answer, change nothing")
    ap.add_argument("--merge", metavar="SHA", help="with PR: the merge step, for the head commit whose checks hold")
    ap.add_argument("--local", action="store_true", help="the rules on this clone's commits since main")
    ap.add_argument("--as", dest="login", metavar="LOGIN", help="with --local: your GitHub login (default: gh's)")
    ap.add_argument("--ref", help="with --local: main as you last fetched it (default: upstream/main, else origin/main)")
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()
    if args.selftest:
        return selftest()
    if args.local:
        return local(args.login, args.ref)
    if args.pr is None:
        ap.error("give a pull request number, --local or --selftest")
    return merge(args.pr, args.merge) if args.merge else run(args.pr, args.dry)


if __name__ == "__main__":
    sys.exit(main())
