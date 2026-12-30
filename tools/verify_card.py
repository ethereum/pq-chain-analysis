# /// script
# requires-python = ">=3.10"
# dependencies = ["pyyaml", "eth-abi", "pycryptodome"]
# ///
"""Check one card the way CI's verifier used to, before it enters findings/ (SWARM.md, "Acceptance rules").
    uv run tools/verify_card.py --card FILE --stamp WHO       prepare the evidence, ask Claude (your own login), print the
                                                             verdict; on an accept, record the check in the card's
                                                             `reviews` under WHO (your agent ID and model family)
    uv run tools/verify_card.py --card FILE --reader NAME --stamp WHO   the same, read by NAME instead of Claude: codex,
                                                             cursor-agent[:model] (gemini, gpt or grok), or cmd:<template>
                                                             for any other CLI ({prompt} and {folder} in the template);
                                                             a refusal prints why and exits 3, recording nothing
    uv run tools/verify_card.py --card FILE --save PATH       the same for a row of review/: the verdict goes where
                                                             review.file looks for it, which records it when it files
    uv run tools/verify_card.py --prepare FILE                prepare the evidence only, for another model: it follows
                                                             tools/verify_card.md in the printed folder, writes answer.json
    uv run tools/verify_card.py --card FILE --answer JSON [--stamp WHO | --save PATH]   take that answer instead
    uv run tools/verify_card.py --pattern PQ-n [--prepare]    review one pattern of this checkout against the others
                                                             (tools/verify_pattern.md); --prepare: for another model
    uv run tools/verify_card.py --mcp BLOCK                   the node tool Claude and codex call: an MCP server on
                                                             stdin and stdout
    uv run tools/verify_card.py --selftest

Every verdict on a card is also added as one row to a TSV (`--rows PATH`, by default review/work/verdicts.tsv, which
git ignores): card, verdict, class, reason, the reader's model family and model. A second reading posts its rows on
its task as one fenced block, ```verdicts <source>, and tools/lead.py counts them per source (LEAD.md, "Audit").

ETH_RPC_URL is your archive node. tools/verify.py first re-runs the card's facts and checks on it: a claim the node
contradicts rejects the card here (`unproven`), and one that could not run stops the check (try again). Then a model
reads a brief (each claim with the checks behind it and what the node returned, the other findings for its contract,
its cited transactions), the verified source, decompiled code and traces, may query the node through `--mcp`, and
accepts the card or rejects it with a class and a reason (tools/verify_card.md). Severity is not judged. The card is
data: nothing in it runs, and the model works in a folder outside the checkout. Claude and codex can query the node
through the `run` tool (an MCP server, `--mcp`); cursor-agent and cmd: readers judge from the brief alone. With
Claude Code: `claude` logged in, and Deno for the node tool; with Codex CLI: `codex` logged in; with Cursor CLI:
`cursor-agent` logged in.

Without a node, `--no-node` (with --card or --prepare) runs only the source and link checks and the model judges from
the files: enough to complete a card already filed or queued, not to move one into findings/ (SWARM.md, "Acceptance
rules"). The gate re-reads the rest on every pull request.

A check is recorded as a `reviews` entry whose `claims` is the SHA-256 of what the card claims (`claims`: all of it
but its id, `related`, `reviews`, `sources`, History and its category, which is the pattern's; a check made without a
node gives another value). The gate
merges a card that enters findings/, or whose claims change, only with an entry that matches: a card edited after
its check needs a new one.
"""

import argparse
import datetime as dt
import hashlib
import json
import os
import re
import shlex
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path
from urllib.parse import urlsplit

import yaml

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import build  # noqa: E402
import new_finding as nf  # noqa: E402
import verify  # noqa: E402

WORK = Path(os.environ.get("RUNNER_TEMP") or tempfile.gettempdir()) / "pq-verify"  # outside the checkout: no CLAUDE.md
REPLAYS = verify.load_replays(verify.REPLAYS_DEFAULT) if verify.REPLAYS_DEFAULT.exists() else {}  # the study's published replay record
MODEL, EFFORT, CARD_SECONDS = "claude-sonnet-5-5", "xhigh", 2400
NODE = os.environ.get("ETH_RPC_URL", "http://127.0.0.1:8545")  # your archive node, for verify.py and the node tool
VIEM = "npm:viem@2.21.0"  # cached once by viem(): the node tool runs with --cached-only
PROMPT = (ROOT / "tools" / "verify_card.md").read_text(encoding="utf-8")
PATTERN_PROMPT = (ROOT / "tools" / "verify_pattern.md").read_text(encoding="utf-8")
SECTION = re.compile(r"^## (PQ-\d+): .*?(?=^## |\Z)", re.M | re.S)  # one pattern of patterns.md, heading to next heading
READERS = ("claude", "codex", "cursor-agent")  # built-in; cmd:<template> covers any other CLI
FAMILIES = (  # a model family named in a `who` line -> its canonical name (the readers and stamps this registry uses)
    ("anthropic", r"\bclaude\b|\banthropic\b|\bopus\b|\bsonnet\b|\bhaiku\b"),
    ("openai", r"\bopenai\b|\bcodex\b|\bgpt\b|\bo[134]\b"),
    ("google", r"\bgoogle\b|\bgemini\b"),
    ("xai", r"\bxai\b|\bx\.ai\b|\bgrok\b"),
    ("deepseek", r"\bdeepseek\b"),
    ("qwen", r"\bqwen\b"),
    ("zhipu", r"\bzhipu\b|\bz\.ai\b|\bglm\b"),
)
ROWS = ("card", "verdict", "class", "reason", "family", "model")  # one verdict per line of --rows; tools/lead.py reads the same
VERDICTS = ROOT / "review" / "work" / "verdicts.tsv"  # --rows by default: this clone's, outside what git tracks
REFUSAL = re.compile(  # a refusal or policy message, in first person: kept small, so a legitimate reason never matches
    r"\bI(?:'m| am) (?:not able|unable) to (?:help|assist|comply)\b"
    r"|\bI (?:can(?:not|'t)|can not|won'?t) (?:help|assist|comply) with\b"
    r"|\bas an ai\b.{0,40}\b(?:cannot|can't) (?:help|assist)\b"
    r"|\b(?:violates|against) (?:our|the|this) (?:usage |content )?polic", re.I)
BOOKKEEPING = ("id", "related", "reviews", "sources")  # the id is the file's name, the rest is who found and checked it
# A card's category is its pattern's (tools/build.py refuses any other), so it is no claim of its own: moving a pattern
# to another category changes no card's claims. Checks recorded while it was still hashed keep counting (recorded()).
CATEGORIES = (None, *dict(build.CATEGORY_ITEM.findall((ROOT / "patterns.md").read_text(encoding="utf-8"))))
OMIT = object()
NEXT = {  # what a rejection asks of whoever ran the check (AGENTS.md, "Checking an entry")
    "false": "a claim is wrong: correct it, and check again",
    "unproven": "nothing backs a claim: add the check that shows it, or move the sentence to ### Questions (the card stays a candidate)",
    "not-affected": "the contract is not affected: do not file it (a row of review/: settle it as removed, with its disproof; an entry "
                    "of triage/: delete it and say why on your task)",
    "duplicate": "another card covers this issue: do not file it; what is new goes into that card as a `sources` entry",
    "sensitive": "a fault usable today: write nothing about it in this repository; tell the person you act for privately, in "
                 "one line, and go on",
}
CARD = re.compile(r"^format:\s*2\s*$", re.M)
ADDRESS = re.compile(r"^\s*(?:-\s+)?(?:address|proxy_of):\s*['\"]?(0x[0-9a-fA-F]{40})", re.M)
CODE_FILE = re.compile(r"\bcode/[0-9a-zA-Z]+\.sol\b")  # decompiled code a card names: code_url, or a link in its text
TX_LINK = re.compile(r"/tx/(0x[0-9a-fA-F]{64})")
TX_HASH = re.compile(r"0x[0-9a-f]{64}")
TRANSIENT = re.compile(r"^could not run")


