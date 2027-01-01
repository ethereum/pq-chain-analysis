#!/usr/bin/env python3
"""Flags what readers send our candidates back for. Run it on a batch before it goes to a reader.

  uv run --with pyyaml python lint.py REPO [FILES...] [--who parithosh] [--node] [--held held.json] [--json out.json]

REPO is a checkout; without FILES it reads every candidate in triage/ and findings/ whose first source names --who.
--node also asks ETH_RPC_URL (one request at a time, at each card's block) which signer forms the code has.
A flag is a lead: read the line before you change a card.
"""
import argparse, collections, glob, json, os, re, sys, urllib.request
from fractions import Fraction as F
import yaml
Y = getattr(yaml, "CSafeLoader", yaml.SafeLoader)
A = argparse.ArgumentParser(); A.add_argument("repo"); A.add_argument("files", nargs="*"); A.add_argument("--who", default="parithosh")
A.add_argument("--node", action="store_true"); A.add_argument("--held"); A.add_argument("--json"); A.add_argument("--quiet", action="store_true")
a = A.parse_args(); a.held = a.held and os.path.abspath(a.held); a.json = a.json and os.path.abspath(a.json); os.chdir(a.repo); sys.path.insert(0, "tools")
SCALE = {"thousand": 3, "million": 6, "billion": 9, "trillion": 12, "k": 3, "M": 6, "B": 9}
NUM = r"(\d{1,3}(?:,\d{3})+|\d+)(?:\.(\d+))?(?:\s*(thousand|million|billion|trillion|(?<=\d)[kMB])\b)?"
AMT = re.compile(r"(?<![\w.,/#-])(\$)?" + NUM + r"(?:\s+([^\s,;:()]*[A-Za-z][^\s,;:()]*))?")
MONTH = re.compile(r"^(January|February|March|April|May|June|July|August|September|October|November|December)")
NOTTOKEN = {"ECDSA", "BLS", "Safes", "Safe", "EigenPods", "Ethereum", "Wormhole", "UTC", "P-256", "RSA", "I", "SP1", "DVNs", "ERC-20", "NFTs", "ECDSA-signed"}

def value(m, i=2):
    w, f, s = m[i], m[i + 1], m[i + 2]
    sh = SCALE.get(s or "", 0) - len(f or "")
    z = len(w) - len(w.rstrip("0,")) - w[len(w.rstrip("0,")):].count(",") if not f and not s else 0  # 172,000 is rounded to thousands
    return F(int(w.replace(",", "") + (f or ""))) * F(10) ** sh, F(10) ** (sh + (z if z >= 3 else 0))

def amounts(text):
    t = re.sub(r"\]\([^)]*\)", "]", text); out = []
    for m in AMT.finditer(t):
        unit = re.sub(r"(['’]s)?[.\]'\"’*]*$", "", m[5] or "").strip("[")
        if not m[1] and (not re.search(r"[A-Z₮]", unit) or MONTH.match(unit) or unit in NOTTOKEN or re.match(r"^[A-Z][a-z]+$", unit)): continue
        v, u = value(m)
        if v == 0: continue
        out.append((v, u, "$" if m[1] else unit, m[0].strip(), t[max(0, m.start() - 40):m.end() + 30].replace("\n", " ")))
    return out

def ints(x):
    if isinstance(x, bool) or x is None: return
    if isinstance(x, int): yield x
    elif isinstance(x, (list, tuple)):
        for y in x: yield from ints(y)
    elif isinstance(x, str):
        if re.fullmatch(r"\d+", x): yield int(x)
        elif re.fullmatch(r"0x[0-9a-fA-F]{64,}", x):
            for i in range(2, len(x) - 63, 64): yield int(x[i:i + 64], 16)

def fits(v, s, ulp):
    return abs(v - s) <= max(ulp, s / 1000)

def backed(v, ulp, unit, checks, head, part):
    """'own' a check for this part shows it, 'other' a check of another part does, 'sum' two or more add up to it, '' none"""
    res = ""; pool = []
    usd = (head.get("value") or {}).get("usd")
    if unit == "$" and usd and fits(F(usd), v, ulp): return "own"
    for c in checks:
        hit = False
        for m in AMT.finditer(str(c.get("says") or "")):
            w, wu = value(m); pool.append((w, "$" if m[1] else (m[5] or "")))
            if fits(w, v, max(ulp, wu)) and (unit != "$" or m[1]): hit = True
        if unit != "$":
            for n in list(ints(c.get("is"))) + list(ints(c.get("min"))) + list(ints(c.get("value"))):
                if n < 1000 and F(n) != v: continue
                if F(n) == v or any(fits(F(n, 10 ** d), v, ulp) for d in (6, 8, 9, 12, 18, 2, 4, 5, 10, 24, 27)): hit = True
        if hit:
            if part in (c.get("for") or []): return "own"
            res = "other"
    if res: return res
    same = [w for w, u in pool if (u == "$") == (unit == "$")][:14]
    import itertools
    for k in (2, 3, 4):
        for s in itertools.combinations(sorted(set(same)), k):
            if fits(sum(s), v, ulp): return "sum"
    return ""

