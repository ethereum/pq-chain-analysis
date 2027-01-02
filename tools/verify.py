# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""Re-run what a format 2 finding states, on an archive node (`ETH_RPC_URL`).

    uv run tools/verify.py FILE [FILE ...] [--value] [--no-names] [--no-node] [--replays FILE] [--sources DIR] [--json]

Without a node (--no-node) only the checks that need none run (`source`, `ref`); the facts and every other check are
reported as not run, for whoever has a node to re-read (the gate does, on every pull request).

Two things are re-run for each file:

  facts    the header facts a tool can read at `block`: that the address has code, the implementation behind a
           proxy, upgradeable, admin, verified or not, the name; with --value also what it holds. A value the tool
           reads must be the file's. A value the tool does not read, or reads differently, must be backed by a
           check whose `for` names that fact (`for: [admin]`). Not re-read: copies, activity, project, label (the
           study's data); `whose` is a judgment a check may back.
  checks   every entry of `checks:` (CHECK_KINDS in tools/build.py). Each must give the result it states.
  amounts  every token amount a `call` check's `says` states, and the parts of the card its `for` names, against the
           raw `is` scaled by the token's decimals() read at the block: ETH is 18; a vault's or wrapper's amount in the
           token behind it (asset(), token(), underlying()) takes that token's. An amount is compared only when its
           unit is ETH or such a token's symbol, so raw units, gas and block distances are not, and only when it is
           written to three significant digits or more (a round amount is often a part, a difference or a cap). A
           `says` that states one such amount in its check's unit must match it, to its last digit ("about": within
           a tenth; "over": up to ten times); elsewhere an amount fails when its digits are a check's value at another
           power of ten.

