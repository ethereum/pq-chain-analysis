"""The stored-signer notice (issue rotate-signer-before-migrating, INFORMATIONAL, PQ-17), for review.recipes.

Ported from the study's scan repository (review2/signer.py). The owner, 2026-11-22: one card per contract, all written
the same way, and a notice is filed even where nothing shows that the signed function can still run, with that said on
the card.

What the card says is what was read at the contract:
- where its verified source recovers a signature, and what it compares the recovered address with: one address kept in
  storage, a list or set of addresses, a role, or the owner;
- which function changes that, read from the source as the function that assigns it (never from a name);
- who the signer is, when a call returns it, else the address the contract's latest signed transaction on record
  recovered; what that account holds at the block;
- when the contract last recovered a signature, as far as the dossier's `scan` and `use` blocks go, and how many
  transactions called it in the last 90 days.

It leaves to a reader, with the reason, what it cannot read: no verified source, an ERC-1271 selector or a code test
near the recovery, a comparison it cannot follow, more than one kind of signer, a signer no callable function replaces
(the fixed-signer and upgrade-only issues), a signer whose replacement is closed, a require elsewhere in the function
that compares a stored counter or status flag with a fixed value (a sale that ended, a cap reached: whether it already
closes the signed path), and, as the shortcut recipe does, whether the address is a contract in use on its own: code
that proxies run, upgradeable code at its own address that something else also runs, an idle copy of code other
addresses run unless its other copies are only other deployers' own deployments (review.recipes.run_by), and a name
that says implementation, template, master, proxy or logic.
Not read, and said so on every card: whether the signed function can still run (a sale that ended, a cap reached).
"""

import datetime
import re

import new_finding as nf  # noqa: E402  (the registry's tools, on sys.path through the package)

from . import H
from . import guards as G

PIN = H
READER_USD = 1000  # a signed function that is off: from this much held, a reader writes the card
LIBRARY = re.compile(r"openzeppelin|solady|solmate|/cryptography/|ECDSA|SignatureChecker|node_modules|forge-std|/interfaces?/", re.I)
LIBRARY_FN = {"recover", "tryRecover", "_tryRecover", "toEthSignedMessageHash", "isValidSignatureNow", "isValidERC1271SignatureNow"}
ASKS_CODE = re.compile(r"isValidSignature|SignatureChecker|1271|\.code\.length|extcodesize|isContract\s*\(", re.I)
RECOVERS = r"\becrecover\s*\(|\.recover\s*\(|\btryRecover\s*\(|\brecover\s*\(|\brecoverSigner\s*\(|\b_recover\w*\s*\("
WORD = r"[A-Za-z_]\w*"
MODS = r"((?:(?:public|private|internal|immutable|constant|override)\s+)*)"
STATE_ADDRESS = re.compile(rf"^\s*address\s+(?:payable\s+)?{MODS}({WORD})\s*(?:=[^;]*)?;")
STATE_LIST = re.compile(rf"^\s*mapping\s*\(\s*address\s*(?:{WORD}\s*)?=>\s*bool\s*(?:{WORD}\s*)?\)\s*{MODS}({WORD})\s*;")
STATE_SET = re.compile(rf"^\s*(?:EnumerableSet(?:Upgradeable)?\.AddressSet|Roles\.Role)\s+{MODS}({WORD})\s*;")
MEMBER = r"\.\s*(?:contains|has)\s*\("
SETUP = r"initiali[sz]e|^__|^_init"
NOT_ALONE = re.compile(r"implement|placeholder|template|master|proxy|logic", re.I)


def bare(line: str) -> str:
    return re.sub(r'//.*|"[^"]*"|\'[^\']*\'', "", line).strip()


def quoted(line: str) -> str:
    """A source line as a check can find it again: its own text, without a trailing comment."""
    return re.sub(r"\s+//.*$", "", line).strip()[:110]


