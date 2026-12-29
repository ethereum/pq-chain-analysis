#!/usr/bin/env python3
# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml>=6"]
# ///
"""Check studies/, triage/, findings/, fixed/ and patterns.md: the rules of AGENTS.md and studies/README.md.

  uv run tools/build.py             check
  uv run tools/build.py --selftest  also prove that the rules reject what they should
  uv run tools/build.py --new-patterns BASE  print the pattern ids patterns.md adds since the commit BASE
  uv run tools/build.py --unreserved ID...  with labels one per line on stdin, print the ids with no matching pattern:ID label

templates/examples/ is checked on every run.
"""

from __future__ import annotations

import argparse
import datetime as dt
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path
from urllib.parse import urlsplit

import yaml

ROOT = Path(__file__).resolve().parent.parent
EXAMPLES = ROOT / "templates" / "examples"

SEVERITY = ("CRITICAL", "HIGH", "MEDIUM", "LOW", "INFORMATIONAL", "NONE", "UNRATED")
VALUE_BASIS = ("held", "market-cap", "escrow")
SOURCE_BY = ("ai-assisted", "project-team", "other")
VERDICT = ("reported", "confirmed", "refuted")
REVIEW_VERDICT = ("confirmed", "refuted")
PRIMITIVES = ("ecrecover", "bn254", "kzg", "bls12381", "p256", "sw_p256", "sw_secp256k1", "sw_bn254", "sw_ed25519",
              "sw_bls12381", "rsa")

STUDY_STATUS = ("planned", "running", "published")
STUDY_SECTIONS = ("Goal", "Setup", "Procedure", "Reproduce", "Results", "Limits")

SLUG = re.compile(r"^[a-z0-9][a-z0-9-]*$")
ADDRESS = re.compile(r"^0x[0-9a-f]{40}$")
TX = re.compile(r"^0x[0-9a-f]{64}$")
PRECOMPILES = frozenset((*range(0x01, 0x12), 0x100))  # ecrecover to the BLS12-381 ones, and P-256 (EIP-7951)
COMMIT = re.compile(r"[0-9a-f]{40}")
PATTERN_HEADING = re.compile(r"^## (PQ-\d+): (.+)$", re.M)
CATEGORY_ITEM = re.compile(r'^- \*\*([a-z][a-z-]*)\*\* \("([^"]+)"\):', re.M)
CATEGORY_LINE = re.compile(r"^\*\*Category:\*\* *([a-z-]+)", re.M)
WORDS_LINE = re.compile(r"^\*\*In words:\*\* *(\S.*)$", re.M)
FIXED_LINE = re.compile(r"^\*\*Fixed by:\*\* *(\S.*)$", re.M)
FIXED_BY = ("warm-signer", "vouch")  # how the amended EIP-8151 covers a pattern (AGENTS.md, "Severity"): its cards go to fixed/
UNFIXED = ("third-party", "no-signature", "no-vouch")  # why it does not cover one contract of such a pattern
COPY_MARK = "Written by script from the reviewed card of the same code"  # tools/copies.py MARK: a copy card follows its parent
COPY_OF = re.compile(re.escape(COPY_MARK) + r" \(([a-z0-9][a-z0-9-]*)\)")  # the History line names the parent's id
# checks tools/copies.py --guardians reads per wallet (its guardians, their keys, its lock) in place of the parent's: a copy
# may carry these beside its parent's checks, and tools/copies.py takes them from here
COPY_OWN = re.compile(r"^(guardiancount|guardians|guardian\d+-[a-z-]+|unlocked|no-recovery|owner-call)$")
CARD_DIRS = ("findings", "fixed")  # where a filed card lives: a finding, or a card the amended EIP-8151 covers (tools/fixed.py)


def card_file(root: Path, cid: str) -> Path | None:
    """The file of the filed card with this id, in findings/ or in fixed/, or None: a card the sweep moved is still
    that contract's card."""
    return next((p for d in CARD_DIRS if (p := root / d / f"{cid}.md").exists()), None)

# Format 2 (AGENTS.md): one contract per finding, a card for readers, reviewer notes for re-checks.
STATUS2 = ("candidate", "confirmed", "reproduced", "duplicate")
SEVERITY2 = ("CRITICAL", "HIGH", "MEDIUM", "LOW", "INFORMATIONAL")
CODE2 = ("verified", "decompiled", "bytecode")
UPGRADEABLE2 = ("yes", "no", "config-only")
WHOSE = ("users", "operator", "mixed")
IMPACT2 = ("funds-loss", "funds-locked", "liveness")
EVIDENCE2 = ("source", "bytecode", "onchain", "trace", "executed")
BODY2 = ("What happens", "Evidence", "Reviewer notes")
NOTES2 = ("Mechanism", "Checks", "History", "Questions")
KEYS2 = {"id", "format", "title", "status", "severity", "justification", "category", "pattern", "study", "as_of", "block",
         "contract", "value", "activity", "impact", "unfixed", "action", "evidence_level", "primitive", "duplicate_of", "repro",
         "checks", "sources", "reviews", "related"}
CONTRACT2 = {"address", "name", "project", "label", "code", "code_url", "proxy_of", "copies", "family", "upgradeable", "admin"}
CODE_HOSTS = ("etherscan.io", "routescan.io", "sourcify.dev", "repo.sourcify.dev", "eth.blockscout.com")
NAME = re.compile(r"^[A-Za-z_$][A-Za-z0-9_$]*$")
LINK = re.compile(r"\[([^\]]+)\]\(((?:https?://|code/)[^)\s]+)\)")
SHOWN_BANNED = ((re.compile(r"\bCHECKED\b|\bINFERRED\b"), "CHECKED or INFERRED"), (re.compile(r"read at block", re.I), "'read at block'"),
                (re.compile(r"\bD-0\d\d\b"), "decision numbers"), (re.compile(r"\bPQ-\d+\b"), "pattern codes"),
                (re.compile(r"\b[0-9a-f]{32}\b"), "code family ids"), (re.compile(r"\.(?:csv|jsonl?|py|parquet)\b"), "file names"),
                (re.compile(r"\bTODO\b"), "TODO placeholders"), (re.compile(r"\b(?:Claude|heimdall)\b", re.I), "agent or tool names"))
# `checks`: what `tools/verify.py` re-runs. kind: (required fields, optional fields); the kind's own value is an
# address, except for tx and replay (a transaction hash) and ref (a link pinned to a commit).
CHECK_KINDS = {"code": ({"is"}, {"bytes", "target"}), "bytecode": ({"has"}, {"absent"}), "storage": ({"slot", "is"}, set()),
               "call": (set(), {"fn", "data", "args", "is", "reverts", "reverts_with", "from", "value", "override"}), "source": ({"file", "has"}, {"line", "lines"}),
               "selector": ({"fn"}, {"absent"}), "tx": (set(), {"to", "ok"}), "nonce": (set(), {"is", "min"}),
               "replay": ({"run", "ok"}, set()), "ref": (set(), set()),
               "logs": ({"topic", "from"}, {"to", "topics", "count", "min", "has"})}  # one emitter, one event, a range
CHECK_COMMON = {"id", "says", "for", "at"}
CHECK_FACTS = ("proxy_of", "upgradeable", "admin", "name", "whose")  # header facts a check may back, where the tool reads none or differs
CHECK_FOR = ("what", "evidence-1", "evidence-2", "evidence-3", "justification", "action", "notes", "project") + CHECK_FACTS
CODE_IS = ("empty", "contract", "delegation")
REPLAY_RUNS = ("today", "eip8151", "eip8151_signer_code", "eip8151_signer_delegated", "eip8151_self_real_code", "eip8151_more_gas",
               "eip8151_more_gas_1m")
CHECK_ID = re.compile(r"^[a-z][a-z0-9-]*$")
RECIPE_PHRASES = ("Written by the signer recipe", "Written by the shortcut recipe")  # review/signer.py, review/recipes.py
RECIPE_GUARD_CUTOFF = "2026-12-10"  # recipe cards filed from this date read every guard on the signed path (review/guards.py)
FILED_LINE = re.compile(r"^- (\d{4}-\d{2}-\d{2}): reviewed again and rewritten from checks that were re-run", re.M)  # review/submit.py


class Loader(yaml.SafeLoader):
    """No implicit booleans (yes/no are enum values here); dates stay dates."""


Loader.yaml_implicit_resolvers = {
    k: [(tag, rx) for tag, rx in v if tag != "tag:yaml.org,2002:bool"] for k, v in yaml.SafeLoader.yaml_implicit_resolvers.items()
}


class Problems(list):
    def add(self, where: str, msg: str) -> None:
        self.append(f"{where}: {msg}")


def split(path: Path, p: Problems):
    """(header mapping, body) of a Markdown file with a YAML header."""
    text = path.read_text(encoding="utf-8")
    end = text.find("\n---\n", 4)
    if not text.startswith("---\n") or end < 0:
        p.add(path.name, "no YAML header")
        return None, ""
    try:
        head = yaml.load(text[4:end], Loader=Loader)
    except yaml.YAMLError as e:
        mark = getattr(e, "problem_mark", None)
        if mark is None:
            p.add(path.name, f"the YAML header does not parse: {e}")
        else:  # the mark counts from 0 in the header, which starts on the file's second line
            lines = text[4:end].split("\n")
            line = lines[mark.line].strip() if mark.line < len(lines) else ""
            p.add(path.name, f"the YAML header does not parse at line {mark.line + 2}, column {mark.column + 1}: "
                             f"{getattr(e, 'problem', None) or e}" + (f": {line}" if line else ""))
        return None, ""
    if not isinstance(head, dict):
        p.add(path.name, "the YAML header is not a mapping")
        return None, ""
    return head, text[end + 5:]