A check proves a fact, not what the card concludes from it: that is the reviewer's part. A `replay` check is checked
against the study's published record of its fork engine, `studies/eip-8151-impact/results/replays.tsv` by default (one
line per transaction and run: `tx`, `run`, `ok`, `engine`, tab-separated); --replays names another file in that format,
or JSON lines `{"tx": hash, "runs": {run: true or false}}`. The default record also holds the runs of the shipped dossiers
(`review/data/dossiers.jsonl.gz`) whose unmodified run reproduced the real receipt; where both hold a run, the study's
record wins. A transaction or run the record does not hold is reported as not re-run. Exit code 1 if anything fails.
"""

import argparse
import gzip
import json
import os
import re
import shutil
import sys
import tempfile
import time
import urllib.request
from fractions import Fraction
from pathlib import Path

from eth_abi import decode, encode
from eth_abi.grammar import TupleType, parse

sys.path.insert(0, str(Path(__file__).resolve().parent))
import build  # noqa: E402
import new_finding as nf  # noqa: E402

OK, FAIL, SKIP, WARN = "ok", "FAIL", "skip", "WARN"
DEPOSITS_FROM = "2027-01-01"  # a check of a card's claims from this date on wants value.usd with deposits (#6905)
MORPHO_AFTER = 26_740_000  # a card read at a later block wants value.usd with positions on Morpho (#7425); one read up to it may lack them
LENDERS_AFTER = 26_752_100  # the same for Aave v4, Compound v3 and the tokens `added` for them (#7548): the last block a card was read at without
LOG_WINDOW = 10_000  # blocks per eth_getLogs request of a `logs` check (the node refuses more)
REPLAYS_DEFAULT = Path(__file__).resolve().parents[1] / "studies/eip-8151-impact/results/replays.tsv"
DOSSIERS = Path(__file__).resolve().parents[1] / "review/data/dossiers.jsonl.gz"


def dossier_replays(d: dict) -> dict:
    """tx -> {run: succeeded} for the replays of one dossier whose unmodified run reproduced the real receipt."""
    out = {}
    for fam in (d["scan"].get("families") or {}).values():
        for r in fam.get("replays") or []:
            today = (r.get("runs") or {}).get("today") or {}
            if r.get("tx") and today.get("ok") and today.get("as_receipt"):
                out[r["tx"].lower()] = {k: v["ok"] for k, v in r["runs"].items() if v.get("ok") is not None}
    return out


def load_replays(path: Path) -> dict:
    """tx -> {run: ok}, from the study's tab-separated record (tx, run, ok, engine) or from --replays' JSON lines. The
    default record (REPLAYS_DEFAULT) also reads the runs of the shipped dossiers; a run the record holds wins."""
    out = {}
    for line in path.read_text().splitlines():
        if not line.strip() or line.startswith("tx\t"):
            continue
        if "\t" in line:
            tx, run, ok, *_ = line.split("\t")
            out.setdefault(tx.lower(), {})[run] = truth(ok)
        else:
            d = json.loads(line)
            out.setdefault(d["tx"].lower(), {}).update(d["runs"])
    if path == REPLAYS_DEFAULT and DOSSIERS.exists():
        with gzip.open(DOSSIERS, "rt") as f:
            for line in f:
                if '"replays"' in line:  # the few dossiers that ran one: the rest need no parsing
                    for tx, runs in dossier_replays(json.loads(line)["value"]).items():
                        for run, ok in runs.items():
                            out.setdefault(tx, {}).setdefault(run, ok)
    return out


def hexaddr(v) -> str:
    """An address as 0x + 40 lowercase hex, from a string or from the number an unquoted YAML hex became."""
    return "0x%040x" % v if isinstance(v, int) else str(v).lower()


def to_int(v) -> int:
    return v if isinstance(v, int) else int(str(v), 16 if str(v).lower().startswith("0x") else 10)


def truth(v) -> bool:
    return v in (True, 1, "true", "True", "yes")


def to_py(t, v):
    """A YAML value as the Python value eth_abi encodes for ABI type T."""
    if t.is_array:
        return [to_py(t.item_type, x) for x in v]
    if isinstance(t, TupleType):
        return tuple(to_py(c, x) for c, x in zip(t.components, v))
    return {"address": hexaddr, "uint": to_int, "int": to_int, "bool": truth, "string": str}.get(
        t.base, lambda x: x if isinstance(x, bytes) else bytes.fromhex(str(x).removeprefix("0x")))(v)


def canon(t, v):
    """A decoded or an expected value in one comparable form."""
    if t.is_array:
        return [canon(t.item_type, x) for x in v]
    if isinstance(t, TupleType):
        return [canon(c, x) for c, x in zip(t.components, v)]
    if t.base == "address":
        return int(hexaddr(v), 16)
    if t.base in ("uint", "int"):
        return to_int(v)
    if t.base == "bool":
        return truth(v)
    if t.base == "string":
        return str(v)
    return (v.hex() if isinstance(v, bytes) else str(v).removeprefix("0x")).lower()


def split_fn(fn: str) -> tuple[str, str, str | None]:
    """"name(in)(out)" as (name, "(in)", "(out)" or None), minding nested parentheses."""
    i, depth = fn.index("("), 0
    for j in range(i, len(fn)):
        depth += (fn[j] == "(") - (fn[j] == ")")
        if depth == 0:
            break
    return fn[:i].strip(), fn[i:j + 1], fn[j + 1:].strip() or None


SOURCE_PAUSES = (5, 15)  # seconds before the second and third try of a source fetch that failed
_SOURCES: dict[str, dict[str, str]] = {}  # address -> its source, as fetched once in this run
_SITES: dict[str, str] = {}  # address -> the sites whose answer gave that source
SECOND_ONLY_SOURCES: set[str] = set()  # addresses whose cached empty source rests on a second source alone (#4056)


class SourceOutage(RuntimeError):
    """The source sites did not settle the read: a source check could not run (the gate tries it again)."""


def sources_of(address: str, cache: Path | None) -> dict[str, str]:
    """Verified files from Sourcify, Blockscout, Etherscan or Routescan, fetched once per address and run.
    The scaffold shares the fetch. Here an unsettled read retries, then raises rather than refuting a source check."""
    if not re.fullmatch(r"0x[0-9a-fA-F]{40}", str(address)):  # it becomes a file name and part of a URL
        return {}
    key = address.lower()
    if key in _SOURCES:
        return _SOURCES[key]
    hit = cache / f"{address}.json" if cache else None
    if hit and hit.exists():
        _SITES[key] = "the run's source cache"
        return json.loads(hit.read_text())
    why = ""
    for pause in (0, *SOURCE_PAUSES):
        time.sleep(pause)
        out, why, site = nf.fetch_sources(address)
        if out is not None:
            break
    else:
        raise SourceOutage(f"source unsettled after {1 + len(SOURCE_PAUSES)} tries: {why}")
    _SOURCES[key], _SITES[key] = out, site
    (SECOND_ONLY_SOURCES.add if key in nf.SECOND_ONLY else SECOND_ONLY_SOURCES.discard)(key)  # kept with the cache, not the shared mark
    if hit and out:
        hit.parent.mkdir(parents=True, exist_ok=True)
        hit.write_text(json.dumps(out))
    return out


def tx_outcome(tx: dict, receipt: dict, c: dict) -> tuple[str, str]:
    """(ok | FAIL, what was found) for a `tx` check, from the transaction and its receipt. A receipt before Byzantium
    (block 4,370,000) has no `status`, so `ok` cannot be read from it: that check fails with the reason, and one
    without `ok` still checks `to`."""
    status = receipt.get("status")
    to_ok = c.get("to") is None or (tx["to"] or "").lower() == hexaddr(c["to"])
    where = f"block {int(tx['blockNumber'], 16):,}, to {tx['to']}"
    if status is None:
        if c.get("ok") is not None:
            return FAIL, f"{where}: a receipt before Byzantium has no status, so `ok` cannot be read; back it with a `logs` or `call` check"
        return (OK if to_ok else FAIL), f"{where}, outcome not recorded (before Byzantium)"
    good = status == "0x1"
    ok = to_ok and (c.get("ok") is None or good == truth(c["ok"]))
    return (OK if ok else FAIL), f"{where}, {'succeeded' if good else 'failed'}"


def run_check(c: dict, block: int, ctx: dict) -> tuple[str, str]:
    """(ok | FAIL | skip, what was found) for one entry of `checks`."""
    if (bad := build.check_shape(c)) is not None:
        return FAIL, f"the check is malformed: {bad}"
    kind = next(k for k in build.CHECK_KINDS if k in c)
    target, at = c[kind], hex(c.get("at") or block)
    if kind in ("code", "bytecode", "selector"):
        code = bytes.fromhex(nf.rpc("eth_getCode", [target, at])[2:])
    if kind == "code":
        got = "empty" if not code else "delegation" if len(code) == 23 and code.startswith(b"\xef\x01\x00") else "contract"
        found = f"{got}, {len(code):,} bytes" + (f", delegated to 0x{code[3:].hex()}" if got == "delegation" else "")
        ok = (got == c["is"] and (c.get("bytes") is None or to_int(c["bytes"]) == len(code))
              and (c.get("target") is None or (got == "delegation" and hexaddr(c["target"]) == "0x" + code[3:].hex())))
        return (OK if ok else FAIL), found
    if kind == "bytecode":
        has = str(c["has"]).removeprefix("0x").lower()
        there = nf.has_erc1271(code.hex()) if has == nf.ERC1271 else has in code.hex()
        return (OK if there != truth(c.get("absent")) else FAIL), f"{'present' if there else 'absent'} in {len(code):,} bytes"
    if kind == "selector":
        name, ins, _ = split_fn(c["fn"])
        there = bytes.fromhex(nf.sel(name + ins)) in nf.opcode_scan(code)[0] or (nf.sel(name + ins) == nf.ERC1271 and nf.ERC1271_SHIFTED in code.hex())
        return (OK if there != truth(c.get("absent")) else FAIL), f"0x{nf.sel(name + ins)} {'present' if there else 'absent'}"
    if kind == "storage":
        got = int.from_bytes(nf.storage(target, str(c["slot"]) if not isinstance(c["slot"], int) else hex(c["slot"]), at), "big")
        return (OK if got == to_int(c["is"]) else FAIL), "0x%064x" % got
    if kind == "nonce":
        got = int(nf.rpc("eth_getTransactionCount", [target, at]), 16)
        ok = (c.get("is") is None or got == to_int(c["is"])) and (c.get("min") is None or got >= to_int(c["min"]))
        return (OK if ok else FAIL), str(got)
    if kind == "call":
        if "data" in c:  # a function known only by its selector: raw calldata, and `is` compared as raw hex
            name, ins, outs, data = None, None, None, str(c["data"]).removeprefix("0x").lower()
        else:
            name, ins, outs = split_fn(c["fn"])
            in_t = parse(ins).components if ins != "()" else []  # eth_abi refuses an empty tuple
            data = nf.sel(name + ins) + encode([t.to_type_str() for t in in_t], [to_py(t, v) for t, v in zip(in_t, c.get("args") or [])]).hex()
        tx = {"to": target, "data": "0x" + data, **({"from": hexaddr(c["from"])} if c.get("from") else {}),
              **({"value": hex(int(str(c["value"])))} if c.get("value") is not None else {})}
        try:  # `override`: eth_call's third parameter, so the call runs against replaced code or storage (a hypothetical)
            raw = bytes.fromhex(nf.rpc("eth_call", [tx, at] + ([c["override"]] if c.get("override") else []))[2:])
        except RuntimeError as e:
            msg = str(e)
            if c.get("reverts_with") is not None:  # the reason as text, or the revert data as hex (a prefix of it)
                want = str(c["reverts_with"]).lower()
                if want.startswith("0x"):
                    hit = any(h.startswith(want) for h in re.findall(r"0x[0-9a-f]+", msg.lower()))
                else:
                    hit = want in msg.lower()
                return (OK if hit else FAIL), f"reverted ({msg[:160]})"
            return (OK if truth(c.get("reverts")) else FAIL), f"reverted ({msg[:80]})"
        if truth(c.get("reverts")) or c.get("reverts_with") is not None:
            return FAIL, "did not revert"
        if name is None:
            want = str(c.get("is", "")).removeprefix("0x").lower()
            return (OK if raw.hex() == want else FAIL), "0x" + raw.hex()[:200]
        if outs is None:
            return FAIL, "the check's fn names no return types: write name(args)(returns)"
        out_t = parse(outs).components if outs != "()" else []
        try:
            got = decode([t.to_type_str() for t in out_t], raw)
        except Exception as e:
            return FAIL, f"the answer does not decode as {outs}: {str(e)[:60]} (0x{raw.hex()[:80]})"
        want = c["is"] if len(out_t) > 1 else [c["is"]]
        shown = ", ".join(str(x) if not isinstance(x, bytes) else "0x" + x.hex() for x in got)
        try:
            same = [canon(t, x) for t, x in zip(out_t, got)] == [canon(t, x) for t, x in zip(out_t, want)]
        except Exception as e:
            return FAIL, f"`is` does not fit {outs}: {str(e)[:60]}; got {shown}"
        return (OK if same else FAIL), shown[:200]
    if kind == "source":
        files = sources_of(target, ctx.get("sources"))
        site = _SITES.get(target.lower(), "Sourcify, Blockscout, Etherscan or Routescan")
        if not files and target.lower() in SECOND_ONLY_SOURCES:  # a source check claims source; only Blockscout may have it
            raise SourceOutage(f"Blockscout gave no answer and only {site} say there is no verified source, which cannot refute a source check")
        if not files:
            return FAIL, f"no verified source on {site}"
        names = [k for k in files if k == c["file"] or k.endswith("/" + c["file"]) or Path(k).name == c["file"]]
        if not names and site in ("Blockscout", "Etherscan", "Routescan"):  # a fallback may rename the files (#5513)
            names = [k for k in files if Path(k).name == Path(c["file"]).name] or (list(files) if len(files) == 1 else [])
        if len(names) != 1:
            return FAIL, f"{len(names)} files match {c['file']!r} among {len(files)}"
        first, last = (c["line"], c["line"]) if c.get("line") is not None else c["lines"]
        text = " ".join("\n".join(files[names[0]].split("\n")[first - 1:last]).split())
        return (OK if " ".join(str(c["has"]).split()) in text else FAIL), f"{names[0]} lines {first}-{last} ({site}): {text[:120]}"
    if kind == "tx":
        tx = nf.rpc("eth_getTransactionByHash", [target])
        if tx is None:
            return FAIL, "no such transaction"
        receipt = nf.rpc("eth_getTransactionReceipt", [target])
        return tx_outcome(tx, receipt, c)
    if kind == "replay":
        runs = (ctx.get("replays") or {}).get(target.lower())
        if runs is None or c["run"] not in runs:
            return SKIP, "not re-run: the published record has no run of this transaction (--replays overrides it)"
        return (OK if runs[c["run"]] == truth(c["ok"]) else FAIL), f"{c['run']}: {'succeeded' if runs[c['run']] else 'failed'}"
    if kind == "logs":  # one emitter, one event; fixed windows so a re-run asks the node the same questions
        last, topics = c.get("to") or block, [c["topic"]] + list(c.get("topics") or [])
        got = []
        try:
            for a in range(c["from"], last + 1, LOG_WINDOW):
                got += nf.rpc("eth_getLogs", [{"address": target, "topics": topics, "fromBlock": hex(a), "toBlock": hex(min(a + LOG_WINDOW - 1, last))}])
        except RuntimeError as e:
            return FAIL, f"the logs were not read: {str(e)[:100]}"
        blob = " ".join(" ".join(x["topics"]) + " " + x["data"] for x in got).lower()
        ok = ((c.get("count") is None or len(got) == to_int(c["count"])) and (c.get("min") is None or len(got) >= to_int(c["min"]))
              and (c.get("has") is None or str(c["has"]).lower().removeprefix("0x") in blob))
        tail = f", the last in block {int(got[-1]['blockNumber'], 16):,}" if got else ""
        return (OK if ok else FAIL), f"{len(got):,} logs in blocks {c['from']:,} to {last:,}{tail}"
    if kind == "ref":
        try:
            status = urllib.request.urlopen(urllib.request.Request(target, method="HEAD"), timeout=60).status
        except urllib.error.HTTPError as e:
            if e.code < 500:
                return FAIL, f"the link does not open: HTTP {e.code}"
            raise  # the site is down, not the link wrong: verify_file reports "could not run", which the gate retries
        return (SKIP if status == 200 else FAIL), "a written record, not re-run" if status == 200 else f"HTTP {status}"
    return FAIL, "unknown kind"


# A token amount as the card writes it: 105,620.33 anyUSDC, 105.6 million anyUSDC, 1.056e8 anyUSDC, then its unit. Not
# part of a hex string, an address, a dollar amount or a longer number.
AMOUNT = re.compile(r"(?<![\w.,$#/-])(\d{1,3}(?:,\d{3})+|\d+)(?:\.(\d+))?(?:e([+-]?\d+))?(?:\s+(thousand|million|billion|trillion))?\s+(\S+)", re.I)
QUALIFIER = re.compile(r"(about|around|roughly|nearly|almost|approximately|some|~|over|more than|above|at least|under|less than|below|up to)\s*$", re.I)
RAW_AFTER = re.compile(r"\s+(raw\b|base units?\b|units?\b|satoshis?\b|sats\b|wei\b|gwei\b)", re.I)
SCALE = {"thousand": 3, "million": 6, "billion": 9, "trillion": 12}


def stated_amounts(text: str) -> list[tuple[Fraction, Fraction, str, str, str]]:
    """(amount, one unit of its last digit, qualifier, unit in lower case, as written) for every amount in TEXT."""
    out = []
    for m in AMOUNT.finditer(text):
        whole, frac, exp, word, unit = m.groups()
        shift = int(exp or 0) + SCALE.get((word or "").lower(), 0) - len(frac or "")
        q = QUALIFIER.search(text[max(0, m.start() - 15):m.start()])
        unit = re.sub(r"(['’]s)?[.,;:)\]'\"’]*$", "", unit)
        if unit.lower() not in ("eth", "ether") and unit.lower() == unit:  # a word, not a symbol: units, gas, blocks
            continue
        if RAW_AFTER.match(text, m.end()):  # 30,000 WBTC satoshis: raw units on purpose
            continue
        if text[max(0, m.start() - 1):m.start()] == "+" or re.match(r"\s+(more|less)\b", text[m.end():], re.I):
            continue  # +0.0002 ETH, 0.0101 ETH more: a change, not what the check reads
        unit = unit.lower()
        out.append((Fraction(int(whole.replace(",", "") + (frac or ""))) * Fraction(10) ** shift, Fraction(10) ** shift,
                    q.group(1).lower() if q else "", unit, m.group(0)))
    return out


def amount_fits(value: Fraction, stated: Fraction, ulp: Fraction, qualifier: str) -> bool:
    """Whether a value read on chain is the amount written: to its last digit, rounded or cut; within a tenth when it
    says "about"; at or above, but under ten times, when it says "over"; at or below when it says "under"."""
    if qualifier in ("over", "more than", "above", "at least"):
        return stated - ulp <= value <= 10 * stated + ulp
    if qualifier in ("under", "less than", "below", "up to"):
        return value <= stated + ulp
    return abs(value - stated) <= (max(ulp, stated / 10) if qualifier else ulp)


def token_of(address: str, block: int, ctx: dict) -> tuple[str, int] | None:
    """(symbol in lower case, decimals) of the token at ADDRESS at BLOCK, or None when it answers no decimals()."""
    key = (address.lower(), block)
    cache = ctx.setdefault("tokens", {})
    if key not in cache:
        def ask(sig):
            try:
                return bytes.fromhex(nf.rpc("eth_call", [{"to": address, "data": "0x" + nf.sel(sig)}, hex(block)])[2:])
            except RuntimeError:
                return b""
        dec, sym = ask("decimals()"), ask("symbol()")
        try:
            name = decode(["string"], sym)[0]
        except Exception:
            name = sym[:32].rstrip(b"\0").decode("utf-8", "replace")  # an old token answers bytes32 (MKR)
        cache[key] = (name.strip().lower(), int.from_bytes(dec[:32], "big")) if len(dec) == 32 and int.from_bytes(dec, "big") <= 77 else None
    return cache[key]


def decimals_for(address: str, fn: str, block: int, unit: str, ctx: dict) -> int | None:
    """The decimals of UNIT for a value FN reads from ADDRESS: 18 for ETH; else the token's, when ADDRESS has UNIT for
    its symbol or, but for a token's own totalSupply, balanceOf and allowance, the token behind it does (asset(),
    token(), underlying(): a vault, a wrapper). None when neither has."""
    t = token_of(address, block, ctx)
    if unit in ("eth", "ether"):
        return None if t else 18  # what a token answers is in its own units
    if t and t[0] == unit:
        return t[1]
    if t and fn in ("totalSupply", "balanceOf", "allowance"):
        return None
    behind = ctx.setdefault("behind", {})
    if (address.lower(), block) not in behind:
        found = []
        for sig in ("asset()", "token()", "underlying()"):
            try:
                raw = bytes.fromhex(nf.rpc("eth_call", [{"to": address, "data": "0x" + nf.sel(sig)}, hex(block)])[2:])
            except RuntimeError:
                continue
            if len(raw) == 32 and int.from_bytes(raw[:12], "big") == 0 and int.from_bytes(raw, "big"):
                found.append("0x" + raw[12:].hex())
        behind[(address.lower(), block)] = found
    for at in behind[(address.lower(), block)]:
        t = token_of(at, block, ctx)
        if t and t[0] == unit:
            return t[1]
    return None


def amount_rows(head: dict, body: str, ctx: dict) -> list[tuple[str, str, str]]:
    """Every token amount the card states, in a check's `says` and in the parts of the card its `for` names, against
    the raw `is` of its `call` checks scaled by the token's decimals (read at the block). An amount whose unit is not
    ETH or the symbol of a token a check reads (units, gas, blocks, shares) is not compared."""
    _, secs = build.section_texts(body)
    secs = dict(secs)
    parts = {"what": secs.get("What happens", "")}
    for i, b in enumerate(re.findall(r"^- (.+)$", secs.get("Evidence", ""), re.M), 1):
        parts[f"evidence-{i}"] = b
    amounts = []  # (check, value, unit)
    named = set()
    for c in head.get("checks") or []:
        if "call" not in c or "fn" not in c or c.get("is") is None or truth(c.get("reverts")) or c.get("reverts_with") is not None:
            continue
        fn, _, outs = split_fn(str(c["fn"]))
        if fn == "decimals" or not outs or not re.fullmatch(r"\(uint\d*\)", outs.replace(" ", "")):
            continue
        wanted = {u for *_, u, _ in stated_amounts(str(c.get("says") or ""))}
        for part in c.get("for") or []:
            if part in parts:
                named.add(part)
                wanted |= {u for *_, u, _ in stated_amounts(parts[part])}
        for unit in sorted(wanted):
            dec = decimals_for(hexaddr(c["call"]), fn, c.get("at") or head["block"], unit, ctx)
            if dec is not None:
                amounts.append((c, Fraction(to_int(c["is"]), 10 ** dec), unit, dec))
    out = []

    def precise(written: str) -> bool:
        """Written to three significant digits or more (105,620.33, 1.0562e8; not 1,000 or 0.5): a round amount is
        often a part, a difference or a cap, and matches some power of ten of nearly anything."""
        whole, frac = AMOUNT.match(written).group(1, 2)
        digits = (whole.replace(",", "") + (frac or "")).lstrip("0") if frac else whole.replace(",", "").strip("0")
        return len(digits) >= 3

    def slip(v: Fraction, stated: Fraction, ulp: Fraction, q: str) -> bool:
        """The amount's digits are the value's at another power of ten: the decimals got wrong."""
        if not v or q in ("over", "more than", "above", "at least", "under", "less than", "below", "up to"):
            return False
        return any(amount_fits(v * Fraction(10) ** k, stated, ulp, q) for k in range(-30, 31) if k)

    def judge(where: str, text: str, mine: list, own: bool) -> None:
        found = stated_amounts(text)
        for stated, ulp, q, unit, written in found:
            vals = [(v, c, d) for c, v, u, d in mine if u == unit]
            if not vals:
                continue
            if any(amount_fits(v, stated, ulp, q) for v, _, _ in vals):
                fits = True
            elif not precise(written):
                continue
            elif own and sum(u == unit for *_, u, _ in found) == 1:
                fits = False  # a check's `says` that states one amount in its unit states the value it reads
            elif any(slip(v, stated, ulp, q) for v, _, _ in vals):
                fits = False
            else:
                continue  # another amount: a price, a cap, a deposit no check reads
            shown = "; ".join(f"check {c.get('id')} reads {float(v):,.{2 if v >= 1 else 8}f} ({c['is']} at {d} decimals)" for v, c, d in vals)
            out.append((f"amount in {where}", OK if fits else FAIL, f"{(q + ' ') if q else ''}{written.strip().rstrip('.,;:)')}: {shown}"[:240]))

    for c in head.get("checks") or []:
        judge(f"check {c.get('id')} says", str(c.get("says") or ""), [a for a in amounts if a[0] is c], True)
    for part in sorted(named):
        judge(part, parts[part], amounts, False)
    return out


def before_deposits(head: dict, text: str) -> bool:
    """Whether a confirmed card may keep a value.usd without deposits: its claims, as they are now, were checked before
    DEPOSITS_FROM, or none of its reviews records a check (a card confirmed before stamps existed)."""
    import verify_card  # imports this module
    stamps = [r for r in head.get("reviews") or [] if r.get("claims")]
    now = verify_card.recorded(text) | verify_card.recorded(text, False) if stamps else set()
    return head.get("status") in ("confirmed", "reproduced") and (
        not stamps or any(str(r["claims"]) in now and str(r.get("date")) < DEPOSITS_FROM for r in stamps))


def check_facts(head: dict, ctx: dict, text: str = "") -> list[tuple[str, str, str]]:
    c, block = head.get("contract") or {}, head.get("block")
    valuer = None
    if ctx.get("value"):
        valuer = ctx.setdefault("valuers", {}).get(block) or ctx["valuers"].setdefault(block, nf.Value(hex(block), nf.block_time(block)[1]))
    names, outage = ctx.get("names", True), None
    try:
        f, _ = nf.read_facts(c["address"], block, names=names, valuer=valuer if (c.get("copies") or 1) == 1 else None)
    except nf.VerificationOutage as e:  # name and code could not be read: the other facts still can (#1861)
        outage = e
        f, _ = nf.read_facts(c["address"], block, names=False, valuer=valuer if (c.get("copies") or 1) == 1 else None)
    if not f["code_bytes"]:
        return [("code at the block", FAIL, "the address has no code")]
    out = [("code at the block", OK, f"{f['code_bytes']:,} bytes")]

    def same(what, file_value, tool_value):
        fv, tv = ("" if file_value in (None, "none") else str(file_value).lower()), (tool_value or "").lower()
        backed = [k["id"] for k in head.get("checks") or [] if what in (k.get("for") or [])]
        if fv == tv:
            out.append((f"contract.{what}", OK, tv or "empty"))
        elif backed:
            out.append((f"contract.{what}", OK, f"file {fv or 'empty'}, tool {tv or 'empty'}; backed by check {', '.join(backed)}"))
        else:
            out.append((f"contract.{what}", FAIL, f"file {fv or 'empty'}, tool {tv or 'empty'}, and no check is marked `for: [{what}]`"))

    same("proxy_of", c.get("proxy_of"), f["proxy_of"])
    same("upgradeable", c.get("upgradeable"), f["upgradeable"])
    same("admin", c.get("admin"), f["admin"])
    # a `not verified` that rests on Etherscan or Routescan alone (both Blockscout APIs down) settles a bytecode card,
    # but cannot refute a `verified` one: some code only Blockscout has the source of (new_finding.SECOND_ONLY)
    second = "could not run: Blockscout gave no answer and only Etherscan or Routescan says the code is not verified, which cannot refute a `verified` card"
    claimed = c.get("code") == "verified"
    # A checked custom-slot implementation takes precedence over the tool's proxy or shell reading (#661, #2071).
    stated = str(c.get("proxy_of") or "").lower()
    at = stated if stated and stated != (f["proxy_of"] or "").lower() and any(
        "proxy_of" in (k.get("for") or []) for k in head.get("checks") or []) else ""
    if names and outage:  # a site did not answer: not a FAIL on the facts, a read the gate tries again
        out += [(f"contract.{w}", FAIL, f"could not run: {outage}") for w in ("name", "code")]
    elif names and not at and claimed and not f["verified"] and str(
            f["proxy_of"] or f.get("delegation") or c.get("address") or "").lower() in nf.SECOND_ONLY:  # the code that runs
        out += [(f"contract.{w}", FAIL, second) for w in ("name", "code")]
    elif names:
        same("name", c.get("name"), f["name"])
        try:
            verified = nf.verification(at)[0] if at else bool(f["verified"])
            if claimed and not verified and at in nf.SECOND_ONLY:
                out.append(("contract.code", FAIL, f"{second} (at {at})"))
            else:
                # A linked decompilation remains evidence even when a site also publishes verified source (#2055).
                compatible = c.get("code") == "decompiled" or claimed == verified
                runs = (at or f["proxy_of"] or f.get("delegation") or c.get("address") or "").lower()
                site = nf.ANSWERED.get(runs, "Sourcify, Blockscout, Etherscan or Routescan")
                twin = nf.TWINS.get(runs)
                out.append(("contract.code", OK if compatible else FAIL,
                            f"file {c.get('code')}, {'verified' if verified else 'not verified'} on {site}{f' at {at}' if at else ''}"
                            + (f"; Etherscan shows only a Similar Match of {twin}" if twin and not verified else "")))
        except nf.VerificationOutage as e:
            out.append(("contract.code", FAIL, f"could not run: {e}"))
    usd = (head.get("value") or {}).get("usd")
    if ctx.get("value") and usd is not None and (head.get("value") or {}).get("basis") == "held":
        if (c.get("copies") or 1) > 1:
            out.append(("value.usd", SKIP, f"covers {c['copies']} copies: the study's data"))
        elif f["value_usd"] is None:
            out.append(("value.usd", SKIP, "the price feed did not answer at the block"))
        else:
            close = lambda tool: abs(usd - tool) <= max(5, 0.01 * max(usd, tool))  # noqa: E731
            # what the tool gave before each of its three extensions, and whether this card may keep that number
            was = list(zip(f["was_usd"], ("Aave v4, Compound v3 and the tokens added with them", "Morpho", "deposits"),
                           (block <= LENDERS_AFTER, block <= MORPHO_AFTER, before_deposits(head, text))))
            full = close(f["value_usd"])
            kept = next((k for k, (number, _, may) in enumerate(was) if may and close(number)), None)
            steps, last = "", f["value_usd"]
            for number, what, _ in was:
                steps, last = steps + (f" (${number:,} also without {what})" if number != last else ""), number
            out.append(("value.usd", OK if full or kept is not None else FAIL,
                        f"file ${usd:,}, tool ${f['value_usd']:,}" + steps.replace(" also", "", 1)))
            lacks = was[:min(kept, 1) + 1] if kept is not None else []  # no warning of deposits (#6905)
            if lacks and not full and (missing := f["value_usd"] - lacks[-1][0]):
                left = " and ".join(what for before, (number, what, _) in zip([f["value_usd"], *f["was_usd"]], lacks) if number != before)
                out.append(("value.usd", WARN, f"${missing:,} on {left} is not in the card's number: the card's text should name it"))
    return out


def verify_file(path: Path, ctx: dict) -> list[tuple[str, str, str]]:
    head, body = build.split(path, p := build.Problems())
    if head is None:
        return [("format", FAIL, p[0].split(": ", 1)[1] if p else "no YAML header")]
    if head.get("format") != 2:
        return [("format", FAIL, "not a format 2 finding")]
    if not isinstance(head.get("block"), int) or not isinstance((head.get("contract") or {}).get("address"), str):
        return [("header", FAIL, "needs block and contract.address")]
    out = [] if ctx.get("no_facts") or ctx.get("no_node") else check_facts(head, ctx, path.read_text())
    for c in head.get("checks") or []:
        if (ctx.get("no_node") and build.check_shape(c) is None  # a malformed check fails without a node too (run_check)
                and next(k for k in build.CHECK_KINDS if k in c) not in ("source", "ref")):
            out.append((f"check {c.get('id')} ({c.get('says')})", SKIP, "not run: no node (the gate re-runs it)"))
            continue
        try:
            status, found = run_check(c, head["block"], ctx)
        except Exception as e:  # a check that cannot run has not passed
            # the check itself is wrong (a signature that does not parse, arguments that do not fit): asking again changes nothing
            wrong = isinstance(e, (KeyError, TypeError, IndexError, AttributeError, ValueError)) and not isinstance(e, json.JSONDecodeError)
            status, found = FAIL, f"{'the check is malformed' if wrong else 'could not run'}: {type(e).__name__}: {str(e)[:100]}"
        out.append((f"check {c.get('id')} ({c.get('says')})", status, found))
    if not ctx.get("no_node"):
        try:
            out += amount_rows(head, body, ctx)
        except Exception as e:  # a read that failed has checked nothing
            out.append(("stated amounts", FAIL, f"could not run: {type(e).__name__}: {str(e)[:100]}"))
    return out


# The runtime code solc 0.8.24 (optimizer on, 200 runs, cancun) gives a contract whose one function returns
# OpenZeppelin 5.6.0's SignatureChecker.isValidSignatureNow, the build of 0xcd462fb01e6b8333f77a19765ede930adf95e3e8:
# it holds ERC-1271's selector only as 0x0b135d3f shifted left, never as the bytes 1626ba7e.
OZ56_SIGNATURE_CHECKER = (
    "608060405234801561000f575f80fd5b5060043610610029575f3560e01c806397870aeb1461002d575b5f80fd5b61004061003b36600461"
    "0273565b610054565b604051901515815260200160405180910390f35b5f610095858585858080601f016020809104026020016040519081"
    "0160405280939291908181526020018383808284375f9201919091525061009e92505050565b95945050505050565b5f836001600160a01b"
    "03163b5f036100fc575f806100bc8585610111565b5090925090505f8160038111156100d5576100d5610300565b1480156100f357508560"
    "01600160a01b0316826001600160a01b0316145b9250505061010a565b61010784848461015a565b90505b9392505050565b5f805f835160"
    "4103610148576020840151604085015160608601515f1a61013a888285856101ab565b955095509550505050610153565b505081515f9150"
    "6002905b9250925092565b805160408051630b135d3f60e11b8082526004820186905260248201929092525f92906020820185604483015e"
    "60205f60648401838a5afa9050825f5114601f3d1116811693505050509392505050565b5f80807f7fffffffffffffffffffffffffffffff"
    "5d576e7357a4501ddfe92f46681b20a08411156101e457505f91506003905082610269565b604080515f808252602082018084528a905260"
    "ff891692820192909252606081018790526080810186905260019060a0016020604051602081039080840390855afa158015610235573d5f"
    "803e3d5ffd5b5050604051601f1901519150506001600160a01b03811661026057505f925060019150829050610269565b92505f91508190"
    "505b9450945094915050565b5f805f8060608587031215610286575f80fd5b84356001600160a01b038116811461029c575f80fd5b935060"
    "208501359250604085013567ffffffffffffffff808211156102bf575f80fd5b818701915087601f8301126102d2575f80fd5b8135818111"
    "156102e0575f80fd5b8860208285010111156102f1575f80fd5b95989497505060200194505050565b634e487b7160e01b5f526021600452"
    "60245ffdfea2646970667358221220c98f183e1184095dcfd76fcf7c0591bafa8f826b21af09607be500f913d426ee64736f6c6343000818"
    "0033"
)


def selftest() -> int:
    """The stated-amount check on made-up cards, and the ERC-1271 selector checks on compiled code, with the node's
    answers stubbed: a right card passes, a wrong one fails."""
    tok, vault, multicall, usdc = "0x" + "11" * 20, "0x" + "22" * 20, "0x" + "33" * 20, "0x" + "44" * 20
    word = lambda n: "0x" + "%064x" % n
    text = lambda s: "0x" + encode(["string"], [s]).hex()
    answers = {(tok, "decimals()"): word(6), (tok, "symbol()"): text("anyUSDC"), (usdc, "decimals()"): word(6),
               (usdc, "symbol()"): text("USDC"), (vault, "decimals()"): word(18), (vault, "symbol()"): text("vUSDC"),
               (vault, "asset()"): word(int(usdc, 16))}
    sigs = {nf.sel(s): s for s in ("decimals()", "symbol()", "asset()", "token()", "underlying()")}

    def rpc(method, params):
        hit = answers.get((params[0]["to"].lower(), sigs.get(params[0]["data"][2:10])))
        if hit is None:
            raise RuntimeError("execution reverted")
        return hit

    def rows(says: str, what: str, call=tok, fn="totalSupply()(uint256)", raw="105620327090143"):
        head = {"block": 1, "checks": [{"id": "x", "call": call, "fn": fn, "is": raw, "says": says, "for": ["what"]}]}
        return [(w, s) for w, s, _ in amount_rows(head, f"## What happens\n\n{what}\n\n## Evidence\n\n- a\n", {})]

    old, nf.rpc = nf.rpc, rpc
    key = os.environ.pop("ETHERSCAN_API_KEY", None)  # the stubs below answer as Sourcify, Blockscout and Routescan
    wrong = []
    try:
        cases = [  # (says, what, other check fields, the statuses expected)
            ("105,620,327.09 anyUSDC are outstanding", "105,620,327 anyUSDC are outstanding.", {}, [OK, OK]),
            ("105,620.33 anyUSDC are outstanding", "105,620.33 anyUSDC are outstanding.", {}, [FAIL, FAIL]),  # #1432
            ("105.62 million anyUSDC", "about 105.6 million anyUSDC and 1.0562e8 anyUSDC", {}, [OK, OK, OK]),
            ("105,620,328.09 anyUSDC", "", {}, [FAIL]),  # one digit off
            ("105620327090143 units of anyUSDC", "a wait of 100,000 blocks and 21,000 gas", {}, []),
            ("105620327090143 anyUSDC base units", "", {}, []),
            ("the vault counts 3.76 USDC", "It counts 3.76 USDC.", {"call": vault, "fn": "totalAssets()(uint256)", "raw": "3760000"}, [OK, OK]),
            ("the vault counts 3,760,000 USDC", "", {"call": vault, "fn": "totalAssets()(uint256)", "raw": "3760000"}, [FAIL]),
            ("the lotto holds 0.28655 ETH", "A ticket costs 0.02 ETH; the lotto holds 0.28655 ETH.",
             {"call": multicall, "fn": "getEthBalance(address)(uint256)", "raw": "286550000000000000"}, [OK, OK]),
            ("", "It holds 286.55 ETH.", {"call": multicall, "fn": "getEthBalance(address)(uint256)", "raw": "286550000000000000"}, [FAIL]),
            ("over 100 million anyUSDC are outstanding", "", {}, [OK]),
            ("over 105,000 anyUSDC are outstanding", "", {}, [FAIL]),  # a thousand times more is not "over"
            ("the last mint added 5,000 anyUSDC", "A cap of 100,000 anyUSDC.", {}, []),  # round: a part, a cap
            ("after it: +1,234.56 anyUSDC, and 2,345.67 anyUSDC more", "", {}, []),  # changes
        ]
        for says, what, more, want in cases:
            got = [s for _, s in rows(says, what, **more)]
            if got != want:
                wrong.append(f"{says!r} / {what!r}: {got}, expected {want}")
        # the ERC-1271 selector in code: OpenZeppelin 5.6's shifted form counts as present, like the plain bytes (#1650)
        codes = {tok: OZ56_SIGNATURE_CHECKER, vault: "63" + "1626ba7e" + "14", usdc: "6080604052"}
        nf.rpc = lambda method, params: "0x" + codes[params[0]]
        for at, want in ((tok, FAIL), (vault, FAIL), (usdc, OK)):
            for c in ({"bytecode": at, "has": "1626ba7e", "absent": True},
                      {"selector": at, "fn": "isValidSignature(bytes32,bytes)(bytes4)", "absent": True}):
                got = run_check(c, 1, {})[0]
                if got != want:
                    wrong.append(f"{c}: {got}, expected {want}")
        # the plain selector bytes outside a PUSH4 operand (PUSH32 data, across a byte boundary) are no selector (#1668)
        for stray in ("7f1626ba7e" + "00" * 28, "61a1626ba7e000"):
            nf.rpc = lambda method, params, stray=stray: "0x" + stray
            c = {"selector": usdc, "fn": "isValidSignature(bytes32,bytes)(bytes4)", "absent": True}
            got = run_check(c, 1, {})[0]
            if got != OK:
                wrong.append(f"stray bytes {stray[:14]}: selector absent is {got}, expected {OK}")
        # bytecode checks on code that has 0x6080 and lacks the ERC-1271 selector: a malformed check fails (#1648)
        nf.rpc = lambda method, params: "0x6080604052"
        for more, want in [({"has": "1626ba7e", "absent": True}, OK), ({"has": "6080", "absent": True}, FAIL),
                           ({"has": "6080"}, OK), ({"has": "6080", "absent": "0x1626ba7e"}, FAIL), ({"has": "1626ba7e", "absent": "true"}, OK),
                           ({"has": "6080", "absent": ["0x1626ba7e"]}, FAIL), ({"has": "6080", "absnt": True}, FAIL)]:
            got = run_check({"id": "x", "bytecode": tok, **more, "says": "the code has no ERC-1271 selector", "for": ["what"]}, 1, {})[0]
            if got != want:
                wrong.append(f"bytecode check {more}: {got}, expected {want}")
        # a call check's `override` reaches the node as eth_call's third parameter, and without one the call has two (#1730)
        seen: list = []

        def rpc_seen(method, params):
            seen.append((method, params))
            return word(2)
        nf.rpc = rpc_seen
        stub = {"0x" + "55" * 20: {"code": "0x6000"}}
        for more, n in (({"override": stub}, 3), ({}, 2)):
            seen.clear()
            got = run_check({"id": "x", "call": vault, "fn": "rate()(uint256)", "is": 2, "says": "the rate", "for": ["what"], **more}, 1, {})[0]
            if got != OK or [m for m, _ in seen] != ["eth_call"] or len(seen[0][1]) != n or (n == 3 and seen[0][1][2] != stub):
                wrong.append(f"call check {more}: {got}, request {seen}, expected {n} parameters ending in the override")
        # `value` reaches the node as the wei the call sends, only with a `from` that pays it
        payer = "0x" + "66" * 20
        for more, want, sent in (({"from": payer, "value": 10**18}, OK, "0xde0b6b3a7640000"), ({"from": payer}, OK, None), ({"value": 1}, FAIL, None),
                                 ({"from": payer, "value": "1 ether"}, FAIL, None)):
            seen.clear()
            got = run_check({"id": "x", "call": vault, "fn": "rate()(uint256)", "is": 2, "says": "the rate", "for": ["what"], **more}, 1, {})[0]
            if got != want or (seen[0][1][0].get("value") if seen else None) != sent:
                wrong.append(f"call check {more}: {got}, request {seen}, expected {want} with value {sent}")
        got = run_check({"id": "x", "call": vault, "fn": "rate()(uint256)", "is": 2, "says": "the rate", "for": ["what"],
                         "override": {"0x" + "55" * 20: {"code": "6000"}}}, 1, {})[0]
        if got != FAIL:  # malformed (the code is not 0x hex): fails before any request
            wrong.append(f"a malformed override: {got}, expected {FAIL}")
    finally:
        nf.rpc = old
    wrong += selftest_replays()
    wrong += selftest_sources()
    wrong += selftest_verification()
    wrong += selftest_routescan()
    wrong += selftest_challenge()
    wrong += selftest_twin()
    wrong += selftest_deposits()
    if key is not None:
        os.environ["ETHERSCAN_API_KEY"] = key
    print("\n".join(wrong) if wrong else "verify selftest passed")
    return 1 if wrong else 0


def selftest_replays() -> list[str]:
    """The default replay record: the study's file plus the runs of the shipped dossiers (#2322)."""
    global REPLAYS_DEFAULT, DOSSIERS
    tx = lambda n: "0x" + "%064x" % n
    run = lambda ok, **kw: {"today": {"ok": True, "as_receipt": True, **kw}, "eip8151": {"ok": ok}, "eip8151_more_gas": {"ok": None}}
    dossier = lambda *replays: {"key": "k", "value": {"scan": {"families": {"f": {"replays": list(replays)}}}}}
    lines = [dossier({"tx": tx(1), "runs": run(False)}, {"tx": tx(2).upper().replace("0X", "0x"), "runs": run(True)},
                     {"tx": tx(3), "runs": run(False, as_receipt=False)}, {"tx": tx(4), "runs": {"eip8151": {"ok": False}}}),
             {"key": "j", "value": {"scan": {"families": {}}}}]
    d = Path(tempfile.mkdtemp(prefix="pq-verify-replays-"))
    old = REPLAYS_DEFAULT, DOSSIERS
    try:
        (d / "replays.tsv").write_text(f"tx\trun\tok\tengine\n{tx(2)}\teip8151\tfalse\tx\n{tx(5)}\teip8151\ttrue\tx\n")
        (d / "other.tsv").write_text((d / "replays.tsv").read_text())
        with gzip.open(d / "dossiers.jsonl.gz", "wt") as f:
            f.write("\n".join(json.dumps(x) for x in lines) + "\n")
        REPLAYS_DEFAULT, DOSSIERS = d / "replays.tsv", d / "dossiers.jsonl.gz"
        got, other = load_replays(REPLAYS_DEFAULT), load_replays(d / "other.tsv")
    finally:
        REPLAYS_DEFAULT, DOSSIERS = old
        shutil.rmtree(d, ignore_errors=True)
    wrong = []
    if got.get(tx(1)) != {"today": True, "eip8151": False}:
        wrong.append(f"selftest: a run only a dossier holds: {got.get(tx(1))}, expected its runs")
    if got.get(tx(2)) != {"today": True, "eip8151": False}:
        wrong.append(f"selftest: a run both hold: {got.get(tx(2))}, expected the study's record to win (eip8151 false) and the dossier's other runs kept")
    if tx(3) in got:
        wrong.append("selftest: a dossier replay whose unmodified run did not reproduce the receipt must not count")
    if got.get(tx(4)) is not None:
        wrong.append(f"selftest: a dossier replay with no unmodified run must not count: {got.get(tx(4))}")
    if got.get(tx(5)) != {"eip8151": True}:
        wrong.append(f"selftest: a run only the study's record holds: {got.get(tx(5))}")
    if tx(1) in other:
        wrong.append("selftest: --replays names the record itself: the dossiers are read only into the default record")
    return wrong