def inner(f: dict, k: int) -> str:
    """Line k of a function's body, bare. Of the first line only what follows the opening brace: a function written on one line has its body there."""
    text = bare(f["body"][k])
    return text if k else (text.split("{", 1)[1] if "{" in text else "")


def lines_of(f: dict) -> list[str]:
    return [inner(f, k) for k in range(len(f["body"]))]


def state_of(files) -> tuple[dict, set, set]:
    """Declared at contract level outside the libraries: address variables (name -> modifiers), address => bool lists, address sets."""
    addresses, lists, sets = {}, set(), set()
    for path, lines in files:
        if LIBRARY.search(path):
            continue
        depth = 0
        for line in lines:
            text = bare(line)
            if depth == 1:
                for rx, add in ((STATE_ADDRESS, lambda m: addresses.__setitem__(m.group(2), m.group(1))), (STATE_LIST, lambda m: lists.add(m.group(2))),
                                (STATE_SET, lambda m: sets.add(m.group(2)))):
                    m = rx.match(text)
                    if m:
                        add(m)
            depth += text.count("{") - text.count("}")
    return addresses, lists, sets


def functions(files) -> list[dict]:
    """Every Solidity function with a body outside the libraries: file, name, first line number, lines, head."""
    out = []
    for path, lines in files:
        if LIBRARY.search(path):
            continue
        for i, line in enumerate(lines):
            m = re.search(rf"\bfunction\s+({WORD})\s*\(", line)
            if not m or m.group(1) in LIBRARY_FN:
                continue
            head = " ".join(lines[i:i + 12])
            if head.find(";") != -1 and (head.find("{") == -1 or head.find(";") < head.find("{")):
                continue
            # the body ends where its braces close: a window to the next `function` ran on into the next contract's state
            j, depth, opened = i, 0, False
            while j < len(lines) and j < i + 400:
                text = bare(lines[j])
                depth += text.count("{") - text.count("}")
                opened = opened or "{" in text
                j += 1
                if opened and depth <= 0:
                    break
            out.append({"path": path, "name": m.group(1), "first": i + 1, "body": lines[i:j], "head": head[:head.find("{")] if "{" in head else head})
    return out


def address_at(target: str, fn: str):
    raw = nf.call(target, nf.sel(fn), hex(PIN))
    return "0x" + raw[12:32].hex() if raw and len(raw) >= 32 and not any(raw[:12]) else None


def day_of(block: int) -> str:
    """The date of a block: read for the study's block, then 12 seconds a block (exact since the merge)."""
    if "t" not in day_of.__dict__:
        day_of.t = nf.block_time(PIN)[1]
    return datetime.datetime.fromtimestamp(day_of.t - (PIN - block) * 12, datetime.timezone.utc).strftime("%Y-%m-%d")


def signed_use(d: dict, use: dict) -> tuple[int | None, str | None, str | None, int]:
    """(block, signer, example transaction) of the latest signature recovery on record at this address, and how many signers are on record."""
    seen = []  # (last block, signer, a transaction that recovered it or None)
    for x in (d.get("scan") or {}).get("recovered") or []:
        seen.append((x["last_block"], "0x" + x["recovered"], "0x" + x["tx"].removeprefix("0x") if x.get("tx") else None))
    for t in use.get("latest_transactions_traced") or []:
        for who in ([] if t.get("reverted") else t.get("recovered_by_this_address") or []):  # a reverted call accepted nothing
            if who:
                seen.append((t["block"], who, t["tx"]))
    hist = use.get("recoveries_to_block_24_7m") or {}
    for s in hist.get("recovered") or []:
        seen.append((s["last_block"], s["address"], None))
    signers = len({s for _, s, _ in seen}) or (hist.get("distinct_recovered") or 0)
    if seen:
        block, who, tx = max(seen, key=lambda x: x[0])
        return block, who, tx, signers
    return (hist.get("last_block"), None, None, signers) if hist else (None, None, None, 0)