def sections(body: str) -> list[str]:
    """The `## ` headings of the record itself. Appended documents start at the first `# ` line and are skipped."""
    return re.findall(r"^## (.+)$", re.split(r"^# ", body, maxsplit=1, flags=re.M)[0], re.M)


def enum(p, where, d, key, allowed, required=True):
    v = d.get(key)
    if v is None and not required:
        return None
    if v not in allowed:
        p.add(where, f"{key}={v!r} not in {list(allowed)}")
    return v


def addr(p, where, v, key, optional=False):
    if v is None and optional:
        return None
    if not isinstance(v, str) or not ADDRESS.match(v):
        p.add(where, f"{key}={v!r} is not a lowercase 0x address")
        return None
    return v


def date(p, where, d, key, required=False):
    v = d.get(key)
    if v is None and not required:
        return None
    if not isinstance(v, dt.date):
        p.add(where, f"{key}={v!r} is not a YYYY-MM-DD date")
    return v


def pinned(url) -> bool:
    return isinstance(url, str) and url.startswith("http") and bool(COMMIT.search(url))


def public(url: str) -> bool:
    """An https link to a named public host: CI opens a `ref` from a runner that also reaches the archive node."""
    host = (urlsplit(url).hostname or "").lower()
    return (url.startswith("https://") and "." in host and not re.fullmatch(r"[\d.]+", host) and ":" not in host
            and not host.endswith(("localhost", ".local", ".internal")))


def override_problem(ov) -> str | None:
    """Why a call check's `override` (eth_call's third parameter) is not one, or None: a map of lowercase address to
    `code` (0x hex) and/or `state` (the account's whole storage) or `stateDiff` (the listed slots only), slot and value
    each 32 bytes of 0x hex."""
    hexs = re.compile(r"^0x(?:[0-9a-f]{2})*$")
    word = re.compile(r"^0x[0-9a-f]{64}$")
    if not isinstance(ov, dict) or not ov:
        return "a map of address to the code or storage it takes"
    for a, spec in ov.items():
        if not isinstance(a, str) or not ADDRESS.match(a):
            return f"{a!r} is not a lowercase 0x address, quoted"
        if int(a, 16) in PRECOMPILES:  # #4859: clients answer a replaced precompile differently
            return (f"{a} is a precompile, and clients do not all run a replaced one: sign with a test key and put its "
                    "address in the signer's slot with `stateDiff`")
        if not isinstance(spec, dict) or not spec or not set(spec) <= {"code", "state", "stateDiff"}:
            return f"{a}: `code`, `state` or `stateDiff`, nothing else"
        if "state" in spec and "stateDiff" in spec:
            return f"{a}: `state` or `stateDiff`, not both"
        if "code" in spec and not (isinstance(spec["code"], str) and hexs.match(spec["code"])):
            return f"{a}: code must be 0x hex of whole bytes, lowercase, quoted"
        for k in ("state", "stateDiff"):
            if k in spec and not (isinstance(spec[k], dict) and spec[k]
                                  and all(isinstance(s, str) and word.match(s) and isinstance(v, str) and word.match(v) for s, v in spec[k].items())):
                return f"{a}: {k} maps slots to values, each 0x and 64 lowercase hex, quoted"
    return None


def load_patterns(p: Problems, path: Path = ROOT / "patterns.md") -> dict[str, dict]:
    """Pattern id -> {title, category, words, fixed_by}. Categories are checked against the `## Categories` list;
    `categories()` gives the names a card shows. Ids are unique and increase in the order of the file; a gap is
    fine, because a number reserved with `/pattern` may merge before a lower one that is still open. `fixed_by` is the
    pattern's `**Fixed by:**` line, when the amended EIP-8151 covers it, else None."""
    text = path.read_text(encoding="utf-8")
    parts = PATTERN_HEADING.split(text)
    cats = dict(CATEGORY_ITEM.findall(parts[0]))
    if not cats:
        p.add("patterns.md", "no `## Categories` list")
    patterns, last = {}, 0
    for pid, title, body in zip(parts[1::3], parts[2::3], parts[3::3]):
        if pid in patterns:
            p.add("patterns.md", f"{pid} is used twice: a pattern id is never reused")
        elif int(pid[3:]) <= last:
            p.add("patterns.md", f"{pid} comes after PQ-{last}: ids increase in the order of the file")
        last = max(last, int(pid[3:]))
        c, words, by = CATEGORY_LINE.search(body), WORDS_LINE.search(body), FIXED_LINE.search(body)
        if by and by.group(1).strip() not in FIXED_BY:
            p.add("patterns.md", f"{pid}: `**Fixed by:**` is one of {list(FIXED_BY)}")
        if not c or c.group(1) not in cats:
            p.add("patterns.md", f"{pid} needs a `**Category:**` line naming one of {list(cats)}")
        if not words or len(words.group(1)) > 160:
            p.add("patterns.md", f"{pid} needs an `**In words:**` line of up to 160 characters, for readers")
        patterns[pid] = {"title": title, "category": c.group(1) if c else None, "words": words.group(1) if words else "",
                         "fixed_by": by.group(1).strip() if by and by.group(1).strip() in FIXED_BY else None}
    return patterns


def new_pattern_ids(base_text: str, head_text: str) -> list[str]:
    """The pattern ids that `head_text` of patterns.md has and `base_text` has not, in file order."""
    had = {pid for pid, _ in PATTERN_HEADING.findall(base_text)}
    return [pid for pid, _ in PATTERN_HEADING.findall(head_text) if pid not in had]


def unreserved(added: list[str], labels) -> list[str]:
    """The ids of `added` that have no `pattern:<id>` entry in `labels`: a pull request's missing reservations."""
    labels = set(labels)
    return [pid for pid in added if f"pattern:{pid}" not in labels]


def categories(path: Path = ROOT / "patterns.md") -> dict[str, str]:
    """Category -> the name a card shows ("<change>" stands for the change the study examines)."""
    return dict(CATEGORY_ITEM.findall(PATTERN_HEADING.split(path.read_text(encoding="utf-8"))[0]))


def load_study(path: Path, p: Problems):
    head, body = split(path, p)
    if head is None:
        return None
    w, s = f"studies/{path.parent.name}", dict(head)
    if s.get("id") != path.parent.name or not SLUG.match(str(s.get("id"))):
        p.add(w, f"id {s.get('id')!r} must be a slug equal to the folder name")
    if not isinstance(s.get("title"), str) or len(s["title"]) < 10:
        p.add(w, "title missing")
    if not isinstance(s.get("authors"), list) or not s["authors"] or not all(isinstance(a, str) for a in s["authors"]):
        p.add(w, "authors must be a list of names")
    enum(p, w, s, "status", STUDY_STATUS)
    date(p, w, s, "started")
    date(p, w, s, "published")
    if not SLUG.match(str(s.get("topic"))):
        p.add(w, "topic must be a slug")
    code = s.get("code")
    if code != "none":
        if not isinstance(code, list) or not code:
            p.add(w, "code must be `none` or a list of links")
        else:
            for url in code:
                if not pinned(url):
                    p.add(w, f"code link {url!r} must carry a full commit hash or gist revision")
    spec = s.get("spec")
    if re.fullmatch(r"eip-\d+", str(s.get("topic"))) and spec is None:
        p.add(w, "a study of an EIP needs `spec` (repo, path, commit)")
    if spec is not None and not (isinstance(spec, dict) and isinstance(spec.get("repo"), str) and isinstance(spec.get("path"), str)
                                 and COMMIT.fullmatch(str(spec.get("commit")))):
        p.add(w, "spec needs repo, path and a full commit hash")
    if tuple(sections(body)) != STUDY_SECTIONS:
        p.add(w, f"sections must be {list(STUDY_SECTIONS)} in that order, found {sections(body)}")
    s["authors"] = s.get("authors") if isinstance(s.get("authors"), list) else []
    return s


def load_finding(path: Path, patterns: dict[str, dict], studies: dict[str, dict], p: Problems, pool: str = "findings",
                 root: Path | None = None):
    head, body = split(path, p)
    if head is None:
        return None
    if head.get("format") != 2:
        p.add(path.name if pool == "findings" else f"{pool}/{path.name}", "needs `format: 2`: format 1 is no longer accepted")
        return None
    return load_finding2(path, head, body, patterns, studies, p, pool, root or path.parent.parent)


def check_repro(p: Problems, w: str, f: dict) -> None:
    r = f.get("repro") if isinstance(f.get("repro"), dict) else {}
    if not pinned(r.get("code")):
        p.add(w, "repro.code must be a link that carries a full commit hash or gist revision")
    if not isinstance(r.get("command"), str) or not r["command"].strip():
        p.add(w, "repro.command missing")
    inputs = r.get("inputs") if isinstance(r.get("inputs"), dict) else {}
    if not isinstance(inputs.get("block"), int) and inputs.get("tx") is None:
        p.add(w, "repro.inputs needs a block or a tx")
    if inputs.get("tx") is not None and not TX.match(str(inputs["tx"])):
        p.add(w, "repro.inputs.tx is not a transaction hash")
    if not r.get("expect"):
        p.add(w, "repro.expect missing: the result the command must give")