def selftest_sources() -> list[str]:
    """Source checks with Sourcify and Blockscout stubbed: a site that fails once and then answers passes the check, a
    site that keeps failing is a check that could not run, a contract both sites say is not verified fails, and one
    run asks for an address's source once."""
    import tempfile
    flaky, down, plain = "0x" + "a1" * 20, "0x" + "a2" * 20, "0x" + "a3" * 20
    asked: list[str] = []

    def http_get(url):
        asked.append(url)
        if flaky in url:  # the lead's flake: a rate limit on the first try, the source on the next
            if "sourcify" in url and sum(flaky in u and "sourcify" in u for u in asked) == 1:
                return 429, None
            return (200, {"sources": {"src/W.sol": {"content": "a\nrequire(ok);\nb"}}}) if "sourcify" in url else (503, None)
        if down in url:  # both sites down
            return (502, None) if "sourcify" in url else (503, None)
        if "routescan" in url:
            return 200, {"status": "1", "result": [{"ContractName": "", "SourceCode": ""}]}
        return (404, None) if "sourcify" in url else (200, {"creation_status": "success", "deployed_bytecode": "0x00"})

    def rows(address: str, n: int = 1) -> list[tuple[str, str]]:
        checks = "".join(f"- id: s{i}\n  source: \"{address}\"\n  file: W.sol\n  line: 2\n  has: require(ok);\n  says: x\n"
                         for i in range(n))
        with tempfile.TemporaryDirectory() as d:
            f = Path(d) / "card.md"
            f.write_text(f"---\nformat: 2\nblock: 1\ncontract:\n  address: \"{address}\"\nchecks:\n{checks}---\n\n## What happens\n\nx\n")
            return [(s, why) for _, s, why in verify_file(f, {"no_node": True})]

    farm = "0x" + "a4" * 20

    def renamed(files: dict[str, str], sourcify: bool = False):
        """Sourcify rate-limited (or the site that answers), and FILES under the names the fallback gives them."""
        def get(url):
            if "sourcify" in url:
                return (200, {"sources": {k: {"content": v} for k, v in files.items()}}) if sourcify else (429, None)
            (path, text), *more = files.items()
            return 200, {"is_verified": True, "name": "FarmProRata", "file_path": path, "source_code": text,
                         "additional_sources": [{"file_path": k, "source_code": v} for k, v in more]}
        return get

    old, old_sleep = nf.http_get, time.sleep
    nf.http_get, time.sleep = http_get, lambda _: None
    wrong = []
    try:
        check = {"source": farm, "file": "browser/staking14.sol", "line": 2, "has": "require(ok);"}
        good, bad = "a\nrequire(ok);\nb", "a\nb\nrequire(ok);"
        for files, sourcify, expected in (
                ({"FarmProRata.sol": good}, False, OK),  # the fallback's only file, under another name (#5513)
                ({"FarmProRata.sol": bad}, False, FAIL),  # it does not hold the line there
                ({"contracts/staking14.sol": good, "Other.sol": bad}, False, OK),  # the path's last part
                ({"Other.sol": good, "Third.sol": good}, False, FAIL),  # no file the check names
                ({"FarmProRata.sol": good}, True, FAIL)):  # Sourcify keeps the original names: a wrong one is an error
            nf.http_get = renamed(files, sourcify)
            _SOURCES.clear()
            got = run_check(check, 1, {})
            if got[0] != expected:
                wrong.append(f"selftest: {check['file']} against {list(files)} from {'Sourcify' if sourcify else 'a fallback'}: {got}, expected {expected}")
        nf.http_get = http_get
        got = rows(flaky, 3)
        if [s for s, _ in got] != [OK, OK, OK]:
            wrong.append(f"selftest: a source fetch that fails once and then answers: {got}, expected three ok")
        if sum("sourcify" in u for u in asked) != 2:
            wrong.append(f"selftest: three checks of one address in one run asked Sourcify {sum('sourcify' in u for u in asked)} times, expected 2 (a failure, then the answer)")
        got = rows(down)
        if len(got) != 1 or got[0][0] != FAIL or not got[0][1].startswith("could not run"):
            wrong.append(f"selftest: a source fetch that keeps failing: {got}, expected one FAIL that could not run")
        got = rows(plain)
        if got != [(FAIL, "no verified source on Sourcify, Blockscout and Routescan")]:
            wrong.append(f"selftest: a contract that is not verified: {got}, expected FAIL, no verified source")
    finally:
        nf.http_get, time.sleep = old, old_sleep
    return wrong