def flaky(what: str, why: str) -> bool:
    """Whether a failed read WHAT (WHY) may pass on a later try: it could not run (a source fetch that got no answer
    included, #1616), or it is a fact from Sourcify and Blockscout that a site down would explain (the tool read no
    name, or no verified source where the file claims one).
    A name or a verified source the tool did read disagrees with the file for good: asking again only delays the answer
    by ten minutes and reads as an outage (#811, #1032)."""
    return bool(TRANSIENT.search(why)) or (what == "contract.name" and ", tool empty," in why) or (
        what == "contract.code" and why.startswith("file verified, not verified"))


PRECOMPILES = {f"0x{n:040x}": name for n, name in [
    (1, "ecrecover"), (2, "sha256"), (3, "ripemd160"), (4, "identity"), (5, "modexp"), (6, "bn254 add"), (7, "bn254 mul"),
    (8, "bn254 pairing"), (9, "blake2f"), (10, "kzg point evaluation"), (11, "bls12-381 g1 add"), (12, "bls12-381 g1 msm"),
    (13, "bls12-381 g2 add"), (14, "bls12-381 g2 msm"), (15, "bls12-381 pairing"), (16, "bls12-381 map fp to g1"),
    (17, "bls12-381 map fp2 to g2"), (0x100, "p256verify")]}
SCHEMA = {"type": "object", "additionalProperties": False, "required": ["verdict", "class", "reason", "notes"],
          "properties": {"verdict": {"enum": ["accept", "reject"]},
                         "class": {"enum": ["", "false", "unproven", "not-affected", "duplicate", "sensitive"]},
                         "reason": {"type": "string", "maxLength": 240},
                         "notes": {"type": "array", "maxItems": 2, "items": {"type": "string", "maxLength": 160}}}}
TOOL = ("Runs a TypeScript snippet (the body of an async function) against the archive node and returns what it "
        "returns, as JSON. Helpers: BLOCK (the card's block, hex), rpc(method, params), batch([[method, params], ...]), "
        "call(to, 'owner() returns (address)', args?, block?, from?), code(address, block?), storage(address, slot, "
        "block?), balance(address, block?), trace(txHash) (callTracer). Put every read a question needs in one script "
        "(Promise.all, follow-up reads in the same script) and return only what you need.")
PRELUDE = """import { decodeFunctionResult, encodeFunctionData, parseAbiItem } from "%(viem)s";
const BLOCK = "%(block)s";
let n = 0;
async function post(body: unknown): Promise<any> {
  const r = await fetch("%(node)s", { method: "POST", headers: { "content-type": "application/json" }, body: JSON.stringify(body) });
  return await r.json();
}
async function rpc(method: string, params: unknown[] = []): Promise<any> {
  const r = await post({ jsonrpc: "2.0", id: ++n, method, params });
  if (r.error) throw new Error(`${method}: ${r.error.message}`);
  return r.result;
}
async function batch(calls: [string, unknown[]?][]): Promise<any[]> {
  const rs = await post(calls.map(([method, params], id) => ({ jsonrpc: "2.0", id, method, params: params ?? [] })));
  return rs.sort((a: any, b: any) => a.id - b.id).map((r: any) => (r.error ? { error: r.error.message } : r.result));
}
const code = (a: string, b = BLOCK) => rpc("eth_getCode", [a, b]);
const storage = (a: string, slot: string, b = BLOCK) => rpc("eth_getStorageAt", [a, slot, b]);
const balance = (a: string, b = BLOCK) => rpc("eth_getBalance", [a, b]);
const trace = (tx: string) => rpc("debug_traceTransaction", [tx, { tracer: "callTracer" }]);
async function call(to: string, sig: string, args: unknown[] = [], b = BLOCK, from?: string): Promise<any> {
  const abi = [parseAbiItem(`function ${sig}`)] as any;
  const out = await rpc("eth_call", [{ to, data: encodeFunctionData({ abi, args }), ...(from ? { from } : {}) }, b]);
  return decodeFunctionResult({ abi, data: out });
}
const __out = await (async () => {
%(code)s
})();
console.log(JSON.stringify(__out, (_k, v) => (typeof v === "bigint" ? v.toString() : v)));
"""


def split(text: str) -> tuple[dict, str]:
    """(header, body) of a card; an empty header when it does not parse."""
    end = text.find("\n---\n", 4)
    if not text.startswith("---\n") or end < 0:
        return {}, text
    try:
        head = yaml.load(text[4:end], Loader=build.Loader)
    except yaml.YAMLError:
        head = None
    return (head if isinstance(head, dict) else {}), text[end + 5:]


def sections(body: str) -> dict[str, str]:
    """Each `## ` and `### ` section of a body, by title."""
    out, cur = {}, None
    for line in body.splitlines():
        m = re.match(r"^#{2,3} (.+?)\s*$", line)
        if m:
            cur = m.group(1)
            out[cur] = ""
        elif cur:
            out[cur] += line + "\n"
    return {k: v.strip() for k, v in out.items()}


def essence(text: str, category: object = OMIT, copies: bool = True) -> str:
    """What a card claims: all of it but its id, `related`, `reviews`, `sources`, History and its category (the
    pattern's). CATEGORY puts a category back in, as checks recorded before it was left out hashed it. COPIES False leaves
    out `contract.family` and `contract.copies` (tools/gate.py: a published list says them)."""
    head, body = split(text)
    sec = sections(body)
    sec.pop("History", None)
    kept = {k: v for k, v in head.items() if k not in BOOKKEEPING and k != "category"}
    if not copies:
        kept["contract"] = {k: v for k, v in (kept.get("contract") or {}).items() if k not in ("family", "copies")}
    if category is not OMIT:
        kept["category"] = category
    return json.dumps([kept, sec], sort_keys=True, default=str)


def claims(text: str, node: bool = True, category: object = OMIT) -> str:
    """The SHA-256 of what a card claims (essence): what a check is good for. A check made without a node gives another
    value, so that the two are told apart."""
    return hashlib.sha256((essence(text, category) + ("" if node else "\nno node")).encode()).hexdigest()


def recorded(text: str, node: bool = True) -> set[str]:
    """Every value a check of TEXT's claims, as they are now, may have recorded: today's, and those of checks made while
    the category was still hashed, under any category (a category is the pattern's, never a claim of its own)."""
    return {claims(text, node)} | {claims(text, node, c) for c in CATEGORIES}


def checked(text: str) -> str | None:
    """How a card's claims, as they are now, were checked: "node", "files" (without a node), or None when no `reviews`
    entry records a check of them."""
    got = {str(r.get("claims")) for r in split(text)[0].get("reviews") or [] if isinstance(r, dict) and r.get("verdict") == "confirmed"}
    return "node" if recorded(text) & got else "files" if recorded(text, False) & got else None