def check_people(p: Problems, w: str, f: dict, studies: dict[str, dict], pool: str, status, light: bool) -> None:
    """`sources` and `reviews`; sets `_studies`, `_pool`."""
    sources = f.get("sources") if isinstance(f.get("sources"), list) else []
    f["sources"] = sources
    if not sources:
        p.add(w, "no sources: who reports it, when, and from which study if one flagged it")
    for i, s in enumerate(sources):
        sw = f"{w} sources[{i}]"
        if s.get("study") is not None and s["study"] not in studies:
            p.add(sw, f"study {s.get('study')!r} is not a folder in studies/")
        if not s.get("who"):
            p.add(sw, "who missing")
        date(p, sw, s, "date", required=True)
        enum(p, sw, s, "by", SOURCE_BY, required=not light)
        enum(p, sw, s, "verdict", VERDICT, required=not light)
    if status in ("confirmed", "reproduced") and sources and all(s.get("verdict") == "refuted" for s in sources):
        p.add(w, f"{status} needs a source that is not refuted")
    f["_studies"] = list(dict.fromkeys(s.get("study") for s in sources if s.get("verdict") != "refuted" and s.get("study")))

    reviews = f.get("reviews") if isinstance(f.get("reviews"), list) else []
    f["reviews"], f["_pool"] = reviews, pool
    for i, r in enumerate(reviews):
        rw = f"{w} reviews[{i}]"
        if not isinstance(r, dict) or not r.get("who"):
            p.add(rw, "who missing")
            continue
        date(p, rw, r, "date", required=True)
        enum(p, rw, r, "by", SOURCE_BY)
        enum(p, rw, r, "verdict", REVIEW_VERDICT)
        if r.get("rating") not in (None, "", *SEVERITY):
            p.add(rw, f"rating={r['rating']!r} not in {list(SEVERITY)}")


def shown(p: Problems, w: str, where: str, text: str) -> None:
    """What readers see carries no working notes."""
    for rx, what in SHOWN_BANNED:
        if rx.search(text):
            p.add(w, f"{where}: no {what} in what readers see")


def text2(p: Problems, w: str, f: dict, key: str, lo: int, hi: int, required: bool) -> str | None:
    v = f.get(key)
    if v is None:
        if required:
            p.add(w, f"{key} missing")
        return None
    if not isinstance(v, str) or not lo <= len(v.strip()) <= hi:
        p.add(w, f"{key} must be text of {lo} to {hi} characters")
        return None
    shown(p, w, key, v)
    return v


def check_shape(c: dict) -> str | None:
    """What is wrong with a check's fields, or None: one kind, the kind's required fields, no field it does not have,
    and `absent` true or false. tools/verify.py would ignore a misspelt field or any other `absent`, and pass on `has`."""
    if not isinstance(c, dict):
        return "a check must be a mapping"
    kinds = [k for k in CHECK_KINDS if k in c]
    if len(kinds) != 1:
        return f"needs exactly one of {list(CHECK_KINDS)}"
    kind = kinds[0]
    need, may = CHECK_KINDS[kind]
    unknown = set(c) - need - may - CHECK_COMMON - {kind}
    if need - set(c) or unknown:
        return (f"a {kind} check needs {sorted(need)} and may have {sorted(may)}, beside {sorted(CHECK_COMMON)}"
                + (f"; unknown: {sorted(unknown)}" if unknown else ""))
    if "absent" in c and not (isinstance(c["absent"], bool) or c["absent"] in ("true", "false")):  # Loader reads true as "true"
        return "absent must be true or false; give the byte sequence in `has`, one check per sequence"
    if "override" in c and (why := override_problem(c["override"])):
        return f"override: {why}"
    if "value" in c and not (re.fullmatch(r"\d+", str(c["value"])) and c.get("from")):
        return "value is the wei the call sends, a whole number, from the account named in `from`"
    return None


def check_checks(p: Problems, w: str, checks, final: bool, parts: list[str]) -> None:
    """The shape of `checks` (tools/verify.py runs them), and that every part of the card is named by one."""
    if checks is None:
        if final:
            p.add(w, "checks missing: every part of the card needs a check that tools/verify.py can re-run")
        return
    if not isinstance(checks, list) or not all(isinstance(c, dict) for c in checks):
        p.add(w, "checks must be a list of mappings")
        return
    ids, named = set(), set()
    for i, c in enumerate(checks):
        cw = f"{w} checks[{i}]"
        if (bad := check_shape(c)) is not None:
            p.add(cw, bad)
        kinds = [k for k in CHECK_KINDS if k in c]
        if len(kinds) != 1:
            continue
        kind = kinds[0]
        if not isinstance(c.get("id"), str) or not CHECK_ID.match(c["id"]) or c["id"] in ids:
            p.add(cw, "id must be a short lowercase name, used once")
        ids.add(c.get("id"))
        if not isinstance(c.get("says"), str) or not 5 <= len(c["says"]) <= 140:
            p.add(cw, "says: 5 to 140 characters on what the check shows")
        fors = c.get("for") if isinstance(c.get("for"), list) else []
        if not fors or set(fors) - set(CHECK_FOR):
            p.add(cw, f"for: one or more of {list(CHECK_FOR)}")
        named |= set(fors)
        if c.get("at") is not None and not isinstance(c["at"], int):
            p.add(cw, "at must be a block number")
        target = c[kind]
        if kind in ("tx", "replay"):
            if not isinstance(target, str) or not TX.match(target):
                p.add(cw, f"{kind} must be a transaction hash, quoted")
        elif kind == "ref":
            if not pinned(target):
                p.add(cw, "ref must be a link that carries a full commit hash")
            elif not public(target):
                p.add(cw, "ref must be an https link to a public site")
        elif not isinstance(target, str) or not ADDRESS.match(target):
            p.add(cw, f"{kind} must be a lowercase 0x address, quoted")
        if kind == "code" and c.get("is") not in CODE_IS:
            p.add(cw, f"is: one of {list(CODE_IS)}")
        if kind == "source" and not (isinstance(c.get("line"), int) or (isinstance(c.get("lines"), list) and len(c["lines"]) == 2
                                                                         and all(isinstance(x, int) for x in c["lines"]))):
            p.add(cw, "a source check needs `line: N` or `lines: [first, last]`")
        if kind == "call" and ("fn" in c) == ("data" in c):
            p.add(cw, "a call check names `fn` (name(types)(returns)) or gives raw `data` (0x calldata), not both")
        if kind == "call" and "data" in c and not (isinstance(c["data"], str) and re.fullmatch(r"0x(?:[0-9a-fA-F]{2}){4,}", c["data"])):
            p.add(cw, "data must be 0x calldata: a 4-byte selector and its arguments, quoted")
        if kind == "call" and not {"is", "reverts", "reverts_with"} & set(c):
            p.add(cw, "a call check needs `is`, `reverts` or `reverts_with`")
        rw = c.get("reverts_with")
        if kind == "call" and rw is not None and not (
                re.fullmatch(r"0x(?:[0-9a-fA-F]{2}){4,}", str(rw)) if str(rw).lower().startswith("0x")
                else len(str(rw)) >= 4 and str(rw).lower() not in "execution reverted"):
            p.add(cw, "reverts_with: the revert data as 0x hex of at least a 4-byte selector, or reason text of 4 or more"
                      " characters that is not part of 'execution reverted' (a shorter value matches any revert)")
        if kind == "nonce" and "is" not in c and "min" not in c:
            p.add(cw, "a nonce check needs `is` or `min`")
        if kind == "replay" and c.get("run") not in REPLAY_RUNS:
            p.add(cw, f"run: one of {list(REPLAY_RUNS)}")
        if kind == "logs":
            if not (isinstance(c.get("topic"), str) and re.fullmatch(r"0x[0-9a-f]{64}", c["topic"])):
                p.add(cw, "topic: the event's topic 0, 0x and 64 lowercase hex, quoted")
            if not isinstance(c.get("from"), int) or (c.get("to") is not None and (not isinstance(c["to"], int) or c["to"] < c["from"])):
                p.add(cw, "from (and to, if given) must be block numbers, from <= to")
            extra = c.get("topics")
            if extra is not None and not (isinstance(extra, list) and len(extra) <= 3
                                          and all(t is None or (isinstance(t, str) and re.fullmatch(r"0x[0-9a-f]{64}", t)) for t in extra)):
                p.add(cw, "topics: up to three of topic 1 to 3, each null or 0x and 64 lowercase hex")
            if not {"count", "min", "has"} & set(c):
                p.add(cw, "a logs check needs `count`, `min` or `has`")
    if final:
        if not checks:
            p.add(w, "checks empty: every part of the card needs a check that tools/verify.py can re-run")
        for part in parts:
            if part not in named:
                p.add(w, f"no check supports {part}: name it in a check's `for`")
    for part in named - set(parts) - set(CHECK_FACTS) - {"notes", "project"}:
        p.add(w, f"a check names {part}, which the card does not have")


def check_recipe_guards(p: Problems, w: str, body: str, checks) -> None:
    """A card the signer or shortcut recipe wrote (review/signer.py, review/recipes.py) and review.submit filed from
    RECIPE_GUARD_CUTOFF on carries a check per guard on its signed path (review/guards.py): at least one check whose
    `says` starts with `guard:`. The filing date is review.submit's History line, not the first one, which is the
    study's report date on every card; the recipe cards filed before the guard read are being corrected (#390-#397)."""
    if not any(ph in body for ph in RECIPE_PHRASES):
        return
    filed = max(FILED_LINE.findall(body), default=None)
    if not filed or filed < RECIPE_GUARD_CUTOFF:
        return
    if not any(isinstance(c, dict) and isinstance(c.get("says"), str) and c["says"].startswith("guard:") for c in (checks or [])):
        p.add(w, "a recipe card needs a check per guard on its signed path (review/guards.py)")