def selftest_verification() -> list[str]:
    """Name and code facts through outages, negative answers and Routescan-only verification (#1861, #2036, #2055)."""
    flaky, plain, down = "0x" + "b1" * 20, "0x" + "b2" * 20, "0x" + "b3" * 20
    rno, ryes, rdown, v1yes = "0x" + "b4" * 20, "0x" + "b5" * 20, "0x" + "b6" * 20, "0x" + "b7" * 20
    asked: list[str] = []

    def http_get(url):
        asked.append(url)
        site = "sourcify" if "sourcify" in url else "routescan" if "routescan" in url else "blockscout"
        if flaky in url:  # the 2026-12-11 flake: a timeout at each site, then the answer
            if sum(flaky in u and url.split("/")[2] in u for u in asked) == 1:
                raise TimeoutError("timed out")
            return (404, {"match": None}) if site == "sourcify" else (200, {"is_verified": True, "name": "RubiToken"})
        if down in url:  # Sourcify and Blockscout down
            return (503, None)
        if v1yes in url:  # Blockscout's v2 API 500s, its v1 API shows the source, Routescan has none
            if site == "blockscout":
                return (200, {"status": "1", "message": "OK", "result": [{"ContractName": "RubiToken", "SourceCode": "contract RubiToken {}"}]}) \
                    if "module=contract" in url else (500, None)
            return (404, {"match": None}) if site == "sourcify" else (
                200, {"status": "1", "message": "OK", "result": [{"ContractName": "", "SourceCode": ""}]})
        if rno in url:  # the outage: both Blockscout APIs 500, Routescan answers that it is not verified
            if site == "blockscout":
                return (500, None)
            return (404, {"match": None}) if site == "sourcify" else (
                200, {"status": "1", "message": "OK", "result": [{"ContractName": "", "SourceCode": "",
                                                                  "ABI": "Contract source code not verified"}]})
        if ryes in url:  # Blockscout 500s and Routescan has the source: a positive answer
            if site == "blockscout":
                return (500, None)
            return (404, {"match": None}) if site == "sourcify" else (
                200, {"status": "1", "message": "OK", "result": [{"ContractName": "Coin", "SourceCode": "contract Coin {}"}]})
        if rdown in url:  # Blockscout 500s and Routescan down too: nothing settles it
            return (404, {"match": None}) if site == "sourcify" else (500, None)
        if site == "routescan":
            return 200, {"status": "1", "result": [{"ContractName": "", "SourceCode": ""}]}
        return (404, {"match": None}) if site == "sourcify" else (200, {"creation_status": "success"})

    def read_facts(address, block, names=True, valuer=None):
        ok, name = nf.verification(address) if names else (False, "")
        return {"code_bytes": 100, "proxy_of": None, "upgradeable": "no", "admin": "", "verified": ok, "name": name}, []

    def facts(address: str, code: str = "verified", implementation: str = "") -> list[tuple[str, str, str]]:
        head = {"block": 1, "contract": {"address": address, "name": "RubiToken", "upgradeable": "no", "admin": "",
                                         "code": code}, "checks": []}
        if implementation:
            head["contract"]["proxy_of"] = implementation
            head["checks"] = [{"id": "custom-slot", "for": ["proxy_of", "name"]}]
        try:
            return [r for r in check_facts(head, {"names": True}) if r[0] in ("contract.name", "contract.code")]
        except Exception as e:  # noqa: BLE001 - a selftest reports, it does not crash
            return [("raised", FAIL, f"{type(e).__name__}: {e}")]

    old = nf.http_get, nf.read_facts, time.sleep
    nf.http_get, nf.read_facts, time.sleep = http_get, read_facts, lambda _: None
    wrong = []
    try:
        got = facts(flaky)
        if [s for _, s, _ in got] != [OK, OK]:
            wrong.append(f"selftest: both sites time out once, then answer verified: {got}, expected name and code ok")
        got = facts(plain)
        if [(w, s) for w, s, _ in got] != [("contract.name", FAIL), ("contract.code", FAIL)] or any(
                x.startswith("could not run") for _, _, x in got):
            wrong.append(f"selftest: both sites answer not verified: {got}, expected name and code FAIL on the facts")
        got = facts(rno, "bytecode")
        if [(w, s) for w, s, _ in got] != [("contract.name", FAIL), ("contract.code", OK)]:
            wrong.append(f"selftest: Blockscout 500 and Routescan not verified: {got}, expected the code fact ok on a bytecode card")
        got = facts(rno)
        if len(got) != 2 or any(s != FAIL or not x.startswith("could not run") for _, s, x in got):
            wrong.append(f"selftest: both Blockscout APIs 500 and Routescan not verified: {got}, expected a verified card's "
                         "name and code that could not run (Routescan cannot refute what Blockscout alone may show)")
        got = facts(v1yes)
        if [s for _, s, _ in got] != [OK, OK]:
            wrong.append(f"selftest: Blockscout's v2 API 500s and its v1 API shows the source: {got}, expected name and code ok")
        got = facts(ryes)
        if [(w, s) for w, s, _ in got] != [("contract.name", FAIL), ("contract.code", OK)]:
            wrong.append(f"selftest: Routescan Coin: {got}, expected a name mismatch and verified code")
        got = facts(ryes, "bytecode")
        if [(w, s) for w, s, _ in got] != [("contract.name", FAIL), ("contract.code", FAIL)]:
            wrong.append(f"selftest: Routescan source must reject a bytecode card: {got}")
        for address in (ryes, plain):
            got = [r for r in facts(address, "decompiled") if r[0] == "contract.code"]
            if len(got) != 1 or got[0][1] != OK:
                wrong.append(f"selftest: a linked decompilation is compatible with either verification answer: {got}")
        got = facts(rdown)
        if len(got) != 2 or any(s != FAIL or not x.startswith("could not run") for _, s, x in got):
            wrong.append(f"selftest: all three sites failing: {got}, expected name and code that could not run")
        got = facts(down)
        if len(got) != 2 or any(s != FAIL or not x.startswith("could not run") for _, s, x in got):
            wrong.append(f"selftest: Sourcify and Blockscout keep failing: {got}, expected name and code that could not run")
        for shell, implementation, expected, unsettled in (
            (rno, ryes, OK, False),  # An unverified shell must not hide the checked implementation's source.
            (ryes, rno, FAIL, True),  # Only the custom implementation's SECOND_ONLY state controls a retry.
            (ryes, plain, FAIL, False),  # A verified shell cannot rescue an explicitly unverified implementation.
        ):
            got = [r for r in facts(shell, implementation=implementation) if r[0] == "contract.code"]
            if len(got) != 1 or got[0][1] != expected or got[0][2].startswith("could not run") != unsettled:
                wrong.append(f"selftest: custom implementation {implementation} through {shell}: {got}")
    finally:
        nf.http_get, nf.read_facts, time.sleep = old
    return wrong