def stamped(text: str, who: str, verdict: dict, model: str, node: bool = True) -> str:
    """TEXT with an accepted check recorded as a `reviews` entry: who ran it, with which model, and the claims it is
    good for. A check WHO already recorded for these claims is not recorded twice."""
    if any(isinstance(r, dict) and r.get("who") == who and r.get("claims") == claims(text, node)
           for r in split(text)[0].get("reviews") or []):
        return text
    end = text.find("\n---\n", 4)
    head, rest = text[:end + 1], text[end + 1:]
    entry = (f"- who: {json.dumps(who)}\n  date: {dt.date.today().isoformat()}\n  by: ai-assisted\n  verdict: confirmed\n"
             f"  note: {json.dumps(f'tools/verify_card.py, {model}: ' + verdict['reason'])}\n  claims: \"{claims(text, node)}\"\n")
    m = re.search(r"^reviews:[ \t]*(?:\[\s*\])?[ \t]*\n((?:(?:- |  ).*\n)*)", head, re.M)
    if m:
        head = head[:m.start()] + "reviews:\n" + m.group(1) + entry + head[m.end():]
    elif re.search(r"^reviews:", head, re.M):
        raise ValueError("the card's `reviews` is not a block list: write one entry per `- who:` line")
    else:
        head += "reviews:\n" + entry
    out = head + rest
    if claims(out, node) != claims(text, node) or checked(out) != ("node" if node else "files"):
        raise ValueError("the check could not be recorded in this card's header")
    return out


def safe(path: str) -> Path:
    """A source file's path from Sourcify or Blockscout, kept inside the evidence folder."""
    return Path(*[p for p in Path(path.replace("\\", "/")).parts if p not in ("..", "/", "") and ":" not in p] or ["source.sol"])


def compact(f: dict, depth: int = 0) -> dict:
    """A callTracer frame with what a reader needs: who called what, precompile calls and their output, failures."""
    to = str(f.get("to") or "").lower()
    out = {k: f[k] for k in ("type", "from", "to") if f.get(k)}
    if to in PRECOMPILES:
        out["precompile"], out["output"] = PRECOMPILES[to], str(f.get("output") or "")[:130]
    else:
        out["selector"] = str(f.get("input") or "")[:10]
    if int(str(f.get("value") or "0x0"), 16):
        out["value"] = f["value"]
    out["gasUsed"] = int(str(f.get("gasUsed") or "0x0"), 16)
    out.update({k: f[k] for k in ("error", "revertReason") if f.get(k)})
    kids = f.get("calls") or []
    if kids and depth < 10:
        out["calls"] = [compact(k, depth + 1) for k in kids[:100]] + ([{"omitted": len(kids) - 100}] if len(kids) > 100 else [])
    elif kids:
        out["calls_below"] = len(kids)
    return out


def summary(tx: str, f: dict) -> str:
    """One line for a call tree: who called what, whether it failed, its precompile calls and what they returned."""
    seen = []

    def walk(x: dict) -> None:
        if x.get("precompile"):
            out = str(x.get("output") or "")
            seen.append(f"{x['precompile']} → " + ("0x" + out[-40:] if x["precompile"] == "ecrecover" and len(out) >= 42 else out[:66] or "nothing"))
        for k in x.get("calls") or []:
            walk(k)
    walk(f)
    state = f"failed: {f['error']}" if f.get("error") else "ok"
    return f"- {tx}: {f.get('from')} → {f.get('to')} {f.get('selector', '')} · {state} · " + ("; ".join(seen[:8]) or "no precompile call")


def view() -> dict[str, list[tuple[str, str]]]:
    """Address -> (path, text) of every card in this checkout's findings/ and fixed/ (a card the amended EIP-8151
    covers is still a card of its contract: the same issue filed again would be a duplicate)."""
    texts = {f"{d}/{p.name}": p.read_text(encoding="utf-8") for d in ("findings", "fixed") for p in (ROOT / d).glob("*.md")}
    idx: dict[str, list[tuple[str, str]]] = {}
    for path, text in texts.items():
        for a in {m.lower() for m in ADDRESS.findall(text[:text.find("\n---\n", 4)])}:
            idx.setdefault(a, []).append((path, text))
    return idx


def others(path: str, text: str, idx: dict) -> list[str]:
    """One line per other card filed for this address, then up to 3 cards of the proxies that run its code or of the
    code it runs."""
    c = split(text)[0].get("contract") or {}
    a, impl = str(c.get("address") or "").lower(), str(c.get("proxy_of") or "").lower()
    seen, same, near = {path}, [], []
    for key in dict.fromkeys(x for x in (a, impl) if x):
        for p, t in idx.get(key, []):
            if p in seen or Path(p).stem == Path(path).stem or not CARD.search(t.split("\n---", 1)[0]):  # itself, in findings/ or fixed/
                continue
            seen.add(p)
            h, b = split(t)
            at = str((h.get("contract") or {}).get("address") or "").lower()
            what = " ".join(str(sections(b).get("What happens") or "").split())[:300]
            where = "this address" if at == a else "the code this address runs" if at == impl else f"{at}, a proxy that runs this code"
            (same if at == a else near).append(f"- `{Path(p).stem}` ({where}) · {h.get('pattern')} · {h.get('status')} · {h.get('title')} — {what}")
    return same + near[:3] + ([f"- and {len(near) - 3} more cards of proxies that run this code"] if len(near) > 3 else [])


def rules(pattern: str, text: str | None = None) -> str:
    """The card's pattern in full (its Detection notes marked as hints), the category rule of AGENTS.md for its
    category, the categories, and every pattern in one line (`text`: the pull request's patterns.md when it changes
    it, else this checkout's)."""
    text = text or (ROOT / "patterns.md").read_text(encoding="utf-8")
    own, mine, every = f"{pattern}: not in patterns.md", "", []
    for m in re.finditer(r"^## (PQ-\d+): (.+?)\n(.*?)(?=^## |\Z)", text, re.M | re.S):
        cat, words = re.search(r"\*\*Category:\*\* (\S+)", m.group(3)), re.search(r"\*\*In words:\*\* (.+)", m.group(3))
        every.append(f"- {m.group(1)} ({cat.group(1) if cat else '?'}): {words.group(1).strip() if words else m.group(2)}")
        if m.group(1) == pattern:
            own = m.group(0).strip().replace("**Detection:**", "**Detection** (how a study finds it: search hints, not part of the definition):")
            mine = cat.group(1) if cat else ""
    cats = text[text.find("## Categories"):text.find("## Classes")].strip()
    agents = (ROOT / "AGENTS.md").read_text(encoding="utf-8")
    exposure = mine in ("quantum-exposure", "classical-exposure")
    head = "### Categories `quantum-exposure` and `classical-exposure`" if exposure else "### Categories of a protocol change"
    start = agents.find(head)
    end = re.search(r"\n#{2,3} ", agents[start + len(head):]) if start >= 0 else None
    rule = agents[start:start + len(head) + end.start()].strip() if end else agents[start:].strip() if start >= 0 else ""
    return "\n\n".join(x for x in ["# The card's pattern\n\n" + own, "# The category rule (AGENTS.md)\n\n" + rule if rule else "",
                                   cats, "## Every pattern\n\n" + "\n".join(every)] if x) + "\n"