def load_finding2(path: Path, head: dict, body: str, patterns: dict[str, dict], studies: dict[str, dict], p: Problems,
                  pool: str, root: Path):
    """A format-2 finding (AGENTS.md); sets `patterns` and `contracts` to the list shape `cross_check` reads."""
    w, f = (path.name if pool == "findings" else f"{pool}/{path.name}"), dict(head)
    if set(f) - KEYS2:
        p.add(w, f"unknown fields {sorted(set(f) - KEYS2)}")
    if f.get("id") != path.stem or not SLUG.match(str(f.get("id"))):
        p.add(w, f"id {f.get('id')!r} must be a slug equal to the file name {path.stem!r}")
        f["id"] = path.stem
    status = enum(p, w, f, "status", STATUS2)
    final = status in ("confirmed", "reproduced")
    title = text2(p, w, f, "title", 20, 80, final)
    if title and re.search(r"\$|\bUSD\b|0x[0-9a-fA-F]{6,}", title):
        p.add(w, "title: no amounts or addresses")
    pid, cat = f.get("pattern"), f.get("category")
    if pid not in patterns:
        p.add(w, f"pattern {pid!r} is not in patterns.md")
    if (cat is not None or final) and cat != patterns.get(pid, {}).get("category"):
        p.add(w, f"category {cat!r} must be the pattern's, {patterns.get(pid, {}).get('category')!r}")
    sev = enum(p, w, f, "severity", SEVERITY2, required=final)
    if sev in SEVERITY2 and cat:
        if sev == "INFORMATIONAL" and cat != "migration-notice":
            p.add(w, "severity INFORMATIONAL only for the category migration-notice")
        elif cat == "migration-notice" and sev != "INFORMATIONAL" and not (
                sev in ("HIGH", "CRITICAL") and (f.get("unfixed") or pid == "PQ-41")
                and f.get("impact") in ("funds-loss", "funds-locked")):
            p.add(w, "a migration notice is INFORMATIONAL, or HIGH or CRITICAL when it says `unfixed` or is PQ-41 and "
                     "someone else would lose funds or have them locked (impact funds-loss or funds-locked; the owner, 2026-12-25)")
    text2(p, w, f, "justification", 10, 120, final)
    if f.get("study") is not None and f["study"] not in studies:
        p.add(w, f"study {f.get('study')!r} is not a folder in studies/")
    date(p, w, f, "as_of", required=final)
    if (final or f.get("block") is not None) and not isinstance(f.get("block"), int):
        p.add(w, "block must be the block every state read is pinned to")

    c = f.get("contract") if isinstance(f.get("contract"), dict) else {}
    cw = f"{w} contract"
    if set(c) - CONTRACT2:
        p.add(cw, f"unknown fields {sorted(set(c) - CONTRACT2)}")
    addr(p, cw, c.get("address"), "address")
    addr(p, cw, c.get("proxy_of"), "proxy_of", optional=True)
    if c.get("name") is not None and not NAME.match(str(c["name"])):
        p.add(cw, "name must be the contract's identifier, from verified source or the chain")
    if c.get("project") is not None and not SLUG.match(str(c["project"])):
        p.add(cw, "project must be a slug")
    if c.get("label") is not None and (not isinstance(c["label"], str) or len(c["label"]) > 80):
        p.add(cw, "label must be text of up to 80 characters")
    code, url = enum(p, cw, c, "code", CODE2, required=final), c.get("code_url")
    host = re.match(r"https://(?:www\.)?([^/]+)/", url) if isinstance(url, str) else None
    if code == "decompiled":
        if not (isinstance(url, str) and re.fullmatch(r"code/[0-9A-Za-z_.-]+\.sol", url) and (root / url).is_file()):
            p.add(cw, "decompiled code is linked as code/<code hash>.sol, and that file must exist")
    elif code in CODE2 and not (host and host.group(1) in CODE_HOSTS):
        p.add(cw, f"code_url must be a page on {', '.join(CODE_HOSTS)}")
    copies = 1 if c.get("copies") is None else c["copies"]
    if not isinstance(copies, int) or copies < 1:
        p.add(cw, "copies must be an integer >= 1")
    elif copies > 1 and not isinstance(c.get("family"), str):
        p.add(cw, "copies above 1 need the code family")
    enum(p, cw, c, "upgradeable", UPGRADEABLE2, required=False)
    if c.get("admin") not in (None, "none"):
        addr(p, cw, c["admin"], "admin")

    v = f.get("value") if isinstance(f.get("value"), dict) else {}
    a = f.get("activity") if isinstance(f.get("activity"), dict) else {}
    for key, d, allowed in (("value", v, {"usd", "whose", "basis"}), ("activity", a, {"txs_90d", "last"})):
        if f.get(key) is not None and not isinstance(f[key], dict):
            p.add(w, f"{key} must be a mapping")
        if set(d) - allowed:
            p.add(w, f"{key}: unknown fields {sorted(set(d) - allowed)}")
    for key, d, n in (("value.usd", v, v.get("usd")), ("activity.txs_90d", a, a.get("txs_90d"))):
        if n is not None and (not isinstance(n, int) or n < 0):
            p.add(w, f"{key} must be a whole number")
    enum(p, w + " value", v, "whose", WHOSE, required=False)
    enum(p, w + " value", v, "basis", VALUE_BASIS, required=v.get("usd") is not None)
    date(p, w + " activity", a, "last")
    impact = enum(p, w, f, "impact", IMPACT2, required=final)
    covered = patterns.get(pid, {}).get("fixed_by")
    if enum(p, w, f, "unfixed", UNFIXED, required=False) and not covered:
        p.add(w, f"unfixed is only for a pattern patterns.md marks `Fixed by`: {pid} is not covered by the amended EIP-8151")
    if pool == "fixed":  # AGENTS.md, "A finding": what the amended EIP-8151 covers
        if not covered:
            p.add(w, f"fixed/ holds only cards of a pattern patterns.md marks `Fixed by`: {pid} is not one")
        if f.get("unfixed"):
            p.add(w, "a card that says `unfixed` stays in findings/")
        notes = [str(r.get("note") or "") for r in f.get("reviews") or [] if isinstance(r, dict)]
        if impact != "liveness" and COPY_MARK not in body and not any(n.startswith("fixed:") for n in notes):
            p.add(w, f"a card with funds at stake (impact {impact}) enters fixed/ only after a reader: a `reviews` entry whose "
                     "note starts `fixed:` and says who sends the transaction and whose wallet vouches, or who warms the signer")
    action = text2(p, w, f, "action", 10, 140, False)
    if action and not action[0].isupper():
        p.add(w, "action starts with a verb, capitalised")
    enum(p, w, f, "evidence_level", EVIDENCE2, required=final)
    enum(p, w, f, "primitive", PRIMITIVES, required=False)
    if status == "duplicate" and not f.get("duplicate_of"):
        p.add(w, "duplicate needs duplicate_of")
    if status == "reproduced":
        check_repro(p, w, f)
    check_people(p, w, f, studies, pool, status, light=not final)
    if f.get("study") in studies:
        f["_studies"] = list(dict.fromkeys([f["study"]] + f["_studies"]))
        if not (f["sources"] and isinstance(f["sources"][0], dict) and f["sources"][0].get("study") == f["study"]):
            p.add(w, f"the first source is its study, {f['study']}: the study that flagged it reports it")
    for i, s in enumerate(f["sources"]):
        if isinstance(s, dict) and s.get("study") != f.get("study") and s.get("pattern") != f.get("pattern"):
            p.add(f"{w} sources[{i}]", f"a source from another study names the pattern it found or checked, which is this card's "
                                       f"{f.get('pattern')}: another issue is a card of its own")

    before, secs = section_texts(body)
    heads = [h for h, _ in secs]
    if before.strip():
        p.add(w, "text before `## What happens`")
    if re.search(r"^# ", body, re.M):
        p.add(w, "nothing after the reviewer notes: no appended documents")
    if (any(h not in BODY2 for h in heads) or len(set(heads)) != len(heads) or heads != sorted(heads, key=BODY2.index)
            or "What happens" not in heads or (final and heads != list(BODY2))):
        p.add(w, f"sections must be {list(BODY2)} in that order (a candidate may stop after What happens), found {heads}")
    texts = {h: t.strip() for h, t in secs}
    draft = lambda t: not final and t.startswith("TODO")  # a candidate's placeholder from tools/new_finding.py
    what = texts.get("What happens", "")
    if final and not what:
        p.add(w, "What happens is empty")
    if what and not draft(what):
        if len(what) > 300:
            p.add(w, f"What happens is {len(what)} characters: at most 300")
        if re.search(r"^\s*(?:[-*>|#]|```)", what, re.M):
            p.add(w, "What happens is prose: no lists, tables, quotes or code blocks")
        shown(p, w, "What happens", what)
    ev, bullets = texts.get("Evidence", ""), []
    if final and not ev:
        p.add(w, "Evidence is empty")
    if ev and not draft(ev):
        loose = False
        for line in ev.splitlines():
            if line.startswith("- "):
                bullets.append(line[2:])
            elif line.strip() and line[:1] in (" ", "\t") and bullets:
                bullets[-1] += " " + line.strip()
            elif line.strip():
                loose = True
        if loose or not 1 <= len(bullets) <= 3:
            p.add(w, "Evidence is one to three bullets")
        for i, b in enumerate(bullets, 1):
            seen = " ".join(LINK.sub(r"\1", b).split())
            if not LINK.search(b):
                p.add(w, f"Evidence bullet {i} needs a link: a source line, a transaction or an explorer page")
            if len(seen) > 200:
                p.add(w, f"Evidence bullet {i} is {len(seen)} characters: at most 200")
            shown(p, w, f"Evidence bullet {i}", seen)
    notes = texts.get("Reviewer notes", "")
    subs = {s.strip() for s in re.findall(r"^### (.+)$", notes, re.M)}
    if len(notes) > 3000:
        p.add(w, f"Reviewer notes are {len(notes)} characters: at most 3,000")
    if subs - set(NOTES2):
        p.add(w, f"Reviewer notes hold only {list(NOTES2)}")
    if final and not {"Mechanism", "Checks", "History"} <= subs:
        p.add(w, "Reviewer notes need Mechanism, Checks and History")
    if "Questions" in subs and status != "candidate":
        p.add(w, "open Questions keep a finding a candidate")
    parts = ["what", "justification"] + [f"evidence-{i}" for i in range(1, len(bullets) + 1)] + (["action"] if action else [])
    check_checks(p, w, f.get("checks"), final, parts)
    check_recipe_guards(p, w, body, f.get("checks"))

    f["title"] = title or str(f.get("title") or "")
    f["_copy"] = COPY_MARK in body
    f["_copy_of"] = m[1] if (m := COPY_OF.search(body)) else None
    f["_evidence_count"] = len(bullets)
    f["patterns"] = [pid] if pid in patterns else []
    f["severity"] = sev if sev in SEVERITY2 else "UNRATED"
    f["contracts"] = [{"address": c["address"]}] if isinstance(c.get("address"), str) else []
    return f