def selftest_deposits() -> list[str]:
    """`--value` on a holder of $10,000 and a further $9,000 on deposit, $3,000 of it on Morpho and $4,000 on Aave v4. A confirmed card may keep
    the number without deposits when its claims were checked before DEPOSITS_FROM or it has no stamp; a later note takes
    nothing away. A card whose claims changed and were checked again may not, nor may a candidate. Any card read at a block up to
    LENDERS_AFTER may keep the number without Aave v4, and up to MORPHO_AFTER the one also without Morpho. Each is warned of
    what it lacks. A wrong number fails on every card."""
    import verify_card
    old, wrong = nf.read_facts, []
    nf.read_facts = lambda *a, **k: ({"code_bytes": 1, "proxy_of": None, "upgradeable": "no", "admin": "none",
                                      "value_usd": 19001, "was_usd": [15001, 12001, 10000]}, [])  # rounded apart

    def card(status: str, usd: int, title: str, reviews: str = "", block: int = 1) -> str:
        return (f"---\nstatus: {status}\ntitle: {title}\nblock: {block}\ncontract:\n  address: '0x{'a1' * 20}'\nvalue:\n  usd: {usd}\n"
                f"  basis: held\nreviews:{reviews or ' []'}\n---\n\n## What happens\n\na\n")

    def stamp(date: str, *of: str) -> str:
        return f"\n- verdict: confirmed\n  date: {date}" + "".join(f"\n  claims: {verify_card.claims(c)}" for c in of)

    before, since = "2026-12-20", DEPOSITS_FROM
    try:
        for what, status, usd, reviews, expected in (
                ("stamped before", "confirmed", 10000, lambda c: stamp(before, c), OK),
                ("stamped before, deposits counted", "confirmed", 19001, lambda c: stamp(before, c), OK),
                ("stamped before, the tolerance's edge", "confirmed", 10100, lambda c: stamp(before, c), OK),
                ("stamped before, a wrong number", "confirmed", 5000, lambda c: stamp(before, c), FAIL),
                ("reproduced, stamped before", "reproduced", 10000, lambda c: stamp(before, c), OK),
                ("no reviews", "confirmed", 10000, lambda c: "", OK),
                ("a review without a stamp", "confirmed", 10000, lambda c: stamp(before), OK),
                ("stamped before, a later note", "confirmed", 10000, lambda c: stamp(before, c) + stamp(since), OK),
                ("claims changed, stamped again", "confirmed", 10000, lambda c: stamp(before, card("confirmed", 10000, "was", block=MORPHO_AFTER)) + stamp(since, c), FAIL),
                ("claims changed, not stamped", "confirmed", 10000, lambda c: stamp(before, card("confirmed", 10000, "was", block=MORPHO_AFTER)), FAIL),
                ("stamped since, deposits counted", "confirmed", 19001, lambda c: stamp(since, c), OK),
                ("stamped since, without Morpho", "confirmed", 12001, lambda c: stamp(since, c), OK),
                ("a candidate without Morpho", "candidate", 12001, lambda c: "", OK),
                ("a candidate without Morpho at a later block", "candidate", 12001, lambda c: "", FAIL),
                ("a candidate at a later block, Morpho counted", "candidate", 19001, lambda c: "", OK),
                ("a candidate at a later block, without Aave v4", "candidate", 15001, lambda c: "", OK),
                ("a candidate without Aave v4", "candidate", 15001, lambda c: "", OK),
                ("a candidate without Aave v4 at the latest block", "candidate", 15001, lambda c: "", FAIL),
                ("a candidate at the latest block, all counted", "candidate", 19001, lambda c: "", OK),
                ("stamped since, without Aave v4 at the latest block", "confirmed", 15001, lambda c: stamp(since, c), FAIL),
                ("a candidate", "candidate", 10000, lambda c: "", FAIL),
                ("a candidate, deposits counted", "candidate", 19001, lambda c: "", OK)):
            block = LENDERS_AFTER + 1 if "latest block" in what else MORPHO_AFTER + ("later block" in what)
            text = card(status, usd, "now", reviews(card(status, usd, "now", block=block)), block)
            rows = check_facts(verify_card.split(text)[0], {"value": True, "names": False, "valuers": {block: nf.Value("0x1", 0)}}, text)
            want = [expected] + [WARN] * (expected == OK and usd < 19001)  # what it has on Aave v4 or Morpho is missing from the number
            if (got := [s for w, s, _ in rows if w == "value.usd"]) != want:
                wrong.append(f"selftest: value.usd ${usd:,}, {what}: {got}, expected {want}")
    finally:
        nf.read_facts = old
    return wrong