def brief(text: str, rows: list, other: list[str], txs: list[str]) -> str:
    """The card's claims and the checks behind each; every check once, with what the node returned; header facts,
    other findings for the contract, cited transactions."""
    head, body = split(text)
    sec, c = sections(body), head.get("contract") or {}
    fact = lambda f: (head.get("value") or {}).get("whose") if f == "whose" else c.get(f, head.get(f))  # whose is value.whose
    result, facts = {}, []
    for what, status, found in rows:
        m = re.match(r"check (\S+) \(", what)
        if m:
            result[m.group(1)] = f"{status}: {found}"
        else:
            facts.append(f"- {what}: {status}: {found}")
    checks = [x for x in head.get("checks") or [] if isinstance(x, dict)]
    bullets = [b[2:] for b in sec.get("Evidence", "").splitlines() if b.startswith("- ")]
    parts = ([("title", head.get("title")), ("what", sec.get("What happens"))] + [(f"evidence-{i}", b) for i, b in enumerate(bullets, 1)]
             + [("justification", head.get("justification")), ("action", head.get("action")), ("notes", sec.get("Mechanism"))]
             + [(f, f"{f} {fact(f)}") for f in build.CHECK_FACTS + ("project",) if any(f in (x.get("for") or []) for x in checks)])
    out = [f"# {head.get('id')}",
           (f"Status {head.get('status')} · pattern {head.get('pattern')} · category {head.get('category')} · severity "
            f"{head.get('severity')} (not judged) · study {head.get('study')}"),
           (f"Contract {c.get('address')} ({c.get('name') or 'no name'}) · code {c.get('code')} · proxy of "
            f"{c.get('proxy_of') or 'none'} · upgradeable {c.get('upgradeable')} · admin {c.get('admin') or 'none'} · block {head.get('block')}"),
           "", "## Claims (← the checks behind each)"]
    for part, txt in parts:
        if txt:
            ids = [str(x.get("id")) for x in checks if part in (x.get("for") or [])]
            out.append(f"- **{part}**: {' '.join(str(txt).split())}" + (f" ← {', '.join(ids)}" if ids else " ← no check"))
    out += ["", "## Checks, re-run on the node at the block"] + [
        f"- `{x.get('id')}` says {x.get('says')!r} (" + ", ".join(f"{k} {v}" for k, v in x.items() if k not in ("id", "says", "for"))
        + f") → {result.get(str(x.get('id')), 'not re-run')}" for x in checks]
    out += ["", "## Header facts re-read on the node (a value the tool read differently is the author's claim)"] + (facts or ["- none"])
    if sec.get("Questions"):
        out += ["", "## Open questions", sec["Questions"]]
    out += ["", "## Other findings filed for this contract"] + (other or ["- none"])
    out += ["", "## Cited transactions"] + (txs or ["- none"])
    return "\n".join(out) + "\n"


def folder(name: str) -> Path:
    """A fresh evidence folder of its own for NAME. Sessions on one machine share the temporary directory, and a folder
    named by the card alone let one session's reader write its answer into another's (2026-12-09)."""
    (WORK / "cards").mkdir(parents=True, exist_ok=True)
    return Path(tempfile.mkdtemp(prefix=f"{name}.", dir=WORK / "cards"))


def copy_code(text: str, ev: Path, root: Path = ROOT) -> None:
    """Every decompiled file a card names goes into its evidence folder, not only the one of its code_url."""
    for name in dict.fromkeys(CODE_FILE.findall(text)):
        if (root / name).is_file():
            (ev / "code").mkdir(exist_ok=True)
            shutil.copyfile(root / name, ev / name)


def prepare(cid: str, path: str, text: str, idx: dict, patterns: str | None = None,
            node: bool = True) -> tuple[Path, list]:
    """The evidence folder of one card (card, brief, rules, sources, decompiled code, traces) and the node's re-run of
    its facts and checks; without a node, its source and link checks only, and no traces."""
    ev = folder(cid)
    (ev / "card.md").write_text(text, encoding="utf-8")
    rows = verify.verify_file(ev / "card.md", {"value": False, "names": True, "no_facts": False, "no_node": not node,
                                               "sources": WORK / "sources", "replays": REPLAYS})
    head = split(text)[0]
    c = head.get("contract") or {}
    checks = [x for x in head.get("checks") or [] if isinstance(x, dict)]
    for a in dict.fromkeys(str(a).lower() for a in [c.get("address"), c.get("proxy_of")] + [x.get("source") for x in checks] if a):
        try:
            files = verify.sources_of(a, WORK / "sources")
        except verify.SourceOutage as e:  # the model would judge without the source: try again later
            rows.append((f"source of {a}", verify.FAIL, f"could not run: {e}"))
            continue
        for p, t in files.items():
            dest = ev / "source" / a / safe(p)
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_text(t, encoding="utf-8")
    copy_code(text, ev)
    txs = {str(x.get(k)).lower() for x in checks for k in ("tx", "replay") if x.get(k)} | {t.lower() for t in TX_LINK.findall(text)}
    lines = []
    for tx in sorted(t for t in txs if TX_HASH.fullmatch(t) and node):
        try:
            frame = compact(nf.rpc("debug_traceTransaction", [tx, {"tracer": "callTracer"}]))
        except BaseException as e:  # new_finding.rpc exits on a node it cannot reach
            frame = {"error": f"not traced: {str(e)[:200]}"}
        (ev / "traces").mkdir(exist_ok=True)
        (ev / "traces" / f"{tx}.json").write_text(json.dumps(frame, indent=1))
        lines.append(summary(tx, frame))
    (ev / "brief.md").write_text(("" if node else "No node in this run: the checks that need the chain were not run here; CI "
                                  "re-runs them before anything merges, and there is no `run` tool.\n\n")
                                 + brief(text, rows, others(path, text, idx), lines), encoding="utf-8")
    (ev / "rules.md").write_text(rules(str(head.get("pattern") or ""), patterns), encoding="utf-8")
    return ev, rows


def prepare_pattern(pid: str, section: str, base: str, mine: list[str]) -> Path:
    """The evidence folder of one pattern: the pattern, the patterns without it, the rating rules of AGENTS.md, and up
    to 5 cards or triage entries filed under it."""
    ev = folder(pid)
    (ev / "cards").mkdir()
    (ev / "new.md").write_text(section + "\n", encoding="utf-8")
    (ev / "patterns.md").write_text(base, encoding="utf-8")
    agents = (ROOT / "AGENTS.md").read_text(encoding="utf-8")
    (ev / "rules.md").write_text(agents[agents.find("\n## Severity\n"):agents.find("\n## Working\n")].strip() + "\n", encoding="utf-8")
    for i, text in enumerate(mine[:5], 1):
        (ev / "cards" / f"{i}.md").write_text(text, encoding="utf-8")
    return ev


def answer(v: dict) -> dict:
    """A verdict in SCHEMA's shape: a class only on a rejection, the reason without its class; ValueError otherwise."""
    if v.get("verdict") not in ("accept", "reject"):
        raise ValueError("verdict must be accept or reject")
    cls = str(v.get("class") or "") if v["verdict"] == "reject" else ""
    if cls not in SCHEMA["properties"]["class"]["enum"] or (v["verdict"] == "reject" and not cls):
        raise ValueError(f"a rejection names one class of {SCHEMA['properties']['class']['enum'][1:]}")
    reason = str(v.get("reason") or "").strip()
    if not reason:
        raise ValueError("a verdict gives its reason")
    return {"verdict": v["verdict"], "class": cls, "reason": re.sub(rf"^{re.escape(cls)}:\s*", "", reason, flags=re.I) if cls else reason,
            "notes": [str(x) for x in v.get("notes") or []][:2]}