def section_texts(body: str) -> tuple[str, list[tuple[str, str]]]:
    """The text before the first `## ` heading, and (heading, text) for every `## ` section."""
    chunks = re.split(r"^## (.+)$", body, flags=re.M)
    return chunks[0], [(chunks[i].strip(), chunks[i + 1]) for i in range(1, len(chunks), 2)]


def check_copy_follows(f: dict, parent: dict, p: Problems) -> None:
    """A copy card written by tools/copies.py says less than its parent, never more (Anon, 2026-12-08): each of its
    checks is one of the parent's, the same id and kind, or one the script reads per wallet (COPY_OWN).
    Its judgment follows the parent, and losing a judgment field or Evidence bullet keeps it a candidate."""
    where = f"{f['_pool']}/{f['id']}"
    for field in ("action", "impact", "value.whose"):
        child, original = f, parent
        for key in field.split("."):
            child = child.get(key) if isinstance(child, dict) else None
            original = original.get(key) if isinstance(original, dict) else None
        if child and child != original:
            p.add(where, f"{field} differs from its parent {parent['id']}: a copy must keep the parent's judgment or leave it empty")
        elif original and not child and f.get("status") != "candidate":
            p.add(where, f"lost its parent's {field}: a copy must stay a candidate")
    if f.get("_evidence_count", 0) < parent.get("_evidence_count", 0) and f.get("status") != "candidate":
        p.add(where, "lost its parent's Evidence bullet: a copy must stay a candidate")
    kind = lambda c: next((k for k in CHECK_KINDS if k in c), None)  # noqa: E731
    theirs = {c.get("id"): kind(c) for c in parent.get("checks") or [] if isinstance(c, dict)}
    extra = [str(c.get("id")) for c in f.get("checks") or [] if isinstance(c, dict) and isinstance(c.get("id"), str)
             and not COPY_OWN.match(c["id"]) and theirs.get(c["id"], "") != kind(c)]
    if extra:
        p.add(f"{f['_pool']}/{f['id']}", f"check{'s' * (len(extra) > 1)} {', '.join(extra)} {'are' if len(extra) > 1 else 'is'} not among "
                                         f"its parent {parent['id']}'s checks (same id and kind): a copy written by script says less than "
                                         "its parent, never more. Drop the check, or make the copy a card of its own: rewrite it without "
                                         "the script's History line and have it read a second time")


def cross_check(findings: list[dict], p: Problems) -> None:
    """`findings` holds every pool: an issue is filed once, in triage/, in findings/ or in fixed/."""
    by_id: dict[str, dict] = {}
    for f in findings:
        if f["id"] in by_id:
            p.add(f["id"], "is in two of findings/, fixed/ and triage/: move the file, do not copy it")
        by_id.setdefault(f["id"], f)
    owner: dict[tuple[str, str], str] = {}
    for f in findings:
        if f["_pool"] == "fixed" and f.get("_copy") and f.get("impact") != "liveness":
            parents = [by_id[r] for r in f.get("related") or [] if r in by_id]
            if len(parents) != 1 or parents[0]["_pool"] != "fixed":
                p.add(f"fixed/{f['id']}", "a copy card with funds at stake is in fixed/ only once the card it was written from is there")
        if parent := by_id.get(f.get("_copy_of") or ""):
            check_copy_follows(f, parent, p)
        for r in f.get("related") or []:
            if r not in by_id:
                p.add(f["id"], f"related {r} does not exist")
        if f.get("duplicate_of") and f["duplicate_of"] not in by_id:
            p.add(f["id"], f"duplicate_of {f['duplicate_of']} does not exist")
        if f.get("status") == "duplicate":
            continue
        for key in {(c.get("address"), pid) for c in f["contracts"] for pid in f["patterns"] if c.get("address")}:
            first = owner.setdefault(key, f["id"])
            if first != f["id"] and not (f["id"] in (by_id[first].get("related") or []) and first in (f.get("related") or [])):
                p.add(f["id"], f"{key[0]} is already under {key[1]} in {first}: that is a duplicate. Merge them, or if "
                               "they are different issues name each other in `related`")


def load_tree(root: Path, patterns: dict[str, dict], p: Problems, more_studies: dict[str, dict] | None = None,
              fixed: list[dict] | None = None) -> tuple[dict[str, dict], list[dict], list[dict]]:
    """Studies, findings and triage entries under `root` (the repo, or templates/examples, whose findings may also
    name the repo's studies, given as `more_studies`). The cards of fixed/ are checked with them and added to `fixed`
    when a list is given: they are no findings, so they are not returned as such."""
    studies = {**(more_studies or {}),
               **{s["id"]: s for path in sorted(root.glob("studies/*/README.md")) if (s := load_study(path, p)) is not None}}
    findings = [f for path in sorted(root.glob("findings/*.md")) if (f := load_finding(path, patterns, studies, p)) is not None]
    triage = [f for path in sorted(root.glob("triage/*.md"))
              if (f := load_finding(path, patterns, studies, p, pool="triage")) is not None]
    moved = [f for path in sorted(root.glob("fixed/*.md"))
             if (f := load_finding(path, patterns, studies, p, pool="fixed")) is not None]
    cross_check(findings + moved + triage, p)
    if fixed is not None:
        fixed += moved
    return studies, findings, triage


# ---- self-test ---------------------------------------------------------------------------------------------------