def selftest_twin() -> list[str]:
    """Source verified only at another address with the same bytecode (Etherscan's Similar Match) is not verified
    here, though Blockscout and Routescan serve the twin's source (0x09cc9fb4, #2688); Sourcify's own match wins."""
    twin_only, own, on_sourcify, twin = "0x" + "d1" * 20, "0x" + "d2" * 20, "0x" + "d3" * 20, "0x" + "d9" * 20

    def get(url):
        if "sourcify" in url:
            return (200, {"match": "exact_match", "compilation": {"name": "Coin"}}) if on_sourcify in url else (404, {"match": None})
        if "etherscan" in url:
            return 200, {"status": "1", "result": [{"ContractName": "Coin", "SourceCode": "contract Coin {}",
                                                    "SimilarMatch": "" if own in url else twin}]}
        if "blockscout" in url:
            return 200, {"is_verified": True, "is_partially_verified": True, "is_verified_via_eth_bytecode_db": True, "name": "Coin"}
        return 200, {"status": "1", "result": [{"ContractName": "Coin", "SourceCode": "contract Coin {}"}]}

    old = nf.http_get, nf.etherscan_key, time.sleep
    nf.http_get, nf.etherscan_key, time.sleep = get, lambda: "k", lambda _: None
    wrong = []
    try:
        for address, expected in ((twin_only, (False, "")), (own, (True, "Coin")), (on_sourcify, (True, "Coin"))):
            if nf.verification(address) != expected:
                wrong.append(f"selftest: {address}: {nf.verification(address)}, expected {expected}")
        if nf.TWINS.get(twin_only) != twin or own in nf.TWINS:
            wrong.append(f"selftest: the twin is a lead only for the Similar Match: {nf.TWINS}")
        # a rate-limited Sourcify settles nothing about a twin: never verified, whether Etherscan names the twin or is
        # down too (#5513); this address's own source on Etherscan still settles it
        for etherscan_up in (True, False):
            nf.http_get = lambda url, up=etherscan_up: (429, None) if "sourcify" in url or ("etherscan" in url and not up) else get(url)
            try:
                wrong.append(f"selftest: Sourcify 429, Etherscan {'up' if etherscan_up else 'down'}: {nf.verification(twin_only)}, expected an outage")
            except nf.VerificationOutage:
                pass
            if etherscan_up and nf.verification(own) != (True, "Coin"):
                wrong.append("selftest: Sourcify 429: source verified at this address on Etherscan stays verified")
        # Etherscan silent on the twin question, then answering (#5784): the next try reads the twin; silent on every
        # try, its own source settles nothing. Blockscout says no here, so only Etherscan could verify it.
        key = os.environ.get("ETHERSCAN_API_KEY")
        os.environ["ETHERSCAN_API_KEY"] = "k"  # second_sources reads it here
        rows = ({}, {"SourceCode": None}, {"SourceCode": False})  # incomplete records are silence too
        partial = [{"status": "1", "result": [{"ContractName": "Coin", **r}]} for r in rows]
        for silent, expected, body in ((1, (False, ""), None), (3, None, None), *((1, (False, ""), b) for b in partial)):
            calls = []

            def quiet(url, silent=silent, calls=calls, body=body):
                if "blockscout" in url:
                    return 200, {"creation_status": "success"}
                if "etherscan" in url:
                    calls.append(url)
                    if len(calls) <= silent:
                        return 200, body
                return get(url)
            nf.http_get = quiet
            try:
                got = nf.verification(twin_only)
            except nf.VerificationOutage:
                got = None
            if got != expected:
                wrong.append(f"selftest: Etherscan silent {silent} times ({body}) on a twin: {got}, expected {expected or 'an outage'}")
        os.environ.pop("ETHERSCAN_API_KEY")
        if key is not None:
            os.environ["ETHERSCAN_API_KEY"] = key
        nf.http_get = get
        nf.etherscan_key = lambda: ""
        if nf.verification(twin_only) != (True, "Coin"):  # without a key the answer is the sites' as before
            wrong.append("selftest: without an Etherscan key, Blockscout's answer stands")
    finally:
        nf.http_get, nf.etherscan_key, time.sleep = old
    return wrong + selftest_routescan_twin()