def section(body, name):
    m = re.search(rf"^### {name}\n(.*?)(?=^### |\Z)", body, re.S | re.M); return m[1].strip() if m else ""

def front(h, b):
    w = b.split("## What happens")[1].split("## Evidence")[0]; e = b.split("## Evidence")[1].split("## Reviewer notes")[0]
    p = {"title": h.get("title") or "", "justification": h.get("justification") or "", "action": h.get("action") or "", "what": w.strip()}
    for i, l in enumerate(re.findall(r"^- (.*?)(?=^- |\Z)", e.strip(), re.S | re.M), 1): p[f"evidence-{i}"] = l.strip()
    return p

SHORT = re.compile(r"\bno-vouch\b|\bthird-party\b|\bno-signature\b|\bunfixed\b|\bPQ-\d+\b|(?-i:\bCHECKED\b|\bINFERRED\b)|\bread at block\b|\bdust\b|\blimb \d|\bparent card\b|\bcode family\b|\bkey-group\b|\bliveness\b|\bfunds-(?:loss|locked)\b|\bEOAs?\b|\bpre-?image\b|\bthis row\b|\bfork-run\b", re.I)
DEBT = re.compile(r"\bowes\b|\bdebts?\b|\bborrow(?:s|ed|ing)?\b|\bloans?\b|\bleveraged\b", re.I)
HOLDS = re.compile(r"\b(?:holds?|holding|keeps?|pools?)\b[^.]{0,60}\b(?:deposits?|users'|customers'|depositors'|stakers'|players')|every deposit|\bdeposits\b[^.]{0,30}\b(?:are here|it holds)|\bempt(?:y|ies)\b", re.I)
CARD = re.compile(r"\b[a-z0-9_]+-[0-9a-f]{8}-[a-z][a-z0-9-]*[a-z0-9]\b")
have = {os.path.basename(p)[:-3] for d in ("triage", "findings", "fixed") for p in glob.glob(d + "/*.md")}
flags = collections.defaultdict(list); cards = {}

def flag(f, kind, msg): flags[f].append((kind, msg))

# node -------------------------------------------------------------------------------------------------------------
CACHE = os.environ.get("LINT_CACHE"); _c = {}
if CACHE and os.path.exists(CACHE):
    for l in open(CACHE):
        k, v = json.loads(l); _c[tuple(k)] = v
def rpc(m, *p):
    k = (m, json.dumps(p))
    if k not in _c:
        for t in range(4):
            try:
                r = urllib.request.Request(os.environ["ETH_RPC_URL"], json.dumps({"jsonrpc": "2.0", "id": 1, "method": m, "params": p}).encode(), {"Content-Type": "application/json", "User-Agent": "curl/8"})
                j = json.load(urllib.request.urlopen(r, timeout=40))
                _c[k] = j.get("result") if "result" in j or j.get("error", {}).get("code") in (3, -32000) else None
                if "result" in j or "error" in j: break
            except Exception: _c[k] = None
        if CACHE and _c.get(k) is not None: open(CACHE, "a").write(json.dumps([k, _c[k]]) + "\n")
    return _c[k]
SLOT0, PLAIN = {}, set()  # what the cards' own checks already read: a Safe's singleton, an owner with no code
def code_of(x, B, proxy=None):
    """(address whose code answers, code): the Safe singleton in slot 0, else the card's proxy_of, else a clone's target, else itself"""
    if x.lower() in SLOT0:
        y = SLOT0[x.lower()]; c = rpc("eth_getCode", y, "latest") or "0x"
        if len(c) > 700: return y, c
    st = rpc("eth_getStorageAt", x, "0x0", B) or "0x0"; own = rpc("eth_getCode", x, B) or "0x"
    for y in ([proxy] if proxy else []) + (["0x" + st[-40:]] if len(own) < 700 and int(st, 16) >> 160 == 0 and int(st, 16) > 2 ** 100 else []) + (["0x" + own[22:62]] if own.startswith("0x363d3d373d3d3d363d73") else []):
        c = rpc("eth_getCode", y, B) or "0x"
        if len(c) > 100: return y, c
    return x, own
def form(x, B, proxy=None):
    y, c = code_of(x, B, proxy); return y, ("L" if "20c13b0b" in c else "") + ("N" if "1626ba7e" in c else "")
def owners(x, B):
    r = rpc("eth_call", {"to": x, "data": "0xa0e67e2b"}, B) or ""
    return ["0x" + r[2 + 64 * i + 24:2 + 64 * (i + 1)] for i in range(2, 2 + int(r[66:130], 16))] if 194 <= len(r) < 20000 else []