def selftest(patterns: dict[str, dict], studies: dict[str, dict]) -> list[str]:
    """Mutate copies of templates/examples and require the expected complaint, or none. Returns what went wrong."""
    def run(change=None, extra: dict[str, str] | None = None, pats=None):
        """Problems and findings (by id) of a mutated copy of the examples."""
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp) / "x"
            shutil.copytree(EXAMPLES, root)
            for name, text in (extra or {}).items():
                (root / name).parent.mkdir(parents=True, exist_ok=True)
                (root / name).write_text(text, encoding="utf-8")
            if change:
                path, old, new = change
                text = (root / path).read_text(encoding="utf-8")
                assert old in text, f"selftest is out of date: {old!r} not in {path}"
                (root / path).write_text(text.replace(old, new), encoding="utf-8")
            p = Problems()
            _, findings, triage = load_tree(root, pats or patterns, p, more_studies=studies)
            return p, {f["id"]: f for f in findings + triage}

    ed, study = "findings/etherdelta-8d12a197-order-signature.md", "studies/example-study/README.md"
    ed_id, ed_addr, other = "etherdelta-8d12a197-order-signature", "0x8d12a197cb00d4747a1fe03395095ce2a5cc6819", "0x" + "1" * 40
    text = (EXAMPLES / ed).read_text(encoding="utf-8")
    twin = text.replace(f"id: {ed_id}", "id: etherdelta-twin")
    rep = (text.replace(f"id: {ed_id}", "id: example-reproduced").replace(ed_addr, other).replace("status: confirmed", "status: reproduced")
           .replace("related: []", "related: []\nrepro:\n  code: https://github.com/example/repro/tree/0123456789abcdef0123456789abcdef01234567\n"
                    "  command: uv run repro.py\n  inputs: {block: 26431214}\n  expect: {trade: accepted}"))
    verified = f"code: verified\n  code_url: https://etherscan.io/address/{ed_addr}#code"
    alone = (text.replace(f"id: {ed_id}", "id: example-no-study").replace(ed_addr, other)  # a card no study flagged
             .replace("\nstudy: top-callers-classification\n", "\nstudy:\n").replace("- study: top-callers-classification\n  who:", "- who:"))
    assert "\nstudy:\n" in alone and "- who: hand" in alone, "selftest is out of date: the example's study lines"
    recipe_phrase = text.replace("7702 delegation it passes.\n\n### History",
                                 "7702 delegation it passes.\n- Written by the signer recipe: the same reasoning on every card of this kind.\n\n### History")
    assert recipe_phrase != text, "selftest is out of date: the example's Checks bullet or History heading"

    def recipe_card(cid: str, addr: str, new_date: str | None = None, with_guard: bool = False) -> str:
        t = recipe_phrase.replace(f"id: {ed_id}", f"id: {cid}").replace(ed_addr, addr)
        filed = new_date or "2026-12-09"  # as review.submit writes it, after the study's own first line
        t = t.replace("- 2026-11-04: classified (study top-callers-classification).",
                      f"- 2026-11-04: classified (study top-callers-classification).\n- {filed}: reviewed again and rewritten from checks that were re-run.")
        if with_guard:
            t = t.replace("- id: withdraw\n", f"- id: guard-none\n  source: \"{addr}\"\n  file: EtherDelta.sol\n  lines: [252, 260]\n"
                          "  has: function trade\n  says: 'guard: none between the entry and the recovery'\n  for: [notes]\n- id: withdraw\n")
        return t
    recipe_old = recipe_card("example-recipe-old", "0x" + "7" * 40)
    recipe_new = recipe_card("example-recipe-new", "0x" + "8" * 40, new_date="2026-12-10")
    recipe_guard = recipe_card("example-recipe-guard", "0x" + "9" * 40, new_date="2026-12-10", with_guard=True)
    # fixed/: cards of a pattern the amended EIP-8151 covers (PQ-17 here), as the sweep or a reader moved them
    br_id, br_addr = "bridge-5427fefa-rotate-signer-before-migrating", "0x5427fefa711eff984124bfbb1ab6fbf5e3da1820"
    bridge = (EXAMPLES / f"findings/{br_id}.md").read_text(encoding="utf-8")
    moved = bridge.replace(f"id: {br_id}", "id: example-fixed").replace(br_addr, "0x" + "5" * 40)
    unfixed_notice = bridge.replace("\nimpact: liveness\n", "\nimpact: funds-locked\nunfixed: third-party\n")
    locked = moved.replace("\nimpact: liveness\n", "\nimpact: funds-locked\n")
    assert "\nimpact: funds-locked\n" in locked and "\nrelated: []\n" in locked, "selftest is out of date: the PQ-17 example's impact or related line"
    read = locked.replace("\nrelated: []\n", "\n- who: a reader\n  date: 2026-12-17\n  by: ai-assisted\n  verdict: confirmed\n"
                          "  note: 'fixed: a signer sends the transaction and each migrated signer''s wallet vouches first'\nrelated: []\n")
    copy_of = lambda parent: (locked.replace("id: example-fixed", "id: example-copy").replace("0x" + "5" * 40, "0x" + "4" * 40)
                              .replace("\nrelated: []\n", f"\nrelated: [{parent}]\n") + f"- 2026-12-08: {COPY_MARK} (example-fixed).\n")
    owner_check = ('- id: owner\n  call: "0x' + "4" * 40 + '"\n  fn: owner()(address)\n  is: "0xf380166f8490f24af32bf47d1aa217fba62b6575"\n'
                   "  says: the owner that can reset the signers\n  for: [evidence-2]\n")
    stake = '- id: stake\n  nonce: "0x' + "4" * 40 + '"\n  min: 1\n  says: the copy has sent a transaction\n  for: [notes]\n'
    assert owner_check in copy_of("example-fixed"), "selftest is out of date: the PQ-17 example's owner check"
    says = "  says: what the contract holds"
    says_line = text[:text.index(says)].count("\n") + 1  # in the file, counting from 1
    repro = lambda old="", new="": {"extra": {"findings/example-reproduced.md": rep.replace(old, new)}}
    cases = [
        ("examples as they are", {}, None),
        ("a reproduced finding with its repro", repro(), None),
        ("reproduced without a command", repro("  command:", "  kommand:"), "repro.command missing"),
        ("reproduced without a pinned code link", repro("/tree/0123456789abcdef0123456789abcdef01234567", "/tree/main"), "repro.code"),
        ("reproduced without an expected result", repro("  expect:", "  expekt:"), "repro.expect missing"),
        ("reproduced without inputs", repro("  inputs:", "  inputz:"), "repro.inputs needs a block or a tx"),
        ("confirmed without a block", {"change": (ed, "block: 26431214", "blok: 26431214")}, "block must be the block"),
        ("a source naming an unknown study", {"change": (ed, "- study: top-callers-classification", "- study: nowhere")},
         "is not a folder in studies/"),
        ("a card no study flagged, reported by its author", {"extra": {"findings/example-no-study.md": alone}}, None),
        ("a card no study flagged whose source names nobody", {"extra": {"findings/example-no-study.md": alone.replace("- who: hand", "- whom: hand")}},
         "who missing"),
        ("a candidate from the scaffold with no study",
         {"extra": {"triage/contract-66666666-example.md": SCAFFOLD.replace("\nstudy: example-study\n", "\nstudy:\n")
                    .replace("- study: example-study\n  who:", "- who:")}}, None),
        ("same contract and same pattern in two findings", {"extra": {"findings/etherdelta-twin.md": twin}}, "that is a duplicate"),
        ("same contract under another pattern", {"extra": {"findings/etherdelta-twin.md": twin.replace("pattern: PQ-2", "pattern: PQ-1")}}, None),
        ("two issues of one pattern on one contract, naming each other",
         {"change": (ed, "related: []", "related: [etherdelta-twin]"),
          "extra": {"findings/etherdelta-twin.md": twin.replace("related: []", f"related: [{ed_id}]")}}, None),
        ("a candidate straight from the scaffold", {"extra": {"triage/contract-66666666-example.md": SCAFFOLD}}, None),
        ("a candidate without a reporter", {"extra": {"triage/contract-66666666-example.md": SCAFFOLD.replace("  who: someone\n", "")}},
         "who missing"),
        ("a triage entry that repeats a finding", {"extra": {"triage/etherdelta-twin.md": twin}}, "that is a duplicate"),
        ("the same id in findings/ and triage/", {"extra": {f"triage/{ed_id}.md": text}}, "move the file, do not copy it"),
        ("a card of a covered pattern, moved to fixed/", {"extra": {"fixed/example-fixed.md": moved}}, None),
        ("the same id in findings/ and fixed/", {"extra": {f"fixed/{br_id}.md": bridge}}, "move the file, do not copy it"),
        ("the same contract and pattern in findings/ and fixed/",
         {"extra": {"fixed/example-fixed.md": moved.replace("0x" + "5" * 40, br_addr)}}, "that is a duplicate"),
        ("a card of a pattern the amended text does not cover, in fixed/",
         {"extra": {"fixed/etherdelta-twin.md": twin.replace(ed_addr, other)}}, "fixed/ holds only cards of a pattern"),
        ("a card that says unfixed, in fixed/",
         {"extra": {"fixed/example-fixed.md": moved.replace("\nimpact: liveness\n", "\nimpact: liveness\nunfixed: third-party\n")}},
         "stays in findings/"),
        ("a card of a covered pattern that says why it is not fixed",
         {"change": (f"findings/{br_id}.md", "\nimpact: liveness\n", "\nimpact: liveness\nunfixed: no-vouch\n")}, None),
        ("unfixed with a reason the format does not have",
         {"change": (f"findings/{br_id}.md", "\nimpact: liveness\n", "\nimpact: liveness\nunfixed: maybe\n")}, "unfixed='maybe' not in"),
        ("unfixed on a pattern that is not covered", {"change": (ed, "\nimpact: funds-loss\n", "\nimpact: funds-loss\nunfixed: third-party\n")},
         "unfixed is only for a pattern"),
        ("funds at stake in fixed/ with no reader's note", {"extra": {"fixed/example-fixed.md": locked}}, "enters fixed/ only after a reader"),
        ("funds at stake in fixed/ with a reader's `fixed:` note", {"extra": {"fixed/example-fixed.md": read}}, None),
        ("a copy card with funds at stake whose parent is in fixed/",
         {"extra": {"fixed/example-fixed.md": read, "fixed/example-copy.md": copy_of("example-fixed")}}, None),
        ("#6115: a candidate copy says users while its parent says mixed",
         {"extra": {"fixed/example-fixed.md": read.replace("  whose: users", "  whose: mixed"),
                    "triage/example-copy.md": copy_of("example-fixed").replace("status: confirmed", "status: candidate")}},
         "value.whose differs from its parent"),
        ("#6034: a stamped copy lost its parent's whose, even with no holdings",
         {"extra": {"fixed/example-fixed.md": read,
                    "findings/example-copy.md": copy_of("example-fixed").replace("  whose: users", "  whose: null")
                    .replace("  usd: 1488582", "  usd: 0")}}, "lost its parent's value.whose"),
        ("a stamped partial copy drops its related link but keeps the script's History line",
         {"extra": {"fixed/example-fixed.md": read,
                    "findings/example-copy.md": copy_of("example-fixed").replace("  whose: users", "  whose: null")
                    .replace("related: [example-fixed]", "related: []")}}, "lost its parent's value.whose"),
        ("a copy contradicts its parent's action",
         {"extra": {"fixed/example-fixed.md": read,
                    "findings/example-copy.md": copy_of("example-fixed").replace("action: Replace", "action: Keep")}},
         "action differs from its parent"),
        ("a copy contradicts its parent's impact",
         {"extra": {"fixed/example-fixed.md": read,
                    "findings/example-copy.md": copy_of("example-fixed").replace("impact: funds-locked", "impact: liveness")}},
         "impact differs from its parent"),
        ("a copy card with funds at stake whose parent is still a finding",
         {"extra": {"findings/example-fixed.md": locked, "fixed/example-copy.md": copy_of("example-fixed")}},
         "only once the card it was written from is there"),
        ("a copy card with a check its parent lacks",
         {"extra": {"fixed/example-fixed.md": read, "fixed/example-copy.md": copy_of("example-fixed").replace("- id: owner\n", stake + "- id: owner\n")}},
         "check stake is not among its parent example-fixed's checks"),
        ("a copy card with a parent's check id on another kind of check",
         {"extra": {"fixed/example-fixed.md": read, "fixed/example-copy.md": copy_of("example-fixed").replace(owner_check, owner_check.replace("  call:", "  nonce:")
                                                                                                                 .replace("  fn: owner()(address)\n", "").replace("  is: \"0xf380166f8490f24af32bf47d1aa217fba62b6575\"", "  is: 1"))}},
         "check owner is not among its parent example-fixed's checks"),
        ("a copy card with fewer checks than its parent",
         {"extra": {"fixed/example-fixed.md": read, "fixed/example-copy.md": copy_of("example-fixed").replace(owner_check, "")}}, None),
        ("a copy card with the script's own guardian read",
         {"extra": {"fixed/example-fixed.md": read, "fixed/example-copy.md": copy_of("example-fixed").replace("- id: owner\n", stake.replace("id: stake", "id: guardian3-nonce") + "- id: owner\n")}},
         None),
        ("a card not written by script, naming the card it follows, with a check that card lacks",
         {"extra": {"fixed/example-fixed.md": read, "findings/example-copy.md": copy_of("example-fixed").replace("- id: owner\n", stake + "- id: owner\n")
                    .replace(f"- 2026-12-08: {COPY_MARK} (example-fixed).\n", "")}}, None),
        ("a title over 80 characters", {"change": (ed, "title: EtherDelta trusts ECDSA-signed orders to move depositors' funds", "title: " + "x" * 90)},
         "title must be text of 20 to 80"),
        ("an Evidence bullet without a link", {"change": (ed, f"[verified source](https://etherscan.io/address/{ed_addr}#code)", "verified source")},
         "needs a link"),
        ("a category that is not the pattern's", {"change": (ed, "category: quantum-exposure", "category: migration-notice")},
         "must be the pattern's"),
        ("INFORMATIONAL outside migration notices", {"change": (ed, "severity: HIGH", "severity: INFORMATIONAL")}, "INFORMATIONAL only for"),
        ("a migration notice rated CRITICAL without `unfixed`",  # funds locked, so only the missing `unfixed` refuses it
         {"extra": {f"findings/{br_id}.md": bridge.replace("\nimpact: liveness\n", "\nimpact: funds-locked\n")
                    .replace("severity: INFORMATIONAL\n", "severity: CRITICAL\n")}}, "a migration notice is INFORMATIONAL"),
        ("a PQ-41 migration notice with funds locked, rated CRITICAL",
         {"extra": {f"findings/{br_id}.md": bridge.replace("pattern: PQ-17", "pattern: PQ-41")
                    .replace("\nimpact: liveness\n", "\nimpact: funds-locked\n")
                    .replace("severity: INFORMATIONAL\n", "severity: CRITICAL\n")}}, None),
        ("a migration notice that says `unfixed`, locks funds, rated CRITICAL",
         {"extra": {f"findings/{br_id}.md": unfixed_notice.replace("severity: INFORMATIONAL\n", "severity: CRITICAL\n")}}, None),
        ("a migration notice that says `unfixed` with impact liveness, rated CRITICAL",
         {"extra": {f"findings/{br_id}.md": unfixed_notice.replace("severity: INFORMATIONAL\n", "severity: CRITICAL\n")
                    .replace("\nimpact: funds-locked\n", "\nimpact: liveness\n")}}, "a migration notice is INFORMATIONAL"),
        ("a migration notice that says `unfixed`, rated MEDIUM",
         {"extra": {f"findings/{br_id}.md": unfixed_notice.replace("severity: INFORMATIONAL\n", "severity: MEDIUM\n")}},
         "a migration notice is INFORMATIONAL"),
        ("open questions in a confirmed finding", {"change": (ed, "### History", "### Questions\n\n- Is the admin still live?\n\n### History")},
         "open Questions"),
        ("a says with ': ' left unquoted", {"change": (ed, says, says.replace("says: ", "says: credited: "))},
         f"does not parse at line {says_line}, column 17: mapping values are not allowed here: says: credited:"),
        ("a field the format does not have", {"change": (ed, "format: 2\n", "format: 2\nwho_acts: everyone\n")}, "unknown fields"),
        ("working notes in what readers see", {"change": (ed, "EtherDelta, a 2017 exchange", "CHECKED: EtherDelta, a 2017 exchange")},
         "no CHECKED or INFERRED"),
        ("What happens over 300 characters", {"change": (ed, "EtherDelta, a 2017 exchange", "EtherDelta, a 2017 exchange" + " really" * 50)},
         "at most 300"),
        ("a code page on Routescan",
         {"change": (ed, verified, f"code: verified\n  code_url: https://routescan.io/address/{ed_addr}#code")}, None),
        ("a code page on an unknown site",
         {"change": (ed, verified, f"code: verified\n  code_url: https://example.com/address/{ed_addr}#code")},
         "code_url must be a page on"),
        ("decompiled code that is not hosted", {"change": (ed, verified, "code: decompiled\n  code_url: code/abc.sol")}, "decompiled code is linked"),
        ("decompiled code that is hosted",
         {"change": (ed, verified, "code: decompiled\n  code_url: code/abc.sol"), "extra": {"code/abc.sol": "// decompiled\n"}}, None),
        ("an appended document", {"change": (ed, "who move to an account with code.\n", "who move to an account with code.\n\n# Source excerpts\n")},
         "no appended documents"),
        ("a confirmed finding without checks", {"change": (ed, "checks:\n- id: signed-order", "related_checks:\n- id: signed-order")},
         "checks missing"),
        ("a part of the card that no check supports", {"change": (ed, "  for: [action]", "  for: [notes]")}, "no check supports action"),
        ("a check that names a part the card does not have", {"change": (ed, "  for: [action]", "  for: [action, evidence-3]")},
         "which the card does not have"),
        ("a check whose address is not quoted",
         {"change": (ed, f'  storage: "{ed_addr}"', f"  storage: {ed_addr}")}, "must be a lowercase 0x address, quoted"),
        ("a check of no known kind", {"change": (ed, f'  selector: "{ed_addr}"', f'  selektor: "{ed_addr}"')}, "needs exactly one of"),
        ("a source check without a line", {"change": (ed, "  line: 256\n", "")}, "a source check needs"),
        ("a check with a misspelt field", {"change": (ed, "  fn: upgradeTo(address)\n  absent: true", "  fn: upgradeTo(address)\n  absnt: true")},
         "unknown: ['absnt']"),
        *[(f"a call check with {what}", {"change": (ed, "checks:\n- id: signed-order", "checks:\n- id: forged\n  call: \"" + ed_addr + "\"\n"
                                                    "  fn: f()(uint256)\n  is: 1\n  says: a call run against replaced code\n  for: [action]\n"
                                                    f"  override: {ov}\n- id: signed-order")}, want)  # #1730
          for what, ov, want in (
              ("replaced code", '{"' + other + '": {"code": "0x6000"}}', None),
              ("patched storage", '{"' + other + '": {"stateDiff": {"0x' + "0" * 64 + '": "0x' + "0" * 63 + '1"}}}', None),
              ("uppercase code", '{"' + other + '": {"code": "0x60AA"}}', "code must be 0x hex"),
              ("code of half a byte", '{"' + other + '": {"code": "0x600"}}', "code must be 0x hex"),
              ("state and stateDiff", '{"' + other + '": {"state": {"0x' + "0" * 64 + '": "0x' + "0" * 64 + '"}, "stateDiff": {"0x' + "0" * 64 + '": "0x' + "0" * 64 + '"}}}', "not both"),
              ("a balance, which it does not take", '{"' + other + '": {"balance": "0x1"}}', "nothing else"),
              ("an empty map", "{}", "a map of address"),
              ("a short slot", '{"' + other + '": {"state": {"0x01": "0x' + "0" * 64 + '"}}}', "maps slots to values"),
              ("an uppercase address", '{"0x' + "A" * 40 + '": {"code": "0x6000"}}', "lowercase 0x address"),
              ("replaced ecrecover", '{"0x' + "0" * 39 + '1": {"code": "0x6000"}}', "is a precompile"),
              ("replaced P-256 verification", '{"0x' + "0" * 37 + '100": {"code": "0x6000"}}', "is a precompile"),
              ("an address just past the precompiles", '{"0x' + "0" * 38 + '12": {"code": "0x6000"}}', None))],
        *[(f"a call check that sends {what}", {"change": (ed, "checks:\n- id: signed-order", "checks:\n- id: paid\n  call: \"" + ed_addr + "\"\n"
                                                          "  fn: f()()\n  is: []\n  says: a call that sends ETH\n  for: [action]\n"
                                                          f"{more}- id: signed-order")}, want)  # #5014
          for what, more, want in (
              ("wei from a named account", f'  from: "{other}"\n  value: 28000000000000000\n', None),
              ("wei from nobody", "  value: 1\n", "value is the wei"),
              ("an amount with a unit", f'  from: "{other}"\n  value: 1 ether\n', "value is the wei"),
              ("a negative amount", f'  from: "{other}"\n  value: -1\n', "value is the wei"))],
        *[(f"absent as {what}", {"change": (ed, "  fn: upgradeTo(address)\n  absent: true", f"  fn: upgradeTo(address)\n  absent: {value}")},
           "absent must be true or false")
          for what, value in (("a hex string", "'0x1626ba7e'"), ("bare hex", "1626ba7e"), ("a number", "1"), ("a list", "['0x1626ba7e']"))],
        ("absent: false", {"change": (ed, "  fn: upgradeTo(address)\n  absent: true", "  fn: upgradeTo(address)\n  absent: false")}, None),
        ("a study without Limits", {"change": (study, "## Limits", "## Caveats")}, "sections must be"),
        ("a study whose code link has no commit", {"change": (study, "/tree/0123456789abcdef0123456789abcdef01234567", "/tree/main")},
         "full commit hash"),
        *[(f"a ref check that opens {what}", {"change": (ed, "checks:\n- id: signed-order", f"checks:\n- id: a-record\n  ref: \"{url}/x/"
           "0123456789abcdef0123456789abcdef01234567\"\n  says: a written record of a run\n  for: [notes]\n- id: signed-order")}, expect)
          for what, url, expect in (("a public site", "https://github.com", None), ("this machine", "https://127.0.0.1:8545", "public site"),
                                    ("a host by its name alone", "https://localhost", "public site"), ("a site without TLS", "http://github.com", "public site"))],
        ("a card whose study is not its first source", {"change": (ed, "\nstudy: top-callers-classification\n", "\nstudy: eip-8151-impact\n")},
         "the first source is its study"),
        ("another study's source about another issue",
         {"change": (ed, "\nreviews:\n", "\n- study: eip-8151-impact\n  who: someone-else\n  date: 2026-11-19\n  by: ai-assisted\n"
                     "  verdict: reported\n  rating: LOW\n  pattern: PQ-17\nreviews:\n")}, "names the pattern it found or checked"),
        ("another study's source that names no pattern",
         {"change": (ed, "\nreviews:\n", "\n- study: eip-8151-impact\n  who: someone-else\n  date: 2026-11-19\n  by: ai-assisted\n"
                     "  verdict: confirmed\nreviews:\n")}, "names the pattern it found or checked"),
        ("a new recipe card without a guard check", {"extra": {"findings/example-recipe-new.md": recipe_new}}, "needs a check per guard"),
        ("a new recipe card with a guard check", {"extra": {"findings/example-recipe-guard.md": recipe_guard}}, None),
        ("an old recipe card without a guard check", {"extra": {"findings/example-recipe-old.md": recipe_old}}, None),
    ]
    wrong = []
    for name, kw, expect in cases:
        got, _ = run(**kw)
        if expect is None and got:
            wrong.append(f"{name}: expected no problem, got {got}")
        if expect is not None and not any(expect in g for g in got):
            wrong.append(f"{name}: expected a problem containing {expect!r}, got {got}")

    # A partial copy may stay a candidate, but a review stamp cannot restore what it lost.
    full_copy = copy_of("example-fixed")
    action_line = next(line for line in full_copy.splitlines() if line.startswith("action:"))
    evidence = full_copy.split("\n## Evidence\n", 1)[1].split("\n## Reviewer notes\n", 1)[0]
    last_bullet = "\n- " + evidence.rsplit("\n- ", 1)[1]
    for part, old, new in (("action", action_line, "action:"), ("impact", "impact: funds-locked", "impact:"),
                           ("value.whose", "  whose: users", "  whose: null"), ("Evidence bullet", last_bullet, "\n")):
        assert old in full_copy, f"selftest is out of date: copy {part}"
        for status in ("candidate", "confirmed", "reproduced"):
            partial = full_copy.replace(old, new).replace("status: confirmed", f"status: {status}")
            if part == "action":
                partial = partial.replace(", action]", "]")
            elif part == "Evidence bullet":
                partial = partial.replace("evidence-2, ", "").replace(", evidence-2", "").replace("[evidence-2]", "[notes]")
            if status == "reproduced":
                partial = partial.replace("\n---\n", "\nrepro:" + rep.split("\nrepro:", 1)[1].split("\n---\n", 1)[0] + "\n---\n")
            got, _ = run(extra={"fixed/example-fixed.md": read, "findings/example-copy.md": partial})
            if status == "candidate":
                if got:
                    wrong.append(f"a candidate copy missing {part}: {got}")
            elif not any(f"lost its parent's {part}" in problem for problem in got):
                wrong.append(f"a {status} copy missing {part} was not refused for the loss: {got}")

    # a finding that two studies found or checked keeps both; the later one names the card's pattern
    later = "\n- study: eip-8151-impact\n  who: someone-else\n  date: 2026-11-19\n  by: ai-assisted\n  verdict: confirmed\n  pattern: PQ-2\nreviews:\n"
    got, found = run(change=(ed, "\nreviews:\n", later))
    if got or set(found[ed_id]["_studies"]) != {"top-callers-classification", "eip-8151-impact"}:
        wrong.append(f"found by two studies: {got or found[ed_id]['_studies']}")

    # a pull request can add a pattern together with the finding that needs it, under a reserved id: it may skip
    # numbers (lower ones are still open), but never reuses an id or comes before a higher one
    nxt = "PQ-999"
    added = "\n## {}: A pattern added with its finding\n\n**Category:** quantum-exposure\n\n**In words:** A pattern added together with the finding that needs it.\n"
    with tempfile.TemporaryDirectory() as tmp:
        extended, p, skipped = Path(tmp) / "patterns.md", Problems(), Problems()
        text = (ROOT / "patterns.md").read_text(encoding="utf-8")
        extended.write_text(text + added.format(nxt), encoding="utf-8")
        patterns2 = load_patterns(p, extended)
        if new_pattern_ids(text, extended.read_text(encoding="utf-8")) != [nxt]:
            skipped.append(f"--new-patterns did not list {nxt}")
        if unreserved([nxt], [f"pattern:{nxt}"]) != [] or unreserved([nxt], []) != [nxt]:
            skipped.append("unreserved did not match a present/missing label")
        for more, why in ((added.format("PQ-1"), "used twice"), (added.format(nxt) + added.format("PQ-998"), "comes after PQ-999")):
            extended.write_text(text + more, encoding="utf-8")
            load_patterns(bad := Problems(), extended)
            skipped += [] if any(why in x for x in bad) else [f"a pattern id that {why} was taken"]
        extended.write_text(text + added.format(nxt) + "\n**Fixed by:** vouch\n" + added.format("PQ-1000") + "\n**Fixed by:** magic\n", encoding="utf-8")
        marked = load_patterns(bad := Problems(), extended)
        if marked[nxt]["fixed_by"] != "vouch" or marked["PQ-1000"]["fixed_by"] or marked["PQ-2"]["fixed_by"] or not any("`**Fixed by:**` is one of" in x for x in bad):
            skipped.append("a `Fixed by` line: `vouch` was not read, a pattern without the line was marked, or an unknown value was taken")
    got, found = run(extra={"findings/etherdelta-twin.md": twin.replace("pattern: PQ-2", f"pattern: {nxt}")}, pats=patterns2)
    if p or skipped or got or found["etherdelta-twin"]["patterns"] != [nxt]:
        wrong.append(f"a new pattern: {list(p) + list(skipped) + list(got)}")
    return wrong