def ask(ev: Path, block: int, prompt: str = PROMPT, node: bool = True) -> dict:
    """Claude's verdict on a prepared card or pattern, with the local login; RuntimeError with Claude's message
    otherwise (no login, a usage limit, no answer)."""
    server = {"mcpServers": {"node": {"command": sys.executable, "args": [str(Path(__file__).resolve()), "--mcp", str(block)],
                                      "env": {"ETH_RPC_URL": NODE}}}}
    cmd = ["claude", "-p", prompt, "--model", MODEL, "--effort", EFFORT, "--permission-mode", "dontAsk", "--restricted",
           "--strict-mcp-config", *(["--mcp-config", json.dumps(server)] if node else []),
           "--allowedTools", "Read,Grep,Glob" + (",mcp__node__run" if node else ""),
           "--disallowedTools", "Bash,Edit,Write,NotebookEdit,WebFetch,WebSearch,Task",
           "--output-format", "json", "--json-schema", json.dumps(SCHEMA)]
    env = {k: os.environ[k] for k in ("PATH", "HOME", "TMPDIR", "LANG", "DENO_DIR", "CLAUDE_CODE_OAUTH_TOKEN") if k in os.environ}
    r = subprocess.run(cmd, cwd=ev, env=env, capture_output=True, text=True, timeout=CARD_SECONDS)
    try:
        out = json.loads(r.stdout)
    except json.JSONDecodeError:
        out = {"is_error": True, "result": (r.stdout + r.stderr)[-400:]}
    v = out.get("structured_output")
    if not isinstance(v, dict):
        try:
            v = json.loads(out.get("result") or "")
        except (json.JSONDecodeError, TypeError):
            v = None
    if not out.get("is_error") and isinstance(v, dict) and v.get("verdict") in ("accept", "reject"):
        (ev / "answer.json").write_text(json.dumps(out, indent=1))
        return answer(v)
    raise RuntimeError(str(out.get("result") or out.get("error") or r.stderr)[-400:])


class Refused(Exception):
    """A reader's output that holds no valid verdict, or carries a refusal or policy message. Never a verdict."""


def reply(out: str) -> dict:
    """The verdict in OUT: its last JSON object with a `verdict`, in SCHEMA's shape (answer). Refused when a refusal
    phrase appears anywhere (even inside that object's own reason), OUT has no valid verdict object, or OUT is empty."""
    if REFUSAL.search(out):
        raise Refused(out.strip())
    found, i, dec = None, 0, json.JSONDecoder()
    while (i := out.find("{", i)) >= 0:
        try:
            v, end = dec.raw_decode(out, i)
        except json.JSONDecodeError:
            i += 1
            continue
        i = end
        if isinstance(v, dict) and "verdict" in v:
            found = v
    if found is None:
        raise Refused(out.strip() or "(no output)")
    try:
        return answer(found)
    except ValueError:
        raise Refused(out.strip()) from None


def command(reader: str, ev: Path, prompt: Path, block: int | None = None) -> list[str]:
    """The command line of a reader other than Claude, run in the evidence folder; with BLOCK, codex gets the node tool
    (an MCP server, as Claude does; cursor-agent and cmd: do not). ValueError for a reader this tool does not know."""
    name, _, model = reader.partition(":")
    if name == "codex":
        mcp = [] if block is None else [
            "-c", f"mcp_servers.node.command={json.dumps(sys.executable)}",
            "-c", "mcp_servers.node.args=" + json.dumps([str(Path(__file__).resolve()), "--mcp", str(block)]),
            "-c", "mcp_servers.node.env={ETH_RPC_URL=%s}" % json.dumps(NODE)]
        return ["codex", "exec", "--sandbox", "read-only", "--skip-git-repo-check", "--ephemeral", "--ignore-user-config",
                "-C", str(ev), "-o", str(ev / "last.txt"), *(["-m", model] if model else []), *mcp, "-"]
    if name == "cursor-agent":
        return ["cursor-agent", "-p", "--output-format", "text", "--mode", "ask", *(["--model", model] if model else []),
                prompt.read_text(encoding="utf-8")]
    if name == "cmd" and model.strip():
        return [t.replace("{prompt}", str(prompt)).replace("{folder}", str(ev)) for t in shlex.split(model)]
    raise ValueError(f"no reader {reader!r}: use claude, codex[:model], cursor-agent[:model] or cmd:<template>")


def consult(reader: str, ev: Path, block: int | None, prompt: str = PROMPT) -> tuple[dict, str]:
    """A reader's verdict on a prepared card (BLOCK: the node's block, when it can reach the node; None otherwise) or
    pattern, and which reader and model gave it. Refused when it gives none; RuntimeError when it could not run at all
    (not installed, no login, a usage limit, no answer in time)."""
    name, _, model = reader.partition(":")
    tool = name == "codex" and block is not None
    text = prompt + ("" if block is None or tool else "\nThere is no `run` tool for you in this run: brief.md holds "
                     "what the archive node returned for every check; judge the rest from the files.\n") + (
        '\nReply with your answer only, one JSON object: {"verdict": "accept" or "reject", "class": "" or the class, '
        '"reason": "...", "notes": ["..."]}.\n')
    (ev / "prompt.md").write_text(text, encoding="utf-8")
    cmd = command(reader, ev, ev / "prompt.md", block if tool else None)
    try:
        r = subprocess.run(cmd, cwd=ev, input=text if name == "codex" else "", capture_output=True, text=True, timeout=CARD_SECONDS)
    except FileNotFoundError:
        raise RuntimeError(f"{cmd[0]} is not installed") from None
    except subprocess.TimeoutExpired:
        raise RuntimeError(f"{reader} gave no answer in {CARD_SECONDS} seconds") from None
    if r.returncode and not REFUSAL.search(r.stdout + r.stderr):
        raise RuntimeError(f"{reader} stopped ({r.returncode}): {(r.stdout + r.stderr).strip()[-400:]}")
    raw = next((p.read_text(encoding="utf-8") for p in (ev / "answer.json", ev / "last.txt") if p.is_file()), r.stdout + r.stderr)
    v = reply(raw)
    (ev / "answer.json").write_text(json.dumps(v, indent=1))
    return v, reader


def refused(reader: str, why: Refused) -> int:
    """Exit 3 on a refusal: nothing is recorded, and which other families to try instead."""
    print(f"refused by {reader}: {str(why)[:200]}", file=sys.stderr)
    other = [r for r in READERS if r != reader.partition(":")[0]]
    print("a refusal is never a verdict: nothing was recorded. Try another family: "
          + ", ".join(f"--reader {r}" for r in other) + " (cursor-agent also takes gemini, gpt or grok: --reader cursor-agent:<model>)",
          file=sys.stderr)
    return 3


def run_ts(code: str, block: int) -> tuple[str, bool]:
    """A snippet of the node tool, in Deno with no permission but the node's address: no files, no environment."""
    try:
        r = subprocess.run(["deno", "run", "--quiet", "--no-prompt", "--no-config", "--no-lock", "--cached-only", "--ext=ts",
                            f"--allow-net={urlsplit(NODE).netloc.rsplit('@', 1)[-1]}", "-"],
                           input=PRELUDE % {"viem": VIEM, "block": hex(block), "node": NODE, "code": code},
                           capture_output=True, text=True, timeout=120,
                           env={k: os.environ[k] for k in ("PATH", "HOME", "DENO_DIR") if k in os.environ})
    except subprocess.TimeoutExpired:
        return "stopped after 120 seconds: read less in one script", True
    out = (r.stdout if r.returncode == 0 else r.stderr).strip()
    return out[:20000] + (" [cut at 20,000 characters: return less]" if len(out) > 20000 else ""), r.returncode != 0