def node_checks(f, h, p):
    act = p["action"]; B = hex(h["block"]); x = h["contract"]["address"]; proxy = h["contract"].get("proxy_of")
    if "isValidSignature" in act:
        said = ("L" if "(bytes,bytes)" in act else "") + ("N" if "bytes32" in act else "")
        y, has = form(x, B, proxy); own = next((c["is"] for c in h["checks"] if str(c.get("fn", "")).startswith("getOwners") and str(c.get("call", "")).lower() == x.lower() and isinstance(c.get("is"), list)), None) or owners(x, B)
        inner = {o: form(o, B)[1] for o in own if o.lower() not in PLAIN and len(rpc("eth_getCode", o, B) or "0x") > 60}
        allf = {has} | {v for v in inner.values() if v}
        if not said: flag(f, "2 form", "the action names isValidSignature without its form")
        elif not has and not any(inner.values()): flag(f, "2 form", f"the code at {y[:10]} has neither form")
        elif not any(set(said) <= set(v) for v in allf): flag(f, "2 form", f"action says {said}, the code at {y[:10]} has {has or 'none'}, owner contracts {inner}")
        elif has and not set(said) & set(has): flag(f, "2 form", f"action says {said}, true only of owner contracts {inner}; the wallet's {y[:10]} has {has}")
        # the checks behind the form read the code this wallet runs
        for c in h["checks"]:
            t = c.get("bytecode") or c.get("source")
            if "byte for byte" in str(p.get("notes")): break  # the card says the cited source is a copy of the code
            if t and ({"action"} & set(c.get("for") or [])) and re.search(r"singleton|isValidSignature|legacy|1271", str(c.get("says"))) and t.lower() not in {y.lower(), x.lower()} | {form(o, B)[0].lower() for o in inner}:
                flag(f, "2 form", f"check {c['id']} reads {t[:10]}, the wallet runs {y[:10]}"); break