def selftest_routescan_twin() -> list[str]:
    """Without an Etherscan key, Routescan serves a twin's record whole and unmarked: its constructor arguments are the
    twin's (#5784). Only source whose arguments stand in this address's own creation input verifies it; a plain
    deployment without them is not verified, and a creation that cannot be read or went through a factory settles
    nothing. Synthetic answers: a verified control, a twin, a twin whose own creation code holds its arguments as a
    constant, factory creations with and without the argument bytes, a record without a destination, and an unreadable
    creation."""
    own, twin, factory, unread = "0x" + "e1" * 20, "0x" + "e2" * 20, "0x" + "e3" * 20, "0x" + "e4" * 20
    inside, called, marked, partial = "0x" + "e5" * 20, "0x" + "e6" * 20, "0x" + "e7" * 20, "0x" + "e8" * 20
    ours, theirs = "00" * 12 + "aa" * 20, "00" * 12 + "bb" * 20  # the constructor arguments: a signer each
    init = "0x6080604052" + "00" * 40  # the creation code without its arguments
    f0, missing = "0x" + "f0" * 20, object()
    created = {  # address: (destination, creation input, factory marker)
        own: (None, init + ours, ""), twin: (None, init + ours, ""), factory: (f0, "0xdeadbeef", f0),
        inside: (None, "0x7f" + theirs + "50" + init[2:] + ours, ""),  # the twin's arguments only as a PUSH32 constant
        called: (f0, "0x12345678" + ours, f0),  # a factory call that carries the argument bytes
        marked: (None, init + ours, f0),  # the factory marker set beside a null destination
        partial: (missing, init + ours, ""),  # a mismatch, but no destination to show a plain deployment
    }
    txs = {a: "0x" + f"{i + 1:02x}" * 32 for i, a in enumerate(created)}

    def get(url):
        if "sourcify" in url:
            return 404, {"match": None}
        if "blockscout" in url:
            return 200, {"creation_status": "success"}  # Blockscout: not verified, for all four
        address = next(a for a in (*created, unread, *txs.values()) if a in url)
        if "getsourcecode" in url:
            return 200, {"status": "1", "result": [{"ContractName": "Paymaster", "SourceCode": "contract Paymaster {}",
                                                    "ConstructorArguments": theirs if address in (twin, inside, partial) else ours,
                                                    "Proxy": "0", "Implementation": ""}]}
        if "getcontractcreation" in url:
            if address == unread:
                return 500, None
            return 200, {"status": "1", "result": [{"contractAddress": address, "txHash": txs[address],
                                                    "contractFactory": created[address][2]}]}
        to, data, _ = created[next(k for k, v in txs.items() if v == address)]
        return 200, {"result": {"input": data, **({} if to is missing else {"to": to})}}

    def facts(address: str, code: str) -> list[tuple[str, str, str]]:
        head = {"block": 1, "contract": {"address": address, "upgradeable": "no", "admin": "", "code": code,
                                         **({"name": "Paymaster"} if code == "verified" else {})}, "checks": []}
        return [r for r in check_facts(head, {"names": True}) if r[0] in ("contract.name", "contract.code")]

    def read_facts(address, block, names=True, valuer=None):
        ok, name = nf.verification(address) if names else (False, "")
        return {"code_bytes": 100, "proxy_of": None, "upgradeable": "no", "admin": "", "verified": ok, "name": name}, []

    old = nf.http_get, nf.read_facts, nf.etherscan_key, time.sleep
    nf.http_get, nf.read_facts, nf.etherscan_key, time.sleep = get, read_facts, lambda: "", lambda _: None
    key = os.environ.pop("ETHERSCAN_API_KEY", None)
    wrong = []
    try:
        for address, code, want in ((own, "verified", [OK, OK]), (twin, "bytecode", [OK, OK]),
                                    (twin, "verified", [FAIL, FAIL]), (own, "bytecode", [FAIL, FAIL]),
                                    (inside, "bytecode", [OK, OK]), (inside, "verified", [FAIL, FAIL])):
            got = facts(address, code)
            if [s for _, s, _ in got] != want or any(x.startswith("could not run") for _, _, x in got):
                wrong.append(f"selftest: Routescan {'own' if address == own else 'twin'} source, a {code} card: {got}, expected {want}")
        for address, code in ((factory, "bytecode"), (unread, "bytecode"), (called, "bytecode"), (marked, "bytecode"),
                              (partial, "verified")):  # twin or not cannot be told: never verified, never a refutation
            got = facts(address, code)
            if len(got) != 2 or any(s != FAIL or not x.startswith("could not run") for _, s, x in got):
                wrong.append(f"selftest: Routescan source whose creation cannot be matched, a {code} card: {got}, "
                             "expected name and code that could not run")
    finally:
        nf.http_get, nf.read_facts, nf.etherscan_key, time.sleep = old
        if key is not None:
            os.environ["ETHERSCAN_API_KEY"] = key
    return wrong