SCAFFOLD = """---
id: contract-66666666-example
format: 2
title:
status: candidate
severity:
justification:
category:
pattern: PQ-4
study: example-study
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x6666666666666666666666666666666666666666"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6666666666666666666666666666666666666666#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level:
sources:
- study: example-study
  who: someone
  date: 2026-11-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

TODO: up to 300 characters about this contract.

## Evidence

TODO: one to three bullets, each with a link.

## Reviewer notes

### Mechanism

TODO: the path through the code.

### Checks

- eth_getCode at block 26,438,999: 1,234 bytes.

### History

- 2026-11-18: scaffolded by tools/new_finding.py at block 26438999.
"""


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--selftest", action="store_true", help="also prove the rules reject what they should")
    ap.add_argument("--new-patterns", metavar="BASE", help="print the pattern ids patterns.md adds since the commit BASE, one per line")
    ap.add_argument("--unreserved", nargs="+", metavar="ID", help="read labels (one per line) on stdin; print the given ids with no matching pattern:ID label")
    args = ap.parse_args()
    if args.new_patterns:
        old = subprocess.run(["git", "show", f"{args.new_patterns}:patterns.md"], cwd=ROOT, capture_output=True, text=True, check=True).stdout
        new = (ROOT / "patterns.md").read_text(encoding="utf-8")
        print("\n".join(new_pattern_ids(old, new)))
        return 0
    if args.unreserved:
        print("\n".join(unreserved(args.unreserved, sys.stdin.read().split())))
        return 0
    p = Problems()
    patterns = load_patterns(p)
    fixed: list[dict] = []
    studies, findings, triage = load_tree(ROOT, patterns, p, fixed=fixed)
    examples = Problems()  # filled examples: real contracts, so they may name the repo's studies
    load_tree(EXAMPLES, patterns, examples, more_studies=studies)
    p += [f"templates/examples: {x}" for x in examples]
    if args.selftest:
        p += [f"selftest: {x}" for x in selftest(patterns, studies)]
    if p:
        print("\n".join(p))
        print(f"{len(p)} problem(s)")
        return 1
    waiting = sum(1 for f in findings if patterns.get(f.get("pattern"), {}).get("fixed_by") and not f.get("unfixed"))
    print(f"OK: {len(findings)} findings, {len(fixed)} fixed, {len(triage)} in triage, {len(studies)} studies"
          + (f"; {waiting} findings of covered patterns wait for the sweep or a reader (uv run tools/fixed.py)" if waiting else "")
          + (", selftest passed" if args.selftest else ""))
    return 0


if __name__ == "__main__":
    sys.exit(main())