# cards ------------------------------------------------------------------------------------------------------------
files = a.files or sorted(glob.glob("triage/*.md") + glob.glob("findings/*.md"))
for f in files:
    t = open(f).read()
    if not a.files and ("\nstatus: candidate" not in t[:3000] or a.who not in t): continue
    _, hh, b = t.split("---\n", 2)
    try: h = yaml.load(hh, Y)
    except yaml.YAMLError: h = yaml.safe_load(hh)  # the C loader refuses surrogate escapes that the Python one reads
    if not a.files and a.who not in str(((h.get("sources") or [{}])[0]).get("who")): continue
    cards[f] = h; p = front(h, b); ck = h.get("checks") or []; v = h.get("value") or {}; notes = section(b, "Checks"); q = section(b, "Questions")
    # 1 amounts and debts
    for part, text in p.items():
        for val, ulp, unit, w, ctx in amounts(text):
            r = backed(val, ulp, unit, ck, h, part)
            ref = [c["id"] for c in ck if c.get("ref") and part in (c.get("for") or [])]
            if r == "" and unit == "$" and any(fits(value(m)[0], val, ulp) for m in AMT.finditer(notes) if m[1]) and any(re.search(r"\bhold|\btakes?\b|collateral|deposit|balance", str(c.get("says"))) and re.search(r"\d", str(c.get("says"))) or c.get("fn", "").startswith("balanceOf") for c in ck if part in (c.get("for") or [])):
                continue  # the notes work the dollars out, and a check reads what is held
            if r == "": flag(f, "1 amount" if not ref else "1 amount, only in a linked record", f"{part}: …{ctx}…")
            elif r in ("other", "sum") and part.startswith(("what", "evid")): flag(f, "1 amount, check not named for the part" if r == "other" else "1 amount, a sum", f"{part}: {w}")
        if DEBT.search(text) and not re.search(r"\b(no|without|free of) (debt|loan)", text) and not any(DEBT.search(str(c.get("says"))) or re.search("debt|borrow|loan", str(c.get("fn"))) for c in ck):
            flag(f, "1 debt", f"{part}: {text[max(0, DEBT.search(text).start() - 60):][:140]}")
    # 3 whose
    who = v.get("whose"); reading = [l for l in notes.split("\n") if re.search(r"whose money|who paid|whose the money|paid in|stakers|depositors|customers|holders|users' |players", l, re.I)]
    role = [c["id"] for c in ck if "whose" in (c.get("for") or [])]
    if who and v.get("usd") and not reading: flag(f, "3 whose, no reading" if not role else "3 whose, a check but no line in Checks", f"{who}, ${v['usd']:,}, checks {role[:3]}")
    if who and not v.get("usd") and not reading and not role: flag(f, "3 whose, empty contract, no reading", str(who))
    if who and re.search(r"whose`?( is| are| stays?| was)? left (empty|open)|`whose` (stays|is) (empty|open)", notes + q): flag(f, "3 whose, the notes say open", who)
    if who:
        for l in reading:
            m = re.search(r"paid in (?:about )?\$" + NUM + r"[^.]*?(?:\.\d[^.]*?)*?took (?:back |out )(?:about )?\$" + NUM, l)
            if m:
                g = [None, *m.groups()]; i, o = value(g, 1)[0], value(g, 4)[0]
                if o >= i: flag(f, "3 whose, owners took out more", l[:260])
            if re.search(r"paid in nothing|No owner paid in", l): flag(f, "3 whose, owners paid nothing", l[:260])
            if re.search(r"passed (it|them|on|the)|through (the|an) owner|forward", l): flag(f, "3 whose, money passed on", l[:260])
            if re.search(r"newly minted|\bminted\b|relayer|relayed", l): flag(f, "3 whose, minted or relayed", l[:260])
            if re.search(r"funded|gave (an |the )?owner|first ETH", l) and not re.search(r"more than half|all (of )?|\d\d(\.\d)?%", l): flag(f, "3 whose, funder without a share", l[:260])
    if not who and v.get("usd") and not q: flag(f, "3 whose empty, no question asked", f"${v['usd']:,}")
    # 4 deposits of an empty contract
    kept = any(("balance" in str(c.get("fn", "")).lower() or "holds" in str(c.get("says"))) and any(n > 0 for n in ints(c.get("is"))) for c in ck)
    if not v.get("usd") and v.get("basis") == "held" and not kept:
        for part, text in p.items():
            m = HOLDS.search(text)
            if m and not re.search(r"holds? nothing|is empty|holds? none|nothing now|holds? 0 ETH|no (ETH|money|deposits)|built to", text): flag(f, "4 deposits, $0 held", f"{part}: …{text[max(0, m.start() - 50):m.end() + 60]}…")
    # 5 words, project, links
    if str((h.get("contract") or {}).get("project")).lower() in ("safe", "gnosis-safe", "gnosis"): flag(f, "5 project: safe", h["contract"]["project"])
    for part, text in p.items():
        for m in SHORT.finditer(re.sub(r"\]\([^)]*\)", "]", text)): flag(f, "5 shorthand", f"{part}: {m[0]}")
    gone = [x for x in h.get("related") or [] if x not in have]
    if gone: flag(f, "5 dead link, related", " ".join(gone))
    gone = sorted({x for x in CARD.findall(b.split("### History")[0]) if x not in have and x != h["id"]} )
    if gone: flag(f, "5 dead link, text", " ".join(gone)[:200])
    m = re.search(r"\b(?:findings|triage|fixed)/([\w-]+)\.md", b)
    if m and m[1] not in have: flag(f, "5 dead link, text", m[0])
    n = next((c.get("is") for c in ck if str(c.get("fn", "")).startswith("getThreshold") and str(c.get("call", "")).lower() == h["contract"]["address"].lower()), None)
    for c in ck:
        m = re.search(r"so (one|two|three|four|five|six) owners? approves? them", str(c.get("says")))
        if m and n and ["", "one", "two", "three", "four", "five", "six"].index(m[1]) != n: flag(f, "5 wrong number of owners in a check", f"{c['id']}: {m[0]}, threshold {n}")
    # 6 questions on CRITICAL and HIGH
    if q and h["severity"] in ("CRITICAL", "HIGH"):
        flag(f, "6 question, whose money" if re.search(r"whose|money (belong|the)|deposits of other", q, re.I) else "6 question", q.replace("\n", " ")[:300])
    for c in ck:
        if c.get("storage") and str(c.get("slot")) in ("0", "0x0") and re.fullmatch(r"0x0{24}[0-9a-fA-F]{40}", str(c.get("is"))): SLOT0[c["storage"].lower()] = "0x" + c["is"][-40:]
        if c.get("code") and c.get("is") == "empty": PLAIN.add(c["code"].lower())
    if a.node: node_checks(f, h, {**p, "notes": notes})

held = json.load(open(a.held)) if a.held else {}
isheld = lambda f: held.get(os.path.basename(f)[:-3])
n = collections.Counter(); nh = collections.Counter()
for f, L in flags.items():
    for k in {k for k, _ in L}: (nh if isheld(f) else n)[k] += 1
print(f"{len(cards)} cards read, {len(flags)} with a flag")
for k in sorted(set(n) | set(nh)): print(f"{n[k]:5} free {nh[k]:5} held  {k}")
if not a.quiet and a.files:
    for f in flags:
        for k, m in flags[f]: print(f, "|", k, "|", m)
if a.json: json.dump({f: {"severity": cards[f]["severity"], "held": isheld(f), "flags": L} for f, L in flags.items()}, open(a.json, "w"), indent=1)