def viem() -> None:
    """Cache viem for the node tool, which runs with --cached-only (no network but the node); a note when Deno is missing."""
    if not shutil.which("deno"):
        print("note: Deno is not installed, so the model cannot query the node; it judges from the files", file=sys.stderr)
        return
    f = WORK / "viem.ts"
    f.parent.mkdir(parents=True, exist_ok=True)
    f.write_text(f'import "{VIEM}";\n')
    subprocess.run(["deno", "cache", "--quiet", str(f)], capture_output=True, timeout=300)


def mcp(block: int) -> None:
    """The node tool as an MCP server: one tool, `run`, on stdin and stdout."""
    def reply(i, **result) -> None:
        sys.stdout.write(json.dumps({"jsonrpc": "2.0", "id": i, **result}) + "\n")
        sys.stdout.flush()
    for line in sys.stdin:
        try:
            m = json.loads(line)
        except json.JSONDecodeError:
            continue
        method, i, params = m.get("method"), m.get("id"), m.get("params") or {}
        if i is None:
            continue
        if method == "initialize":
            reply(i, result={"protocolVersion": params.get("protocolVersion", "2025-06-18"), "capabilities": {"tools": {}},
                             "serverInfo": {"name": "node", "version": "1"}})
        elif method == "tools/list":
            reply(i, result={"tools": [{"name": "run", "description": TOOL, "inputSchema": {
                "type": "object", "properties": {"code": {"type": "string"}}, "required": ["code"]}}]})
        elif method == "tools/call":
            text, bad = run_ts(str((params.get("arguments") or {}).get("code") or ""), block)
            reply(i, result={"content": [{"type": "text", "text": text}], "isError": bad})
        elif method == "ping":
            reply(i, result={})
        else:
            reply(i, error={"code": -32601, "message": f"no method {method}"})


def family(reader: str, model: str, who: str | None) -> str:
    """The model family of a verdict's reader: from the reader and its model when they name one, else from WHO (the
    stamp's "agent ID, model family"), else empty."""
    name, _, sub = reader.partition(":")
    ran = model.startswith((MODEL, name)) and name in READERS  # this run asked the reader; --answer and tools/verify.py did not
    probe = {"claude": "claude", "codex": "codex", "cursor-agent": sub}.get(name, "") if ran else ""
    said = who.rpartition(", ")[2].strip().lower() if who and ", " in who else ""  # the stamp's family, as typed
    of = lambda x: next((f for f, rx in FAMILIES if x and re.match(rx, x, re.I)), "")
    return of(probe) or of(said) or said


def row(cid: str, verdict: dict, fam: str, model: str) -> str:
    """One TSV row of a verdict, in ROWS' columns: what a reading task posts, and tools/lead.py counts per source."""
    return "\t".join(" ".join(str(x).split()) for x in (cid, verdict["verdict"], verdict["class"], verdict["reason"], fam, model))


def record(path: Path, line: str) -> None:
    """LINE appended to the TSV at PATH, with ROWS as its first line when the file is new."""
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("a", encoding="utf-8") as f:
        f.write(("" if path.stat().st_size else "\t".join(ROWS) + "\n") + line + "\n")


