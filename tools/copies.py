# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""Copy cards: the cards of a code family's copies, written by script from the family's one reviewed card.

    ETH_RPC_URL=<node> uv run tools/copies.py PARENT --accounts FILE [--codes FILE] [--map FILE] [--write] [--list-only] [--only ADDRESS ...]
    ETH_RPC_URL=<node> uv run tools/copies.py PARENT --accounts FILE --guardians [--write] [--only ADDRESS ...]
    ETH_RPC_URL=<node> uv run tools/copies.py --guardian-backtest CARD ...   the guardian recipe against the reviewed cards
    uv run tools/copies.py --selftest
    uv run tools/copies.py --check-lists     the lists of copies against the cards, and each copy card against its parent (CI runs it)
    uv run tools/copies.py --name-lists      write into each listed card its list's family and count, and drop its no-card line

--guardians is for a guardian-recovery card (PQ-12: Argent's, or Loopring's), whose card states its own wallet's
guardians: each wallet's guardians are read at the block, a wallet gets a card only when the guardians whose ECDSA key
has sent a transaction meet its recovery majority, and the card's guardian parts (title, justification, the guardian
sentence of What happens, Evidence bullet 2, the guardian checks) are written from those reads; everything else is
asked of the wallet as for a copy. A Loopring wallet gets a card only with the card's own guardian set. A wallet that
already has a card, a triage entry or a row of review/ is never written. Its cards qualify (review/README.md, "A recipe
qualifies before it files") before any is filed.

PARENT is the id of a card in findings/ or fixed/ with a `contract.family`: a study family (code_family.csv.gz), or a 0x code
hash for code no study scanned; for a study family that code_family.csv.gz lacks, --codes FILE gives its code hashes
(one 0x hash per line, from the scan's flagged-codes table). FILE lists every address that ran the family's code at the parent's block, the
parent's own among them (one per line, or a TSV with an `address` column), as the study's account table or the
factories' creation logs give them. Every copy is read at the parent's block: an address created later gets no copy card.

  in use     its code, or its EIP-1167 target's, at the block is one of the family's codes
  asked      every check of the parent: a check on the parent's address is asked of the copy; an address the parent
             read from its own contract (a storage word, a call that answers an address) and its ETH balance are read
             from the copy at the same place, and every check that names them is asked with the copy's values;
             checks on other addresses are asked unchanged. --map gives a copy's own values that no read of the
             parent's finds (keys a factory stored under their own address): a TSV of address, card_value,
             copy_value, how; the card's checks that name them are asked with the copy's
  card       the parent's judgment and the checks that give the parent's result. A check that differs is left out
             with what rests on it, when that is the action, `whose`, notes or an Evidence bullet (a copy card may
             say less than its parent, never more); triage/<id>.md, a candidate, `related` naming the parent
  no card    when What happens, the justification or a header fact rests on a check that differs: the reason goes to
             results/copies/no-card.tsv, for a hand reading

Without --write nothing is written. --write writes the cards, the family's list
(studies/<study>/results/copies/<family>.txt: exactly the in-use addresses, whose count must be the parent's `copies`)
and the family's lines of no-card.tsv. --list-only writes the list only. In no-card.tsv an address has a line of its own
only for a real reason; one line whose address is `*` covers every other address of the family's list with no card.

A PQ-20 card gets no copy cards: the delegate's one card stands for every account on it (the owner, 2026-12-23), so its
family runs only with --list-only. Above 10,000 accounts it gets no list but a line of counted.tsv beside the lists:
family, delegate, block, count, the SHA-256 of the list it would be, and how the accounts were counted (--query TEXT).
"""

import argparse
import copy
import csv
import gzip
import hashlib
import json
import re
import sys
import tempfile
from datetime import date, datetime, timezone
from decimal import ROUND_DOWN, ROUND_HALF_UP, Decimal, localcontext
from pathlib import Path

import yaml
from eth_abi import decode

sys.path.insert(0, str(Path(__file__).resolve().parent))
import build  # noqa: E402
import new_finding as nf  # noqa: E402
import verify  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
MARK = "Written by script from the reviewed card of the same code"  # in the History of every copy card
MULTICALL = "0xca11bde05977b3631167028862be2a173976ca11"
# the parent's judgment, which a copy card repeats exactly (dotted: inside `contract` or `value`); `action` and `whose`
# too, or nothing when a check they rest on differs at the copy
SAME = ("severity", "justification", "category", "pattern", "study", "as_of", "block", "impact", "evidence_level", "sources",
        "contract.copies", "contract.family", "value.basis")
DROPPABLE = {"action", "whose", "notes"}  # parts a copy card leaves out when a check they rest on differs there
PENDING = "no copy card yet: tools/copies.py has not asked this copy the card's checks"  # the old per-address line: no reason
NOT_ASKED = "not yet asked: tools/copies.py has not asked this family's other addresses"  # the `*` lines' two reasons
PQ20_STANDS = "PQ-20: the delegate's one card stands for every account on it (the owner, 2026-12-23)"
STAR_WHY = (NOT_ASKED, PQ20_STANDS)
CAP = 10_000  # a PQ-20 family above it is counted (counted.tsv), not listed: policy (LEAD.md)
COUNTED_HEAD = "family\tdelegate\tblock\tcount\tsha256\tquery"


def kind_of(c: dict) -> str:
    return next(k for k in build.CHECK_KINDS if k in c)


def addr_of(v) -> str | None:
    """The address a word or an address string holds, when it looks like one (12 zero bytes, then a real address)."""
    try:
        x = verify.to_int(v)
    except (ValueError, TypeError):
        return None
    return "0x%040x" % x if x >> 160 == 0 and x >> 100 else None


def swap(v, m: dict):
    """V with every mapped address (0x form or bare hex, as in calldata) and every mapped amount replaced."""
    if isinstance(v, dict):
        return {swap(k, m): (x if k in ("says", "for", "id", "file", "has", "fn") else swap(x, m)) for k, x in v.items()}
    if isinstance(v, list):
        return [swap(x, m) for x in v]
    if isinstance(v, bool):
        return v
    if isinstance(v, int):
        return m.get(("n", v), v)
    if isinstance(v, str):
        if v.isdigit() and ("n", int(v)) in m:
            return str(m[("n", int(v))])
        for old, new in m.items():
            if isinstance(old, str):
                v = re.sub(re.escape(old[2:]), new[2:], v, flags=re.I)
        return v
    return v


def short(a: str) -> str:
    return f"{a[:6]}…{a[-4:]}"


def first_digits(a: str) -> str:
    """A pattern for A written by its first eight digits: 0x99cfddaa, 0xa168e54d…, 0xa168e54d…0963. Other digits after
    the dots are another address."""
    return rf"{re.escape(a[:10])}(?![0-9a-f])(?:(…|\.\.\.){re.escape(a[-4:])}(?![0-9a-f])|(?!(?:…|\.\.\.)[0-9a-f]))"


def eth_text(wei: int) -> str:
    """1.29, 0.005, 0.146: two decimals from 1 ETH up, else three significant digits."""
    d = Decimal(wei) / Decimal(10 ** 18)
    places = 2 if d >= 1 else 2 - d.adjusted()
    return format(d.quantize(Decimal(1).scaleb(-places), rounding=ROUND_HALF_UP).normalize(), "f")


def for_checks(m: dict) -> dict:
    """M with the balance-number entries dropped: safe when rewriting a check's own structured values (its `is`,
    `args`...), since an amount that merely equals the parent's balance is not thereby the parent's balance — only
    the balance check itself is rewritten, and explicitly (#6293: a `lock` check of 3 ETH was rewritten for every
    copy because the parent happened to hold 3 ETH). Prose text (titles, `says`, `action`) still goes through the
    full map in card()'s own(): there the match is scoped to amounts written in ETH, not to any bare integer."""
    return {k: v for k, v in m.items() if not (isinstance(k, tuple) and k and k[0] == "n")}


def mapped_read(c0: dict, P: str) -> bool:
    """Is this check of the parent a read of a value the copy holds for itself (an address or its balance)?"""
    k = kind_of(c0)
    if k == "storage" and c0[k].lower() == P:
        return addr_of(c0["is"]) not in (None, P)
    if k == "call" and c0[k].lower() == P and str(c0.get("fn", "")).endswith("(address)") and "is" in c0:
        return addr_of(c0["is"]) not in (None, P)
    if k == "call" and c0[k].lower() == MULTICALL and "getEthBalance" in str(c0.get("fn", "")) and [a.lower() for a in c0.get("args") or []] == [P]:
        return True
    return False


def ask(head: dict, a: str, ctx: dict, want: dict, given: dict | None = None) -> tuple[list[dict], dict, dict]:
    """(the parent's checks as asked of copy A, the map parent value -> copy value, the checks whose result differs
    from WANT, the parent's own results by check id: {id: what it gave here})."""
    P, block = head["contract"]["address"].lower(), head["block"]
    m: dict = {P: a} | (given or {})

    def run(c):
        try:
            return verify.run_check(c, block, ctx)
        except Exception as e:  # noqa: BLE001 - a check that cannot run has not given the parent's result
            return verify.FAIL, f"could not run: {type(e).__name__}: {str(e)[:100]}"

    for c0 in head["checks"]:  # first the values the copy holds for itself, so that every other check can use them
        if mapped_read(c0, P):
            status, found = run(swap(c0, for_checks(m)))
            if status in (verify.OK, verify.FAIL) and not found.startswith("reverted"):
                if "getEthBalance" in str(c0.get("fn", "")):
                    was, now = verify.to_int(c0["is"]), int(found)
                    if was != now:
                        m[("n", was)] = now
                elif (old := addr_of(c0["is"])) and (new := addr_of(found)) and old != new:
                    m[old] = new
    asked, lost, shifts = [], {}, set()  # shifts: (file, lines moved) of the card's source texts found in the copy
    for c0 in head["checks"]:
        c = swap(c0, for_checks(m))
        status, found = run(c)
        if mapped_read(c0, P) and status in (verify.OK, verify.FAIL) and not found.startswith("reverted"):
            k = kind_of(c0)
            if k == "call" and "getEthBalance" in str(c0["fn"]):
                c["is"] = int(found) if isinstance(c0["is"], int) else found
                c["says"] = f"ETH held at the block: {eth_text(int(found))} ETH" if int(found) else "it holds no ETH at the block"
                if int(found) != verify.to_int(c0["is"]) and "whose" in (c0.get("for") or []):
                    lost[("whose",)] = f"its balance, {eth_text(int(found))} ETH, is not the card's, on which whose money it is was judged"
            else:
                c["is"] = (addr_of(found) if len(str(c0["is"])) == 42 else found) if k == "call" else found
            status = verify.OK
        elif kind_of(c0) == "source" and status != want[c0["id"]] and (moved := relocate(c, ctx, shifts)):
            c = moved
            status, found = run(c)
            if status == want[c0["id"]]:
                shifts.add((c["file"], (c.get("line") or c["lines"][0]) - (c0.get("line") or c0["lines"][0])))
        if status != want[c0["id"]]:
            lost[c0["id"]] = f"{status}: {found}"
            if any(p not in DROPPABLE and not p.startswith("evidence-") for p in c0.get("for") or []):
                return asked, m, lost  # no card without this part: the remaining checks need not be asked
        asked.append(c)
    return asked, m, lost


def fatal(head: dict, lost: dict) -> list[str]:
    """Why no copy card can be written, from the checks that differ: each one a card's part other than those a copy
    card may leave out rests on."""
    by_id = {k["id"]: k for k in head["checks"]}
    return [f"check {i} gives {found[:60]} here, and the card's {', '.join(parts)} rest on it" for i, found in lost.items()
            if not isinstance(i, tuple) and (parts := [p for p in by_id[i].get("for") or [] if p not in DROPPABLE and not p.startswith("evidence-")])]


def relocate(c: dict, ctx: dict, shifts: set = frozenset()) -> dict | None:
    """The source check C pointed at the one place of the copy's own verified source that holds its text (a copy
    verified from another layout or file name), or None when no single place does. When the text stands in several
    places, the one moved by the same number of lines as another text of the card already found (SHIFTS: file, shift)."""
    files = verify.sources_of(c["source"], ctx.get("sources"))
    first, last = (c["line"], c["line"]) if c.get("line") is not None else c["lines"]
    n, want = last - first + 1, " ".join(str(c["has"]).split())
    split = {name: text.split("\n") for name, text in files.items()}
    within = lambda lines, i, k: want in " ".join(" ".join(lines[i:i + k]).split())  # noqa: E731
    # a place is the first window that holds the text: a window of n lines whose last n-1 lines do not hold it alone
    hits = [(name, i + 1) for name, lines in split.items() for i in range(len(lines)) if within(lines, i, n) and not within(lines, i + 1, n - 1)]
    if len(hits) > 1:  # a window's first line may sit up to a few lines above its text: the same layout, within 5 lines
        hits = [(name, start) for name, start in hits if any(f == name and abs(start - first - s) <= 5 for f, s in shifts)]
    if len(hits) != 1:
        return None
    name, start = hits[0]
    return {**c, "file": name, **({"line": start} if c.get("line") is not None else {"lines": [start, start + n - 1]})}


ETH_IN_TEXT = re.compile(r"(?<![\d.,])(\d{1,3}(?:,\d{3})+|\d+)(\.\d+)? ETH\b")


def shows(mt: re.Match, wei: int, loose: bool = True) -> bool:
    """Does the ETH amount MT of a text show WEI, as a card writes an amount: the exact value, or the value rounded
    (half up) or cut to the decimals written, with or without thousands separators and trailing zeros ("1.0", "0.50",
    "20,205.93")? LOOSE finds every such amount; otherwise (to replace it without touching other amounts) only the
    exact value and writings with two significant digits or more."""
    whole, frac = mt.group(1).replace(",", ""), (mt.group(2) or "")[1:]
    with localcontext() as ctx:
        ctx.prec = 80
        return _shows(whole, frac, wei, loose)


def _shows(whole: str, frac: str, wei: int, loose: bool) -> bool:
    x, d = Decimal(f"{whole}.{frac}" if frac else whole), Decimal(wei).scaleb(-18)
    if wei and x == 0:
        return False
    if x != d:
        if len(frac) > 18:  # a wei amount has at most 18 decimals: a longer text cannot be a rounding of it
            return False
        step = Decimal(1).scaleb(-len(frac))
        if x not in (d.quantize(step, rounding=ROUND_HALF_UP), d.quantize(step, rounding=ROUND_DOWN)):
            return False
    return loose or x == d or len((whole + frac).lstrip("0")) >= 2


def names_eth(t: str, wei: int, loose: bool = True) -> bool:
    return any(shows(mt, wei, loose) for mt in ETH_IN_TEXT.finditer(t))


def swap_eth(t: str, wei: int, new_wei: int) -> str:
    """T with every amount that shows WEI written as the copy's own, in the form eth_text gives."""
    return ETH_IN_TEXT.sub(lambda mt: f"{eth_text(new_wei)} ETH" if shows(mt, wei, loose=False) else mt.group(0), t)


def stale(t: str, m: dict, P: str) -> list[str]:
    """What T names of the parent that this copy holds differently, as prose or a link would show it."""
    out = []
    for old in m:
        if isinstance(old, str) and old != P:
            named = rf"{re.escape(old[2:])}|{re.escape(old[:6])}(?:…|\.\.\.){re.escape(old[-4:])}"
            if m[old][:10] != old[:10]:  # else the eight digits are the copy's own too
                named += f"|{first_digits(old)}"
            if re.search(named, t, re.I):
                out.append(f"the card's {old}")
        elif isinstance(old, tuple) and (names_eth(t, old[1]) or re.search(rf"\b{old[1]}\b", t)):
            out.append(f"the card's balance ({eth_text(old[1])} ETH)")
    return out


def get(h: dict, dotted: str):
    v = h
    for part in dotted.split("."):
        v = (v or {}).get(part)
    return v


def follows(parent: dict, card: dict, root: Path = ROOT, dropped: tuple[int, ...] = ()) -> list[str]:
    """How a copy card claims more than its parent: empty when it repeats the parent's judgment exactly. Its `related`
    names the parent, and may name the copy's own address's other cards (build.py's duplicate rule wants them)."""
    out = [f"{k} differs" for k in SAME if get(card, k) != get(parent, k)]
    out += [f"{k} differs" for k in ("action", "value.whose") if get(card, k) not in (get(parent, k), None)]
    pc, cc = parent["contract"], card["contract"]
    title = card.get("title") or ""
    if cc.get("name") and pc.get("name"):
        title = title.replace(cc["name"], pc["name"])
    if title != parent.get("title"):
        out.append("title differs")
    if card.get("status") != "candidate":
        out.append("status is not candidate")
    if cc.get("upgradeable") != pc.get("upgradeable"):
        out.append("contract.upgradeable differs")
    if (cc.get("code") == "verified") != (pc.get("code") == "verified") or (cc.get("code") == "decompiled" and cc.get("code_url") != pc.get("code_url")):
        out.append("contract.code differs")
    theirs = {c["id"]: (kind_of(c), set(c.get("for") or [])) for c in parent.get("checks") or []}

    def moved(parts: set) -> set:
        """PARTS with the parent's Evidence bullets DROPPED (the ones card() left out) gone, and the ones after them
        moved up, computed here and not taken from card(): a renumbering bug there shows as a label that does not fit."""
        out = set()
        for p in parts:
            if not (e := re.fullmatch(r"evidence-([0-9]+)", p)):
                out.add(p)
            elif int(e[1]) not in dropped:
                out.add(f"evidence-{int(e[1]) - sum(d < int(e[1]) for d in dropped)}")
        return out

    if any(c["id"] not in theirs or theirs[c["id"]][0] != kind_of(c) or not set(c.get("for") or []) <= moved(theirs[c["id"]][1])
           for c in card.get("checks") or []):
        out.append("a check that is not the parent's (id, kind, or a part the parent's does not back)")
    def own(cid: str) -> bool:  # a card of the copy's own address, filed or in triage/
        path = build.card_file(root, cid) or root / "triage" / f"{cid}.md"
        found = path.exists() and re.search(r"^  address: ['\"]?(0x[0-9a-fA-F]{40})", path.read_text(), re.M)
        return bool(found) and found[1].lower() == str(cc.get("address") or "").lower()
    related = card.get("related") or []
    if parent["id"] not in related or not all(i == parent["id"] or own(i) for i in related) or card.get("reviews"):
        out.append("related must name the parent and only its own address's other cards, and reviews stay empty")
    return out


def slug(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", str(text).lower()).strip("-") or "contract"


def dated(v, key: str = ""):
    """The header with its dates as YAML dates (build.py wants a date, not text)."""
    if isinstance(v, dict):
        return {k: dated(x, k) for k, x in v.items()}
    if isinstance(v, list):
        return [dated(x, key) for x in v]
    if key in ("as_of", "last", "date") and isinstance(v, str) and re.fullmatch(r"\d{4}-\d\d-\d\d", v):
        return date.fromisoformat(v)
    return v


def card(parent: dict, body: str, a: str, f: dict, parent_facts: dict, asked: list[dict], m: dict, h: str, today: str,
         lost: dict | None = None, how: str = "", own: str = "") -> tuple[str | None, str, list[str]]:
    """(id, file text, []) of copy A's card, or (None, "", what stops it). LOST: the parent's checks that give another
    result here, by id, with what they gave; the card leaves out every part that rests on one of them. OWN: what the
    guardian recipe read at this copy and wrote from it in place of the card's (guardian_parent), for the notes."""
    own_note = own
    lost = lost or {}
    P, pc = parent["contract"]["address"].lower(), parent["contract"]
    c = copy.deepcopy(parent)
    cc, why = c["contract"], []
    backed = {x for k in parent["checks"] for x in k.get("for") or []}
    for key in ("name", "proxy_of", "upgradeable", "admin"):  # the tool's reading, as at the parent, else the card's mapped
        file_v, tool_v = pc.get(key) or "", parent_facts.get(key) or ""
        if str(file_v).lower() == str(tool_v).lower() or (key == "admin" and file_v == "none" and not tool_v):
            cc[key] = f.get(key) or (file_v if file_v == "none" else None)
        elif key in backed:
            cc[key] = swap(file_v, m)
        else:
            why.append(f"contract.{key}: the card says {file_v!r}, the tool reads {tool_v!r} at the card and nothing backs it")
    if cc.get("upgradeable") != pc.get("upgradeable"):
        why.append(f"upgradeable {cc.get('upgradeable')!r}, the card {pc.get('upgradeable')!r}")
    if bool(cc.get("admin") not in (None, "", "none")) != bool(pc.get("admin") not in (None, "", "none")):
        why.append(f"admin {cc.get('admin')!r}, the card {pc.get('admin')!r}")
    if bool(f["verified"]) != (pc["code"] == "verified"):
        why.append(f"its code is {'verified' if f['verified'] else 'not verified'}, the card's {pc['code']}")
    if pc["code"] == "decompiled" and Path(pc["code_url"]).stem.lower() not in (h.lower(), h[2:].lower()):
        why.append(f"code hash {h}, the decompiled code is {Path(pc['code_url']).stem}")
    if (parent.get("value") or {}).get("basis") != "held":
        why.append("the card's value is not what it holds")
    by_id = {k["id"]: k for k in parent["checks"]} | {k: {"for": list(k)} for k in lost if isinstance(k, tuple)}  # (part,): that part only
    gone = {p for i in lost for p in by_id[i].get("for") or []}
    why += fatal(parent, lost)
    if why:
        return None, "", why
    cc["address"] = a
    if pc["code"] != "decompiled":
        cc["code_url"] = f"https://etherscan.io/address/{a}#code"
    if cc.get("name") and pc.get("name"):
        c["title"] = parent["title"].replace(pc["name"], cc["name"])
    issue = parent["id"].split(f"-{P[2:10]}-", 1)[-1]
    c["id"] = f"{slug(cc.get('name') or 'contract')}-{a[2:10]}-{issue}"
    c["status"] = "candidate"
    c["value"]["usd"] = f["value_usd"]
    c["activity"] = {"txs_90d": None, "last": None}
    c["checks"], c["reviews"], c["related"] = [dict(k) for k in asked if k["id"] not in lost], [], [parent["id"]]
    for key in ("proxy_of", "admin"):
        if key not in pc and not cc.get(key):
            cc.pop(key, None)
    for k in ("repro", "duplicate_of"):
        c.pop(k, None)
    if "action" in gone:
        c["action"] = None
    if "whose" in gone:
        c["value"]["whose"] = None

    shown = body.split("\n## Reviewer notes\n", 1)[0]
    what, evidence = shown.split("\n## Evidence\n", 1)
    bullets = re.split(r"\n(?=- )", evidence.strip("\n"))
    kept = [b for n, b in enumerate(bullets, 1) if f"evidence-{n}" not in gone]
    # the bullets after a dropped one move up, and the checks that back them keep pointing at them
    renum = {f"evidence-{n}": f"evidence-{i}" for i, n in enumerate((n for n in range(1, len(bullets) + 1) if f"evidence-{n}" not in gone), 1)}
    if not kept:
        return None, "", [f"every Evidence bullet rests on a check that differs here ({', '.join(lost)})"]
    shown = what + "\n## Evidence\n\n" + "\n".join(kept) + "\n"

    def own(t: str) -> str:
        """T with the copy's values where the card states its own: its address, what it read from its contract, its ETH."""
        for old, new in m.items():
            if isinstance(old, str):
                t = re.sub(re.escape(old), new, t, flags=re.I).replace(short(old), short(new))
                t = re.sub(first_digits(old), lambda x: new[:10] + (x[1] + new[-4:] if x[1] else ""), t, flags=re.I)
            else:
                t = swap_eth(t, old[1], new)
        return t
    said = [shown] + [str(k.get("says", "")) for k in c["checks"]] + [str(c.get(k) or "") for k in ("title", "justification", "action")]
    named = re.escape(a) + (f"|{first_digits(a)}" if a[:10] != P[:10] else "")
    if any(re.search(named, t, re.I) for t in said):
        why.append("the card names this copy as another contract")
    shown = own(shown)
    if c.get("action") and stale(c["action"], m, P):
        c["action"] = None  # it names the card's own values: the copy's card says less
        gone.add("action")
        lost[("action",)] = "it names what the card's address holds, which this copy holds differently"
    for k in c["checks"]:
        if "says" in k:
            k["says"] = own(str(k["says"]))
        if k.get("for"):
            k["for"] = [renum.get(p, p) for p in k["for"] if p not in gone]
    c["checks"] = [k for k in c["checks"] if k.get("for") or not by_id[k["id"]].get("for")]
    texts = [shown, c["title"], c.get("justification") or "", c.get("action") or ""] + [str(k.get("says", "")) for k in c["checks"]]
    for what in dict.fromkeys(w for t in texts for w in stale(t, m, P)):
        why.append(f"its text names {what}, which this copy holds differently")
    for i in (x for x in lost if not isinstance(x, tuple)):  # a value only a dropped check read must not stay in what the card says
        v = by_id[i].get("is")
        wei = verify.to_int(v) if isinstance(v, (int, str)) and str(v).isdigit() and int(v) >= 10 ** 15 else None
        if (len(str(v)) >= 4 and any(re.search(rf"(?<![\w.]){re.escape(str(v))}(?![\w])", t) for t in texts)) or \
                (wei is not None and any(names_eth(t, wei) for t in texts)):
            why.append(f"its text states what check {i} read on the card, which differs here")
    left = re.escape(P[2:]) + (rf"|(?<![0-9a-f]){re.escape(P[2:10])}(?![0-9a-f])" if a[:10] != P[:10] else "")
    if any(re.search(left, t, re.I) for t in texts):
        why.append("its text still names the card's address in a form the script does not replace")
    why += follows(parent, c, dropped=tuple(n for n in range(1, len(bullets) + 1) if f"evidence-{n}" in gone))
    if why:
        return None, "", why
    kept_ids = {k["id"] for k in c["checks"]}
    own = [k for k in parent["checks"] if mapped_read(k, P) and k["id"] in kept_ids]
    for k in c["checks"]:  # the registry's loader reads true/false as text; write them back as YAML booleans, as the card has them
        for key in ("absent", "reverts", "ok"):
            if k.get(key) in ("true", "false"):
                k[key] = k[key] == "true"
    notes = f"""
### Mechanism

The same code family as {P} ({"the same code" if h == parent_facts.get("code_hash") else f"code hash {h}"}), whose reviewed card ({parent["id"]}) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block {parent["block"]:,} and gave the card's result: those on the card's address of this address{f", the values it read from its contract ({', '.join(k['id'] for k in own)}) from this one" if own else ""}, the others unchanged.{f"{chr(10)}- {own_note}" if own_note else ""}
- Header facts read at this address by tools/new_finding.py; not read here: activity.{f"{chr(10)}- Given to the script for this address and asked through the card's checks that name them: {how}." if how else ""}{"".join(f"{chr(10)}- Left out here: " + (f"{i[0]}, because {found}." if isinstance(i, tuple) else f"check {i} and what rests on it ({', '.join(by_id[i].get('for') or [])}), because it gives {found[:80]}.") for i, found in lost.items())}{"".join(f"{chr(10)}- Left out with those parts: check {i}." for i in by_id if not isinstance(i, tuple) and i not in lost and i not in kept_ids)}

### History

- {today}: {MARK} ({parent["id"]}), by tools/copies.py{" --guardians" if own_note else ""}; no reader has read this address.
"""
    head = yaml.safe_dump(dated(c), sort_keys=False, allow_unicode=True, width=110, default_flow_style=False)
    text = "---\n" + head + "---\n" + shown + "\n## Reviewer notes\n" + notes
    long = too_long(shown + "\n## Reviewer notes\n" + notes, c["title"])
    return (None, "", [f"with this copy's own values, {long}"]) if long else (c["id"], text, [])


def too_long(body: str, title: str) -> str:
    """What breaks the format's lengths (tools/build.py: a title 20 to 80, What happens 300, an Evidence bullet 200,
    the notes 3,000), or ""."""
    texts = {h: t.strip() for h, t in build.section_texts(body)[1]}
    bullets = re.findall(r"^- (.+(?:\n[ \t]+.+)*)", texts.get("Evidence", ""), re.M)
    out = [f"the title is {len(title)} characters"] if not 20 <= len(title) <= 80 else []
    out += [f"What happens is {len(texts['What happens'])} characters"] if len(texts.get("What happens", "")) > 300 else []
    out += [f"an Evidence bullet is {n} characters" for b in bullets if (n := len(" ".join(build.LINK.sub(r"\1", b).split()))) > 200]
    out += [f"the Reviewer notes are {len(texts['Reviewer notes'])} characters"] if len(texts.get("Reviewer notes", "")) > 3000 else []
    return "; ".join(out)


def facts_for(a: str, block: int, valuer) -> dict:
    """What tools/new_finding.py reads at copy A: its own code, proxy, owner and value, and whether Sourcify or
    Blockscout hold verified source for A itself. Never cached by code hash: copies of one code differ in the last."""
    return nf.read_facts(a, block, valuer=valuer)[0]


def family_codes(family: str, codes_file: Path | None = None) -> set[str]:
    """The code hashes of a family: those of CODES_FILE (one 0x hash per line: a family the study's table does not list, from the
    scan's own table of flagged codes), a study family's (code_family.csv.gz), or the one code hash it names."""
    if codes_file:
        return {x.lower() for x in codes_file.read_text().split() if re.fullmatch(r"0x[0-9a-fA-F]{64}", x)}
    if re.fullmatch(r"0x[0-9a-fA-F]{64}", family):
        return {family.lower()}
    with gzip.open(ROOT / "studies" / "eip-8151-impact" / "results" / "code_family.csv.gz", "rt") as fh:
        return {r["code_hash"].lower() for r in csv.DictReader(fh) if r["family"] == family}


def lists_dir(head: dict) -> Path:
    """Where a card's list of copies is published: under its study, or results/copies/ for a card no study flagged."""
    return ROOT / "studies" / head["study"] / "results" / "copies" if head.get("study") else ROOT / "results" / "copies"


def delegate_of(head: dict) -> str | None:
    """The delegate a card's own delegation check (code: …, is: delegation, target: …) names, or None."""
    return next((c["target"].lower() for c in head.get("checks", []) if c.get("is") == "delegation" and c.get("target")), None)


def pq20_family(delegate: str) -> str:
    """The PQ-20 family id for a delegate: keccak256(0xef0100 + the delegate), lowercase (the EIP-7702 designator)."""
    return "0x" + nf.k256(bytes.fromhex("ef0100") + bytes.fromhex(delegate.lower().removeprefix("0x"))).hex()


def family_patterns(root: Path, family: str) -> set[str]:
    """The patterns of every reviewed card (findings/, fixed/) that names FAMILY."""
    get = lambda head, key: (re.search(rf"^  {key}: ['\"]?([^'\"\n]+)", head, re.M) or [None, None])[1]
    return {(re.search(r"^pattern: (\S+)", head, re.M) or [None, ""])[1] for d in build.CARD_DIRS for path in (root / d).glob("*.md")
            if get(head := path.read_text().split("\n---", 1)[0], "family") == family}


def pq20_refusal(pattern: str | None, list_only: bool) -> str | None:
    """Why a PQ-20 parent run without --list-only is refused: no copy cards, one card per delegate."""
    return None if pattern != "PQ-20" or list_only else "PQ-20: no copy cards, one card per delegate (the owner, 2026-12-23); run with --list-only"


def counted_refusal(is_pq20: bool, count: int, query: str | None) -> str | None:
    """Why --write is refused for a PQ-20 family above the cap with no --query."""
    return f"{count:,} accounts over the cap of {CAP:,}: give --query TEXT for counted.tsv" if is_pq20 and count > CAP and not query else None


def counted_family_refusal(family: str, delegate: str) -> str | None:
    """Why --write is refused for a PQ-20 family above the cap whose card's own `family` is not already
    keccak256(0xef0100 + its delegate): counted.tsv's family is always that hash, computed here, never one the
    card happens to carry (the PQ-20 keying ruling, #4933)."""
    want = pq20_family(delegate)
    return None if family == want else f"counted.tsv's family is always keccak256(0xef0100 + the delegate): set contract.family to {want} first"


# what a copy card repeats from its parent's reviewed card, exactly: the owner's rule (2026-12-07/08, #7147)
FOLLOWS = ("severity", "justification", "category", "pattern", "study", "block", "evidence_level", "sources",
           "contract.family", "contract.copies", "value.basis")
REVIEWED = ("confirmed", "reproduced")


def follows_parent(root: Path = ROOT) -> list[str]:
    """COPIES-FOLLOW-PARENT, for CI: every copy card on the tree (the script's History line names its parent) says less
    than its parent, never more. It has the parent's FOLLOWS fields, the parent's title with its own contract name, the
    parent's status or `candidate`, and only the parent's checks (the same id and kind) or the ones the script reads per
    wallet. Its parent is a reviewed card in findings/ or fixed/, or the copy is a `candidate` that claims no more than
    its parent. Each problem names the card and the field."""
    loader = getattr(yaml, "CSafeLoader", yaml.SafeLoader)
    files = {p.stem: p for d in (*build.CARD_DIRS, "triage") for p in sorted((root / d).glob("*.md"))}
    heads: dict[str, dict] = {}

    def head(cid: str) -> dict:
        if cid not in heads:
            text = files[cid].read_text()
            heads[cid] = yaml.load(text[4:text.find("\n---\n", 4)], Loader=loader) or {}
        return heads[cid]
    kinds = lambda h: {c.get("id"): next((k for k in build.CHECK_KINDS if k in c), None)  # noqa: E731
                       for c in h.get("checks") or [] if isinstance(c, dict)}
    out = []
    for cid, path in files.items():
        text = path.read_text()
        where = f"{path.parent.name}/{path.name}"
        if not (m := build.COPY_OF.search(text)):
            if build.COPY_MARK in text:
                out.append(f"{where}: its History has the script's line with no parent id in parentheses: a copy names its parent, "
                           "or is rewritten without that line as a card of its own")
            continue
        pid = m[1]
        if pid not in files:
            out.append(f"{where}: a copy of {pid}, which is no card")
            continue
        c, par = head(cid), head(pid)
        recipe = text[m.end():m.end() + 40].startswith(", by tools/copies.py --guardians")
        why = [f"{k} differs from its parent {pid}" for k in FOLLOWS if get(c, k) != get(par, k) and not (recipe and k == "justification")]
        if recipe:  # the guardian recipe writes these from the wallet's own guardians (guardian_parent)
            want = recipe_text(c)
            if want is None:
                why.append("its guardian checks are not what the guardian recipe writes for its own guardians, or do not meet the "
                           "majority, and its title and justification rest on them")
            else:
                why += [f"{k} is not what the guardian recipe writes for its own guardians" for k in ("title", "justification")
                        if c.get(k) != want[k]]
        else:
            title, cn, pn = str(c.get("title") or ""), get(c, "contract.name"), get(par, "contract.name")
            if cn and pn:
                title = title.replace(str(cn), str(pn))
            if title != par.get("title"):
                why.append(f"title is not its parent {pid}'s with its own name")
        if c.get("status") not in (par.get("status"), "candidate"):
            why.append(f"status {c.get('status')} is neither its parent {pid}'s ({par.get('status')}) nor candidate")
        theirs = kinds(par)
        extra = [i for i, k in kinds(c).items() if not build.COPY_OWN.match(str(i)) and theirs.get(i, "") != k]
        if extra:
            why.append(f"checks {', '.join(map(str, extra))} are not its parent {pid}'s (same id and kind)")
        pchecks = {x.get("id"): x for x in par.get("checks") or [] if isinstance(x, dict)}
        changed = [str(x.get("id")) for x in c.get("checks") or [] if isinstance(x, dict) and x.get("id") in pchecks
                   and not build.COPY_OWN.match(str(x.get("id")))
                   and (set(x) - set(pchecks[x["id"]]) or x.get("at") != pchecks[x["id"]].get("at"))]
        if changed:  # the script swaps the addresses in a check, and adds no key: no block, override or expected revert of its own
            why.append(f"checks {', '.join(changed)} add a key their parent {pid}'s lack, or read at another block")
        reviewed = files[pid].parent.name in build.CARD_DIRS and par.get("status") in REVIEWED
        if not reviewed and (why or c.get("status") != "candidate"):
            why.append(f"its parent {pid} is not a reviewed card in findings/ (it is a {par.get('status')} in "
                       f"{files[pid].parent.name}/), so the copy stays a candidate that claims no more than it")
        out += [f"{where}: {x}: a copy may say less than its parent, never more" for x in why]
    return out


def check_lists(root: Path = ROOT) -> tuple[list[str], list[str]]:
    """COPIES-LISTED, for CI: (problems, missing). A problem fails the check: a published list of copies
    (studies/*/results/copies/<family>.txt, or results/copies/) that is not a sorted list of distinct lowercase addresses, an
    address in two lists, a list whose count differs from its card's `copies` or lacks the card's own address, a list no card
    names, or a family that stands in both a list and `counted.tsv`. A `counted.tsv` line (beside the lists, for a PQ-20
    family above the cap: family, delegate, block, count, sha256, query) fails when its family is not keccak256(0xef0100 +
    its delegate), its sha256 is not 64 lowercase hex, its card's copies or block differ, its card's delegation check names
    another delegate, or no card names its family. A `*` line of no-card.tsv (address `*`, covering every other address of
    its family with no card and no line of its own) fails when its family has no list and no counted.tsv line, it is the
    second such line for its family, its reason is none tools/copies.py writes, or its reason says PQ-20 stands for every
    account while the family's reviewed cards are not all PQ-20. A missing list or counted line is only reported: once any
    is published, a PQ-14 card of findings/ with copies above 1 and no list, or a PQ-20 one with copies above 1 and neither
    a list nor a counted line. A card in fixed/ counts like one in findings/, and a message names the folder the card is in.
    Building a list needs the study's alive table, which a lane reader does not have."""
    lists, seen, problems, missing = {}, {}, [], []
    for path in sorted(root.glob("studies/*/results/copies/*.txt")) + sorted(root.glob("results/copies/*.txt")):
        family, lines = path.stem, path.read_text().split("\n")
        if lines[-1] != "" or lines[:-1] != sorted(set(lines[:-1])) or not all(re.fullmatch(r"0x[0-9a-f]{40}", a) for a in lines[:-1]):
            problems.append(f"{path.relative_to(root)}: not a sorted list of distinct lowercase addresses")
        lists[family] = set(lines[:-1])
        for a in lists[family]:
            if seen.setdefault(a, family) != family:
                problems.append(f"{a} stands in the lists of {seen[a]} and {family}")

    counted = {}
    for path in sorted(root.glob("studies/*/results/copies/counted.tsv")) + sorted(root.glob("results/copies/counted.tsv")):
        for row in filter(None, path.read_text().split("\n")[1:]):
            where = path.relative_to(root)
            parts = row.split("\t")
            if len(parts) != 6 or not parts[5]:
                problems.append(f"{where}: a counted.tsv row is not six tab-separated fields with a query: {row!r}")
                continue
            family, delegate, blk, count, sha, query = parts
            delegate = delegate.lower()
            if family in counted:
                problems.append(f"{where}: {family} has two counted.tsv lines")
            counted[family] = {"delegate": delegate, "block": blk, "count": count}
            if not re.fullmatch(r"[0-9a-f]{64}", sha):
                problems.append(f"{where}: {family}'s sha256 is not 64 lowercase hex")
            if family in lists:
                problems.append(f"{family} stands in a list and in counted.tsv")
            try:
                want = pq20_family(delegate)
            except ValueError:
                want = None
                problems.append(f"{where}: {family}'s delegate {delegate} is not a hex address")
            if want is not None and family != want:
                problems.append(f"{where}: {family} is not keccak256(0xef0100 + its delegate {delegate})")

    get = lambda head, key: (re.search(rf"^  {key}: ['\"]?([^'\"\n]+)", head, re.M) or [None, None])[1]
    get0 = lambda head, key: (re.search(rf"^{key}: ['\"]?([^'\"\n]+)", head, re.M) or [None, None])[1]
    used, card_patterns = set(), {}
    for path in (p for d in build.CARD_DIRS for p in sorted(root.glob(f"{d}/*.md"))):
        head, where = path.read_text().split("\n---", 1)[0], f"{path.parent.name}/{path.name}"
        pattern = (re.search(r"^pattern: (\S+)", head, re.M) or [None, ""])[1]
        family, copies, address = get(head, "family"), int(get(head, "copies") or 1), (get(head, "address") or "").lower()
        if family:
            card_patterns.setdefault(family, set()).add(pattern)
        if family in lists:
            used.add(family)
            if len(lists[family]) != copies:
                problems.append(f"{where}: copies is {copies}, its list has {len(lists[family])} addresses")
            if address not in lists[family]:
                problems.append(f"{where}: its own address is not in its list")
        elif family in counted:
            used.add(family)
            c, blk = counted[family], int(get0(head, "block") or 0)
            if pattern != "PQ-20":
                problems.append(f"{where}: counted.tsv names {family}, a {pattern} card, not PQ-20")
            if not re.fullmatch(r"[0-9]+", c["count"]) or int(c["count"]) <= CAP:
                problems.append(f"{where}: counted.tsv's count {c['count']} for {family} is not above the cap of {CAP:,}")
            if str(copies) != c["count"] or str(blk) != c["block"]:
                problems.append(f"{where}: copies/block is {copies}/{blk}, counted.tsv has {c['count']}/{c['block']}")
            h2, _ = build.split(path, build.Problems())
            deleg = next((ch.get("target", "").lower() for ch in (h2.get("checks") or []) if ch.get("is") == "delegation"), None)
            if deleg != c["delegate"]:
                problems.append(f"{where}: its delegation check names {deleg}, counted.tsv names {c['delegate']}")
        elif lists and copies > 1 and pattern == "PQ-14":
            missing.append(f"{where}: a PQ-14 card with {copies} copies and no list. Publish it: ETH_RPC_URL=<node> uv run "
                            f"tools/copies.py {path.stem} --accounts FILE --list-only --write (FILE: every address that runs the family's "
                            f"code at the card's block, the card's own included; add --codes FILE for a family code_family.csv.gz lacks)")
        elif (lists or counted) and copies > 1 and pattern == "PQ-20":
            missing.append(f"{where}: a PQ-20 card with {copies} copies and no list or counted.tsv line. Publish it: ETH_RPC_URL=<node> uv "
                            f"run tools/copies.py {path.stem} --accounts FILE --list-only --write (above 10,000 accounts also give --query TEXT)")
    problems += [f"list {f}: no card names this family" for f in sorted(set(lists) - used)]
    problems += [f"counted.tsv names {f}: no card names this family" for f in sorted(set(counted) - used)]

    star = {}
    for path in sorted(root.glob("studies/*/results/copies/no-card.tsv")) + sorted(root.glob("results/copies/no-card.tsv")):
        for row in filter(None, path.read_text().split("\n")[1:]):
            family, address, why = (row.split("\t") + ["", "", ""])[:3]
            if address != "*":
                continue
            where = path.relative_to(root)
            if family in star:
                problems.append(f"{where}: {family} has two `*` lines")
            star[family] = why
            if family not in lists and family not in counted:
                problems.append(f"{where}: a `*` line names {family}, which has no list and no counted.tsv line")
            if why not in STAR_WHY:
                problems.append(f"{where}: {family}'s `*` line gives a reason tools/copies.py does not write")
            elif why == PQ20_STANDS and card_patterns.get(family, set()) - {"PQ-20"}:
                problems.append(f"{where}: {family}'s `*` line says PQ-20 stands for every account, but its reviewed cards "
                                f"include {sorted(card_patterns[family] - {'PQ-20'})}")
    return problems + follows_parent(root), missing


def carded_lists(root: Path = ROOT, write: bool = False) -> list[str]:
    """COPIES-CARDED, for CI: what is off between the published lists and the cards. For each pattern of a list's reviewed
    cards (named the list's family, not written by script), every listed address has a card of that pattern that names the
    family and its count, or a line of no-card.tsv, not both; and no-card.tsv names only listed addresses, each once per
    pattern. An address whose card is about other code it ran at the card's block (an EIP-7702 account that changed its
    delegate since) has a line that says so. A per-address line of a family's own counted.tsv (no list) is not checked
    against a list it has none of. A line whose address is `*` covers every other address of its family that has
    neither a card nor a line of its own, for every pattern (check_lists checks its format and exclusivity): it never
    excuses an address whose card names another family. WRITE fixes what is bookkeeping: a listed card that names no
    family gets the list's (its count too), and a carded address's line goes. A card that names another family with
    no such line, and an address with neither card nor line, need a person."""
    listed, no_card = {}, {}
    for path in [*root.glob("studies/*/results/copies/*.txt"), *root.glob("results/copies/*.txt")]:
        listed |= {a: path.stem for a in path.read_text().split()}
    counted_families = set()
    for path in [*root.glob("studies/*/results/copies/counted.tsv"), *root.glob("results/copies/counted.tsv")]:
        for row in filter(None, path.read_text().split("\n")[1:]):
            parts = row.split("\t")
            if len(parts) == 6 and parts[0]:
                counted_families.add(parts[0])
    size = {}
    for family in listed.values():
        size[family] = size.get(family, 0) + 1
    get = lambda head, key: (re.search(rf"^  {key}: ['\"]?([^'\"\n]+)", head, re.M) or [None, None])[1]
    cards = []  # (path, text, pattern, address, family or None); copy cards start in triage/
    for path in (p for d in dict.fromkeys([*build.CARD_DIRS, "triage"]) for p in sorted(root.glob(f"{d}/*.md"))):
        text = path.read_text()
        head = text.split("\n---", 1)[0]
        family = get(head, "family")
        cards.append((path, text, (re.search(r"^pattern: (\S+)", head, re.M) or [None, ""])[1], (get(head, "address") or "").lower(),
                      None if family in (None, "null", "~") else family))
    patterns = {}  # family -> the patterns of its reviewed cards (one card per pattern at each copy: the owner, 2026-12-21)
    for path, text, pattern, a, family in cards:
        if family in size and path.parent.name != "triage" and MARK not in text and int(get(text.split("\n---", 1)[0], "copies") or 1) > 1:
            patterns.setdefault(family, set()).add(pattern)
    off, carded, other = [], set(), {}
    for path, text, pattern, a, family in cards:
        want = listed.get(a)
        if want is None or pattern not in patterns.get(want, ()):
            continue
        if family not in (None, want):
            other[(a, pattern)] = f"{path.parent.name}/{path.name}: listed under {want}, but its card names {family}"
            continue
        carded.add((a, pattern))
        if family is None and write:
            path.write_text(named_list(text, want, size[want]))
        elif family is None:
            off.append(f"{path.parent.name}/{path.name}: listed under {want}, but its card names no family")
    lines, star = set(), set()
    for path in [*root.glob("studies/*/results/copies/no-card.tsv"), *root.glob("results/copies/no-card.tsv")]:
        head, *rows = path.read_text().split("\n")
        keep = []
        for line in filter(None, rows):
            family, a, why, *rest = [*line.split("\t"), ""]
            if a == "*":  # format and exclusivity: check_lists; it covers every address of this family, every pattern
                star.add(family)
                keep.append(line)
                continue
            names = [rest[0]] if rest[0] else sorted(patterns.get(family, ()))
            if listed.get(a) != family and family not in counted_families:
                off.append(f"{path.relative_to(root)}: {a} stands in no list of {family}")
            elif len(why) < 20 or any((a, p) in lines for p in names):
                off.append(f"{path.relative_to(root)}: {a}'s line gives no reason, or it has two")
            elif not rest[0] and len(names) > 1:
                off.append(f"{path.relative_to(root)}: {a}'s line names no pattern, and {family}'s reviewed cards have {names}")
            elif any((a, p) in carded for p in names):
                if not write:
                    off.append(f"{path.relative_to(root)}: {a} has a card under {', '.join(names)}, so its line goes")
                continue
            keep.append(line)
            lines |= {(a, p) for p in names}
        if write and len(keep) != len([r for r in rows if r]):
            path.write_text("\n".join([head, *keep]) + "\n")
    # a `*` line covers only an address with neither a card nor a line of its own; an address whose card names another
    # family is still reported, star or not (star never excuses a card that is wrong, only one that was never asked)
    off += [other[(a, p)] for a, family in sorted(listed.items()) for p in sorted(patterns.get(family, ()))
            if (a, p) not in carded and (a, p) not in lines and (a, p) in other]
    off += [f"{a} (list {family}) has neither a {p} card nor a line in no-card.tsv" for a, family in sorted(listed.items())
            for p in sorted(patterns.get(family, ())) if (a, p) not in carded and (a, p) not in lines and (a, p) not in other
            and family not in star]
    return off


def named_list(text: str, family: str, n: int) -> str:
    """TEXT, a card that names no family, with its published list's family and count."""
    end = text.index("\n---", 4)
    head = text[:end]
    for key, value in (("copies", str(n)), ("family", f"'{family}'")):  # quoted: 0x… is a number to YAML
        if re.search(rf"^  {key}:.*$", head, re.M):
            head = re.sub(rf"^  {key}:.*$", f"  {key}: {value}", head, count=1, flags=re.M)
        else:
            after = "  copies:" if key == "family" else "  code_url:"
            head = re.sub(rf"^{after}.*$", lambda m: f"{m.group(0)}\n  {key}: {value}", head, count=1, flags=re.M)
    out = head + text[end:]
    c = yaml.safe_load(out[4:out.index("\n---", 4)])["contract"]
    if (c.get("family"), c.get("copies")) != (family, n):
        raise ValueError(f"the card's family and copies could not be written: {c.get('address')}")
    return out


def in_use(a: str, block: int, codes: set[str]) -> str | None:
    """The family's code hash that A runs at BLOCK (itself, or its EIP-1167 target), or None."""
    code = bytes.fromhex(nf.rpc("eth_getCode", [a, hex(block)])[2:])
    h = "0x" + nf.k256(code).hex() if code else ""
    if h in codes:
        return h
    clone = nf.CLONE.fullmatch(code.hex())
    if clone:
        target = bytes.fromhex(nf.rpc("eth_getCode", ["0x" + clone.group(1), hex(block)])[2:])
        th = "0x" + nf.k256(target).hex() if target else ""
        return th if th in codes else None
    return None


def accounts(path: Path) -> list[str]:
    text = path.read_text()
    headed = text.split("\n", 1)[0].split("\t")[0].strip() == "address"  # a TSV, or a one-column list headed "address"
    rows = list(csv.DictReader(text.splitlines(), delimiter="\t")) if headed else [{"address": x} for x in text.split()]
    return sorted({r["address"].strip().lower() for r in rows if r["address"].strip()})


def write_lists(out: Path, family: str, listed: list[str], no_card: dict[str, str], star: str = NOT_ASKED) -> None:
    """Write the family's list and its no-card.tsv lines. NO_CARD maps every address with no card to a reason; an address
    whose reason is PENDING (not yet asked) is folded into one line for the whole family (address `*`, reason STAR), so
    only an address with a real reason of its own keeps a line."""
    out.mkdir(parents=True, exist_ok=True)
    (out / f"{family}.txt").write_text("".join(x + "\n" for x in listed))
    path, keep = out / "no-card.tsv", []
    if path.exists():
        keep = [line for line in path.read_text().split("\n")[1:] if line and line.split("\t")[0] != family]
    own = {x: why for x, why in no_card.items() if why != PENDING}
    keep += [f"{family}\t{x}\t{own[x]}" for x in sorted(own)]
    if len(own) < len(no_card):
        keep.append(f"{family}\t*\t{star}")
    path.write_text("family\taddress\twhy\n" + "".join(line + "\n" for line in sorted(keep)))


def write_counted(out: Path, delegate: str, block: int, listed: list[str], query: str) -> str:
    """One counted.tsv line beside the lists, for a PQ-20 family above the cap: no list file, only the count and the
    SHA-256 of the list it would be (the sorted addresses, one per line). The family is always keccak256(0xef0100 +
    DELEGATE), never a caller-given one, so counted.tsv can never name a family another delegate computes to; returns it.
    Removes the family's own list file, if one exists: a family moves from a list to counted.tsv, never both."""
    family = pq20_family(delegate)
    out.mkdir(parents=True, exist_ok=True)
    (out / f"{family}.txt").unlink(missing_ok=True)
    digest = hashlib.sha256("".join(x + "\n" for x in listed).encode()).hexdigest()
    path, keep = out / "counted.tsv", []
    if path.exists():
        keep = [line for line in path.read_text().split("\n")[1:] if line and line.split("\t")[0] != family]
    keep.append(f"{family}\t{delegate}\t{block}\t{len(listed)}\t{digest}\t{query}")
    path.write_text(COUNTED_HEAD + "\n" + "".join(line + "\n" for line in sorted(keep)))
    return family


# --- guardian-aware copies (--guardians): wallets whose recovery rests on their own guardian set -------------------
# A guardian-recovery card (pattern PQ-12, #491) states its own wallet's guardians, so a plain copy of it fits no other
# wallet. The recipe reads each wallet's guardians at the card's block, writes a card only when the guardians whose
# ECDSA key has sent a transaction meet the recovery majority, and writes the guardian parts of the card (title,
# justification, the guardian sentence of What happens, Evidence bullet 2, the guardian checks) from those reads; the
# rest is asked of the wallet exactly as a copy (ask, card). Loopring wallets get a card only with the card's own
# guardian set (OfficialGuardian alone), so only the wallet's own wallet() record is read for it.

GUARDIAN_STORAGE = "0x44da3a8051ba88eab0440db3779cab9d679ae76f"  # every Argent wallet version keeps its guardians here
ARGENT_MODULE = "0x9d58779365b067d5d3fcc6e92d237acd06f1e6a1"
ZERO = "0x" + "0" * 40
OWN = build.COPY_OWN  # read per wallet, never asked
NUMBER = "zero one two three four five six seven eight nine ten eleven twelve".split()
WALLET_FN = "wallet()(address,uint64,uint256,bool,address,uint32,uint64)"  # Loopring: owner, ..., locked, ...


def word(n: int, cap: bool = False) -> str:
    w = NUMBER[n] if n < len(NUMBER) else f"{n:,}"
    return w[0].upper() + w[1:] if cap else w


def code_kind(a: str, at: str) -> str:
    code = nf.rpc("eth_getCode", [a, at])[2:]
    return "empty" if not code else "delegation" if len(code) == 46 and code.startswith("ef0100") else "contract"


def majority(n: int) -> int:
    """Argent's recovery threshold: ceil(guardians / 2) (ArgentModule._majorityOfGuardians)."""
    return -(-n // 2)


def guardian_verdict(g: dict) -> str | None:
    """Why the wallet's guardians give no card, or None. A card only when the guardians whose ECDSA key has sent a
    transaction (shown exposed) meet the recovery majority: a key never seen on chain cannot be forged from it."""
    n, exposed = g["n"], [x for x in g["guardians"] if x["exposed"]]
    if n != len(g["guardians"]):
        return f"guardianCount says {n}, getGuardians lists {len(g['guardians'])}: a reader"
    if not n:
        return "no guardians: recovery cannot run on this wallet"
    if len(exposed) < majority(n):
        return f"{len(exposed)} of its {n} guardians have a key shown exposed (a transaction sent), short of the {majority(n)}-of-{n} majority"
    return None


def read_guardians(a: str, block: int) -> dict:
    """An Argent wallet's guardians at BLOCK, each with the key that signs for it (itself, or a contract guardian's
    owner, whose ECDSA signature Argent accepts for it: Utils.isGuardianOwner), that key's code and nonce, and whether
    it is shown exposed (an account or an EIP-7702 delegation, which still signs with its key, that has sent a
    transaction)."""
    at = hex(block)
    raw = nf.call(GUARDIAN_STORAGE, nf.sel("guardianCount(address)") + "0" * 24 + a[2:], at)
    n = int.from_bytes(raw[:32], "big") if raw else 0
    raw = nf.call(GUARDIAN_STORAGE, nf.sel("getGuardians(address)") + "0" * 24 + a[2:], at)
    listed = [x.lower() for x in decode(["address[]"], raw)[0]] if raw else []
    out = []
    for g in listed:
        kind, owner = code_kind(g, at), None
        if kind == "contract":
            r = nf.call(g, nf.sel("owner()"), at)
            owner = addr_of("0x" + r[:32].hex()) if r and len(r) >= 32 else None
        key = g if kind != "contract" else owner
        key_kind = kind if key == g else (code_kind(key, at) if key else None)
        nonce = int(nf.rpc("eth_getTransactionCount", [key, at]), 16) if key else None
        out.append({"addr": g, "kind": kind, "owner": owner, "key_kind": key_kind, "nonce": nonce,
                    "exposed": bool(key) and key_kind in ("empty", "delegation") and nonce >= 1})
    return {"n": n, "guardians": out}


def guardian_checks(a: str, g: dict) -> list[dict]:
    """The checks of a wallet's own guardian reads (read_guardians), in the parent cards' ids, each for what it backs."""
    n, gs = g["n"], g["guardians"]
    backs = ["what", "justification", "evidence-2"]
    out = [{"id": "guardiancount", "call": GUARDIAN_STORAGE, "fn": "guardianCount(address)(uint256)", "args": [a], "is": str(n),
            "says": f"the wallet has {word(n)} guardian{'s' * (n != 1)}", "for": ["what", "justification"]},
           {"id": "guardians", "call": GUARDIAN_STORAGE, "fn": "getGuardians(address)(address[])", "args": [a], "is": [x["addr"] for x in gs],
            "says": f"the wallet's {word(n)} guardian{'s' * (n != 1)}", "for": ["what", "justification"]}]
    for i, x in enumerate(gs, 1):
        parts = backs if x["exposed"] else ["notes"]
        if x["kind"] != "contract":
            out.append({"id": f"guardian{i}-code", "code": x["addr"], "is": x["kind"],
                        "says": f"guardian {i} is {'an account' if x['kind'] == 'empty' else 'an account with an EIP-7702 delegation'}, which signs with its own key",
                        "for": parts})
            out.append({"id": f"guardian{i}-nonce", "nonce": x["addr"], "is": x["nonce"], **({"min": 1} if x["exposed"] else {}),
                        "says": (f"guardian {i} has sent {x['nonce']:,} transaction{'s' * (x['nonce'] != 1)}, exposing its ECDSA key" if x["exposed"]
                                 else f"guardian {i} has never sent a transaction, so its key is not shown exposed"), "for": parts})
            continue
        out.append({"id": f"guardian{i}-code", "code": x["addr"], "is": "contract",
                    "says": f"guardian {i} is a contract, which counts only through its owner's ECDSA signature", "for": parts})
        if not x["owner"]:
            out.append({"id": f"guardian{i}-owner", "call": x["addr"], "fn": "owner()(address)", "reverts": True,
                        "says": f"guardian {i} answers no owner, so no key signs for it", "for": ["notes"]})
            continue
        out.append({"id": f"guardian{i}-owner", "call": x["addr"], "fn": "owner()(address)", "is": x["owner"],
                    "says": f"guardian {i}'s owner, whose signature Argent accepts for it", "for": parts})
        out.append({"id": f"guardian{i}-owner-code", "code": x["owner"], "is": x["key_kind"],
                    "says": f"guardian {i}'s owner is {'an account' if x['key_kind'] == 'empty' else 'an account with an EIP-7702 delegation' if x['key_kind'] == 'delegation' else 'a contract, which has no ECDSA key'}",
                    "for": parts})
        if x["key_kind"] != "contract":
            out.append({"id": f"guardian{i}-owner-nonce", "nonce": x["owner"], "is": x["nonce"], **({"min": 1} if x["exposed"] else {}),
                        "says": (f"guardian {i}'s owner has sent {x['nonce']:,} transaction{'s' * (x['nonce'] != 1)}, exposing its ECDSA key" if x["exposed"]
                                 else f"guardian {i}'s owner has never sent a transaction, so its key is not shown exposed"), "for": parts})
    return out


def guardian_text(g: dict) -> dict:
    """The parts of an Argent guardian-recovery card that depend on the wallet's guardians, in the parent cards' words."""
    n, m = g["n"], majority(g["n"])
    exposed = sorted((x for x in g["guardians"] if x["exposed"]), key=lambda x: -x["nonce"])
    e, one = len(exposed), exposed[0]
    txs = lambda k: f"{k:,} transaction{'s' * (k != 1)}"  # noqa: E731
    if e == 1:
        whose = (f"is a contract whose owner key has already signed {txs(one['nonce'])}" if one["kind"] == "contract"
                 else f"has already signed {txs(one['nonce'])}")
        who = "Its only guardian" if n == 1 else f"One of its {word(n)} guardians"
        sentence = f"{who} {whose}, exposing the ECDSA key a quantum computer would need to forge; that alone meets the majority."
        key = one["owner"] if one["kind"] == "contract" else one["addr"]
        if one["kind"] == "contract":
            bullet = (f"{'The wallet' + chr(39) + 's only guardian' if n == 1 else f'One of the wallet{chr(39)}s {word(n)} guardians'} is a contract whose "
                      f"[owner key]({ETHERSCAN}{key}) has sent {txs(one['nonce'])}, exposing it; the 1-of-{n} majority needs only one.")
        else:
            bullet = (f"{'The wallet' + chr(39) + 's only [guardian]' if n == 1 else f'One of the wallet{chr(39)}s {word(n)} [guardians]'}({ETHERSCAN}{key}) "
                      f"has sent {txs(one['nonce'])}, exposing its key; the 1-of-{n} majority needs only one.")
    else:
        sentence = (f"{word(e, True)} of its {word(n)} guardians have already signed transactions, exposing the ECDSA keys a quantum computer "
                    f"would need to forge; that meets the majority.")
        counts = " and ".join([", ".join(f"{x['nonce']:,}" for x in exposed[:-1]), f"{exposed[-1]['nonce']:,}"]) if e <= 4 else ""
        bullet = (f"{word(e, True)} of the wallet's {word(n)} [guardians]({ETHERSCAN}{GUARDIAN_STORAGE}#readContract) have signed transactions"
                  f"{f' ({counts})' if counts else ''}, exposing their keys; the {m}-of-{n} majority needs {'exactly that many' if e == m else f'only {word(m)}'}.")
    return {"title": GUARDIAN_TITLE, "justification": guardian_justification(n, e), "sentence": sentence, "bullet": bullet}


GUARDIAN_TITLE = "Argent wallet's exposed guardian majority can replace its owner"


def guardian_justification(n: int, e: int) -> str:
    """The justification of an Argent guardian-recovery card for a wallet of N guardians, E of them with an exposed key."""
    m = majority(n)
    if e == 1:
        return f"One already-exposed guardian meets the 1-of-{n} majority needed to replace the owner and drain the wallet."
    forging = f"those {word(m)}" if e == m else f"{word(m)} of them"
    return f"{word(e, True)} of the wallet's {word(n)} guardians have already signed transactions; forging {forging} meets the {m}-of-{n} majority."


GUARDIAN_CHECK = re.compile(r"^guardian(count|s|\d+-[a-z-]+)$")
PROSE = ("says", "for")  # a guardian check's only keys not compared: every other key decides what is read, and how


def recipe_guardians(c: dict) -> dict | None:
    """The wallet's guardians as read_guardians() gives them, rebuilt from a copy's own checks: the addresses of its
    `guardians` check (distinct, as many as guardianCount), each guardian's kind, owner and nonce from its own checks,
    and exposed by the recipe's rule. None unless guardian_checks() of that record gives the copy's guardian checks
    exactly, in every key but their prose: no `min` left out or added, no check under another guardian's number, no check
    the recipe does not write, and no modifier it never writes (`at`, `override`, `reverts_with`, `from`, `value`, ...)."""
    checks = [x for x in c.get("checks") or [] if isinstance(x, dict)]
    by = {x.get("id"): x for x in checks}
    n, addrs, a = (by.get("guardiancount") or {}).get("is"), (by.get("guardians") or {}).get("is"), get(c, "contract.address")
    if not str(n).isdigit() or not isinstance(addrs, list) or len(addrs) != int(n) or len({str(x).lower() for x in addrs}) != len(addrs):
        return None
    gs = []
    for i, addr in enumerate(addrs, 1):
        kind = (by.get(f"guardian{i}-code") or {}).get("is")
        if kind != "contract":
            nonce = (by.get(f"guardian{i}-nonce") or {}).get("is")
            if not isinstance(nonce, int) or isinstance(nonce, bool):
                return None
            gs.append({"addr": addr, "kind": kind, "owner": None, "key_kind": kind, "nonce": nonce, "exposed": nonce >= 1})
            continue
        owner = by.get(f"guardian{i}-owner") or {}
        if owner.get("reverts"):
            gs.append({"addr": addr, "kind": "contract", "owner": None, "key_kind": "contract", "nonce": 0, "exposed": False})
            continue
        key_kind = (by.get(f"guardian{i}-owner-code") or {}).get("is")
        nonce = (by.get(f"guardian{i}-owner-nonce") or {}).get("is", 0) if key_kind != "contract" else 0
        if not isinstance(nonce, int) or isinstance(nonce, bool):
            return None
        gs.append({"addr": addr, "kind": "contract", "owner": owner.get("is"), "key_kind": key_kind, "nonce": nonce,
                   "exposed": key_kind != "contract" and nonce >= 1})
    g = {"n": int(n), "guardians": gs}
    pick = lambda x: {k: v for k, v in x.items() if k not in PROSE}  # noqa: E731  (at, override, reverts_with, from, value...)
    if [pick(x) for x in guardian_checks(a, g)] != [pick(x) for x in checks if GUARDIAN_CHECK.match(str(x.get("id")))]:
        return None
    return g


def recipe_text(c: dict) -> dict | None:
    """What the guardian recipe writes for this wallet (title, justification), from its guardians as its own checks
    show them (recipe_guardians): None when they are not consistent, or when the exposed guardians do not meet the
    majority, where the recipe writes no card."""
    g = recipe_guardians(c)
    if g is None or sum(x["exposed"] for x in g["guardians"]) < max(1, majority(g["n"])):
        return None
    t = guardian_text(g)
    return {"title": t["title"], "justification": t["justification"]}


ETHERSCAN = "https://etherscan.io/address/"


def guardian_parent(head: dict, body: str, own: list[dict], g: dict | None) -> tuple[dict, str]:
    """The card as its reviewer would have written it for this wallet: the parent's checks with the wallet's own reads
    (OWN) in place of the parent's per-wallet ones, and, for an Argent wallet (G), the guardian parts of its text."""
    hv = copy.deepcopy(head)
    hv["checks"] = [c for c in head["checks"] if not OWN.match(c["id"])] + own
    if g is None:
        return hv, body
    t = guardian_text(g)
    hv["title"], hv["justification"] = t["title"], t["justification"]
    shown, notes = body.split("\n## Reviewer notes\n", 1)
    what, evidence = shown.split("\n## Evidence\n", 1)
    para = " ".join(what.split("\n## What happens\n", 1)[1].split())
    first = re.match(r"(.+?\.) ", para)
    if not first:
        raise ValueError("the card's What happens has no first sentence to keep")
    bullets = re.split(r"\n(?=- )", evidence.strip("\n"))
    if len(bullets) != 3:
        raise ValueError("the card has not the three Evidence bullets of a guardian-recovery card")
    bullets[1] = "- " + t["bullet"]
    body_v = (what.split("\n## What happens\n", 1)[0] + "\n## What happens\n\n" + first.group(1) + " " + t["sentence"] + "\n\n## Evidence\n\n"
              + "\n".join(bullets) + "\n\n## Reviewer notes\n" + notes)
    return hv, body_v


def guardian_note(g: dict | None, own: list[dict]) -> str:
    if g is None:
        return f"Read here and not asked of the card, since they differ by wallet: {', '.join(c['id'] for c in own)} (its owner, and that it is unlocked)."
    e = [x for x in g["guardians"] if x["exposed"]]
    return (f"Read here by tools/copies.py --guardians, not asked of the card: its {g['n']} guardian{'s' * (g['n'] != 1)}, {len(e)} with a key "
            f"shown exposed, against the {majority(g['n'])}-of-{g['n']} majority; the title, justification, the guardian sentence of What happens, "
            f"Evidence bullet 2 and checks {', '.join(c['id'] for c in own)} are written from these reads, the rest is the card's.")


def taken(root: Path = ROOT) -> set[str]:
    """Addresses a reader or another script already holds: a card (in findings/ or fixed/), a triage entry or a row of
    review/. The recipe never writes for them (it would duplicate, re-rate or replace what a reader settled)."""
    out = set()
    for p in [p for d in (*build.CARD_DIRS, "triage") for p in root.glob(f"{d}/*.md")]:
        m_ = re.search(r"^  address: ['\"]?(0x[0-9a-fA-F]{40})", p.read_text(encoding="utf-8").split("\n---", 1)[0], re.M)
        if m_:
            out.add(m_.group(1).lower())
    for p in [root / "review" / "queue.tsv"] + sorted((root / "review" / "state").glob("*.tsv")):
        for line in p.read_text().split("\n") if p.exists() else []:
            key = line.split("\t", 1)[0]
            if "|" in key:
                out.add(key.split("|", 1)[1].lower())
    for p in [root / "review" / "added.jsonl"] + sorted((root / "review" / "added").glob("*.jsonl")):
        for line in p.read_text().split("\n") if p.exists() else []:
            if line.strip():
                key = json.loads(line).get("key") or ""
                if "|" in key:
                    out.add(key.split("|", 1)[1].lower())
    return out


def guardian_kind(head: dict) -> str:
    ids = {c["id"] for c in head["checks"]}
    if {"guardiancount", "guardians"} <= ids:
        return "argent"
    if "owner-call" in ids and any(c.get("fn") == WALLET_FN for c in head["checks"]):
        return "loopring"
    sys.exit(f"{head['id']} is not a guardian-recovery card the recipe knows (Argent's guardiancount and guardians checks, or Loopring's wallet() read)")


def guardian_wallet(head: dict, body: str, a: str, ctx: dict, want: dict, parent_facts: dict, valuer, h: str, today: str
                    ) -> tuple[str | None, str, list[str]]:
    """(id, card text, []) for wallet A, or (None, "", why not). Reads the wallet's own per-wallet values first and
    settles card or no card before anything costly (its value)."""
    P, block, at = head["contract"]["address"].lower(), head["block"], hex(head["block"])
    kind, given, g = guardian_kind(head), {}, None
    if kind == "argent":
        g = read_guardians(a, block)
        why = guardian_verdict(g)
        if why:
            return None, "", [why]
        own = guardian_checks(a, g)
        r = nf.call(ARGENT_MODULE, nf.sel("isLocked(address)") + "0" * 24 + a[2:], at)
        rec = nf.call(ARGENT_MODULE, nf.sel("getRecovery(address)") + "0" * 24 + a[2:], at)
        if r is None or rec is None:
            return None, "", ["ArgentModule answers no lock or recovery state for it: an older module, a reader"]
        if int.from_bytes(r[:32], "big") or int.from_bytes(rec[:96], "big"):
            return None, "", ["it is locked, or a recovery is pending: the owner's fix is not open today, a reader"]
        own += [{"id": "unlocked", "call": ARGENT_MODULE, "fn": "isLocked(address)(bool)", "args": [a], "is": False,
                 "says": "the wallet is not locked, so its owner can act", "for": ["action"]},
                {"id": "no-recovery", "call": ARGENT_MODULE, "fn": "getRecovery(address)(address,uint64,uint32)", "args": [a], "is": [ZERO, "0", "0"],
                 "says": "no recovery is pending on the wallet", "for": ["action"]}]
    else:
        old = next(c for c in head["checks"] if c["id"] == "owner-call")
        r = nf.call(a, nf.sel("wallet()"), at)
        if not r:
            return None, "", ["it answers no wallet() record"]
        got = decode(["address", "uint64", "uint256", "bool", "address", "uint32", "uint64"], r[:224])
        if got[3]:
            return None, "", ["the wallet is locked: the owner's fix is not open today, a reader"]
        is_ = [x.lower() if isinstance(x, str) else x if isinstance(x, bool) else str(x) for x in got]
        own = [{**old, "call": a, "is": is_, "says": f"the wallet's owner is {is_[0]}, and the wallet is unlocked"}]
        if addr_of(old["is"][0]) != is_[0].lower():
            given[addr_of(old["is"][0])] = is_[0].lower()
    for c in head["checks"]:  # the code the card's source checks read is the code this wallet runs: its implementation is the card's
        if "proxy_of" in (c.get("for") or []):
            status, found = verify.run_check(swap(c, {P: a}), block, ctx)
            if status != verify.OK:
                return None, "", [f"it runs another implementation than the card's ({c['id']}: {found[:66]})"]
    for c in own:  # the wallet's own reads, each re-run as a check exactly as written
        status, found = verify.run_check(c, block, ctx)
        if status != verify.OK:
            return None, "", [f"its own read {c['id']} does not hold as a check: {found[:80]}"]
    asked_head = {**head, "checks": [c for c in head["checks"] if not OWN.match(c["id"])]}
    asked, m, lost = ask(asked_head, a, ctx, want, given)
    why = fatal(asked_head, lost)
    if why:
        return None, "", why
    hv, body_v = guardian_parent(head, body, own, g)
    f = facts_for(a, block, valuer)
    return card(hv, body_v, a, f, parent_facts, asked + own, m, h, today, lost, own=guardian_note(g, own))


def guardian_backtest(heads: list[str]) -> int:
    """The recipe against every reader-settled card of these families (the family parents): each is run as a wallet
    with its own guardian reads and guardian text left out of the template (guardian_parent with the parent's own
    checks dropped), and with every other parent of the same implementation as template. A card must repeat the
    reader's judgment and the reader's guardian facts, and pass tools/verify.py; a refusal is no false card. Then the
    hand-read anchors of #491, which must get no card."""
    cards = {i: build.split(build.card_file(ROOT, i), build.Problems()) for i in heads}
    ctx = {"sources": Path(tempfile.gettempdir()) / "pq-sources", "replays": {}}
    today = datetime.now(timezone.utc).date().isoformat()
    false, rows = 0, []
    judged = ("severity", "category", "pattern", "impact", "action", "evidence_level", "value.whose")
    for t_id, (t, t_body) in cards.items():
        block = t["block"]
        want = {c["id"]: verify.run_check(c, block, ctx)[0] for c in t["checks"]}
        valuer = nf.Value(hex(block), nf.block_time(block)[1])
        parent_facts, _ = nf.read_facts(t["contract"]["address"], block)
        impl = next((c["is"] for c in t["checks"] if c["id"] == "impl"), None)
        for w_id, (w, _) in cards.items():
            same_impl = impl and impl == next((c["is"] for c in w["checks"] if c["id"] == "impl"), None)
            if w_id != t_id and not same_impl:
                continue
            a = w["contract"]["address"].lower()
            cid, text, why = guardian_wallet(t, t_body, a, ctx, want, parent_facts, valuer, "", today)
            if not cid:
                rows.append((t_id, w_id, "no card", "; ".join(why)[:200]))
                continue
            got = yaml.load(text[4:text.find("\n---\n", 4)], Loader=build.Loader)
            diff = [k for k in judged if get(got, k) != get(w, k)]
            mine = {c["id"]: c for c in got["checks"]}
            theirs = {c["id"]: c for c in w["checks"]}
            for k in ("guardiancount", "guardians", "owner-call", "guardians-call"):
                if k in theirs and (k not in mine or str(mine[k].get("is")).lower() != str(theirs[k].get("is")).lower()):
                    diff.append(f"check {k}")
            exp = lambda cs: sorted(str(c.get("nonce")).lower() for c in cs.values() if "nonce" in c and verify.to_int(c.get("is", 0)) >= 1 and re.match(r"guardian\d", c["id"]))  # noqa: E731
            if exp(mine) != exp(theirs):
                diff.append(f"exposed keys {exp(mine)} against the reader's {exp(theirs)}")
            with tempfile.TemporaryDirectory() as d:
                path = Path(d) / f"{cid}.md"
                path.write_text(text)
                failed = [r for r in verify.verify_file(path, ctx) if r[0] == verify.FAIL]
            if failed:
                diff.append(f"verify.py: {failed[0][1]}: {failed[0][2][:80]}")
            false += bool(diff)
            rows.append((t_id, w_id, "card" if not diff else "FALSE CARD", "; ".join(diff) or f"{got['severity']}, {get(got, 'value.whose')}, same guardian facts"))
    anchors = {"0xca79763c9f0049ba0b0f4a351c26867d2a0e8ba6": "one guardian at nonce 0 (#491): latent, no card"}
    argent = next(i for i, (h_, _) in cards.items() if guardian_kind(h_) == "argent")
    t, t_body = cards[argent]
    want = {c["id"]: verify.run_check(c, t["block"], ctx)[0] for c in t["checks"]}
    for a, label in anchors.items():
        cid, _, why = guardian_wallet(t, t_body, a, ctx, want, nf.read_facts(t["contract"]["address"], t["block"])[0], None, "", today)
        false += bool(cid)
        rows.append((argent, a, "FALSE CARD" if cid else "no card", label + ("" if cid else f": {'; '.join(why)[:120]}")))
    print("template\twallet\tresult\twhy")
    print("\n".join("\t".join(r) for r in rows))
    print(f"guardian back-test: {sum(r[2] == 'card' for r in rows)} cards that repeat the reader's judgment, {sum(r[2] == 'no card' for r in rows)} refused, {false} false")
    return 1 if false else 0


def main() -> int:
    if sys.argv[1:] == ["--selftest"]:
        return selftest()
    if sys.argv[1:2] == ["--guardian-backtest"]:
        return guardian_backtest(sys.argv[2:])
    if sys.argv[1:] == ["--check-lists"]:
        problems, missing = check_lists()
        off = carded_lists()
        problems += [f"{x} (uv run tools/copies.py --name-lists does the bookkeeping)" if "names no family" in x or "so its line goes" in x else x
                     for x in off]
        print("\n".join(problems + [f"not failing: {m}" for m in missing]) if problems or missing else "copies lists: ok")
        return 1 if problems else 0
    if sys.argv[1:] == ["--name-lists"]:
        before = carded_lists()
        left = carded_lists(write=True) and carded_lists()
        print("\n".join([f"{len(before) - len(left)} of {len(before)} fixed", *(f"left for a person: {x}" for x in left)]))
        return 1 if left else 0
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("parent")
    ap.add_argument("--accounts", type=Path, required=True)
    ap.add_argument("--codes", type=Path, help="the family's code hashes, one 0x hash per line, for a family code_family.csv.gz lacks")
    ap.add_argument("--write", action="store_true")
    ap.add_argument("--list-only", action="store_true")
    ap.add_argument("--only", nargs="*", help="ask only these addresses (the list still needs every one)")
    ap.add_argument("--map", type=Path, help="TSV address, card_value, copy_value, how: a copy's own values no read finds")
    ap.add_argument("--guardians", action="store_true", help="a guardian-recovery card: write each wallet's card from its own guardians")
    ap.add_argument("--query", help="how a PQ-20 family's accounts above the cap were counted, for counted.tsv")
    args = ap.parse_args()
    if args.query and ("\t" in args.query or "\n" in args.query):
        sys.exit("--query may not hold a tab or a newline: counted.tsv is tab-separated, one line per family")
    parent = build.card_file(ROOT, args.parent)
    head, body = build.split(parent, build.Problems()) if parent else (None, "")
    if head is None:
        sys.exit(f"no card {args.parent}.md in findings/ or fixed/")
    pc, block = head["contract"], head["block"]
    P, family = pc["address"].lower(), pc.get("family")
    if not family:
        sys.exit("the card names no code family")
    is_pq20 = head.get("pattern") == "PQ-20"
    if (why := pq20_refusal(head.get("pattern"), args.list_only)):
        sys.exit(why)
    codes = family_codes(family, args.codes)
    if not codes:
        sys.exit(f"no code hash is known for the family {family}: give them with --codes FILE")
    runs = {a: in_use(a, block, codes) for a in accounts(args.accounts)}
    listed = sorted(a for a, h in runs.items() if h)
    dropped = sorted(a for a, h in runs.items() if not h)
    print(f"{len(listed):,} in use at block {block:,}, {len(dropped):,} not" + "".join(f"\n  not in use: {x}" for x in dropped[:10]))
    if P not in listed or len(listed) != (pc.get("copies") or 1):
        sys.exit(f"the card's copies is {pc.get('copies')}, the in-use list has {len(listed)}" + ("" if P in listed else " and not the card's own address"))
    out = lists_dir(head)
    have = {line.split("\t")[1]: line.split("\t")[2] for line in (out / "no-card.tsv").read_text().split("\n")[1:] if line} \
        if (out / "no-card.tsv").exists() else {}
    mine = [t for p in ROOT.glob("triage/*.md") if MARK in (t := p.read_text()) and f"({head['id']})" in t]
    have_card = {m_.group(1) for t in mine if (m_ := re.search(r"\n  address: ['\"]?(0x[0-9a-f]{40})['\"]?\n", t))}
    carded = {x for x in listed if x in have_card}
    todo = [] if args.list_only else [x for x in listed if x != P and x not in carded and (not args.only or x in args.only)]
    no_card, written = {}, []
    if todo:
        ctx = {"sources": Path(tempfile.gettempdir()) / "pq-sources", "replays": {}}
        want = {c["id"]: verify.run_check(c, block, ctx)[0] for c in head["checks"]}
        if verify.FAIL in want.values():
            sys.exit(f"the card's own checks fail: {[k for k, v in want.items() if v == verify.FAIL]}")
        valuer = nf.Value(hex(block), nf.block_time(block)[1])
        # verified or not is asked of each address itself: copies of one code can differ (a source page is per address)
        parent_facts, _ = nf.read_facts(P, block)
        today = datetime.now(timezone.utc).date().isoformat()
    maps: dict[str, list] = {}
    for r in csv.DictReader(args.map.read_text().splitlines(), delimiter="\t") if args.map else []:
        maps.setdefault(r["address"].lower(), []).append((r["card_value"].lower(), r["copy_value"].lower(), r["how"]))
    if args.guardians:
        guardian_kind(head)
        held = taken()
    for a in todo:
        if args.guardians:
            try:
                cid, text, why = (None, "", ["it already has a card, a triage entry or a row of review/: left as it is"]) if a in held else \
                    guardian_wallet(head, body, a, ctx, want, parent_facts, valuer, runs[a], today)
            except Exception as e:  # noqa: BLE001 - a wallet that cannot be read gets no card, with the reason
                cid, text, why = None, "", [f"could not be read: {type(e).__name__}: {str(e)[:100]}"]
        else:
            given = {old: new for old, new, _ in maps.get(a, [])}
            asked, m, lost = ask(head, a, ctx, want, given)
            why = fatal(head, lost)
            if not why:
                f = facts_for(a, block, valuer)
                cid, text, why = card(head, body, a, f, parent_facts, asked, m, runs[a], today, lost, "; ".join(sorted({h_ for *_, h_ in maps.get(a, [])})))
            else:
                cid = None
        print(f"{a}: {'card ' + cid if cid else 'no card: ' + '; '.join(why)}", flush=True)
        if cid and args.write:
            path = ROOT / "triage" / f"{cid}.md"
            if path.exists() or build.card_file(ROOT, cid):
                sys.exit(f"refusing to overwrite {cid}")
            path.write_text(text)
            written.append(cid)
        elif not cid:
            no_card[a] = "; ".join(why)[:300]
    if args.write:
        if (why := counted_refusal(is_pq20, len(listed), args.query)):
            sys.exit(why)
        if is_pq20 and len(listed) > CAP:
            deleg = delegate_of(head)
            if not deleg:
                sys.exit("the card names no delegation check: no delegate to pin in counted.tsv")
            if (why := counted_family_refusal(family, deleg)):
                sys.exit(why)
            write_counted(out, deleg, block, listed, args.query)
        else:
            rest = {x: have.get(x, PENDING) for x in listed if x != P and x not in carded and x not in todo}
            star = PQ20_STANDS if is_pq20 and family_patterns(ROOT, family) <= {"PQ-20"} else NOT_ASKED
            write_lists(out, family, listed, rest | no_card, star)
    print(f"{len(written)} cards written, {len(no_card)} copies for a hand reading, {len(carded)} carded before")
    return 0


def selftest() -> int:
    """A copy card of the example PQ-14 card, from a copy that answers like the parent; then every field a copy could
    claim beyond its parent, changed one at a time: follows() must name each."""
    head, body = build.split(ROOT / "templates" / "examples" / "findings" / "contract-6880f6fd-fixed-gas-recovery.md", build.Problems())
    head["id"], head["contract"]["copies"], head["contract"]["family"] = "contract-6880f6fd-fixed-gas-recovery", 3, "0" * 32
    P, a = head["contract"]["address"], "0x" + "ab" * 20
    facts = {"name": "", "proxy_of": None, "upgradeable": "no", "admin": "", "verified": False, "value_usd": 7, "code_hash": "0x" + "11" * 32}
    asked = [swap(c, {P: a}) for c in head["checks"]]
    bad = []
    cid, text, why = card(head, body, a, facts, facts, asked, {P: a}, facts["code_hash"], "2026-12-09")
    if why or cid != "contract-abababab-fixed-gas-recovery" or P[2:] in text.split("\n## Reviewer notes\n")[0] or MARK not in text:
        bad.append(f"a faithful copy is refused or keeps the parent's address: {why}")
    got = yaml.load(text[4:text.find("\n---\n", 4)], Loader=build.Loader) if cid else {}
    mutations = {"severity": ("severity", "LOW"), "justification": ("justification", "x"), "category": ("category", "quantum-exposure"),
                 "pattern": ("pattern", "PQ-15"), "study": ("study", "other"), "block": ("block", 1), "impact": ("impact", "liveness"),
                 "action": ("action", "Do nothing."), "evidence": ("evidence_level", "source"), "sources": ("sources", []),
                 "copies": ("contract.copies", 4), "family": ("contract.family", "1" * 32), "whose": ("value.whose", "users"),
                 "basis": ("value.basis", "escrow"), "title": ("title", "Another title"), "status": ("status", "confirmed"),
                 "upgradeable": ("contract.upgradeable", "yes"), "code": ("contract.code", "verified"),
                 "related": ("related", []), "reviews": ("reviews", [{"who": "x"}])}
    for name, (field, value) in mutations.items():
        g = copy.deepcopy(got)
        *path, last = field.split(".")
        (g[path[0]] if path else g)[last] = value
        if not follows(head, g):
            bad.append(f"follows() missed a changed {name}")
    with tempfile.TemporaryDirectory() as d:  # related may also name the copy's own address's other card, not another's
        (Path(d) / "triage").mkdir()
        for name, addr in (("own", a), ("foreign", "0x" + "cd" * 20)):
            (Path(d) / "triage" / f"sibling-{name}.md").write_text(f"---\ncontract:\n  address: '{addr}'\n---\n")
        g = copy.deepcopy(got)
        g["related"] = [head["id"], "sibling-own"]
        if follows(head, g, Path(d)):
            bad.append(f"follows() refused a copy that names its own address's other card: {follows(head, g, Path(d))}")
        g["related"] = [head["id"], "sibling-foreign"]
        if not follows(head, g, Path(d)):
            bad.append("follows() accepted a copy that names another address's card")
    def degraded(for_, lose, extra_body=""):
        h2 = copy.deepcopy(head)
        h2["checks"].append({"id": "n", "nonce": P, "is": 123456, "says": "the card's nonce", "for": for_})
        return card(h2, body.replace("## Evidence", extra_body + "## Evidence", 1), a, facts, facts, asked + [{"id": "n", "nonce": a, "is": 123456}],
                    {P: a}, facts["code_hash"], "2026-12-09", {"n": "FAIL: 7"} if lose else {})
    cid, text, why = degraded(["action", "whose"], True)
    g = yaml.load(text[4:text.find("\n---\n", 4)], Loader=build.Loader) if cid else {}
    if why or g.get("action") is not None or any(k["id"] == "n" for k in g.get("checks") or []):
        bad.append(f"a copy whose check behind the action differs keeps the action or the check: {why}")
    if not degraded(["what"], True)[2]:
        bad.append("a copy whose check behind What happens differs got a card")
    if not degraded(["notes"], True, "Its nonce is 123456.\n\n")[2]:
        bad.append("a copy card states a value that only a differing check read")
    cid, text, _ = degraded(["evidence-1"], True)
    if not cid or text.split("\n## Evidence\n")[1].split("\n## Reviewer notes\n")[0].count("\n- ") != body.split("\n## Evidence\n")[1].split("\n## Reviewer notes\n")[0].count("\n- ") - 1:
        bad.append("a copy whose check behind an Evidence bullet differs keeps the bullet")
    g = yaml.load(text[4:text.find("\n---\n", 4)], Loader=build.Loader) if cid else {}
    if (labels := [p for k in g.get("checks") or [] for p in k.get("for") or [] if p.startswith("evidence-")]) != ["evidence-1"]:
        bad.append(f"a copy that drops Evidence bullet 1 keeps the old labels of the bullets after it: {labels}")
    g = copy.deepcopy(got)
    g["checks"][0]["for"] = [p.replace("evidence-1", "evidence-2") for p in g["checks"][0]["for"]]
    if "evidence-2" not in g["checks"][0]["for"] or not follows(head, g):
        bad.append("follows() accepted a check whose Evidence bullet moved down")
    g = copy.deepcopy(got)  # no bullet dropped, and the check behind bullet 2 relabelled as bullet 1's
    g["checks"] = [{**x, "for": [p.replace("evidence-2", "evidence-1") for p in x.get("for") or []]} for x in g["checks"]]
    if not any("evidence-2" in (x.get("for") or []) for x in got["checks"]) or not follows(head, g):
        bad.append("follows() accepted a label that moved up with no bullet dropped")
    h3 = copy.deepcopy(head)  # skylenet's case on #5157: bullet 3 dropped, and its check relabelled onto bullet 2,
    h3["checks"].append({"id": "z", "nonce": P, "is": 1, "for": ["evidence-3"]})  # which it never backed; dropping
    g = copy.deepcopy(got)  # bullet 2 instead would explain the label, so only the set card() dropped tells them apart
    g["checks"] = [g["checks"][0], {"id": "z", "nonce": a, "is": 1, "for": ["evidence-2"]}]
    if not follows(h3, g, dropped=(3,)):
        bad.append("follows() accepted a check moved onto a kept bullet it never backed")
    g = copy.deepcopy(got)  # bullet 1 dropped, as card() writes it: bullet 2's check now backs bullet 1
    g["checks"] = [{**x, "for": [{"evidence-2": "evidence-1"}.get(p, p) for p in x.get("for") or [] if p != "evidence-1"]} for x in g["checks"]]
    if follows(head, g, dropped=(1,)):
        bad.append(f"follows() refused a copy renumbered as card() writes it: {follows(head, g, dropped=(1,))}")
    for name, change in (("an extra check", lambda g: g["checks"].append({"id": "x", "nonce": a, "is": 1})),
                         ("a check of another kind", lambda g: g["checks"].__setitem__(0, {"id": g["checks"][0]["id"], "code": a, "is": "contract",
                                                                                            "for": g["checks"][0].get("for")}))):
        g = copy.deepcopy(got)
        change(g)
        if not follows(head, g):
            bad.append(f"follows() missed {name}")
    owner, other = "0x" + "12" * 20, "0x" + "34" * 20
    cid, text, why = card(head, body.replace("bridge", f"bridge run by {short(owner)}", 1), a, facts, facts, asked, {P: a, owner: other},
                          facts["code_hash"], "2026-12-09")
    if not cid or short(other) not in text or short(owner) in text:
        bad.append(f"a value the copy read for itself is not put in place of the card's in what it says: {why}")
    # an address the card gives by its first eight digits (`says` of contract-fd1e02b4's two keys, copied 17,644 times)
    for form in (lambda x: x[:10], lambda x: x[:10] + "…", lambda x: f"{x[:10]}…{x[-4:]}"):
        asked2 = copy.deepcopy(asked)
        asked2[0]["says"] = f"{form(owner)} is a stored key of {form(P)}"
        cid, text, why = card(head, body, a, facts, facts, asked2, {P: a, owner: other}, facts["code_hash"], "2026-12-09")
        if not cid or f"{form(other)} is a stored key of {form(a)}" not in text or owner[:10] in text:
            bad.append(f"an address written {form(owner)} beside a check is not put in place of the card's: {why}")
    asked2[0]["says"] = f"the same admin as {a[:10]}"
    if card(head, body, a, facts, facts, asked2, {P: a}, facts["code_hash"], "2026-12-09")[0]:
        bad.append("a card that names the copy as another contract is copied")
    if not stale(f"the key {owner[:10]}", {owner: other}, P) or stale(f"the hash {owner[:10]}ab", {owner: other}, P):
        bad.append("stale() misses an address written by its first eight digits, or takes a longer number for it")
    # the same eight digits inside another address are not the card's address or the copy's (fixed/faceterc20bridge-00000000)
    asked2[0]["says"] = f"upgrades come from 0x0000{P[2:10]}{'ab' * 14} and 0x0000{a[2:10]}{'cd' * 14}, and {owner[:10]}…ffff is another key"
    cid, text, why = card(head, body, a, facts, facts, asked2, {P: a, owner: other}, facts["code_hash"], "2026-12-09")
    if not cid or asked2[0]["says"] not in " ".join(text.split()):
        bad.append(f"another address with the same digits in it is taken for the card's: {why}")
    if stale(f"the key {owner[:10]}", {owner: owner[:10] + "56" * 16}, P):
        bad.append("stale() refuses eight digits that the card's address and the copy's share")
    if card(head | {"justification": f"The same admin as {a[:10]}."}, body, a, facts, facts, asked, {P: a}, facts["code_hash"], "2026-12-09")[0]:
        bad.append("a card whose justification names the copy as another contract is copied")
    h3, bal = copy.deepcopy(head), {"id": "bal", "call": MULTICALL, "fn": "getEthBalance(address)(uint256)", "args": [P], "is": "546000000000000000",
                                    "says": "it holds 0.546 ETH", "for": ["action"]}
    h3["checks"].append(bal)
    h3["action"] = "Withdraw its 0.55 ETH before EIP-8151 activates."
    cid, text, why = card(h3, body.replace("## Evidence", "It holds 0.546 ETH.\n\n## Evidence", 1), a, facts, facts,
                          asked + [bal | {"args": [a], "is": "72441510303053600"}], {P: a, ("n", 546 * 10 ** 15): 72441510303053600},
                          facts["code_hash"], "2026-12-09")
    if not cid or "0.55 ETH" in text or "0.546 ETH" in text or "0.0724 ETH" not in text:
        bad.append(f"a copy card states the card's balance, in some rounding, as its own: {why}")
    # #6293: a check unrelated to the balance, whose own `is` merely equals the parent's balance in wei, must not be
    # rewritten by ask() just because that number was learned as "the parent's balance" from a different check
    P4, a4 = "0x" + "44" * 20, "0x" + "55" * 20
    bal4 = {"id": "bal", "call": MULTICALL, "fn": "getEthBalance(address)(uint256)", "args": [P4], "is": str(3 * 10 ** 18),
            "says": "it holds 3 ETH", "for": ["action"]}
    lock4 = {"id": "lock", "call": "0x" + "ee" * 20, "fn": "lockAmount()(uint256)", "args": [], "is": str(3 * 10 ** 18),
             "says": "the lock amount", "for": ["justification"]}
    head4 = {"contract": {"address": P4}, "block": 1, "checks": [bal4, lock4]}
    live4 = {P4.lower(): 3 * 10 ** 18, a4.lower(): 1 * 10 ** 18}  # the copy holds a different balance...
    real_lock4 = 3 * 10 ** 18  # ...but the lock amount is a fixed protocol constant, the same everywhere

    def fake_run_check(c, *_):
        if c["id"] == "bal":
            real = live4[c["args"][0].lower()]
            return (verify.OK if verify.to_int(c["is"]) == real else verify.FAIL), str(real)
        real = real_lock4
        return (verify.OK if verify.to_int(c["is"]) == real else verify.FAIL), str(real)

    real_run_check, verify.run_check = verify.run_check, fake_run_check
    try:
        _, _, lost4 = ask(head4, a4, {}, {"bal": verify.OK, "lock": verify.OK})
    finally:
        verify.run_check = real_run_check
    if "lock" in lost4:
        bad.append(f"ask() rewrote an unrelated check whose value merely equals the parent's balance: {lost4}")
    amount = lambda wei, text_: [mt.group(0) for mt in ETH_IN_TEXT.finditer(text_) if shows(mt, wei)]  # noqa: E731
    for wei, text_ in ((999999870000000000, "it holds 1.0 ETH"), (499207954877667560, "it holds 0.50 ETH"),
                       (20205930730000000483328, "it holds 20,205.93 ETH"), (1000 * 10 ** 18, "it holds 1,000 ETH"),
                       (546123450000000000, "It holds 0.54612345 ETH."), (123456789123456789, "about 0.12345679 ETH"),
                       (123456789123456789, "exactly 0.123456789123456789 ETH"), (740000000000000000, "it holds 0.74 ETH, or 0.7 ETH")):
        if not amount(wei, text_):
            bad.append(f"a parent balance of {wei} wei, written as {text_!r}, is not found in a copy's text")
    if amount(499207954877667560, "it holds 0.2 ETH and 3 ETH and 0 ETH") or amount(546 * 10 ** 15, "546 ETH, 5,460 ETH"):
        bad.append("another amount is taken for the parent's balance")
    if swap_eth("it holds 0.50 ETH and 0.2 ETH; 20,205.93 ETH", 499207954877667560, 5 * 10 ** 16) != "it holds 0.05 ETH and 0.2 ETH; 20,205.93 ETH":
        bad.append("a rounded balance is not replaced by the copy's own, or another amount is touched")
    if swap_eth("its 0.02 ETH stays; 0.5 ETH", 2 * 10 ** 16, 0) != "its 0 ETH stays; 0.5 ETH":
        bad.append("an exact balance of one significant digit is not replaced, or other text is touched")
    cid, _, why = card(h3, body.replace("## Evidence", "It holds 0.546 ETH." + " x" * 120 + "\n\n## Evidence", 1), a, facts, facts,
                       asked + [bal | {"args": [a], "is": "899000000"}], {P: a, ("n", 546 * 10 ** 15): 899000000}, facts["code_hash"], "2026-12-09")
    if cid or not any("characters" in w for w in why):
        bad.append("a copy card whose own values make What happens longer than the format allows was written")
    th = copy.deepcopy(head)
    th["title"] = "A" * 74 + " Wallet"  # with the copy's own name in place of the card's: over 80 characters
    th["contract"]["name"] = "Wallet"
    cid, _, why = card(th, body, a, facts | {"name": "WalletWithAVeryLongName"}, facts | {"name": "Wallet"}, asked, {P: a},
                       facts["code_hash"], "2026-12-09")
    if cid or not any("title" in w for w in why):
        bad.append(f"a copy card whose title, with the copy's own name, is over 80 characters was written: {why}")
    # the per-address read: two copies of one code, only one of which has a source page of its own
    real = (nf.rpc, nf.verification, nf.storage, nf.call)
    nf.rpc = lambda method, params: "0x" + "60" * 4 if method == "eth_getCode" else "0x0"
    nf.storage, nf.call, nf.verification = lambda *_: bytes(32), lambda *_: None, lambda x: (x == a, "Seen" if x == a else "")
    try:
        got = [facts_for(x, 26438999, None) for x in (a, "0x" + "cd" * 20)]
    finally:
        nf.rpc, nf.verification, nf.storage, nf.call = real
    if got[0]["code_hash"] != got[1]["code_hash"] or [bool(g["verified"]) for g in got] != [True, False]:
        bad.append("two copies of one code did not each get their own verified status")
    h2 = copy.deepcopy(head)
    h2["justification"] += f" Its owner is {owner}."
    _, _, why = card(h2, body, a, facts, facts, asked, {P: a, owner: other}, facts["code_hash"], "2026-12-09")
    if not any("names the card's" in w for w in why):
        bad.append("a card whose justification names a value the copy holds differently was written")
    _, _, why = card(head, body, a, facts | {"verified": True}, facts, asked, {P: a}, facts["code_hash"], "2026-12-09")
    if not why:
        bad.append("a verified copy of an unverified card was written")
    hv = copy.deepcopy(head)
    hv["contract"]["code"] = "verified"
    _, _, why = card(hv, body, a, facts, facts | {"verified": True}, asked, {P: a}, facts["code_hash"], "2026-12-09")
    if not why:
        bad.append("a copy with no verified source of its own was written as verified, like its card")
    if swap({"call": P, "args": [P], "data": "0x1234" + P[2:].upper()}, {P: a}) != {"call": a, "args": [a], "data": "0x1234" + a[2:]}:
        bad.append("swap() missed an address")
    slot, mapped_slot = "0x" + "00" * 12 + owner[2:].upper(), "0x" + "00" * 12 + other[2:]
    check = {"call": P, "override": {P: {"stateDiff": {slot: owner}}, owner: {"code": "0x00"}, MULTICALL: {"code": "0x01"}},
             "says": owner, "for": ["what"], "id": owner, "file": owner, "has": owner, "fn": owner}
    expected = {"call": a, "override": {a: {"stateDiff": {mapped_slot: other}}, other: {"code": "0x00"}, MULTICALL: {"code": "0x01"}},
                "says": owner, "for": ["what"], "id": owner, "file": owner, "has": owner, "fn": owner}
    before = copy.deepcopy(check)
    if swap(check, {P: a, owner: other}) != expected or check != before:
        bad.append("COPIES-SWAP-KEYS: mapped override keys must move with values, leaving metadata and the input unchanged")
    fetch = verify.sources_of
    verify.sources_of = lambda *_: {"flat/W.sol": "x\nrequire(ok);\ny\nfoo(a,\n  b);\nz"}
    try:
        one = relocate({"id": "s", "source": a, "file": "W.sol", "line": 90, "has": "require(ok);"}, {})
        two = relocate({"id": "s", "source": a, "file": "W.sol", "lines": [90, 91], "has": "foo(a, b);"}, {})
        moved = relocate({"id": "s", "source": a, "file": "W.sol", "lines": [90, 91], "has": "require(ok);"}, {})
        twice = {"id": "s", "source": a, "file": "W.sol", "line": 40, "has": "require(ok);"}
        verify.sources_of = lambda *_: {"W.sol": "require(ok);\n" + "x\n" * 30 + "require(ok);\nz"}
        blind, seen = relocate(twice, {}), relocate(twice, {}, {("W.sol", -8)})
    finally:
        verify.sources_of = fetch
    if (one or {}).get("line") != 2 or (one or {}).get("file") != "flat/W.sol" or (two or {}).get("lines") != [4, 5] or (moved or {}).get("lines") != [2, 3]:
        bad.append(f"relocate() did not find the one place of a moved source text: {one}, {two}, {moved}")
    if blind is not None or (seen or {}).get("line") != 32:
        bad.append(f"relocate() picked one of two places blindly, or not the one moved like the card's other texts: {blind}, {seen}")
    h = "0x" + "Ab" * 32
    if family_codes(h) != {h.lower()}:
        bad.append("a family given as a code hash does not mean that one code")
    with tempfile.TemporaryDirectory() as d:
        r = Path(d)
        (r / "findings").mkdir()
        (r / "studies" / "s" / "results" / "copies").mkdir(parents=True)
        (r / "results" / "copies").mkdir(parents=True)
        card_ = lambda name, fam, n, pat: (r / "findings" / f"{name}.md").write_text(
            f"---\nid: {name}\npattern: {pat}\ncontract:\n  address: '0x{name[-1] * 40}'\n  copies: {n}\n  family: {fam}\n---\nbody\n")
        card_("a-1", "f1", 2, "PQ-14")
        card_("b-2", "f2", 2, "PQ-14")
        (r / "studies" / "s" / "results" / "copies" / "f1.txt").write_text("0x" + "2" * 40 + "\n0x" + "9" * 40 + "\n")
        found, missing = check_lists(r)
        if not any("a-1.md" in x and "own address" in x for x in found) or found and len(found) != 1:
            bad.append(f"check_lists() missed a list without its card's own address: {found}")
        if len(missing) != 1 or not ("b-2.md" in missing[0] and "no list" in missing[0] and "--list-only" in missing[0]):
            bad.append(f"check_lists() did not report (only) a PQ-14 card with copies and no list: {missing}")
        card_("c-3", "f3", 1, "PQ-14")
        (r / "results" / "copies" / "f3.txt").write_text("0x" + "3" * 40 + "\n0x" + "9" * 40 + "\n")
        found, _ = check_lists(r)
        if not any("stands in the lists" in x for x in found) or not any("copies is 1, its list has 2" in x for x in found):
            bad.append(f"check_lists() missed an address in two lists or a list of the wrong size: {found}")
        (r / "fixed").mkdir()
        for name in ("a-1", "c-3"):
            (r / "findings" / f"{name}.md").rename(r / "fixed" / f"{name}.md")
        moved, _ = check_lists(r)
        if moved != [x.replace("findings/a-1.md", "fixed/a-1.md").replace("findings/c-3.md", "fixed/c-3.md") for x in found] or moved == found:
            bad.append(f"check_lists() did not read a family's card in fixed/ as it does in findings/, naming its folder: {moved}")
    # COPIES-FOLLOW-PARENT (#7147): a copy card says less than its parent's reviewed card, never more. The three shapes
    # that merged on 12-31: copies of a parent that was still a candidate, with their own title and justification
    # (#6954); copies of a reviewed parent with a justification it lacks (#7083); copies with their own study, sources
    # and basis (#6955, #7036)
    with tempfile.TemporaryDirectory() as d:
        r = Path(d)
        for sub in ("findings", "triage"):
            (r / sub).mkdir()
        def write(folder, cid, status="confirmed", name="Vault", parent=None, **over):
            h = {"id": cid, "format": 2, "title": f"{name} keys can be forged", "status": status, "severity": "HIGH",
                 "justification": "Forged keys drain it.", "category": "quantum-exposure", "pattern": "PQ-1",
                 "study": "eip-8151-impact", "block": 100, "evidence_level": "source",
                 "contract": {"address": "0x" + cid[-1] * 40, "name": name, "copies": 3, "family": "f" * 32},
                 "value": {"usd": 5, "basis": "held"},
                 "checks": [{"id": "owner", "call": "0x" + cid[-1] * 40, "fn": "owner()(address)", "is": "0x" + "1" * 40}],
                 "sources": [{"study": "eip-8151-impact", "who": "Claude", "date": "2026-11-19", "by": "ai-assisted", "verdict": "reported"}]}
            for k, v in over.items():
                *path, last = k.split("__")
                t = h
                for part in path:
                    t = t[part]
                t[last] = v
            hist = f"- 2026-12-31: {MARK} ({parent}), by tools/copies.py.\n" if parent else "- 2026-11-19: reported.\n"
            (r / folder / f"{cid}.md").write_text("---\n" + yaml.safe_dump(h, sort_keys=False) + "---\n\n## What happens\n\nx\n\n"
                                                  "## Evidence\n\n- x\n\n## Reviewer notes\n\n### History\n\n" + hist)
        def said(cid):
            return [x for x in follows_parent(r) if f"/{cid}.md:" in x]
        write("findings", "vault-a", status="confirmed")
        write("triage", "vault-b", status="candidate", name="Other", parent="vault-a")  # the parent's title, its own name
        write("findings", "vault-c", status="confirmed", parent="vault-a",
              checks=[{"id": "owner", "call": "0x" + "c" * 40, "fn": "owner()(address)", "is": "0x" + "1" * 40},
                      {"id": "guardians", "call": "0x" + "c" * 40, "fn": "g()(uint256)", "is": 2}])  # a check the script reads per wallet
        if follows_parent(r):
            bad.append(f"follows_parent() refused a copy that repeats its parent, under its own name or status: {follows_parent(r)}")
        # #7083: a reviewed parent, and a copy with a justification the parent lacks
        write("triage", "vault-d", status="candidate", parent="vault-a", justification="Forged keys could drain it.")
        if not any("justification differs from its parent vault-a" in x for x in said("vault-d")) or len(said("vault-d")) != 1:
            bad.append(f"follows_parent() missed a copy with its own justification (#7083): {said('vault-d')}")
        # #6955 and #7036: a copy with its own study, sources and basis
        write("triage", "vault-e", status="candidate", parent="vault-a", study="other", sources=[], value__basis="escrow")
        if sorted(x.split(": ")[1].split(" ")[0] for x in said("vault-e")) != ["sources", "study", "value.basis"]:
            bad.append(f"follows_parent() did not name each field of a copy with its own study, sources and basis (#6955, #7036): {said('vault-e')}")
        # #6954: a parent still a candidate in triage/, and copies with their own title and justification
        write("triage", "wallet-f", status="candidate", name="Wallet")
        write("triage", "wallet-g", status="candidate", name="Wallet", parent="wallet-f")
        if said("wallet-g"):
            bad.append(f"follows_parent() refused a candidate copy that claims no more than its candidate parent: {said('wallet-g')}")
        write("triage", "wallet-h", status="candidate", name="Wallet", parent="wallet-f", title="Wallet keys reach the stake",
              justification="The keys also reach the stake.")
        got = said("wallet-h")
        if not (any("justification differs" in x for x in got) and any("title is not" in x for x in got)
                and any("not a reviewed card in findings/" in x for x in got)):
            bad.append(f"follows_parent() missed copies of a candidate parent with their own title and justification (#6954): {got}")
        write("findings", "wallet-i", status="confirmed", name="Wallet", parent="wallet-f")
        if not any("status confirmed is neither" in x for x in said("wallet-i")) or not any("not a reviewed card" in x for x in said("wallet-i")):
            bad.append(f"follows_parent() let a copy be confirmed past its candidate parent: {said('wallet-i')}")
        write("triage", "vault-j", status="candidate", parent="vault-a",
              checks=[{"id": "owner", "call": "0x" + "j" * 40, "fn": "owner()(address)", "is": "0x" + "1" * 40},
                      {"id": "extra", "call": "0x" + "j" * 40, "fn": "x()(uint256)", "is": 1}])
        if not any("checks extra are not its parent" in x for x in said("vault-j")):
            bad.append(f"follows_parent() missed a check that is not the parent's: {said('vault-j')}")
        write("triage", "vault-m", status="candidate", parent="vault-a", justification="Forged keys could drain it.")
        (r / "triage" / "vault-m.md").write_text((r / "triage" / "vault-m.md").read_text().replace(f"{MARK} (vault-a)", MARK))
        if not any("no parent id in parentheses" in x for x in said("vault-m")):
            bad.append(f"follows_parent() skipped a copy whose History has the script's line without its parent id: {said('vault-m')}")
        for cid, more in (("vault-n", {"at": 200}), ("vault-o", {"override": {"0x" + "1" * 40: {"code": "0x00"}}})):
            write("triage", cid, status="candidate", parent="vault-a",
                  checks=[{"id": "owner", "call": "0x" + cid[-1] * 40, "fn": "owner()(address)", "is": "0x" + "1" * 40, **more}])
            if not any("checks owner add a key their parent vault-a's lack, or read at another block" in x for x in said(cid)):
                bad.append(f"follows_parent() accepted a parent's check read with {next(iter(more))} of the copy's own: {said(cid)}")
        write("triage", "vault-k", status="candidate", parent="vault-z")
        if not any("a copy of vault-z, which is no card" in x for x in said("vault-k")):
            bad.append(f"follows_parent() missed a copy whose parent is no card: {said('vault-k')}")
        if not all(x in check_lists(r)[0] for x in follows_parent(r)):
            bad.append("check_lists() does not report what follows_parent() finds")
    # PQ-20: no copy cards without --list-only, and no --write above the cap with no --query
    if pq20_refusal("PQ-20", False) is None or pq20_refusal("PQ-20", True) is not None or pq20_refusal("PQ-14", False) is not None:
        bad.append("pq20_refusal() does not refuse exactly a PQ-20 parent run without --list-only")
    if counted_refusal(True, 10001, None) is None or counted_refusal(True, 10001, "q") is not None \
            or counted_refusal(True, 10000, None) is not None or counted_refusal(False, 10001, None) is not None:
        bad.append("counted_refusal() does not refuse exactly a PQ-20 family over the cap with no --query")
    if delegate_of({"checks": [{"id": "x", "code": "0x1", "is": "contract"}, {"id": "deleg", "code": "0x1", "is": "delegation", "target": "0xABC"}]}) != "0xabc":
        bad.append("delegate_of() did not find the delegation check's target")
    deleg9 = "0x" + "9" * 40
    want9 = pq20_family(deleg9)
    if not re.fullmatch(r"0x[0-9a-f]{64}", want9) or pq20_family(deleg9.upper()) != want9:
        bad.append(f"pq20_family() did not give a lowercase 0x hash, or is not case-insensitive on its delegate: {want9}")
    if counted_family_refusal("0x" + "1" * 64, deleg9) is None or counted_family_refusal(want9, deleg9) is not None:
        bad.append("counted_family_refusal() does not refuse exactly a family that is not keccak256(0xef0100 + the delegate)")
    old_argv = sys.argv
    try:
        sys.argv = ["copies.py", "no-such-card", "--accounts", "/dev/null", "--query", "a\tb"]
        try:
            main()
            bad.append("main() did not refuse a --query holding a tab")
        except SystemExit as e:
            if "tab" not in str(e.code) and "newline" not in str(e.code):
                bad.append(f"main() refused --query for the wrong reason, or ran past it: {e.code}")
        sys.argv = ["copies.py", "no-such-card", "--accounts", "/dev/null", "--query", "a\nb"]
        try:
            main()
            bad.append("main() did not refuse a --query holding a newline")
        except SystemExit as e:
            if "tab" not in str(e.code) and "newline" not in str(e.code):
                bad.append(f"main() refused --query for the wrong reason, or ran past it: {e.code}")
    finally:
        sys.argv = old_argv
    with tempfile.TemporaryDirectory() as d:
        r = Path(d)
        (r / "findings").mkdir()
        (r / "findings" / "x.md").write_text("---\nid: x\npattern: PQ-20\ncontract:\n  family: 'ff'\n---\nbody\n")
        if family_patterns(r, "ff") != {"PQ-20"} or family_patterns(r, "none") != set():
            bad.append("family_patterns() did not read a family's reviewed patterns")
    # write_lists folds every pending address into one `*` line, keeping only an address with a real reason of its own;
    # write_counted pins a family's count with the SHA-256 of the list it would be
    with tempfile.TemporaryDirectory() as d:
        out, a7 = Path(d), lambda i: "0x" + str(i) * 40
        listed7 = [a7(i) for i in range(7)]
        write_lists(out, "fw", listed7, {a7(1): "its own check gives another answer", a7(2): PENDING, a7(3): PENDING})
        rows = (out / "no-card.tsv").read_text().splitlines()[1:]
        if sum(row.split("\t")[1] == "*" for row in rows) != 1 or not any("own check" in row for row in rows) or len(rows) != 2:
            bad.append(f"write_lists() did not fold the pending addresses into one `*` line, keeping only a real reason of its own: {rows}")
        write_lists(out, "fw", listed7, {a7(1): "its own check gives another answer"})
        rows = (out / "no-card.tsv").read_text().splitlines()[1:]
        if any(row.split("\t")[0] == "fw" and row.split("\t")[1] == "*" for row in rows):
            bad.append("write_lists() wrote a `*` line when every other address already has a card")
        write_lists(out, "fg", listed7, {a7(1): PENDING}, star=PQ20_STANDS)
        if f"fg\t*\t{PQ20_STANDS}" not in (out / "no-card.tsv").read_text():
            bad.append("write_lists() did not use the given `*` reason")
        fam9 = pq20_family(a7(9))
        (out / f"{fam9}.txt").write_text("stub\n")  # a stale list of the same family: write_counted moves it to counted.tsv
        got = write_counted(out, a7(9), 100, listed7, "a query")
        if got != fam9:
            bad.append(f"write_counted() did not use keccak256(0xef0100 + the delegate) as the family: {got} != {fam9}")
        if (out / f"{fam9}.txt").exists():
            bad.append("write_counted() left the family's stale list file in place")
        cols = (out / "counted.tsv").read_text().splitlines()[1].split("\t")
        if cols[:4] != [fam9, a7(9), "100", "7"] or not re.fullmatch(r"[0-9a-f]{64}", cols[4]) or cols[5] != "a query":
            bad.append(f"write_counted() wrote the wrong counted.tsv line: {cols}")
        if hashlib.sha256("".join(x + "\n" for x in listed7).encode()).hexdigest() != cols[4]:
            bad.append("write_counted()'s sha256 is not of the sorted list's own bytes")
    # counted.tsv (a PQ-20 family above the cap) and `*` lines (not yet asked, or PQ-20's delegate stands for its family)
    with tempfile.TemporaryDirectory() as d:
        r, a = Path(d), lambda i: "0x" + str(i) * 40
        for sub in ("findings", "results/copies"):
            (r / sub).mkdir(parents=True)
        deleg = a(5)
        fam = "0x" + nf.k256(bytes.fromhex("ef0100") + bytes.fromhex(deleg[2:])).hex()
        digest = hashlib.sha256(b"").hexdigest()
        card20 = lambda name, fam_, n, blk, target, pat="PQ-20": (r / "findings" / f"{name}.md").write_text(
            f"---\nid: {name}\npattern: {pat}\nblock: {blk}\ncontract:\n  address: '{a(6)}'\n  copies: {n}\n  family: '{fam_}'\n"
            f"checks:\n- id: deleg\n  code: '{a(6)}'\n  is: delegation\n  target: '{target}'\n---\nbody\n")
        card20("p20", fam, 10001, 100, deleg)
        (r / "results" / "copies" / "counted.tsv").write_text(
            "family\tdelegate\tblock\tcount\tsha256\tquery\n" + f"{fam}\t{deleg}\t100\t10001\t{digest}\ta census query\n")
        found, missing = check_lists(r)
        if found:
            bad.append(f"check_lists() failed a counted.tsv line that matches its card: {found}")
        card20("p20", fam, 10001, 100, a(7))  # a wrong delegate in the card's own delegation check
        found, _ = check_lists(r)
        if not any("its delegation check names" in x for x in found):
            bad.append(f"check_lists() did not fail a counted.tsv line whose card's delegation check names another delegate: {found}")
        card20("p20", fam, 10001, 100, deleg)  # restore
        card20("stale", fam, 9, 1, deleg, pat="PQ-17")
        found, _ = check_lists(r)
        if not any("copies/block is 9/1, counted.tsv has 10001/100" in x for x in found):
            bad.append(f"check_lists() did not fail a counted family's card whose copies or block differ from counted.tsv: {found}")
        if not any("a PQ-17 card, not PQ-20" in x for x in found):
            bad.append(f"check_lists() did not fail a counted.tsv family whose card is not PQ-20: {found}")
        (r / "findings" / "stale.md").unlink()
        card20("low", fam, 3, 100, deleg, pat="PQ-20")
        (r / "results" / "copies" / "counted.tsv").write_text(
            "family\tdelegate\tblock\tcount\tsha256\tquery\n" + f"{fam}\t{deleg}\t100\t3\t{digest}\ta census query\n")
        found, _ = check_lists(r)
        if not any("not above the cap" in x for x in found):
            bad.append(f"check_lists() accepted a counted.tsv line whose count is not above the cap: {found}")
        (r / "findings" / "low.md").unlink()
        (r / "results" / "copies" / "counted.tsv").write_text(
            "family\tdelegate\tblock\tcount\tsha256\tquery\n" + f"{fam}\t{deleg}\t100\t10001\t{digest}\ta census query\n")
        (r / "results" / "copies" / "no-card.tsv").write_text(f"family\taddress\twhy\n{fam}\t*\t{PQ20_STANDS}\n")
        found, _ = check_lists(r)
        if found:
            bad.append(f"check_lists() failed a PQ-20 `*` line whose family's one reviewed card is PQ-20: {found}")
        card20("mixed", fam, 3, 100, deleg, pat="PQ-17")
        found, _ = check_lists(r)
        if not any("reviewed cards" in x and "PQ-17" in x for x in found):
            bad.append(f"check_lists() accepted a PQ-20 `*` line whose family also has a non-PQ-20 reviewed card: {found}")
        (r / "findings" / "mixed.md").unlink()
        (r / "results" / "copies" / "no-card.tsv").write_text(f"family\taddress\twhy\n{fam}\t*\t{PQ20_STANDS}\n{fam}\t*\t{NOT_ASKED}\n")
        found, _ = check_lists(r)
        if not any("two `*` lines" in x for x in found):
            bad.append(f"check_lists() accepted two `*` lines for one family: {found}")
        (r / "results" / "copies" / "no-card.tsv").write_text(f"family\taddress\twhy\n{fam}\t*\tbecause I said so\n")
        found, _ = check_lists(r)
        if not any("reason tools/copies.py does not write" in x for x in found):
            bad.append(f"check_lists() accepted a `*` line with an unknown reason: {found}")
        (r / "results" / "copies" / "no-card.tsv").write_text(f"family\taddress\twhy\nunknownfam\t*\t{NOT_ASKED}\n")
        found, _ = check_lists(r)
        if not any("no list and no counted.tsv line" in x for x in found):
            bad.append(f"check_lists() accepted a `*` line naming a family with no list and no counted.tsv line: {found}")
        (r / "results" / "copies" / "no-card.tsv").unlink()
        (r / "results" / "copies" / f"{fam}.txt").write_text(a(6) + "\n" + a(1) + "\n" + a(2) + "\n")
        found, _ = check_lists(r)
        if not any("stands in a list and in counted.tsv" in x for x in found):
            bad.append(f"check_lists() did not fail a family in both a list and counted.tsv: {found}")
        (r / "results" / "copies" / f"{fam}.txt").unlink()
        (r / "results" / "copies" / "counted.tsv").write_text(f"family\tdelegate\tblock\tcount\tsha256\tquery\n{'9' * 64}\t{deleg}\t100\t3\t{digest}\tq\n")
        found, _ = check_lists(r)
        if not any("is not keccak256" in x for x in found):
            bad.append(f"check_lists() did not fail a counted.tsv family that is not keccak256(0xef0100 + its delegate): {found}")
        (r / "findings" / "p20.md").unlink()
        (r / "results" / "copies" / "counted.tsv").write_text(f"family\tdelegate\tblock\tcount\tsha256\tquery\n{fam}\t{deleg}\t100\t3\t{digest}\tq\n")
        found, _ = check_lists(r)
        if not any("no card names this family" in x for x in found):
            bad.append(f"check_lists() did not fail a counted.tsv family no card names: {found}")
        fam2 = "0x" + "7" * 64
        card20("p20miss", fam2, 50, 100, a(8))
        found, missing = check_lists(r)
        if not any("p20miss.md" in x and "no list or counted.tsv line" in x for x in missing):
            bad.append(f"check_lists() did not report (without failing) a PQ-20 card with copies and no list or counted line: {missing}")
        if any("p20miss" in x for x in found):
            bad.append(f"check_lists() failed a PQ-20 card with no list or counted line: it should only be reported as missing: {found}")
    # a counted.tsv row must be exactly six tab-separated fields with a non-empty query: padding or truncating one is a problem
    with tempfile.TemporaryDirectory() as d:
        r = Path(d)
        (r / "results" / "copies").mkdir(parents=True)
        deleg9, digest9 = "0x" + "9" * 40, hashlib.sha256(b"").hexdigest()
        fam9 = pq20_family(deleg9)
        for bad_row in (f"{fam9}\t{deleg9}\t100\t20000\t{digest9}", f"{fam9}\t{deleg9}\t100\t20000\t{digest9}\tq\textra",
                        f"{fam9}\t{deleg9}\t100\t20000\t{digest9}\t"):
            (r / "results" / "copies" / "counted.tsv").write_text("family\tdelegate\tblock\tcount\tsha256\tquery\n" + bad_row + "\n")
            found, _ = check_lists(r)
            if not any("not six tab-separated fields with a query" in x for x in found):
                bad.append(f"check_lists() accepted a counted.tsv row that is not six fields with a query ({bad_row!r}): {found}")
    # the lists against the cards: a list of seven, whose reviewed card names it; a card beside it that names no family; one that
    # names another family, with and without a line that says why; a carded address with a no-card line; one with a line only;
    # one with neither
    with tempfile.TemporaryDirectory() as d:
        r, a = Path(d), lambda i: "0x" + str(i) * 40
        for sub in ("findings", "triage", "results/copies"):
            (r / sub).mkdir(parents=True)
        put = lambda folder, i, family, copies, pat="PQ-40": (r / folder / f"c-{i}.md").write_text(
            f"---\nid: c-{i}\npattern: {pat}\ncontract:\n  address: '{a(i)}'\n  code_url: x\n{copies}{family}  upgradeable: 'no'\n---\nbody\n")
        put("findings", 1, "  family: 'fa'\n", "  copies: 7\n")
        put("findings", 2, "  family:\n", "  copies: 1\n")
        put("triage", 3, "", "")
        put("findings", 4, "  family: 'other'\n", "  copies: 6\n")
        put("findings", 5, "", "", "PQ-17")  # another pattern: not this list's
        put("findings", 8, "  family: 'other'\n", "  copies: 6\n")
        (r / "results" / "copies" / "fa.txt").write_text("".join(a(i) + "\n" for i in (1, 2, 3, 4, 5, 6, 8)))
        table = r / "results" / "copies" / "no-card.tsv"
        table.write_text("family\taddress\twhy\n" + "".join(f"fa\t{a(i)}\tits own check gives another answer\n" for i in (3, 5, 8))
                         + f"fb\t{a(7)}\tits own check gives another answer\n")
        off, kinds = carded_lists(r), ("c-2.md: listed under fa, but its card names no family", "c-3.md: listed under fa, but its card names no family",
                                       "c-4.md: listed under fa, but its card names other", f"{a(3)} has a card under PQ-40, so its line goes",
                                       f"{a(6)} (list fa) has neither a PQ-40 card", f"{a(7)} stands in no list of fb")
        if len(off) != len(kinds) or not all(any(k in x for x in off) for k in kinds):
            bad.append(f"carded_lists() did not report each kind once: {off}")
        carded_lists(r, write=True)
        left, now = carded_lists(r), (r / "triage" / "c-3.md").read_text()
        if len(left) != 3 or not all(any(k in x for x in left) for k in (kinds[2], kinds[4], kinds[5])):
            bad.append(f"carded_lists(write=True) did not fix exactly the bookkeeping: {left}")
        if "  code_url: x\n  copies: 7\n  family: 'fa'\n" not in now or a(3) in table.read_text() or a(5) not in table.read_text():
            bad.append(f"carded_lists(write=True) wrote the wrong family, count or lines: {now}")
    # a `*` line covers every other address of its family with no card, for every pattern
    with tempfile.TemporaryDirectory() as d:
        r, a = Path(d), lambda i: "0x" + str(i) * 40
        for sub in ("findings", "results/copies"):
            (r / sub).mkdir(parents=True)
        (r / "findings" / "s-1.md").write_text(
            f"---\nid: s-1\npattern: PQ-40\ncontract:\n  address: '{a(1)}'\n  code_url: x\n  family: 'fs'\n  copies: 3\n  upgradeable: 'no'\n---\nbody\n")
        (r / "results" / "copies" / "fs.txt").write_text("".join(a(i) + "\n" for i in (1, 2, 3)))
        (r / "results" / "copies" / "no-card.tsv").write_text(f"family\taddress\twhy\nfs\t*\t{NOT_ASKED}\n")
        off = carded_lists(r)
        if off:
            bad.append(f"carded_lists() did not treat a `*` line as covering every other address with no card or line of its own: {off}")
    # a `*` line covers only an address with neither a card nor a line of its own: it must not hide an address whose
    # card names another family
    with tempfile.TemporaryDirectory() as d:
        r, a = Path(d), lambda i: "0x" + str(i) * 40
        for sub in ("findings", "results/copies"):
            (r / sub).mkdir(parents=True)
        (r / "findings" / "x-1.md").write_text(
            f"---\nid: x-1\npattern: PQ-14\ncontract:\n  address: '{a(1)}'\n  code_url: x\n  family: 'famx'\n  copies: 3\n  upgradeable: 'no'\n---\nbody\n")
        (r / "findings" / "x-2.md").write_text(
            f"---\nid: x-2\npattern: PQ-14\ncontract:\n  address: '{a(2)}'\n  code_url: x\n  family: 'another'\n  copies: 1\n  upgradeable: 'no'\n---\nbody\n")
        (r / "results" / "copies" / "famx.txt").write_text("".join(a(i) + "\n" for i in (1, 2, 3)))
        (r / "results" / "copies" / "no-card.tsv").write_text(f"family\taddress\twhy\nfamx\t*\t{NOT_ASKED}\n")
        off = carded_lists(r)
        if len(off) != 1 or "x-2.md" not in off[0] or "famx" not in off[0] or "another" not in off[0]:
            bad.append(f"carded_lists() let a `*` line hide an address whose card names another family: {off}")
    # a per-address real-reason line of a counted (no list) family is not checked against a list it has none of
    with tempfile.TemporaryDirectory() as d:
        r, a = Path(d), lambda i: "0x" + str(i) * 40
        (r / "results" / "copies").mkdir(parents=True)
        fam_c = "0x" + "e" * 64
        (r / "results" / "copies" / "counted.tsv").write_text(
            "family\tdelegate\tblock\tcount\tsha256\tquery\n" + f"{fam_c}\t{a(9)}\t100\t20000\t{'0' * 64}\tcensus\n")
        (r / "results" / "copies" / "no-card.tsv").write_text(
            f"family\taddress\twhy\n{fam_c}\t{a(1)}\tits own PQ-20 card is about the delegate it had at block 100 ({a(8)})\n")
        off = carded_lists(r)
        if off:
            bad.append(f"carded_lists() flagged a counted family's real-reason line as standing in no list: {off}")
    with tempfile.TemporaryDirectory() as d:
        (Path(d) / "c.txt").write_text(f"{h}\n0x{'cd' * 32}\nnot a hash\n")
        if family_codes("1" * 32, Path(d) / "c.txt") != {h.lower(), "0x" + "cd" * 32}:
            bad.append("a family given with --codes is not the hashes of that file")
    if lists_dir({"study": ""}) != ROOT / "results" / "copies" or lists_dir({"study": "s"}) != ROOT / "studies" / "s" / "results" / "copies":
        bad.append("a card's list of copies is not published under its study, or under results/copies/ with none")
    with tempfile.TemporaryDirectory() as d:
        heads = {"headed list": "address\n0xAB\n0xcd\n", "headed TSV": "address\tusd\n0xAB\t1\n0xcd\t2\n", "plain list": "0xAB\n0xcd\n"}
        for name, text in heads.items():
            (Path(d) / "a.tsv").write_text(text)
            if accounts(Path(d) / "a.tsv") != ["0xab", "0xcd"]:
                bad.append(f"accounts() misread a {name}: {accounts(Path(d) / 'a.tsv')}")
    bad += guardian_selftest()
    print("copies selftest: " + ("ok" if not bad else "FAILED" + "".join(f"\n  {b}" for b in bad)))
    return 1 if bad else 0


def guardian_selftest() -> list[str]:
    """The guardian recipe end to end on an Argent parent, with the node replaced by the wallet's answers: a card only
    where the guardians with an exposed key meet the majority, written from the wallet's own guardians."""
    bad = []
    head, body = build.split(build.card_file(ROOT, "proxy-15cbeb60-guardian-recovery"), build.Problems())
    P, a, impl = head["contract"]["address"], "0x" + "ab" * 20, next(c["is"] for c in head["checks"] if c["id"] == "impl")
    eoa = lambda x, n: {"addr": x, "kind": "empty", "owner": None, "key_kind": "empty", "nonce": n, "exposed": n >= 1}  # noqa: E731
    via = lambda x, o, k, n: {"addr": x, "kind": "contract", "owner": o, "key_kind": k, "nonce": n, "exposed": k != "contract" and n >= 1}  # noqa: E731
    g1, g2, g3, g4, o = ("0x" + c * 40 for c in "12345")
    facts = {"name": "Proxy", "proxy_of": impl, "upgradeable": "no", "admin": "", "verified": True, "value_usd": 7, "code_hash": "0x" + "11" * 32}
    locked = [0]
    word_ = lambda v: v.to_bytes(32, "big")  # noqa: E731
    answers = {nf.sel("implementation()"): word_(int(impl, 16)), nf.sel("isLocked(address)"): None, nf.sel("getRecovery(address)"): bytes(96)}
    real = (read_guardians, nf.call, verify.run_check, ask, facts_for)
    here = globals()
    here["ask"] = lambda h, x, ctx, want, given=None: ([swap(c, {P: x}) for c in h["checks"]], {P: x}, {})
    here["facts_for"] = lambda *_: facts
    nf.call = lambda to, data, at: word_(locked[0]) if data.startswith(nf.sel("isLocked(address)")) else answers.get(data[:8])
    other_impl = [False]
    verify.run_check = lambda c, *_: (verify.FAIL, "0x" + "9" * 40) if other_impl[0] and c["id"] == "impl" else (verify.OK, "")
    try:
        def run(guardians, n=None):  # as main() runs it: a wallet whose card cannot be written gets none
            here["read_guardians"] = lambda *_: {"n": len(guardians) if n is None else n, "guardians": guardians}
            try:
                return guardian_wallet(head, body, a, {}, {}, facts, None, facts["code_hash"], "2026-12-11")
            except Exception as e:  # noqa: BLE001
                return None, "", [f"{type(e).__name__}: {e}"]
        cid, text, why = run([eoa(g1, 0), eoa(g2, 552)])
        written = {"1-of-2": (cid, text)}
        shown = text.split("\n## Reviewer notes\n")[0]
        got = yaml.load(text[4:text.find("\n---\n", 4)], Loader=build.Loader) if cid else {}
        if not cid or g2[2:] not in shown or "29347d91" in text or "1-of-2" not in got.get("justification", "") or got.get("severity") != "MEDIUM" \
                or MARK not in text or "--guardians" not in text or {"guardian2-nonce", "unlocked", "no-recovery"} - {c["id"] for c in got.get("checks", [])}:
            bad.append(f"a 1-of-2 wallet with one exposed guardian got no card, or a card without its own guardian: {why}")
        for name, gs in (("one guardian whose key never sent a transaction", [eoa(g1, 0)]),
                         ("one exposed guardian of four (majority 2)", [eoa(g1, 9), eoa(g2, 0), eoa(g3, 0), eoa(g4, 0)]),
                         ("a contract guardian whose owner is a contract", [via(g1, o, "contract", 5)]),
                         ("no guardians", [])):
            if run(gs)[0]:
                bad.append(f"a card for a wallet whose guardian majority is not shown exposed: {name}")
        if run([eoa(g1, 3)], n=2)[0]:
            bad.append("a card where guardianCount and getGuardians disagree")
        cid, text, why = run([eoa(g1, 48), eoa(g2, 0), via(g3, o, "empty", 1), eoa(g4, 0)])
        if not cid or "2-of-4" not in text or "(48 and 1)" not in text or o[2:] not in text:
            bad.append(f"a 2-of-4 wallet whose two exposed keys (one a contract guardian's owner) meet the majority got no card, or not its own: {why}")
        written["2-of-4"] = (cid, text)
        with tempfile.TemporaryDirectory() as d:  # what the recipe writes passes the check of copy cards, and only that
            r = Path(d)
            for sub in ("findings", "fixed", "triage"):
                (r / sub).mkdir()
            src = build.card_file(ROOT, head["id"])
            (r / src.parent.name / src.name).write_text(src.read_text())
            for name, (c_id, t) in written.items():
                if c_id:
                    (r / "triage" / f"{c_id}-{name}.md").write_text(t)
            if follows_parent(r):
                bad.append(f"follows_parent() refused what the guardian recipe writes for a 1-of-2 and a 2-of-4 wallet: {follows_parent(r)}")
            c_id, t = written["2-of-4"]
            if c_id:
                theirs = re.sub(r"^justification:.*?\n(?=[a-z_]+:)", lambda _: "justification: " + json.dumps(head["justification"]) + "\n",
                                t, count=1, flags=re.M | re.S)
                if theirs == t:
                    bad.append("selftest is out of date: the 2-of-4 card's justification was not replaced")
                (r / "triage" / f"{c_id}-2-of-4.md").write_text(theirs)
                if not any("justification is not what the guardian recipe writes" in x for x in follows_parent(r)):
                    bad.append(f"follows_parent() accepted a 2-of-4 wallet's card with its parent's 1-of-2 justification: {follows_parent(r)}")
                # the copy's own guardian checks, tampered so that another count would fit: each is refused (#7152's review)
                def tampered(change, e):
                    h = yaml.load(t[4:t.find("\n---\n", 4)], Loader=build.Loader)
                    change(h["checks"])
                    h["justification"] = guardian_justification(4, e)
                    return "---\n" + yaml.safe_dump(dated(h), sort_keys=False, allow_unicode=True, width=110) + t[t.find("\n---\n", 4) + 1:]
                def drop_min(cs):
                    next(x for x in cs if x["id"] == "guardian3-owner-nonce").pop("min")
                def negative_min(cs):
                    next(x for x in cs if x["id"] == "guardian2-nonce")["min"] = -1
                def alias(cs):
                    cs.append(dict(next(x for x in cs if x["id"] == "guardian1-nonce"), id="guardian5-nonce"))
                def expect_revert(cs):  # the owner stays, but a simulated revert would pass without reading it
                    next(x for x in cs if x["id"] == "guardian3-owner")["reverts_with"] = "0x"
                def later_block(cs):
                    next(x for x in cs if x["id"] == "guardian3-owner-nonce")["at"] = h_block + 100
                def overridden(cs):
                    next(x for x in cs if x["id"] == "guardian3-owner")["override"] = {o: {"code": "0x00"}}
                h_block = int(head["block"])
                for name, change, e in (("one min left out, for a 1-of-4 text", drop_min, 1),
                                        ("a min of -1 on a guardian that never sent a transaction", negative_min, 3),
                                        ("guardian 1's nonce check again as guardian 5", alias, 3),
                                        ("an expected revert on a guardian's owner check", expect_revert, 2),
                                        ("a guardian's nonce read at another block", later_block, 2),
                                        ("an override on a guardian's owner check", overridden, 2)):
                    (r / "triage" / f"{c_id}-2-of-4.md").write_text(tampered(change, e))
                    if not any("not what the guardian recipe writes for its own guardians" in x for x in follows_parent(r)):
                        bad.append(f"follows_parent() accepted a 2-of-4 wallet's card with {name}: {follows_parent(r)}")
        other_impl[0] = True
        if run([eoa(g1, 0), eoa(g2, 552)])[0]:
            bad.append("a card for a wallet that runs another implementation than the card's source checks read")
        other_impl[0], locked[0] = False, 1
        if run([eoa(g1, 0), eoa(g2, 552)])[0]:
            bad.append("a card for a locked wallet, where the owner's fix is not open")
    finally:
        here["read_guardians"], nf.call, verify.run_check, here["ask"], here["facts_for"] = real
    # read_guardians: which key signs for each guardian, and when it counts as exposed
    from eth_abi import encode
    codes = {g1: "0x", g2: "0xef0100" + "77" * 20, g3: "0x6080", g4: "0x6080", o: "0x", "0x" + "6" * 40: "0x6080"}
    nonces = {g1: 0, g2: 3, o: 2, "0x" + "6" * 40: 5}
    owners = {g3: o, g4: "0x" + "6" * 40}
    real_rpc, real_call = nf.rpc, nf.call
    nf.rpc = lambda method, params: codes[params[0]] if method == "eth_getCode" else hex(nonces[params[0]])
    nf.call = lambda to, data, at: (word_(4) if data.startswith(nf.sel("guardianCount(address)")) else
                                    encode(["address[]"], [[g1, g2, g3, g4]]) if data.startswith(nf.sel("getGuardians(address)")) else
                                    word_(int(owners[to], 16)))
    try:
        got = {x["addr"]: x["exposed"] for x in read_guardians(a, 26588000)["guardians"]}
    finally:
        nf.rpc, nf.call = real_rpc, real_call
    if got != {g1: False, g2: True, g3: True, g4: False}:
        bad.append(f"read_guardians() counted the wrong keys as exposed (an unused account, a delegated account, a contract guardian "
                   f"whose owner is an account, one whose owner is a contract): {got}")
    with tempfile.TemporaryDirectory() as d:
        r = Path(d)
        for sub in ("findings", "fixed", "triage", "review/state", "review/added"):
            (r / sub).mkdir(parents=True)
        (r / "findings" / "x.md").write_text(f"---\nid: x\ncontract:\n  address: '{g1}'\n---\n")
        (r / "fixed" / "z.md").write_text(f"---\nid: z\ncontract:\n  address: '{o}'\n---\n")
        (r / "triage" / "y.md").write_text(f"---\nid: y\ncontract:\n  address: \"{g2}\"\n---\n")
        (r / "review" / "state" / "reader-1.tsv").write_text(f"some-issue|{g3}\t1\tsettled\treader-1\tkept\n")
        (r / "review" / "added" / "reader-1.jsonl").write_text(json.dumps({"key": f"some-issue|{g4}"}) + "\n")
        if taken(r) != {g1, g2, g3, g4, o}:
            bad.append(f"taken() missed a card, a card in fixed/, a triage entry or a row a reader holds: {taken(r)}")
    return bad


if __name__ == "__main__":
    sys.exit(main())