def selftest_routescan() -> list[str]:
    """Routescan-only plain and multi-file sources work in both readers; incomplete responses never mean negative."""
    address = "0x" + "c1" * 20
    files = {"src/Coin.sol": "// Coin\ncontract Coin {}\n", "lib/L.sol": "library L {}\n"}
    standard = json.dumps({"language": "Solidity", "sources": {k: {"content": v} for k, v in files.items()}})
    cases = [
        ("contract Coin {}\n", {"Coin.sol": "contract Coin {}\n"}),
        (standard, files),
        ("{" + standard + "}", files),
        (json.dumps({k: {"content": v} for k, v in files.items()}), files),
    ]
    old, old_sleep = nf.http_get, time.sleep
    wrong = []
    time.sleep = lambda _: None
    try:
        for blockscout in ((200, {"creation_status": "success"}), (500, None)):
            for source, expected in cases:
                def get(url):
                    if "sourcify" in url:
                        return 404, None
                    if "blockscout" in url:
                        return blockscout
                    return 200, {"status": "1", "result": [{"ContractName": "Coin", "SourceCode": source}]}
                nf.http_get = get
                _SOURCES.clear()
                if nf.verification(address) != (True, "Coin"):
                    wrong.append("selftest: Routescan-only source must verify Coin")
                if nf.sources_of(address) != expected or sources_of(address, None) != expected:
                    wrong.append("selftest: both source readers must preserve Routescan paths and text")
                path = next(iter(expected))
                line = expected[path].splitlines()[0]
                result = run_check({"source": address, "file": path, "line": 1, "has": line}, 1, {})
                if result[0] != OK:
                    wrong.append(f"selftest: Routescan source line check failed: {result}")
        # FACTS-VERIFIED-CODE: the implementation, else the delegate, else the account's code.
        implementation = "0x" + "c2" * 20
        old_rpc = nf.rpc
        try:
            for kind in ("proxy", "delegation", "own"):
                for verified_address in (address, implementation):
                    def rpc(method, params):
                        if method == "eth_getCode":
                            return "0xef0100" + implementation[2:] if kind == "delegation" and params[0] == address else "0x00"
                        if method == "eth_getStorageAt":
                            return "0x" + ("00" * 12 + implementation[2:] if kind == "proxy" and
                                           params[1] == "0x" + nf.SLOT_1967_IMPL else "00" * 32)
                        if method == "eth_call":
                            return "0x"
                        raise AssertionError(method)
                    def get(url):
                        if "routescan" not in url:
                            return 404, None
                        positive = verified_address in url
                        return 200, {"status": "1", "result": [{"ContractName": "Coin" if positive else "",
                                                                  "SourceCode": "contract Coin {}" if positive else ""}]}
                    nf.rpc, nf.http_get = rpc, get
                    facts, _ = nf.read_facts(address, 1)
                    expected = verified_address == (address if kind == "own" else implementation)
                    if facts["verified"] != expected:
                        wrong.append(f"selftest: {kind} must use its running code's verification, got {facts['verified']}")
        finally:
            nf.rpc = old_rpc
        # A source check claims that source exists: a partial negative must remain a retry, like a verified card.
        def partial_negative(url):
            if "sourcify" in url:
                return 404, None
            if "blockscout" in url:
                return 500, None
            return 200, {"status": "1", "result": [{"ContractName": "", "SourceCode": ""}]}
        nf.http_get = partial_negative
        _SOURCES.clear()
        if nf.sources_of(address) != {}:
            wrong.append("selftest: unavailable optional source must not supply an upgrade-hook input")
        if sources_of(address, None) != {} or address not in nf.SECOND_ONLY:
            wrong.append("selftest: a Routescan negative while Blockscout is down settles the read as empty, marked SECOND_ONLY")
        try:
            run_check({"source": address, "file": "Coin.sol", "line": 1, "has": "contract"}, 1, {})
            wrong.append("selftest: Routescan negative must not refute source while Blockscout is down")
        except SourceOutage:
            pass
        nf.http_get = lambda url: (500, None)  # a later outage on the same address in the run keeps the mark (#4056)
        try:
            nf.verification(address)
        except nf.VerificationOutage:
            pass
        try:
            run_check({"source": address, "file": "Coin.sol", "line": 1, "has": "contract"}, 1, {})
            wrong.append("selftest: after an outage, a cached second-only negative must still not refute a source check")
        except SourceOutage:
            pass
        for response in (
            (429, None), (503, None), (200, {"status": "0", "result": "rate limit"}),
            (200, {"status": "1", "result": []}), (200, {"status": "1", "result": ["bad"]}),
            *[(200, {"status": "1", "result": [item]}) for item in (
                {}, {"ContractName": "Coin", "SourceCode": ""},
                {"ContractName": "Coin", "SourceCode": "{{broken}"},
                {"ContractName": "Coin", "SourceCode": '{"sources":{"C.sol":{"urls":["ipfs:x"]}}}'},
            )],
        ):
            nf.http_get = lambda url: response if "routescan" in url else (404, None)
            _SOURCES.clear()
            if nf.sources_of(address) != {}:
                wrong.append(f"selftest: incomplete source must not supply an upgrade-hook input: {response}")
            for read, error in ((nf.verification, nf.VerificationOutage),
                                (lambda a: sources_of(a, None), SourceOutage)):
                try:
                    read(address)
                    wrong.append(f"selftest: incomplete Routescan answer must raise: {response}")
                except error:
                    pass
    finally:
        nf.http_get, time.sleep = old, old_sleep
        _SOURCES.clear()
    return wrong


def selftest_challenge() -> list[str]:
    """Blockscout behind a Cloudflare challenge (#4001): the challenge is an outage, never an answer; source and name
    come from Sourcify, then Etherscan (with its key), then Routescan; a positive from them settles, their negative
    alone never refutes a `verified` card or a source check, and each line names the site that answered."""
    import io
    src, none = "0x" + "d1" * 20, "0x" + "d2" * 20
    page = b"<!DOCTYPE html><html><head><title>Just a moment...</title></head></html>"
    asked: list[str] = []

    def http_get(url):
        asked.append(url)
        if "blockscout" in url:
            raise nf.Challenge("Cloudflare challenge (HTTP 403)")
        if "sourcify" in url:
            return 404, None
        if "etherscan.io" in url and "rate" in os.environ.get("ETHERSCAN_API_KEY", ""):
            return 200, {"status": "0", "message": "NOTOK", "result": "Max rate limit reached"}
        if src in url:
            return 200, {"status": "1", "result": [{"ContractName": "Coin", "SourceCode": "contract Coin {}"}]}
        return 200, {"status": "1", "result": [{"ContractName": "", "SourceCode": ""}]}

    def read_facts(address, block, names=True, valuer=None):
        ok, name = nf.verification(address) if names else (False, "")
        return {"code_bytes": 100, "proxy_of": None, "upgradeable": "no", "admin": "", "verified": ok, "name": name}, []

    def code_fact(address: str, code: str) -> tuple[str, str]:
        head = {"block": 1, "contract": {"address": address, "name": "Coin", "upgradeable": "no", "admin": "", "code": code}}
        return next((s, x) for w, s, x in check_facts(head, {"names": True}) if w == "contract.code")

    class Answer:  # what urlopen returns: a 200 that is the challenge page
        status, headers = 200, {}
        read = staticmethod(lambda: page)
        __enter__ = lambda self: self  # noqa: E731
        __exit__ = lambda self, *a: False  # noqa: E731

    wrong = []
    old, old_open = (nf.http_get, nf.read_facts, time.sleep), nf.urllib.request.urlopen
    try:
        # the challenge itself: a 403 with cf-mitigated, or the challenge page, raises; a plain 403 is still an answer
        for opened, challenge in (
            (urllib.error.HTTPError("u", 403, "Forbidden", {"cf-mitigated": "challenge"}, io.BytesIO(page)), True),
            (urllib.error.HTTPError("u", 403, "Forbidden", {}, io.BytesIO(b"")), False),
            (Answer(), True),
        ):
            def urlopen(*_, opened=opened, **__):
                if isinstance(opened, Exception):
                    raise opened
                return opened
            nf.urllib.request.urlopen = urlopen
            try:
                got = nf.http_get("https://eth.blockscout.com/api/v2/smart-contracts/" + src)
                if challenge:
                    wrong.append(f"selftest: a Cloudflare challenge read as an answer: {got}")
            except nf.Challenge:
                if not challenge:
                    wrong.append("selftest: a plain 403 read as a Cloudflare challenge")
            except Exception as e:  # noqa: BLE001 - a selftest reports, it does not crash
                wrong.append(f"selftest: a Cloudflare challenge page: {type(e).__name__}, expected Challenge")
        nf.urllib.request.urlopen = old_open
        nf.http_get, nf.read_facts, time.sleep = http_get, read_facts, lambda _: None
        for key in ("", "test-key", "rate-limited"):  # no key: Routescan; a key: Etherscan; Etherscan refusing: Routescan
            os.environ.pop("ETHERSCAN_API_KEY", None)
            if key:
                os.environ["ETHERSCAN_API_KEY"] = key
            site = "Etherscan" if key == "test-key" else "Routescan"
            asked.clear()
            _SOURCES.clear()
            if nf.verification(src) != (True, "Coin") or nf.ANSWERED.get(src) != site:
                wrong.append(f"selftest: Blockscout challenged, {site} has the source: {nf.ANSWERED.get(src)}, expected verified Coin by {site}")
            got = run_check({"source": src, "file": "Coin.sol", "line": 1, "has": "contract Coin"}, 1, {})
            if got[0] != OK or f"({site})" not in got[1]:
                wrong.append(f"selftest: Blockscout challenged, a source check on {site}'s source: {got}")
            if key == "test-key" and (any("routescan" in u for u in asked) or not any(
                    "chainid=1" in u and "apikey=test-key" in u for u in asked)):
                wrong.append(f"selftest: with a key, Etherscan (chain 1, with the key) answers before Routescan: {asked}")
            if not key and any("etherscan.io" in u for u in asked):
                wrong.append("selftest: Etherscan asked without a key")
            got = code_fact(none, "bytecode")
            if key == "rate-limited":  # Etherscan was asked and did not answer: nothing settles, and the line says why (#5829)
                if got[0] != FAIL or not got[1].startswith("could not run") or "no answer from Etherscan (Max rate limit reached)" not in got[1]:
                    wrong.append(f"selftest: Etherscan rate-limited, Routescan says not verified, a bytecode card: {got}")
            elif got != (OK, f"file bytecode, not verified on Sourcify and {site}"):
                wrong.append(f"selftest: Blockscout challenged, {site} says not verified, a bytecode card: {got}")
            got = code_fact(none, "verified")
            if got[0] != FAIL or not got[1].startswith("could not run"):
                wrong.append(f"selftest: Blockscout challenged, {site}'s negative refuted a verified card: {got}")
            _SOURCES.clear()
            if key != "rate-limited" and sources_of(none, None) != {}:
                wrong.append("selftest: Blockscout challenged and a second source's negative: the source read settles as empty")
            try:
                run_check({"source": none, "file": "Coin.sol", "line": 1, "has": "contract"}, 1, {})
                wrong.append(f"selftest: Blockscout challenged, {site}'s negative refuted a source check")
            except SourceOutage as e:
                if key == "rate-limited" and "no answer from Etherscan (Max rate limit reached)" not in str(e):
                    wrong.append(f"selftest: Etherscan rate-limited, a source check does not say so: {e}")
    finally:
        os.environ.pop("ETHERSCAN_API_KEY", None)
        (nf.http_get, nf.read_facts, time.sleep), nf.urllib.request.urlopen = old, old_open
        _SOURCES.clear()
    return wrong


def main() -> int:
    if sys.argv[1:] == ["--selftest"]:
        return selftest()
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("files", nargs="+", type=Path)
    ap.add_argument("--value", action="store_true", help="also recompute what the address holds (about 150 reads)")
    ap.add_argument("--no-names", action="store_true", help="skip source sites: name and verified are not re-read")
    ap.add_argument("--no-facts", action="store_true", help="run the checks only")
    ap.add_argument("--no-node", action="store_true", help="no node: run only the source and ref checks")
    ap.add_argument("--replays", type=Path, help="override the study's published record of the fork engine's results")
    ap.add_argument("--sources", type=Path, help="a folder to keep fetched source files in")
    ap.add_argument("--json", action="store_true")
    args = ap.parse_args()
    ctx = {"value": args.value, "names": not args.no_names, "no_facts": args.no_facts, "no_node": args.no_node,
           "sources": args.sources, "replays": {}}
    replays_file = args.replays or (REPLAYS_DEFAULT if REPLAYS_DEFAULT.exists() else None)
    if replays_file:
        ctx["replays"] = load_replays(replays_file)
    bad = 0
    for path in args.files:
        rows = verify_file(path, ctx)
        bad += sum(1 for _, s, _ in rows if s == FAIL)
        if args.json:
            print(json.dumps({"file": str(path), "results": rows}))
        else:
            print(f"{path}")
            for what, status, found in rows:
                print(f"  {status:4} {what}: {found}")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