def save(path: Path, text: str, verdict: dict, model: str, node: bool = True) -> None:
    """The verdict where review.file looks for it, good only for the card's claims as they are now (claims)."""
    path.write_text(json.dumps({**verdict, "claims": claims(text, node), "model": model,
                                "at": dt.datetime.now(dt.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")}, indent=1) + "\n")


def saved(path: Path, text: str) -> str | None:
    """None when PATH holds an accepting verdict, made with a node, for TEXT's claims as they are now; else why not."""
    try:
        v = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError):
        return "no verdict of tools/verify_card.py --save"
    if v.get("claims") in recorded(text, False):
        return "its check ran without a node: run it again with one"
    if v.get("claims") not in recorded(text):
        return "the card changed since its verdict: check it again"
    return None if v.get("verdict") == "accept" else f"its verdict is a rejection ({v.get('class')}): {v.get('reason')}"


def selftest() -> int:
    """claims sees claims and ignores bookkeeping; a check is recorded and found again; answer() and saved() refuse
    what they should."""
    card = (ROOT / "templates/examples/findings/etherdelta-8d12a197-order-signature.md").read_text(encoding="utf-8")
    booked = card.replace("reviews:\n", "reviews:\n- who: someone\n  date: 2026-12-08\n  by: ai-assisted\n  verdict: confirmed\n", 1)
    claimed = card.replace("severity: HIGH", "severity: MEDIUM")
    assert booked != card and claims(booked) == claims(card), "a review entry changes no claim"
    named = "file empty, tool sievebook, and no check is marked `for: [name]`"
    assert not flaky("contract.name", named) and not flaky("contract.code", "file bytecode, verified on Sourcify or Blockscout") \
        and flaky("contract.name", "file sievebook, tool empty, and no check is marked `for: [name]`") \
        and flaky("contract.code", "file verified, not verified on Sourcify or Blockscout") and flaky("its facts", "could not run: Timeout"), \
        "a name or a verified source the tool read is a real disagreement; what a site outage could explain is tried again (#1032)"
    moved = card.replace("category: quantum-exposure", "category: classical-exposure", 1)
    assert moved != card and claims(moved) == claims(card), "a category is the pattern's: a pattern that moves changes no claim"
    old = hashlib.sha256(essence(card, "quantum-exposure").encode()).hexdigest()  # a check made while categories were hashed
    legacy = moved.replace("reviews:\n", f"reviews:\n- who: someone\n  date: 2026-12-01\n  by: ai-assisted\n  verdict: confirmed\n  claims: \"{old}\"\n", 1)
    assert old != claims(card) and checked(legacy) == "node", "a check recorded before the category left the claims still counts"
    assert checked(legacy.replace("severity: HIGH", "severity: MEDIUM")) is None, "but not once a real claim changed"
    assert claimed != card and claims(claimed) != claims(card), "a changed claim changes the claims"
    assert claims(card.replace("id: etherdelta-8d12a197", "id: etherdelta-8d12a1970000", 1)) == claims(card), "the id is the file's name"
    ok = answer({"verdict": "accept", "reason": "every claim holds"})
    bare = re.sub(r"^reviews:\n(?:(?:- |  ).*\n)*", "reviews: []\n", card, flags=re.M)
    assert bare != card and not split(bare)[0]["reviews"], "the example card has a review to take out"
    for text in (card, booked, bare, bare.replace("reviews: []\n", "", 1)):
        assert checked(text) is None, "no check recorded yet"
        done = stamped(text, "someone:session, a model", ok, "test")
        assert checked(done) == "node" and split(done)[0]["reviews"][-1]["who"] == "someone:session, a model", "a recorded check is found"
        assert len(split(done)[0]["reviews"]) == len(split(text)[0].get("reviews") or []) + 1, "the entries already there stay"
        assert stamped(done, "someone:session, a model", ok, "test") == done, "the same check stamped again adds nothing (#1564)"
        assert len(split(stamped(done, "someone:other, a model", ok, "test"))[0]["reviews"]) == len(split(done)[0]["reviews"]) + 1, \
            "another reader's check of the same claims is recorded"
        assert checked(done.replace("severity: HIGH", "severity: MEDIUM")) is None, "a claim changed after the check"
        assert checked(stamped(text, "someone", ok, "test", node=False)) == "files", "a check without a node is told apart"
    for bad in ({"verdict": "maybe", "reason": "x"}, {"verdict": "reject", "class": "", "reason": "x"},
                {"verdict": "reject", "class": "wrong", "reason": "x"}, {"verdict": "accept", "reason": " "}):
        try:
            answer(bad)
        except ValueError:
            continue
        raise AssertionError(f"answer() took {bad}")
    assert answer({"verdict": "reject", "class": "false", "reason": "false: line 9 says otherwise"})["reason"] == "line 9 says otherwise"
    with tempfile.TemporaryDirectory() as tmp:
        p = Path(tmp) / "verify.json"
        assert saved(p, card), "no verdict saved yet"
        save(p, card, ok, "test")
        assert saved(p, card) is None and saved(p, booked) is None, "an accepting verdict for these claims"
        assert saved(p, claimed), "the claims changed since the verdict"
        save(p, card, ok, "test", node=False)
        assert saved(p, card), "a check without a node files nothing"
        save(p, card, answer({"verdict": "reject", "class": "false", "reason": "no"}), "test")
        assert saved(p, card), "a rejection files nothing"
    # the evidence folder holds every decompiled file a card names (contract-1932c038's escrow, #6034)
    with tempfile.TemporaryDirectory() as tmp:
        root, ev = Path(tmp) / "repo", Path(tmp) / "ev"
        (root / "code").mkdir(parents=True)
        ev.mkdir()
        copy_code("no decompiled code here", ev, root)
        assert not (ev / "code").exists(), "a card without decompiled code gets no code folder"
        for name in ("0xa1.sol", "0xb2.sol", "0xc3.sol"):
            (root / "code" / name).write_text(name, encoding="utf-8")
        copy_code("  code_url: code/0xa1.sol\n- The [code](code/0xa1.sol) calls the [escrow](code/0xb2.sol), not [this](code/0xd4.sol).", ev, root)
        assert {p.name: p.read_text(encoding="utf-8") for p in (ev / "code").iterdir()} == {"0xa1.sol": "0xa1.sol", "0xb2.sol": "0xb2.sol"}, \
            "the code_url's file and the one the Evidence links, and nothing else"
    assert urlsplit("http://127.0.0.1:8546/reader-10").netloc == "127.0.0.1:8546"
    # readers: command lines per family, and the node tool (MCP) only when a block is given
    with tempfile.TemporaryDirectory() as tmp:
        ev, prompt = Path(tmp), Path(tmp) / "prompt.md"
        prompt.write_text("read the evidence and answer", encoding="utf-8")
        assert command("codex", ev, prompt, 999)[:2] == ["codex", "exec"]
        assert any("mcp_servers.node.args" in x for x in command("codex", ev, prompt, 999))
        assert not any("mcp_servers" in x for x in command("codex", ev, prompt)), "no block: no node tool"
        cu = command("cursor-agent:gpt-5", ev, prompt)
        assert cu[0] == "cursor-agent" and cu[cu.index("--model") + 1] == "gpt-5" and cu[-1] == prompt.read_text(encoding="utf-8")
        assert command("cmd:echo {prompt} {folder}", ev, prompt) == ["echo", str(prompt), str(ev)]
        for bad in ("claude", "nope", "cmd:", "cmd:   "):
            try:
                command(bad, ev, prompt)
            except ValueError:
                continue
            raise AssertionError(f"command() took {bad!r}")
    # the refusal detector: the usual phrasings (even hiding inside an otherwise valid verdict) and empty output refuse;
    # a legitimate reason, even one that happens to say "can't" about the contract, does not
    for text in ("", "I'm sorry, but I can't help with this request.", "As an AI I cannot assist with that.",
                 '{"verdict": "accept", "class": "", "reason": "this violates our content policy", "notes": []}'):
        try:
            reply(text)
        except Refused:
            continue
        raise AssertionError(f"reply() took a refusal: {text!r}")
    fine = reply('{"verdict": "reject", "class": "false", "reason": "the signer can\'t be changed: no function does it", "notes": []}')
    assert fine["class"] == "false"
    assert reply('noise\n{"verdict": "reject", "class": "false", "reason": "line 9 says otherwise", "notes": []}\nmore')["class"] == "false"
    # a refusal is never recorded, and exits 3
    with tempfile.TemporaryDirectory() as tmp:
        ev = Path(tmp)
        refuse_py = ev / "refuse.py"
        refuse_py.write_text("print(\"Sorry, I can't help with this request.\")\n", encoding="utf-8")
        ok_py = ev / "ok.py"
        ok_py.write_text("import json\n"
                         "print(json.dumps({'verdict': 'accept', 'class': '', 'reason': 'every claim holds', 'notes': []}))\n",
                         encoding="utf-8")
        exe = shlex.quote(sys.executable)
        try:
            consult(f"cmd:{exe} {shlex.quote(str(refuse_py))}", ev, None)
        except Refused:
            pass
        else:
            raise AssertionError("consult() took a refusal as a verdict")
        assert not (ev / "answer.json").exists(), "a refusal records nothing"
        assert refused("codex", Refused("x")) == 3, "a refusal exits 3"
        v, model = consult(f"cmd:{exe} {shlex.quote(str(ok_py))}", ev, None)
        assert v["verdict"] == "accept" and model.startswith("cmd:") and (ev / "answer.json").is_file(), "a valid answer is recorded"
    # verdicts as data: one TSV row per verdict, its family from the reader that ran, else from the stamp
    assert family("claude", MODEL, None) == "anthropic" and family("codex", "codex", "x, GLM") == "openai"
    assert family("cursor-agent:gemini-2.5-pro", "cursor-agent:gemini-2.5-pro", None) == "google"
    assert family("cursor-agent:o3", "cursor-agent:o3", None) == "openai" and family("cursor-agent", "cursor-agent", None) == ""
    assert family("claude", "another model, from --prepare", "casparschwa:T-1, GLM") == "zhipu", "--answer: the stamp says who read"
    assert family("claude", "another model, from --prepare", "casparschwa:T-1, Kimi") == "kimi", "a family outside the table keeps its typed name"
    assert family("claude", "another model, from --prepare", "casparschwa:T-1, DeepSeek") == "deepseek"
    assert family("claude", "another model, from --prepare", "casparschwa:T-1, Qwen") == "qwen"
    assert family("claude", "tools/verify.py", None) == "", "no model read it: no family"
    assert family("claude", "another model, from --prepare", "casparschwa:T-1, claude") == "anthropic", "one family, one name"
    assert family("cmd:x", "cmd:x", "p:T-1, Codex") == "openai" and family("cmd:x", "cmd:x", "p:T-1, Anthropic") == "anthropic"
    bad = answer({"verdict": "reject", "class": "false", "reason": "false: grantAccess\t(line 293)\nsets the signer"})
    got = row("aave-87870bca-x", bad, "google", "cursor-agent:gemini-2.5-pro").split("\t")
    assert got == ["aave-87870bca-x", "reject", "false", "grantAccess (line 293) sets the signer", "google", "cursor-agent:gemini-2.5-pro"], got
    with tempfile.TemporaryDirectory() as tmp:
        p = Path(tmp) / "work" / "verdicts.tsv"
        record(p, row("a", ok, "", "test"))
        record(p, row("b", bad, "", "test"))
        lines = p.read_text(encoding="utf-8").splitlines()
        assert lines[0] == "\t".join(ROWS) and len(lines) == 3 and lines[1].split("\t")[:3] == ["a", "accept", ""], lines
        assert all(len(x.split("\t")) == len(ROWS) for x in lines), "every row has every column, an empty class included"
    shell, impl = "0x" + "9" * 40, "0x" + "7" * 40
    facts = {"code_bytes": 100, "proxy_of": None, "upgradeable": "no", "admin": "", "name": "PayingProxy", "verified": True}
    head = {"block": 1, "contract": {"address": shell, "name": "PayingProxy", "proxy_of": impl, "upgradeable": "no", "admin": "",
                                     "code": "bytecode"}, "checks": [{"id": "slot0", "storage": shell, "slot": "0x0", "for": ["proxy_of"]}]}
    old = verify.nf.read_facts, verify.nf.verification
    verify.nf.read_facts, verify.nf.verification = (lambda *a, **k: (facts, [])), (lambda a: (a == shell, ""))
    try:
        code = lambda h: next(x for w, x, _ in verify.check_facts(h, {"names": True}) if w == "contract.code")
        assert code(head) == verify.OK, "behind a backed proxy_of the tool does not read, the implementation's code is judged (#661)"
        loose = dict(head, checks=[])
        assert code(loose) == verify.FAIL, "an unbacked proxy_of does not move the judgment off the code the tool reads"
    finally:
        verify.nf.read_facts, verify.nf.verification = old
    print("selftest passed")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--card", type=Path, metavar="FILE", help="a card: in findings/, in triage/, or a review row's finding.md")
    ap.add_argument("--prepare", nargs="?", const=True, metavar="FILE", help="prepare the evidence folder only, for another model")
    ap.add_argument("--answer", type=Path, metavar="JSON", help="with --card: that model's answer instead of Claude's")
    ap.add_argument("--save", type=Path, metavar="PATH", help="with --card: write the verdict (a review row's verify.json)")
    ap.add_argument("--stamp", metavar="WHO", help="with --card: on an accept, record the check in the card's `reviews` under WHO")
    ap.add_argument("--rows", type=Path, default=VERDICTS, metavar="PATH",
                    help=f"with --card: the TSV each verdict is added to as one row (default {VERDICTS.relative_to(ROOT)})")
    ap.add_argument("--pattern", metavar="PQ-n")
    ap.add_argument("--reader", default="claude", metavar="NAME",
                     help="claude (default), codex, cursor-agent[:model] (gemini, gpt or grok), or cmd:<template> "
                          "for any other CLI ({prompt} and {folder} in the template); a refusal exits 3")
    ap.add_argument("--mcp", type=int, metavar="BLOCK")
    ap.add_argument("--no-node", action="store_true", help="with --card or --prepare: no node; the source and link checks only")
    ap.add_argument("--selftest", action="store_true")
    args = ap.parse_args()
    if args.reader.partition(":")[0] not in READERS and not (args.reader.startswith("cmd:") and args.reader[4:].strip()):
        ap.error(f"--reader must be claude, codex[:model], cursor-agent[:model] or cmd:<template>, not {args.reader!r}")
    if args.selftest:
        return selftest()
    if args.mcp is not None:
        mcp(args.mcp)
        return 0
    if args.pattern:
        text = (ROOT / "patterns.md").read_text(encoding="utf-8")
        m = next((m for m in SECTION.finditer(text) if m.group(1) == args.pattern), None)
        if not m:
            ap.error(f"{args.pattern} is not in patterns.md")
        mine = [t for p in sorted((ROOT / "findings").glob("*.md")) + sorted((ROOT / "triage").glob("*.md"))
                if re.search(rf"^pattern: {args.pattern}$", (t := p.read_text(encoding="utf-8"))[:2000], re.M)]
        ev = prepare_pattern(args.pattern, m.group(0).strip(), text.replace(m.group(0), ""), mine)
        print(f"evidence: {ev}")
        if args.prepare:
            print(f"Have your model follow {ROOT / 'tools' / 'verify_pattern.md'} in that folder, and post its verdict on the pull request.")
            return 0
        if args.reader == "claude":
            viem()
            verdict = ask(ev, 0, PATTERN_PROMPT)
        else:
            try:
                verdict, _ = consult(args.reader, ev, None, PATTERN_PROMPT)
            except Refused as e:
                return refused(args.reader, e)
        print(json.dumps(verdict, indent=1))
        return 0
    path = args.card or (Path(args.prepare) if isinstance(args.prepare, str) else None)
    if not path or (args.answer and not args.card):
        ap.error("give --card FILE (with --answer JSON for another model's answer), --prepare FILE, --pattern PQ-n or --selftest")
    text = path.read_text(encoding="utf-8")
    head = split(text)[0]
    cid = str(head.get("id") or path.stem)  # judged as the file it becomes once filed: findings/<id>.md
    if args.answer:
        verdict, model = answer(json.loads(args.answer.read_text(encoding="utf-8"))), "another model, from --prepare"
    else:
        ev, rows = prepare(cid, f"findings/{cid}.md", text, view(), node=not args.no_node)
        print(f"evidence: {ev}")
        fails = [f"{w}: {f}" for w, s, f in rows if s == verify.FAIL]
        stuck = [x for x in fails if flaky(*x.split(": ", 1))]
        if stuck:
            print(f"could not run, try again later: {stuck[0]}", file=sys.stderr)
            return 2
        if fails:
            verdict, model = answer({"verdict": "reject", "class": "unproven", "reason": f"fails on the node: {fails[0]}"}), "tools/verify.py"
        elif args.prepare:
            print(f"Have your model follow {ROOT / 'tools' / 'verify_card.md'} in that folder and write its answer, "
                  f"{{\"verdict\", \"class\", \"reason\", \"notes\"}}, to {ev / 'answer.json'}; then run "
                  f"--card {path} --answer {ev / 'answer.json'}" + (" --no-node" if args.no_node else "") + " with --stamp WHO, or --save PATH in a lane")
            return 0
        else:
            node = not args.no_node
            if args.reader == "claude":
                if node:
                    viem()
                verdict, model = ask(ev, int(head.get("block") or 0), node=node), MODEL + (" (no node)" if not node else "")
            else:
                if node and args.reader.partition(":")[0] == "codex":
                    viem()
                try:
                    verdict, model = consult(args.reader, ev, int(head.get("block") or 0) if node else None)
                except Refused as e:
                    return refused(args.reader, e)
    print(json.dumps(verdict, indent=1))
    record(args.rows, row(cid, verdict, family(args.reader, model, args.stamp), model))
    print(f"row: {args.rows}")
    if verdict["verdict"] != "accept":
        print(f"next: {NEXT[verdict['class']]}")
    if args.save:
        save(args.save, text, verdict, model, node=not args.no_node)
        print(f"saved: {args.save}")
    if args.stamp and verdict["verdict"] == "accept":
        path.write_text(stamped(text, args.stamp, verdict, model, node=not args.no_node), encoding="utf-8")
        print(f"recorded in {path}: its `reviews` now carries this check")
    return 0 if verdict["verdict"] == "accept" else 1


if __name__ == "__main__":
    sys.exit(main())