def verify_code(address: str) -> tuple[str, str | None]:
    """What an account holds at the block: (empty | delegation | contract, the delegation's target)."""
    code = bytes.fromhex(nf.rpc("eth_getCode", [address, hex(PIN)])[2:])
    return ("empty", None) if not code else ("delegation", "0x" + code[3:].hex()) if len(code) == 23 and code.startswith(b"\xef\x01\x00") else ("contract", None)


def signer(key: str, d: dict, folder) -> tuple[dict | None, str]:
    # A stored signer and its setter establish authority, not ownership of the value held.
    # Sale proceeds, user custody and pools with an operator remainder need different judgments.
    # USD-zero rows need no ownership judgment (#2296), so their old cards remain unchanged.
    if (d.get("facts") or {}).get("value_usd") == 0:
        return unqualified_signer(key, d, folder)
    return None, "whose: no stored-signer ownership rule has qualified; a reader must establish whose funds are held"


def unqualified_signer(key: str, d: dict, folder) -> tuple[dict | None, str]:
    """The old draft reader, admitted for USD-zero rows only; it makes no ownership judgment."""
    from .recipes import alone, files_of, independent, plain, run_by  # here, not at the top: review.recipes imports this module
    r, facts = d["row"], d.get("facts") or {}
    a = r["address"]
    if r.get("old_sev") == "CRITICAL":
        return None, "the old registry rated it CRITICAL: a reader"
    logic = (d.get("implementation") or {}).get("address") or a
    run = run_by(a)
    if (d.get("scan") or {}).get("implementation_of") or r.get("implementation_of") or (run or {}).get("proxies_here"):
        return None, "proxies run this code: whether the address is in use alone is for a reader"
    use = d.get("use") or {}
    calls = (use.get("calls_in_90_days") or {}).get("transactions")
    copies = int(r.get("copies") or 1) if r.get("src") != "review" else None  # a row added in review has no count of its own
    if not calls and (copies is None or (copies > 1 and not independent(run))):
        return None, "an idle copy of code other addresses may run (no call in the 90 days, or none on record): whether it is retired is for a reader"
    if NOT_ALONE.search(f"{facts.get('name') or ''} {((d.get('implementation') or {}).get('facts') or {}).get('name') or ''} {r.get('name') or ''}"):
        return None, "its name says implementation, template, master, proxy or logic: whether it is used on its own is for a reader"
    files = files_of(folder, logic)
    if not files:
        return None, "no verified source for the code that runs"
    target = ((d.get("implementation") or {}).get("facts") or {}).get("name") if logic != a else facts.get("name")
    whole, files = files, G.scope(files, target)  # only the contract the address runs and what it inherits (#543)
    if files is None:
        return None, f"the contract the address runs ({target or 'no name'}) is not declared once in its verified source, or it inherits one declared in two files: a reader"
    if logic == a and not alone(run) and any(re.search(r"\b(?:function|def)\s+initialize\s*\(", line) for _, lines in files for line in lines):
        return None, "upgradeable code at its own address (it declares initialize): whether a proxy or beacon runs it is for a reader"
    code = nf.rpc("eth_getCode", [logic, hex(PIN)])[2:]
    if nf.has_erc1271(code) or "20c13b0b" in code:
        return None, "the code holds an ERC-1271 selector: a signer with code may still be asked"
    addresses, lists, sets = state_of(files)
    fns = functions(files)
    helpers = {f["name"] for f in fns if re.search(r"returns\s*\(\s*address", f["head"]) and any(re.search(RECOVERS, x) for x in lines_of(f))}
    getters = {f["name"]: v for f in fns for v in addresses if re.search(r"\(\s*\)", f["head"]) and re.search(rf"return\s+{re.escape(v)}\s*;", " ".join(f["body"]))}
    members = {}  # a function that says whether an address is a signer: its name -> what it reads
    for f in fns:
        if re.search(r"\(\s*address\s+\w+\s*\)", f["head"]) and re.search(r"returns\s*\(\s*bool", f["head"]):
            text = " ".join(lines_of(f))
            hit = ([("list", m) for m in lists if re.search(rf"\b{re.escape(m)}\s*\[", text)] + [("set", s) for s in sets if re.search(rf"\b{re.escape(s)}\s*{MEMBER}", text)]
                   + ([("role", "role")] if re.search(r"\bhasRole\s*\(", text) else []))
            if len(hit) == 1:
                members[f["name"]] = hit[0]
    recovers = re.compile(RECOVERS + "".join(rf"|(?<![\w.]){re.escape(h)}\s*\(" for h in sorted(helpers)))
    sites = []
    for f in fns:
        lines = lines_of(f)
        for k, text in enumerate(lines):
            if not recovers.search(text) or re.match(r"\s*(\*|/\*)", f["body"][k]):
                continue
            window = " ".join(lines[k:k + 10])
            before = " ".join(lines[:k + 1])
            alias = {m.group(1): m.group(2) for m in re.finditer(rf"address\s+({WORD})\s*=\s*({WORD})\s*(?:\(\s*\))?\s*;", before)}  # address s = signer;
            names = set(re.findall(rf"(?:==|!=)\s*({WORD})", window)) | set(re.findall(rf"({WORD})\s*(?:\(\s*\))?\s*(?:==|!=)", window))
            names |= {alias[n] for n in names if n in alias}
            kinds = {("var", n) for n in names if n in addresses} | {("var", getters[n]) for n in names if n in getters}
            kinds |= {("list", m) for m in lists if re.search(rf"\b{re.escape(m)}\s*\[", window)}
            kinds |= {("set", s) for s in sets if re.search(rf"\b{re.escape(s)}\s*{MEMBER}", window)}
            kinds |= {v for n, v in members.items() if re.search(rf"(?<![\w.]){re.escape(n)}\s*\(", window)}
            if re.search(r"\bhasRole\s*\(|\b_checkRole\s*\(", window):
                kinds.add(("role", "role"))
            if any(n in ("owner", "_owner") for n in names):
                kinds.add(("owner", "owner"))
            eq = next((k + n for n in range(10) if k + n < len(lines) and re.search(r"==|!=|hasRole\s*\(|\]|" + MEMBER + "".join(rf"|\b{re.escape(n)}\s*\(" for n in members), lines[k + n])), None)
            sites.append({"f": f, "k": k, "eq": eq, "kinds": kinds})
    if not sites:
        return None, "no function outside the libraries recovers a signature in the source"
    if any(ASKS_CODE.search("\n".join(bare(x) for x in s["f"]["body"])) for s in sites):
        return None, "a function that recovers a signature also tests or asks the signer's code"
    kinds = {x for s in sites for x in s["kinds"]}
    if len(kinds) > 1:
        return None, f"more than one kind of signer is compared ({', '.join(sorted(n for _, n in kinds))}): needs a reader"
    if not kinds:
        return None, "the recovered address is not compared with a stored address, list, set, role or owner in a way the recipe can follow"
    kind, var = next(iter(kinds))
    site = next(s for s in sites if (kind, var) in s["kinds"])
    f, k, eq = site["f"], site["k"], site["eq"]
    guard_checks, guard_ids, guard_text = G.read(files, f["path"], f["first"] + k, a, logic, PIN,
        skip=[(f["path"], f["first"] + k)] + ([(f["path"], f["first"] + eq)] if eq is not None else []), types=whole)
    if guard_checks is None:
        return None, guard_text
    getter = None
    if kind == "var":
        found = [g for g in fns if any(re.search(rf"(?<![\w.]){re.escape(var)}\s*=(?!=)", x) for x in lines_of(g)) and not re.search(SETUP, g["name"])]
        role = "the signer it keeps in storage"
        getter = f"{var}()" if "public" in addresses[var] else next((f"{n}()" for n, v in getters.items() if v == var), None)
    elif kind == "list":
        found = [g for g in fns if any(re.search(rf"(?<![\w.]){re.escape(var)}\s*\[[^\]]*\]\s*=(?!=)", x) for x in lines_of(g)) and not re.search(SETUP, g["name"])]
        role = "an address on the signer list it keeps"
    elif kind == "set":
        found = [g for g in fns if any(re.search(rf"\b{re.escape(var)}\s*\.\s*add\s*\(", x) for x in lines_of(g)) and not re.search(SETUP, g["name"])]
        role = "an address in the signer set it keeps"
    elif kind == "role":
        if nf.sel("grantRole(bytes32,address)") not in code:
            return None, "the signer holds a role and the code has no grantRole"
        found, role = [], "a holder of its signing role"
    else:
        if nf.sel("transferOwnership(address)") not in code:
            return None, "the signer is the owner and the code has no transferOwnership"
        found, role, getter = [], "its owner", "owner()"
    setter = writes = None
    for g in found:  # the function to name is one that can be called: the writer itself, or a function outside setup that calls it
        if not re.search(r"\b(internal|private)\b", g["head"]):
            setter = writes = g
            break
    if not setter:
        for g in found:
            caller = next((h for h in fns if not re.search(r"\b(internal|private)\b", h["head"]) and not re.search(SETUP, h["name"])
                           and any(re.search(rf"(?<![\w.]){re.escape(g['name'])}\s*\(", x) for x in lines_of(h))), None)
            if caller:
                setter, writes = caller, g
                break
    one = kind in ("var", "owner")  # one signer, or a list, a set or a role of them
    if kind in ("var", "list", "set") and not setter:
        return None, "no callable function changes the signer: the fixed-signer or upgrade-only issue, a reader"
    setter_name = setter["name"] if setter else "grantRole" if kind == "role" else "transferOwnership"
    guard = "only the owner" if (setter and "onlyOwner" in setter["head"]) or kind == "owner" else "only a role holder" if setter and re.search(r"onlyRole|onlyAdmin|auth\b|requiresAuth", setter["head"]) else None
    owner = address_at(a, "owner()") if guard == "only the owner" else None
    if guard == "only the owner" and kind != "owner" and owner and (int(owner, 16) == 0 or owner.endswith("dead")):
        return None, "only the owner can change the signer and ownership is renounced: the signer can no longer be replaced, a reader"
    block, seen_signer, tx, n_signers = signed_use(d, use)
    who = address_at(a, getter) if getter else None
    if getter and not who:
        return None, "the signer's getter does not answer at this address: a reader"
    unset = bool(who) and int(who, 16) == 0
    usd = facts.get("value_usd") or 0
    if block is None and not calls and not who:  # nothing on record: file it only when the contract is visibly set up
        own = owner or address_at(a, "owner()")
        if not (own and int(own, 16) and not own.endswith("dead")):
            return None, "no signature recovery and no call on record, and no signer or owner readable at this address: an unused copy?"
    shown = None if unset else who or seen_signer
    held = verify_code(shown) if shown else None  # empty, delegation (with its target) or contract
    state = "unset" if unset else "contract" if held and held[0] == "contract" else "key"
    if state != "key":  # the owner, 2026-11-22: a signed function that is off is a card only for an address in use, and a reader's above 1,000 USD
        if kind == "owner" and unset:
            return None, "the signer is the owner and ownership is renounced: the signed function is closed for good, a reader"
        if not (calls or usd > 0):
            return None, "the signed function is off (no signer set, or the signer is a contract), nothing is held and nothing called the address in 90 days: not in use"
        if usd >= READER_USD:
            return None, f"holds {READER_USD:,} USD or more and its signed function is off: a reader decides what the signature guards"
        if unset and any(re.search(r"\becrecover\s*\(|\btryRecover\s*\(", x) for g in fns for x in lines_of(g)):
            return None, "no signer is set at this address: a reader"
    path, fn, first, body = f["path"], f["name"], f["first"], f["body"]
    name = plain(facts.get("name")) or plain(((d.get("implementation") or {}).get("facts") or {}).get("name"))
    subject = name or "This contract"
    link = f"https://etherscan.io/address/{logic}#code"
    short = lambda x: f"{x[:6]}…{x[-4:]}"
    checks = [
        {"id": "recover", "source": logic, "file": path, "line": first + k, "has": quoted(body[k]), "says": f"{fn} recovers a signer with ECDSA"},
        {"id": "no-1271", "bytecode": logic, "has": "1626ba7e", "absent": True, "says": "the code holds no ERC-1271 isValidSignature selector"},
        {"id": "no-1271-legacy", "bytecode": logic, "has": "20c13b0b", "absent": True, "says": "the code holds no legacy isValidSignature selector"},
    ]
    if eq is not None and eq != k and bare(body[eq]):
        checks.append({"id": "match", "source": logic, "file": path, "line": first + eq, "has": quoted(body[eq]), "says": f"the recovered address must be {role}"})
    changes = "changes the signer" if one else "changes who may sign"
    if setter:
        checks.append({"id": "setter", "source": logic, "file": setter["path"], "line": setter["first"], "has": f"function {setter_name}", "says": f"{setter_name} {changes}"})
    else:
        checks.append({"id": "setter", "selector": logic, "fn": "grantRole(bytes32,address)" if kind == "role" else "transferOwnership(address)", "says": f"the code has {setter_name}"})
    if who:
        checks.append({"id": "signer", "call": a, "fn": f"{getter}(address)", "is": who, "says": "no signer is set at the block" if unset else f"{role[0].upper() + role[1:]} is {who} at the block"})
    if shown:
        says = {"empty": "has no code: an ECDSA key controls it", "delegation": "holds an EIP-7702 delegation: an ECDSA key still controls it", "contract": "is a contract"}[held[0]]
        checks.append({"id": "signer-code", "code": shown, "is": held[0], **({"target": held[1]} if held[0] == "delegation" else {}),
                       "says": ("the signer's account " if who else "the address recovered in the latest signature check on record ") + says})
    if tx:
        checks.append({"id": "signed-tx", "tx": tx, "ok": True, "says": "a transaction in which this contract recovered a signature"})
    checks += guard_checks
    have = {c["id"] for c in checks}
    ids = lambda *names: [n for n in names if n in have]
    titled = lambda *forms: next((t for t in (f"{s}: {r}" for s in (subject, "This contract") for r in forms) if len(t) <= 80))  # never cut a title short
    used = (f"It last recovered a signature on record on {day_of(block)}" + (f", recovering {short(seen_signer)}" if seen_signer else "") if block else
            "No signature recovery by this address is on record")
    through = f" (through {writes['name']})" if setter and writes is not setter else ""
    s1 = (f"{subject} accepts a call to {fn} only with an ECDSA signature of {role}." if not re.search(r"\b(internal|private|pure|view)\b", f["head"]) else
          f"{subject} checks an ECDSA signature in {fn} and accepts only {role}.")
    second = {"text": f"[{setter_name}]({link}) {'sets the signer' if unset else changes}{through}" + (f"; {guard} can call it." if guard else "."), "checks": ids("setter")}
    if unset:
        title = titled("no signer is set; replace a later one before it takes real code", "no signer is set at the block")
        why = "Nothing can break while no signer is set; one set later can be replaced before its account moves to real code."
        act = f"If a signer is set again, replace it with {setter_name} before its account moves to real code."
        what = [{"text": s1, "checks": ids("recover", "match")}, {"text": f"No signer is set at the block; {setter_name} sets one.", "checks": ids("signer", "setter")},
                {"text": "A signer set later is refused once its account takes real code; an EIP-7702 delegation keeps working.", "checks": ids("recover", "no-1271", "no-1271-legacy")}]
    elif state == "contract":
        title = titled("its signer is a contract, so no signature is accepted now", "its signer is a contract; no signature is accepted")
        why = "Nothing can break while the signer is a contract; a key set later can be replaced before it moves to real code."
        act = f"If a key is set as signer again, replace it with {setter_name} before its account moves to real code."
        what = [{"text": s1, "checks": ids("recover", "match", "signer")},
                {"text": "That signer is a contract at the block, which no ECDSA signature can match, so none is accepted now.", "checks": ids("signer", "signer-code")},
                {"text": f"{setter_name} can set a key again; replace that key before its account takes real code.", "checks": ids("setter")}]
    else:
        title = titled(f"replace {'the' if one else 'a'} signer before its account moves to real code", f"replace {'the' if one else 'a'} signer before it takes real code")
        why = "Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first."
        act = (f"Replace the signer with {setter_name} before moving the current signer's account to real code." if one else
               f"Before a signer's account moves to real code, use {setter_name} so that another key can sign in its place.")
        what = [{"text": s1, "checks": ids("recover", "match", "signer")},
                {"text": "If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working.", "checks": ids("recover", "no-1271", "no-1271-legacy", "signer-code")},
                {"text": f"{setter_name} {changes}.", "checks": ids("setter")}]
    evidence = [{"text": f"[{fn}]({link}) recovers the signature with ECDSA and accepts only {role}; the code never asks that account.", "checks": ids("recover", "match", "no-1271", "no-1271-legacy")}, second]
    if unset:
        evidence.append({"text": f"No signer is set at the block: [{getter}](https://etherscan.io/address/{a}#readContract) returns the zero address.", "checks": ids("signer")})
    elif shown:
        account = {"empty": "an account without code", "delegation": "an account with an EIP-7702 delegation, which keeps working", "contract": "a contract"}[held[0]]
        evidence.append({"text": (f"The signer at the block is [{short(shown)}](https://etherscan.io/address/{shown})" if who else
                                  f"Its latest signed [transaction](https://etherscan.io/tx/{tx}) on record recovered [{short(shown)}](https://etherscan.io/address/{shown})" if tx else
                                  f"The address recovered in its latest signature check on record is [{short(shown)}](https://etherscan.io/address/{shown})") + f", {account}.",
                         "checks": ids("signer", "signer-code", "signed-tx")})
    at_block = ("No signer is set at the block. " if unset else "The signer is a contract at the block, and a recovery cannot return a contract's address. " if state == "contract" else
                f"The signer's account holds an EIP-7702 delegation to {held[1]}. " if held and held[0] == "delegation" else "")
    draft = {
        "verdict": "finding", "pattern": "PQ-17", "issue": "rotate-signer-before-migrating", "severity": "INFORMATIONAL", "impact": "liveness",
        "evidence_level": "source", "title": title,
        "justification": {"text": why, "checks": ids("recover", "match", "setter", "signer-code", "signer")},
        "whose": None,
        "action": {"text": act[:140], "checks": ids("setter", "signer", "signer-code")},
        "what": what,
        "evidence": evidence,
        "facts": {},
        "mechanism": (f"{fn} ({path}, line {first}) recovers a signer on line {first + k}" + (f" and tests it on line {first + eq}" if eq is not None else "") + f" against {role}"
                      + (f" ({getter} returns {who})" if who else "") + ". Neither isValidSignature selector is in the code, so that account is never asked. "
                      + (f"{writes['name']} ({writes['path']}, line {writes['first']}) writes it" + (f", called by {setter_name}. " if writes is not setter else ". ") if setter else f"{setter_name} is in the code. ")
                      + at_block + "Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers."),
        "ruled_out": [
            "an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.",
            guard_text + f" {used}"
            + (f"; {calls:,} transactions called the address in the 90 days before the block." if calls is not None else "; calls in the last 90 days were not read.")
            + (f" {n_signers} different addresses were recovered on record (a wrong signature recovers a random one)." if n_signers > 1 else ""),
            "On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.",
            "Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, "
            "the signer and the history were read at this contract and every check was run here. No author or refuter read this contract."],
        "questions": [], "checks": checks}
    return draft, "fits"
