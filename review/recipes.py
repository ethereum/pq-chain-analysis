"""Write a row's card by recipe: the reasoning of the reviewed cards of one shape, the facts read at this contract.

    ... -m review.recipes RECIPE --dry [--limit N] [--min-ord N] --who NAME        what would be written, and why not
    ... -m review.recipes RECIPE [--limit N] [--min-ord N] [--workers 4] --who NAME every open row of the issue: write, check, settle
    ... -m review.recipes RECIPE --one KEY --who NAME                one row (what the workers run)
    ... -m review.recipes unreviewed --recheck --who NAME            the rows NAME set aside whose code has source now: requeued

A recipe is for one shape of finding that many contracts share. The reasoning is the one authors wrote and refuters
checked on the reviewed cards of that shape; what is particular to a contract is read here: where its own source does
the recovery, its name, whether it is in use. The recipe writes a draft only when it finds everything it needs, and
review.submit then re-runs every check at this contract; the row is settled as trusted, with stamped.json naming the
recipe and its parent card, and review.file files it. No agent runs. A row the recipe does not fit, or whose checks
fail, is written with the reason to work/recipes/rejected.jsonl and stays open.

shortcut  issue signed-shortcut-lost: a token whose permit and/or delegateBySig accept only an ECDSA signature of the
          holder, with the direct approve and delegate beside them (INFORMATIONAL, PQ-19). Needs verified source, a
          supply at the address, and no other function outside the ECDSA library that recovers a signature; what the
          address holds and whether anything called it do not matter (the owner, 2026-12-07: file everything we find).
          It leaves to a reader what only a reader can tell, whether the address is a token used on its own: code that
          proxies run (the study's list, or a proxy the scan found pointing at it), upgradeable code at its own
          address that something else also runs (it declares an initializer: a beacon or a proxy may run it, as with
          Wormhole's token implementation), vault shares (ERC-4626: who may hold them is set in code, as with a Yearn
          strategy only its vault holds), an idle copy of code other addresses run (nothing called it in the 90 days:
          it may be a retired copy, as with a PandaAi token beside its live twin) unless its other copies are
          only other deployers' own deployments, a token whose whole supply sits at the zero address (a pair whose
          liquidity left, which reviewers removed as retired), a token whose symbol or name is one of the registry's
          priced tokens at another address (a fake: its card's title would read as the real token's), code whose
          name says implementation, template, master, proxy or logic, an approve or delegate with more than one
          body in the source (a card must cite the one that runs, the most derived override: two of #200's sampled
          cards cited the base approve), and a delegateBySig whose votes do not read the token's own delegation: a
          votes getter with more than one body (an override, as TokenTapas sums other tokens' votes: #290, #318), or
          none that reads the token's checkpoints.

          What else runs a row's code at the block comes from the study's scan (data/runs.tsv.gz, run_by()): the
          proxies that point at the address; of its code family, the other direct copies and how many its own
          deployer made; and the proxies, clones and EIP-7702 accounts that run that code elsewhere.

signer    issue rotate-signer-before-migrating: a contract that accepts a signature only from a signer it keeps and
          can change (INFORMATIONAL, PQ-17), review/signer.py (ported from the study's review2/signer.py). Needs
          verified source, exactly one kind of stored signer the recovered address is compared with (one address, a
          list, a set, a role or the owner), a callable function that replaces it (a fixed signer is the fixed-signer
          or upgrade-only issue, a reader), and no ERC-1271 path. It leaves to a reader the same in-use questions as
          shortcut (code proxies run, upgradeable code at its own address, an idle copy, a name that says
          implementation, template, master, proxy or logic), plus what is particular to a stored signer: more than
          one kind of signer compared, a signer whose replacement only the owner can call once ownership is renounced,
          a require elsewhere in the function that compares a stored counter or status flag with a fixed value (a
          sale that ended, a cap reached: whether it already closes the path), and a signed function left off (no
          signer set, or the signer is a contract) that holds 1,000 USD or more, or nothing and no call in 90 days.

locked    issues rotate-signer-before-migrating and signed-shortcut-lost: a removal, not a card. Upgradeable implementation
          code whose OpenZeppelin initializers are disabled at its own address (Initializable 5's namespaced slot at
          its highest version, or Initializable 4's version 255 beside a _disableInitializers() call, both read at the
          block), with verified source that declares an initializer, nothing held, no owner and no supply at the
          address, and no signature recovery on record: it can never be set up there, so it is not in use on its own.
          The row is settled removed with no refuter (the owner's go of 2026-12-10, review.sheet.REMOVERS), and the
          proxy on record that runs it and holds the most gets a row of its own (review/README.md, loop step 5).

unreviewed  issues rotate-signer-before-migrating and signed-shortcut-lost: neither a card nor a removal (the owner,
          2026-12-10). A row whose code (the implementation, for a proxy) has no verified source at Sourcify,
          Blockscout or, with ETHERSCAN_API_KEY set, Etherscan, each answering clearly (an outage or a rate limit is
          never read as no source; Etherscan's Similar Match is another address's source, so it does not count), and
          that shows no use at the block: nothing held (no ETH, no token, priced or not), no call in the 90 days
          (the gateway's count or the study's), no signature recovery on record, no proxy or clone running its code,
          no card, triage entry or list of copies that names the address or the code it runs anywhere (a proxy's
          card names its logic, a pair's card its tokens: #1301), no other address of its code family in use, carded
          or listed as a copy, and not a row a reader added as the account in use. It is settled unreviewed with no
          reader and listed in the study's results/not-reviewed.tsv; --recheck requeues, without the recipe's stamp,
          every row it would set aside no more (verified source since, or a card naming it), for its lane's next
          holder, and the list follows.

Ported from the study's scan repository (review2.recipes, which wrote the first recipe cards before the hand-over);
one change: a function counts as the ECDSA library's by the file that declares it (`library ECDSA` in ECDSA.sol), so
OpenZeppelin 5's tryRecoverCalldata no longer stops a row.
Do not edit this file while a run is going.
"""

import argparse
import csv
import gzip
import json
import mmap
import os
import re
import subprocess
import sys
import threading
from concurrent.futures import ThreadPoolExecutor

from eth_abi import decode

from . import DATA, GATEWAY, REGISTRY, WORK
from . import rows as R
from . import submit as S
from .dossier import ensure
from . import signer as SG
from . import guards as G

import build  # noqa: E402  (the registry's tools, on sys.path through the package)
import new_finding as nf  # noqa: E402

PIN = hex(26438999)
REJECTED = WORK / "recipes" / "rejected.jsonl"
PERMITS = ("permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)")
DELEGATE_BY_SIG = "delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)"
ASKS_CODE = re.compile(r"isValidSignature|SignatureChecker|1271|is_contract|\.code\.length|extcodesize|isContract\s*\(", re.I)
RECOVERS = re.compile(r"\becrecover\s*\(|\.recover\s*\(|\btryRecover\s*\(|\brecover\s*\(")
ASM_RECOVERS = re.compile(r"staticcall\(\s*[^,]+,\s*(?:0x0*)?1\s*,")  # the precompile called in assembly
# the registry's priced tokens, symbol -> address: another address with one of these symbols or names gets no recipe card
MAJOR = {re.sub(r"[^a-z0-9]", "", t["symbol"].lower()): t["address"].lower() for t in nf.TOKENS["tokens"]}
ACTS_FOR_CALLER = re.compile(r"msg\.sender|[mM]sgSender\(\)|caller\(\)")
WORD = r"[A-Za-z_]\w*"
ECDSA_LIBRARY = {"recover", "tryRecover", "_tryRecover"}  # the library's own functions, which permit and delegateBySig call
ECDSA_FILE = re.compile(r"(^|/)ECDSA(Upgradeable)?\.sol$")
# a card of this shape that an author wrote and a refuter checked: its refuter's answer stands behind the recipe's cards
PARENT = "signed-shortcut-lost|0x70b7f7044d2ca8e2f1e999b90ef16d7cb7a0cda1"
PARENTS = {"shortcut": PARENT, "signer": "rotate-signer-before-migrating|0x235b870118c492e862670aec2b3b7e7a92915628",
           "locked": "signed-shortcut-lost|0xd7c983093065e0169e955c44ab8370110231d3cf"}  # Moolah's implementation, removed by two refuters
_RUNS: dict | None = None


def run_by(address: str) -> dict | None:
    """What runs this address's code at the block besides itself, from the scan's tables (data/runs.tsv.gz: scan.join's
    flagged_addresses, flagged_codes and proxy_impl, and the creations table, at block 26,438,999), the largest count
    over the code families the address is in; None when the scan did not list it."""
    global _RUNS
    if _RUNS is None:
        _RUNS = {}
        with gzip.open(DATA / "runs.tsv.gz", "rt") as f:
            for r in csv.DictReader(f, delimiter="\t"):
                x = _RUNS.setdefault(r["address"], {})
                for k, v in r.items():
                    if k not in ("address", "family"):
                        x[k] = max(x.get(k, 0), int(v))
    return _RUNS.get(address.lower())


_COPIES: dict | None = None


def runners(address: str) -> list[tuple[str, str]]:
    """(account, via) of what runs this address's code at the block, the richest in ETH first: a proxy whose slot `via`
    names it, or an account whose code delegates to it (`delegatecall`). From data/copies_at_block.tsv.gz (scan.join's
    proxy_impl, const_edges and alive tables at block 26,438,999, for the two notice issues' row addresses)."""
    global _COPIES
    if _COPIES is None:
        _COPIES = {}
        with gzip.open(DATA / "copies_at_block.tsv.gz", "rt") as f:
            for r in csv.DictReader(f, delimiter="\t"):
                _COPIES.setdefault(r["address"], []).append((int(r["wei"]), r["runner"], r["via"]))
    return [(p, via) for _, p, via in sorted(_COPIES.get(address.lower(), []), reverse=True)]


def alone(run: dict | None) -> bool:
    """Nothing at the block runs this code but the address itself: no proxy points at it, and no proxy, clone or
    EIP-7702 account runs its code family elsewhere."""
    return bool(run) and not (run["proxies_here"] or run["run_by_proxy"] or run["run_by_delegate"] or run["run_by_7702"])


def independent(run: dict | None) -> bool:
    """Its other copies are direct deployments by other deployers only (each its own contract, not this team's
    redeployment): the address's own deployer is known and made no other copy, and nothing runs the code elsewhere."""
    return alone(run) and bool(run["deployer_known"]) and run["copies_direct"] > 0 and not run["copies_same_deployer"]


def files_of(folder, address: str) -> list[tuple[str, list[str]]]:
    root = folder / "source" / address
    index = folder / "source" / f"{address}.names.json"  # original names, which a `source` check must use
    names = json.loads(index.read_text()) if index.exists() else {}
    return [(names.get(str(p.relative_to(root)), str(p.relative_to(root))), p.read_text(errors="replace").split("\n"))
            for p in sorted(root.rglob("*")) if p.is_file()] if root.exists() else []


def functions(files):
    """(file, name, first line number, lines) of every function that has a body, Solidity or Vyper."""
    for path, lines in files:
        for i, line in enumerate(lines):
            vyper = re.match(rf"\s*def\s+({WORD})\s*\(", line)
            m = vyper or re.search(rf"\bfunction\s+({WORD})\s*\(", line)
            if not m:
                continue
            head = " ".join(lines[i:i + 12])
            if not vyper and (head.find(";") != -1 and (head.find("{") == -1 or head.find(";") < head.find("{"))):
                continue  # an interface declaration
            j = i + 1
            while j < len(lines) and j < i + 90 and not re.match(r"\s*(function|def|modifier|constructor|event)\b", lines[j]):
                j += 1
            yield path, m.group(1), i + 1, lines[i:j]


def bodies(files, name: str):
    return [(path, first, body) for path, n, first, body in functions(files) if n == name]


def code_of(body) -> list[str]:
    """The lines of a body with comments and docstrings blanked; line numbers kept."""
    text = re.sub(r'"""[\s\S]*?"""|/\*[\s\S]*?\*/', lambda m: "\n" * m.group().count("\n"), "\n".join(body))
    return [re.sub(r"//.*|#.*|^\s*\*.*", "", x) for x in text.split("\n")]


def params_of(body) -> list[str]:
    m = re.search(r"\(([^)]*)\)", " ".join(body[:14]))
    out = []
    for piece in (m.group(1).split(",") if m else []):
        words = re.findall(WORD, piece.split(":")[0] if ":" in piece else piece)
        if words:
            out.append(words[0] if ":" in piece else words[-1])
    return out


def recovered(code, k: int) -> str | None:
    """The variable the recovery on line k is assigned to."""
    m = re.search(rf"({WORD})\s*=\s*[^=;]*?\b(?:ecrecover|recover|tryRecover)\s*\(", code[k]) or re.search(rf"({WORD})\s*=\s*$", code[k - 1])
    return m.group(1) if m else None


def read_permit(files) -> tuple[dict | None, str]:
    """Where permit recovers the signer and where it requires that signer to be the holder."""
    for path, first, body in bodies(files, "permit"):
        code = code_of(body)
        if ASKS_CODE.search("\n".join(code)):
            return None, f"permit's source tests or asks the holder's code ({path}, line {first})"
        params = params_of(body)
        if not params:
            continue
        holder = re.escape(params[0])
        rec = next((k for k, x in enumerate(code) if k and RECOVERS.search(x)), None)
        asm = next((k for k, x in enumerate(code) if re.search(r"staticcall\(\s*gas\(\)\s*,\s*1\s*,", x)), None)
        eq = None
        if rec is not None:
            var = recovered(code, rec)
            for k in range(rec, min(rec + 40, len(code))):
                x = code[k]
                if not (re.search(r"==|!=", x) and re.search(rf"\b{holder}\b", x)):
                    continue
                if not (k == rec or (var and re.search(rf"\b{var}\b", x)) or (not var and k - rec <= 3)):
                    continue
                if "||" in x and not (var and re.search(rf"\b{var}\s*!=\s*{holder}\b|\b{holder}\s*!=\s*{var}\b", x)):
                    continue  # another signer may be accepted beside the holder
                eq = k
                break
        elif asm is not None:  # Solady: the precompile is called in assembly with all the gas
            rec = asm
            eq = next((k for k in range(asm, min(asm + 12, len(code))) if re.search(rf"eq\(\s*mload\(\s*returndatasize\(\)\s*\)\s*,\s*{holder}\s*\)", code[k])), None)
        if rec is None or eq is None:
            continue
        return {"path": path, "first": first, "rec": first + rec, "rec_text": code[rec].strip()[:110], "eq": first + eq, "eq_text": code[eq].strip()[:110],
                "assembly": rec == asm}, ""
    return None, "no permit body that recovers a signer and compares it with the holder was found in the source"


def read_delegation(files) -> tuple[dict | None, str]:
    """Where delegateBySig recovers the signer and where it delegates that signer's votes."""
    for path, first, body in bodies(files, "delegateBySig"):
        code = code_of(body)
        if ASKS_CODE.search("\n".join(code)):
            return None, f"delegateBySig's source tests or asks the signer's code ({path}, line {first})"
        rec = next((k for k, x in enumerate(code) if k and RECOVERS.search(x)), None)
        var = recovered(code, rec) if rec is not None else None
        use = var and next((k for k in range(rec, min(rec + 25, len(code))) if re.search(rf"_delegate\w*\(\s*{var}\b", code[k])), None)
        if not use:
            continue
        return {"path": path, "first": first, "rec": first + rec, "rec_text": code[rec].strip()[:110], "use": first + use, "use_text": code[use].strip()[:110]}, ""
    return None, "no delegateBySig body that recovers a signer and delegates that signer's votes was found in the source"


def direct(files, name: str):
    """(file, line) of the body of a function that acts for its caller."""
    return next(((path, first) for path, first, body in bodies(files, name) if ACTS_FOR_CALLER.search("\n".join(code_of(body)))), None)


VOTES = re.compile(r"get\w*Votes\w*")  # getVotes, getPastVotes, getCurrentVotes, getPriorVotes, getVotesAtBlock
CHECKPOINTS = re.compile(r"\b\w*[cC]heckpoints?\w*\s*\[")  # a read of checkpoint storage (_checkpoints[a], checkpoints[a][n]), not a cast to ICompCheckpointable


def own_votes(files) -> str | None:
    """Why a delegation card cannot be written from FILES, or None: the votes a delegation moves must be the ones this
    token's votes getters report. Every body of an overridden getter must read the token's checkpoints or call a base
    contract's getter (`super.`, `ERC20Votes.`), as Blur's adds locked tokens to ERC20Votes.getVotes; TokenTapas's sums
    other tokens' votes and never reads its own delegation (#290, #318). And one getter must read the checkpoints,
    itself or through another getter it calls unqualified (OpenZeppelin's getCurrentVotes calls getVotes)."""
    bases = "|".join(re.escape(n) for n in set(re.findall(r"\bcontract\s+(\w+)", "\n".join(x for _, lines in files for x in lines)))) or "super"
    found = {}
    for path, name, first, body in functions(files):
        if VOTES.fullmatch(name):
            found.setdefault(name, []).append("\n".join(code_of(body)))
    if not found:
        return "no votes getter in the source (its votes may be kept by another contract): whether its delegation counts is for a reader"
    for name, texts in found.items():
        if len(texts) > 1 and not all(CHECKPOINTS.search(t) or re.search(rf"\b(?:super|{bases})\s*\.\s*{name}\s*\(", t) for t in texts):
            return f"{name} has an override that neither reads this token's checkpoints nor calls its base: whether its delegation counts is for a reader"
    reads = {n for n, ts in found.items() if any(CHECKPOINTS.search(t) for t in ts)}
    reads |= {n for n, ts in found.items() if any(re.search(rf"(?<![\w.]){m}\s*\(", t) for t in ts for m in reads if m != n)}
    return None if reads else "no votes getter in the source reads this token's checkpoints: whether its delegation counts is for a reader"


def library_recovers(files) -> tuple[set[str], set[str]]:
    """(paths, names): the files that declare `library ECDSA` (OpenZeppelin, Solady), and the names of their functions
    that recover a signature, directly or through another such function (tryRecoverCalldata calls tryRecover)."""
    paths = {path for path, lines in files if ECDSA_FILE.search(path) and any(re.match(r"\s*library\s+ECDSA(Upgradeable)?\b", x) for x in lines)}
    own = [(name, "\n".join(code_of(body)[1:])) for path, name, first, body in functions(files) if path in paths]
    names, grew = set(ECDSA_LIBRARY), True
    while grew:
        grew = False
        for name, text in own:
            if name not in names and recovers(text, names):
                names.add(name)
                grew = True
    return paths, names


def recovers(text: str, names: set[str]) -> bool:
    """Whether code recovers a signature: ecrecover, a recovery call, the precompile in assembly, or a library function that recovers."""
    return bool(RECOVERS.search(text) or ASM_RECOVERS.search(text) or any(re.search(rf"(?<![\w$]){re.escape(n)}\s*\(", text) for n in names))


def stranger(files, known: set[str]) -> str | None:
    """A function that recovers a signature and is neither a shortcut this recipe reads nor in the ECDSA library: a
    function the library declares (`library ECDSA` in its own ECDSA.sol) is the library's whatever its name, and a call
    to any of its recovering functions (recoverCalldata, tryRecoverCalldata...) is a recovery wherever it is made."""
    library, names = library_recovers(files)
    seen = {}
    for path, name, first, body in functions(files):
        if path not in library and recovers("\n".join(code_of(body)[1:]), names):
            seen[name] = seen.get(name, 0) + 1
    return next((n for n, count in seen.items() if (n not in known and n not in ECDSA_LIBRARY) or (n in known and count > 1)), None)


def text_of(address: str, fn: str):
    raw = nf.call(address, nf.sel(fn), PIN)
    if not raw:
        return None
    try:
        return decode(["string"], raw)[0]
    except Exception:
        return raw[:32].rstrip(b"\x00").decode("ascii", "ignore") or None


def plain(s) -> str | None:
    """A symbol fit to print in a title: short, and nothing that could carry a link or markup."""
    return s if s and re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9 ._+\-/]{0,23}", s) else None


def shortcut(key: str, d: dict, folder) -> tuple[dict | None, str]:
    # A token's supply and its holder-only permit do not establish whose assets the token holds.
    # At USD 0 there is no held value to attribute (#2296); preserve the old card unchanged.
    if (d.get("facts") or {}).get("value_usd") == 0:
        return unqualified_shortcut(key, d, folder)
    return None, "whose: token supply does not establish ownership of value held; a reader must establish whose funds are held"


def unqualified_shortcut(key: str, d: dict, folder) -> tuple[dict | None, str]:
    """The old draft reader, admitted for USD-zero rows only; it makes no ownership judgment."""
    a = d["row"]["address"]
    logic = (d.get("implementation") or {}).get("address") or a
    run = run_by(a)
    if (d.get("scan") or {}).get("implementation_of") or d["row"].get("implementation_of") or (run or {}).get("proxies_here"):
        return None, "proxies run this code: whether the address is in use alone is for a reader"
    calls = ((d.get("use") or {}).get("calls_in_90_days") or {}).get("transactions")
    copies = int(d["row"].get("copies") or 1) if d["row"].get("src") != "review" else None  # a row added in review has no count of its own
    if not calls and (copies is None or (copies > 1 and not independent(run))):  # PandaAi: an idle copy beside the same owner's copy in use
        return None, "an idle copy of code other addresses may run (no call in the 90 days, or none on record): whether it is retired is for a reader"
    files = files_of(folder, logic)
    if not files:
        return None, "no verified source for the code that runs"
    code = nf.rpc("eth_getCode", [logic, PIN])[2:]
    if logic == a and not alone(run) and any(re.search(r"\b(?:function|def)\s+initialize\s*\(", line) for _, lines in files for line in lines):
        return None, "upgradeable code at its own address (it declares initialize): whether a proxy or beacon runs it is for a reader"
    if nf.sel("asset()") in code and nf.sel("totalAssets()") in code:
        return None, "vault shares (ERC-4626): who may hold them is set in code, for a reader"
    sig = next((p for p in PERMITS if nf.sel(p) in code), None)
    votes = nf.sel(DELEGATE_BY_SIG) in code
    if not sig and not votes:
        return None, "no permit or delegateBySig in the code (another signed function: not this recipe)"
    if nf.has_erc1271(code) or "20c13b0b" in code:
        return None, "the code holds an ERC-1271 selector: a holder with code may still be asked"
    if nf.sel("permit(address,address,uint256,uint256,bytes)") in code:
        return None, "the code has a permit that takes the signature as bytes: needs a reader"
    other = stranger(files, ({"permit"} if sig else set()) | ({"delegateBySig"} if votes else set()))
    if other:
        return None, f"another function recovers a signature ({other}): needs a reader"
    link = f"https://etherscan.io/address/{logic}#code"
    checks = [
        {"id": "no-1271", "bytecode": logic, "has": "1626ba7e", "absent": True, "says": "the code holds no ERC-1271 isValidSignature selector"},
        {"id": "no-1271-legacy", "bytecode": logic, "has": "20c13b0b", "absent": True, "says": "the code holds no legacy isValidSignature selector"},
    ]
    P = V = None
    evidence, mechanism, guard_texts = [], [], []
    if sig:
        if nf.sel("approve(address,uint256)") not in code:
            return None, "no approve function in the code"
        P, why = read_permit(files)
        if not P:
            return None, why
        if len(bodies(files, "approve")) > 1:  # #200: two cards cited the base approve the token overrides
            return None, "approve has more than one body in the source (an override, or another contract's): which one runs is for a reader"
        appr = direct(files, "approve")
        if not appr:
            return None, "no approve body that acts for the caller in the source"
        checks += [
            {"id": "permit-fn", "selector": logic, "fn": sig, "says": "the code has the permit function"},
            {"id": "approve-fn", "selector": logic, "fn": "approve(address,uint256)", "says": "the code has a direct approve"},
            {"id": "permit-body", "source": logic, "file": P["path"], "line": P["first"], "has": "permit", "says": "permit is defined here"},
            {"id": "recover", "source": logic, "file": P["path"], "line": P["rec"], "has": P["rec_text"],
             "says": "permit calls the ecrecover precompile with all the gas" if P["assembly"] else "permit recovers the signer with ECDSA"},
            {"id": "approve-body", "source": logic, "file": appr[0], "line": appr[1], "has": "approve", "says": "approve is a direct call of the holder"},
        ]
        if P["eq"] != P["rec"]:
            checks.append({"id": "match", "source": logic, "file": P["path"], "line": P["eq"], "has": P["eq_text"], "says": "the recovered address must be the holder"})
        evidence.append({"text": f"[permit]({link}) " + ("calls the ecrecover precompile in assembly and reverts unless the result is the holder" if P["assembly"]
                                                         else "recovers the signer with ECDSA and requires it to equal the holder")
                         + "; the code never asks the holder's account.", "checks": ["permit-body", "recover", "match", "no-1271", "no-1271-legacy"]})
        mechanism.append(f"permit ({P['path']}, line {P['first']}) builds its digest and recovers the signer on line {P['rec']}; the recovered address must equal "
                         f"the holder (line {P['eq']}) before the allowance is set. approve ({appr[0]}, line {appr[1]}) sets the caller's own allowance.")
        p_checks, _, p_text = G.read(files, P["path"], P["rec"], a, logic, PIN,
            skip=[(P["path"], P["rec"])] + ([(P["path"], P["eq"])] if P["eq"] != P["rec"] else []), tag="-permit")
        if p_checks is None:
            return None, p_text
        checks += p_checks
        guard_texts.append(p_text)
    if votes:
        if nf.sel("delegate(address)") not in code:
            return None, "no delegate function in the code"
        V, why = read_delegation(files)
        if not V:
            return None, why
        if len(bodies(files, "delegate")) > 1:
            return None, "delegate has more than one body in the source (an override, or another contract's): which one runs is for a reader"
        why = own_votes(files)
        if why:
            return None, why
        dele = direct(files, "delegate")
        if not dele:
            return None, "no delegate body that acts for the caller in the source"
        checks += [
            {"id": "bysig-fn", "selector": logic, "fn": DELEGATE_BY_SIG, "says": "the code has delegateBySig"},
            {"id": "delegate-fn", "selector": logic, "fn": "delegate(address)", "says": "the code has a direct delegate"},
            {"id": "bysig-body", "source": logic, "file": V["path"], "line": V["first"], "has": "delegateBySig", "says": "delegateBySig is defined here"},
            {"id": "bysig-recover", "source": logic, "file": V["path"], "line": V["rec"], "has": V["rec_text"], "says": "delegateBySig recovers the signer with ECDSA"},
            {"id": "bysig-acts", "source": logic, "file": V["path"], "line": V["use"], "has": V["use_text"], "says": "the votes delegated are the recovered signer's"},
            {"id": "delegate-body", "source": logic, "file": dele[0], "line": dele[1], "has": "delegate", "says": "delegate is a direct call of the holder"},
        ]
        evidence.append({"text": f"[delegateBySig]({link}) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.",
                         "checks": ["bysig-body", "bysig-recover", "bysig-acts", "no-1271", "no-1271-legacy"]})
        mechanism.append(f"delegateBySig ({V['path']}, line {V['first']}) recovers the signer on line {V['rec']} and delegates that signer's votes on line "
                         f"{V['use']}. delegate ({dele[0]}, line {dele[1]}) delegates the caller's own votes.")
        v_checks, _, v_text = G.read(files, V["path"], V["rec"], a, logic, PIN, skip=[(V["path"], V["rec"])], tag="-vote")
        if v_checks is None:
            return None, v_text
        checks += v_checks
        guard_texts.append(v_text)
    raw = nf.call(a, nf.sel("totalSupply()"), PIN)
    supply = int.from_bytes(raw[:32], "big") if raw else 0
    if not supply:
        return None, "totalSupply() is zero or unreadable at this address: not a token in use here"
    burnt = nf.call(a, nf.sel("balanceOf(address)") + "00" * 32, PIN)
    if burnt and int.from_bytes(burnt[:32], "big") >= supply:
        return None, "the whole supply sits at the zero address (a pair whose liquidity left): whether it is in use is for a reader"
    checks.append({"id": "supply", "call": a, "fn": "totalSupply()(uint256)", "is": supply, "says": "the token has a supply at this address"})
    symbol, name = text_of(a, "symbol()"), text_of(a, "name()")
    fake = next((s for s in (symbol, name) if s and MAJOR.get(re.sub(r"[^a-z0-9]", "", s.lower()), a) != a), None)
    if fake:  # a card titled with a major token's symbol would read as that token's: the reader judges a fake
        return None, f"it takes the symbol or name of a major token ({fake}) at another address: whether it is a fake is for a reader"
    if re.search(r"implement|placeholder|template|master|proxy|logic", f"{d['facts'].get('name') or ''} {name or ''}", re.I):
        return None, "its name says implementation, template, master, proxy or logic: whether it is used on its own is for a reader"
    if plain(symbol):
        checks.append({"id": "symbol", "call": a, "fn": "symbol()(string)", "is": symbol, "says": f"the token's symbol is {symbol}"})
    shown = plain(symbol) or plain(name)
    who, token = (f"{shown} holders" if shown else "Holders of this token"), (f"The {shown} token" if shown else "This token")
    signed = " and ".join(n for n, on in (("permit", P), ("delegateBySig", V)) if on)
    plainly = " and ".join(n for n, on in (("approve", P), ("delegate", V)) if on)
    lose = "permit and signed delegation" if P and V else "permit" if P else "signed vote delegation"
    title = f"{who} whose accounts take real code lose {lose}"
    lets = ("approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls" if P and V else
            "approve a spender with an ECDSA-signed permit or with a direct approve call" if P else
            "delegate its votes with an ECDSA-signed message or with a direct delegate call")
    evidence.append({"text": f"[{plainly}]({link}) " + ("act for the caller and take no signature." if P and V else "sets the caller's own allowance without a signature." if P
                                                        else "delegates the caller's own votes without a signature."),
                     "checks": ["approve-fn", "approve-body", "delegate-fn", "delegate-body"]})
    have = {c["id"] for c in checks}
    ids = lambda *names: [n for n in names if n in have]
    for e in evidence:
        e["checks"] = ids(*e["checks"])
    draft = {
        "verdict": "finding", "pattern": "PQ-19", "issue": "signed-shortcut-lost", "severity": "INFORMATIONAL", "impact": "liveness", "evidence_level": "source",
        "title": title if len(title) <= 80 else f"Holders whose accounts take real code lose {lose}",
        "justification": {"text": "A holder loses only the signed way, and only by moving its account to real code; the direct call still works.",
                          "checks": ids("recover", "match", "approve-fn", "bysig-recover", "delegate-fn")},
        "whose": None,
        "action": {"text": f"Tell holders that {signed} stop{'' if P and V else 's'} once their account takes real code; a direct {plainly} call keeps working.",
                   "checks": ids("recover", "approve-fn", "approve-body", "bysig-recover", "delegate-fn", "delegate-body")},
        "what": [
            {"text": f"{token} lets a holder {lets}.",
             "checks": ids("permit-fn", "permit-body", "recover", "approve-fn", "bysig-fn", "bysig-body", "bysig-recover", "delegate-fn", "symbol", "supply")},
            {"text": f"A holder whose account takes real code can no longer use {signed}; an EIP-7702 delegation keeps working.",
             "checks": ids("recover", "match", "bysig-recover", "bysig-acts", "no-1271", "no-1271-legacy")}],
        "evidence": evidence,
        "facts": {},
        "mechanism": " ".join(mechanism) + (" Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the "
                                           "recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers."),
        "ruled_out": [
            f"an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of {signed} has no such branch.",
            f"another signed function left out of this card: no function in the source recovers a signature except {signed} and the ECDSA library they call.",
            f"an unused copy: totalSupply() at this address is {supply:,} base units.",
            " ".join(guard_texts),
            "Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the "
            "source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract."],
        "questions": [], "checks": checks}
    return draft, "fits"


V5_SLOT = "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00"  # OpenZeppelin 5 Initializable's namespaced storage
EIP1967_IMPL = "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
V4_FIELD = re.compile(r"\buint8\s+private\s+_initialized\s*;")  # OpenZeppelin 4 Initializable, the root of an upgradeable contract's storage
DISABLE = re.compile(r"(?<![\w.])_disableInitializers\s*\(\s*\)\s*;")
INITIALIZER = re.compile(r"\bfunction\s+initiali[sz]e\w*\s*\(")


def configured(files) -> tuple[str, int, str] | None:
    """(file, line, text) of whatever lets this code's deployment set it up, so that it can work at its own address with its
    initializers disabled (a vault whose deposits mint shares there, kept by its readers on 2026-12-16): a constructor that
    takes a parameter, calls a parent with arguments or does more than disable initializers; an immutable other than
    UUPSUpgradeable's own `__self`; a state variable given a value where it is declared, unless constant. Every file of the
    verified source counts, so a parent the scope can't name (an aliased import) is still read; another contract's
    constructor in those files only sends the row to a reader."""
    blank = lambda m: re.sub(r"[^\n]", " ", m.group())
    for path, lines in files:  # comments and string literals blanked, newlines kept, so line numbers hold
        text = re.sub(r'/\*.*?\*/|//[^\n]*|"(?:\\.|[^"\\\n])*"|\'(?:\\.|[^\'\\\n])*\'', blank, "\n".join(lines), flags=re.S)
        text = re.sub(r"\baddress\s+(?:(?:private|internal)\s+)?immutable\s+__self\s*=\s*address\s*\(\s*this\s*\)\s*;", blank, text)
        at = lambda pos: (path, text.count("\n", 0, pos) + 1, lines[text.count("\n", 0, pos)])
        for m in re.finditer(r"\bconstructor\s*\(([^)]*)\)([^{;]*)\{", text):
            depth, k = 1, m.end()
            while depth and k < len(text):
                depth += {"{": 1, "}": -1}.get(text[k], 0)
                k += 1
            body = re.sub(r"\b_disableInitializers\s*\(\s*\)\s*;", "", text[m.end():k - 1])
            if m.group(1).strip() or re.search(r"\(\s*[^)\s]", m.group(2)) or body.strip():
                return at(m.start())
        if (m := re.search(r"\bimmutable\b", text)):
            return at(m.start())
        for c in re.finditer(r"\b(?:contract|abstract\s+contract)\s+\w+[^{;]*\{", text):
            depth, k, start = 1, c.end(), c.end()
            while depth and k < len(text):
                ch = text[k]
                if ch == "{":
                    depth += 1
                elif ch == "}":
                    depth -= 1
                    if depth == 1:
                        start = k + 1
                elif ch == ";" and depth == 1:
                    stmt = text[start:k]
                    if "=" in stmt and not re.search(r"\bconstant\b", stmt) and not re.match(
                            r"\s*(?:using|event|error|function|modifier|struct|enum|type|constructor|fallback|receive)\b", stmt):
                        return at(start + len(stmt) - len(stmt.lstrip()))
                    start = k + 1
                k += 1
    return None


ZERO = "0x" + "0" * 40
_VALUE: list = []
_VALUE_LOCK = threading.Lock()


def usd_of(address: str) -> float:
    """What an address holds in ETH and the priced tokens at the block, as value.usd counts it; 0 when unread."""
    with _VALUE_LOCK:  # the token list is read once, before any thread reads balances with it
        if not _VALUE:
            _VALUE.append(nf.Value(PIN, nf.block_time(int(PIN, 16))[1]))
            _VALUE[0].priced()
    return _VALUE[0].usd(address)[0] or 0.0


def locked(key: str, d: dict, folder) -> tuple[dict | None, str]:
    """A removal (not-affected): upgradeable implementation code whose OpenZeppelin initializers are disabled at its own
    address, which holds nothing there, has no owner and no supply there, and recovered no signature on record. It can
    never be set up at this address, so it is not used on its own (AGENTS.md: an implementation never used alone is not
    affected there). The proxy that runs it and holds the most, read at its EIP-1967 slot, is named for a row of its own
    (review/README.md, loop step 5)."""
    r, facts = d["row"], d.get("facts") or {}
    a = r["address"].lower()
    if d.get("implementation") or facts.get("proxy_of") or facts.get("delegation"):
        return None, "the address runs another address's code: not a locked implementation"
    run, listed = run_by(a), runners(a)
    # An empty lookup is not a completed search. Without a runner, the scan must
    # explicitly cover this address and find no proxy, clone or delegated account.
    if not listed and not alone(run):
        return None, "no completed search finding no runner: a reader"
    if listed and not any(f"{r['issue']}|{p}" in R.rows() for p, _ in listed):
        return None, "the scan lists runners but none has a row for this issue: add a clone or proxy row first"
    files = files_of(folder, a)
    if not files:
        return None, "no verified source for the code at this address"
    scoped = G.scope(files, facts.get("name"))
    if scoped is None:
        return None, "the contract the address runs is not declared once in its verified source: a reader"
    found = lambda rx, calls=False: next(((p, i + 1, x) for p, lines in scoped for i, x in enumerate(lines)
                                          if rx.search(x) and not (calls and re.search(r"\bfunction\b", x))), None)
    init = found(INITIALIZER)
    if not init:
        return None, "the source declares no initializer: not upgradeable implementation code"
    if conf := configured(files):
        return None, (f"its deployment can set this code up ({conf[0]} line {conf[1]}: its constructor, an immutable or a state "
                      "variable's value), so it can work here without an initializer: a reader")
    v5 = int(nf.rpc("eth_getStorageAt", [a, V5_SLOT, PIN]), 16)
    v5decl = found(re.compile(V5_SLOT[2:], re.I))
    if v5decl and v5 == 2**64 - 1:
        text = re.search(V5_SLOT[2:], v5decl[2], re.I).group()
        lock = [{"id": "locked", "storage": a, "slot": V5_SLOT, "is": 2**64 - 1,
                 "says": "OpenZeppelin 5 Initializable holds its highest version here: the initializers are disabled"},
                {"id": "lock-slot", "source": a, "file": v5decl[0], "line": v5decl[1], "has": text, "says": "Initializable keeps its version in that slot"}]
    else:
        field, disable = found(V4_FIELD), found(DISABLE, calls=True)
        if not (field and disable and int(nf.rpc("eth_getStorageAt", [a, "0x0", PIN]), 16) == 255):
            return None, "its initializers are not disabled at this address (OpenZeppelin 4 or 5 Initializable, read at the block): a reader"
        lock = [{"id": "locked", "storage": a, "slot": "0x0", "is": 255,
                 "says": "OpenZeppelin 4 Initializable's version is 255 and nothing else is set in its slot: the initializers are disabled"},
                {"id": "lock-slot", "source": a, "file": field[0], "line": field[1], "has": "_initialized", "says": "Initializable's version is the first field of the storage"},
                {"id": "disable", "source": a, "file": disable[0], "line": disable[1], "has": "_disableInitializers", "says": "the code disables its initializers"}]
    if int(nf.rpc("eth_getBalance", [a, PIN]), 16) or (facts.get("value_usd") or 0) > 0 or facts.get("tokens_held"):
        return None, "it holds something at the block: whether it is used on its own is for a reader"
    if SG.signed_use(d, d.get("use") or {})[0] is not None:
        return None, "this address recovered a signature on record: it was used on its own, a reader"
    code = nf.rpc("eth_getCode", [a, PIN])[2:]
    checks = lock + [{"id": "initializer", "source": a, "file": init[0], "line": init[1], "has": "function initiali",
                      "says": "the code is set up through an initializer"},
                     {"id": "code", "code": a, "is": "contract", "says": "the address holds contract code"}]
    gone = []
    if nf.sel("totalSupply()") in code:
        raw = nf.call(a, nf.sel("totalSupply()"), PIN)
        if not raw or int.from_bytes(raw[:32], "big"):
            return None, "it has a supply at this address, or totalSupply does not answer: a reader"
        checks.append({"id": "no-supply", "call": a, "fn": "totalSupply()(uint256)", "is": 0, "says": "no token exists at this address"})
        gone.append("no token exists")
    if nf.sel("owner()") in code:
        own = SG.address_at(a, "owner()")
        if own is None or int(own, 16):
            return None, "an owner is set at this address, or owner() does not answer: a reader"
        checks.append({"id": "no-owner", "call": a, "fn": "owner()(address)", "is": ZERO, "says": "no owner is set at this address"})
        gone.append("no owner is set")
    confirmed = []  # (account, check): what runs this code at the block, each read at the block
    for p, via in listed[:25]:
        if via == "delegatecall":
            if a[2:] in nf.rpc("eth_getCode", [p, PIN]).lower():
                confirmed.append((p, {"bytecode": p, "has": a[2:], "says": f"the code at {p} delegates to this address: it runs this code with its own state"}))
        elif "0x" + nf.storage(p, via, PIN)[-20:].hex() == a:
            confirmed.append((p, {"storage": p, "slot": via, "is": "0x" + "0" * 24 + a[2:], "says": f"the proxy {p} runs this code with its own state"}))
    if listed and not confirmed:
        return None, "the scan lists accounts that run this code, and none does at the block: a reader"
    copy = max(confirmed[:5], key=lambda x: usd_of(x[0]))[0] if confirmed else None
    if copy and f"{r['issue']}|{copy}" not in R.rows():
        return None, "the richest confirmed runner has no row for this issue: add its row before removing the implementation"
    if copy:
        checks.append({"id": "copy", **dict(confirmed)[copy]})
    name = plain(facts.get("name")) or "This contract"
    text = (f"{name} at this address is upgradeable implementation code whose initializers are disabled, so it can never be set up here"
            + (f": {' and '.join(gone)} at this address" if gone else "") + ". Nothing is held here. "
            + (f"Its code runs at {copy} with that account's own state, which is a row of its own. " if copy else "")
            + "Not used on its own, so not affected here.")
    draft = {"verdict": "not-affected", "issue": r["issue"], "disproof": {"text": text, "checks": [c["id"] for c in checks], "rests_on": "not-in-use"},
             "questions": [], "checks": checks, "copy_in_use": copy, "copies_in_use": [p for p, _ in confirmed]}
    return draft, "fits"


NOT_REVIEWED = REGISTRY / "studies" / "eip-8151-impact" / "results" / "not-reviewed.tsv"
CARD_OUTCOMES = ("kept", "re-rated", "moved", "trusted", "covered")


def no_source(address: str) -> bool | None:
    """True when Sourcify, Blockscout and, with its key, Etherscan answer that ADDRESS has no verified source, False when one
    has it, and None when one gives no clear answer: an outage or a rate limit is never read as no source. Etherscan's
    Similar Match is a twin's source, not this address's: Blockscout, which serves it unmarked, is then not asked."""
    try:
        status, body = nf.http_get(f"https://sourcify.dev/server/v2/contract/1/{address}?fields=compilation")
    except Exception:
        status, body = None, None
    if status == 200 and body and body.get("match"):
        return False
    here, twin = nf.etherscan_twin(address)
    if here:
        return False
    if status != 404 or (here is None and twin):  # Sourcify or Etherscan gave no answer
        return None
    if here is False:
        return True
    try:
        status, body = nf.http_get(f"https://eth.blockscout.com/api/v2/smart-contracts/{address}")
    except Exception:
        return None
    if status != 200 or not isinstance(body, dict) or "deployed_bytecode" not in body:
        return None
    return not body.get("is_verified")


_FAMILIES: dict | None = None


def family(fam: str) -> set[str]:
    """The keys of every queue row of this code family (review/data/rows.jsonl.gz), indexed once per process."""
    global _FAMILIES
    if _FAMILIES is None:
        _FAMILIES = {}
        for k, x in R.rows().items():
            if x.get("family"):
                _FAMILIES.setdefault(x["family"], set()).add(k)
    return _FAMILIES.get(fam, set())


_CORPUS = None


def corpus(root=REGISTRY) -> bytes:
    """Every card (in findings/ or fixed/), triage entry and list of copies of ROOT, lowercased in one blob (about 250 MB, a
    few seconds to read)."""
    files = [*(p for d in (*build.CARD_DIRS, "triage") for p in sorted((root / d).glob("*.md"))),
             *sorted(root.glob("studies/*/results/copies/*")), *sorted((root / "results" / "copies").glob("*"))]
    return b"\n".join(p.read_bytes().lower() for p in files if p.is_file())


def named(*addresses: str) -> bool:
    """Whether any card, triage entry or list of copies names one of ADDRESSES anywhere, in any case or form (a proxy's card
    names its logic in proxy_of, a pair's card its tokens, a check its target: #1301). Read once per process, or from the
    file a run's main() writes for its workers (PQ_CORPUS)."""
    global _CORPUS
    if _CORPUS is None:
        path = os.environ.get("PQ_CORPUS")
        if path:
            with open(path, "rb") as f:
                _CORPUS = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
        else:
            _CORPUS = corpus()
    return any(_CORPUS.find(a.lower().removeprefix("0x").encode()) != -1 for a in addresses)


def unreviewed(key: str, d: dict, folder) -> tuple[dict | None, str]:
    """The facts that set the row aside unreviewed (the docstring's `unreviewed`), or why it stays for a reader."""
    r, f, use = d["row"], d.get("facts") or {}, d.get("use") or {}
    a = r["address"]
    logic = (d.get("implementation") or {}).get("address") or a
    if r.get("src") == "review":
        return None, "a reader added this row as the account in use"
    if (use.get("calls_in_90_days") or {}).get("transactions") or R.num(r.get("txs")):
        return None, "something called it in the 90 days"
    if R.num(f.get("value_usd")) or R.num(f.get("eth")) or f.get("tokens_held") or R.num(r.get("value_usd")):
        return None, "it holds something at the block"
    if SG.signed_use(d, use)[0] is not None:
        return None, "a signature recovery is on record"
    if runners(a) or (run_by(a) or {}).get("proxies_here") or (d.get("scan") or {}).get("implementation_of") or r.get("implementation_of"):
        return None, "a proxy or a clone runs this code"
    if named(a, logic):
        return None, "a card, a triage entry or a list of copies names this address or the code it runs"
    fam = r.get("family")
    if fam:
        mates = family(fam)
        if any(R.num(R.rows()[k].get("txs")) or R.num(R.rows()[k].get("value_usd")) for k in mates):
            return None, "another address of its code family is in use"
        carded = R.db().execute(f"SELECT 1 FROM rows WHERE state = 'settled' AND outcome IN {CARD_OUTCOMES} AND key IN (SELECT value FROM json_each(?))",
                                (json.dumps(sorted(mates)),)).fetchone()
        if carded or any(REGISTRY.glob(f"studies/*/results/copies/{fam}.txt")) or (REGISTRY / "results" / "copies" / f"{fam}.txt").exists():
            return None, "its code family has a card or a list of copies"
    if files_of(folder, logic):
        return None, "its code has verified source"
    gone = no_source(logic)
    if gone is None:
        return None, UNCLEAR
    if not gone:
        return None, "its code has verified source now"
    return {"issue": r["issue"], "checked": R.now()[:10]}, ""


def write_list() -> None:
    """The study's list of the rows set aside unreviewed, from this clone's queue (review.rows sync first)."""
    rows = R.db().execute("SELECT key, settled_at FROM rows WHERE state = 'settled' AND outcome = 'unreviewed' ORDER BY ord").fetchall()
    NOT_REVIEWED.write_text("address\tissue\tset_aside\n" + "".join(f"{k.split('|')[1]}\t{k.split('|')[0]}\t{at[:10]}\n" for k, at in rows))


def recheck(who: str) -> None:
    """Requeue every row WHO set aside that the recipe would set aside no more (its code has verified source now, or a card
    names it), for its lane's next holder; a source site's unclear answer changes nothing. The list follows."""
    keys = [k for (k,) in R.db().execute("SELECT key FROM rows WHERE state = 'settled' AND outcome = 'unreviewed' AND who = ? ORDER BY ord", (who,))]
    back = {k: why for k in keys for draft, why in [unreviewed(k, *prepare(k))] if draft is None and why != UNCLEAR}
    requeue(back, who)
    write_list()
    print(f"{len(back):,} of {len(keys):,} rows set aside by {who} are set aside no more and requeued; {NOT_REVIEWED.relative_to(REGISTRY)} rewritten")


def requeue(back: dict[str, str], who: str) -> None:
    """Each row of BACK to todo in WHO's lane with its reason, and without the recipe's stamp: a stamp left behind would let a
    reader's own card settle trusted with no refuter (#1301)."""
    for k, why in back.items():
        (S.out_dir(k) / "stamped.json").unlink(missing_ok=True)
        R.cmd_requeue(argparse.Namespace(keys=k, who=who, note=f"Set aside no more: {why}. Back in its lane for a reader."))


RECIPES = {"shortcut": ("signed-shortcut-lost", shortcut), "signer": ("rotate-signer-before-migrating", SG.signer),
           "locked": (("rotate-signer-before-migrating", "signed-shortcut-lost"), locked),
           "unreviewed": (("rotate-signer-before-migrating", "signed-shortcut-lost"), unreviewed)}
UNREVIEWED = ("Set aside unreviewed (review/README.md, \"A fourth recipe\"): no verified source of its own at Sourcify, Blockscout or "
              "(asked with a key) Etherscan for the code it runs ({checked}), and no use at the block. No agent read this contract; requeued if its code gets verified source.")
UNCLEAR = "Sourcify, Blockscout or Etherscan gave no clear answer: asked again on the next run"


def prepare(key: str):
    folder = ensure(key)
    return json.loads((folder / "dossier.json").read_text()), folder


def one(name: str, key: str, who: str, dry: bool = False) -> str:
    """Write, check and settle one row; the reason when it is rejected. With dry, only say whether it would be written."""
    out = S.out_dir(key)
    if (out / "draft.json").exists():
        return "rejected: the row already has a draft"
    try:
        d, folder = prepare(key)
        draft, why = RECIPES[name][1](key, d, folder)
    except Exception as e:
        return f"rejected: {type(e).__name__}: {str(e)[:140]}"
    if not draft:
        return f"rejected: {why}"
    if dry and name == "unreviewed":
        return f"fits: {draft['issue']}: unreviewed"
    if dry:
        problems = S.shape(draft)[0] or S.run_checks(draft, d)[0]
        said = draft["disproof"]["text"] if draft["verdict"] == "not-affected" else draft["title"]
        return f"rejected: checks fail: {problems[0][:120]}" if problems else f"fits: {draft['issue']}: {draft['verdict']}: {said}"
    c = R.db()
    where, params = R.claimable(who)
    c.execute(f"UPDATE rows SET state = 'taken', who = ?, taken_at = ? WHERE key = ? AND {where}", [who, R.now(), key] + params)
    if c.execute("SELECT who FROM rows WHERE key = ?", (key,)).fetchone() != (who,):
        return "rejected: not a todo row of this reader's lane, or another reader holds it"
    out.mkdir(parents=True, exist_ok=True)
    env = dict(os.environ, ETH_RPC_URL=f"{GATEWAY}/{who}")
    run = lambda *args: (lambda p: (p.stdout + p.stderr).strip())(subprocess.run([sys.executable, "-m", *args], capture_output=True, text=True, env=env))
    if name == "unreviewed":
        (out / "stamped.json").write_text(json.dumps({"recipe": name, "at": R.now(), "by": who, **draft}))
        return run("review.sheet", "settle", key, "--as", "unreviewed", "--who", who, "--note", UNREVIEWED.format(**draft)).splitlines()[-1]
    (out / "draft.json").write_text(json.dumps(draft, indent=1))
    res = run("review.submit", key, "--who", who)
    if "NOT ACCEPTED" in res or "ACCEPTED" not in res:
        for f in ("draft.json", "results.json", "finding.md", "card.md", "refuter_input.md"):
            (out / f).unlink(missing_ok=True)
        R.db().execute("UPDATE rows SET state = 'todo', who = NULL, taken_at = NULL WHERE key = ? AND state != 'settled'", (key,))
        return "rejected: " + (res.splitlines()[-1][:200] if res else "submit said nothing")
    (out / "stamped.json").write_text(json.dumps({"parent": PARENTS[name], "recipe": name, "at": R.now(), "by": who}))
    if draft["verdict"] == "not-affected":
        copy = draft.get("copy_in_use")
        others = [p for p in draft.get("copies_in_use") or [] if p != copy]
        note = (f"Removed by the {name} recipe: {draft['disproof']['text']} "
                + ("The study's scan lists nothing that runs this code at the block. " if not copy else "")
                + (f"Other accounts that run it, for tools/copies.py: {', '.join(others)}. " if others else "")
                + f"All {len(draft['checks'])} checks hold. No agent read this contract.")
        res = run("review.sheet", "settle", key, "--as", "removed", "--who", who, "--note", note).splitlines()[-1]
        issue = key.split("|")[0]
        covered = copy and (any(k.endswith(f"|{copy}") for k in R.rows())
                            or any(f"'{copy}'" in p.read_text().replace('"', "'") for d in build.CARD_DIRS for p in (REGISTRY / d).glob(f"*-{copy[2:10]}-*.md")))
        if copy and res.startswith("settled") and not covered:
            add = run("review.rows", "add", f"{issue}|{copy}", "--from", key, "--who", who, "--note",
                      f"the account that runs the locked implementation {key.split('|')[1]} and holds the most of those the scan lists (read at the block)")
            res += f"; {add.splitlines()[-1] if add else 'add said nothing'}"
        return res
    note = (f"Written by the {name} recipe: {draft['severity']} ({draft['pattern']}), {draft['title']}. The reasoning is that of the reviewed cards "
            f"of this shape; this contract's facts were read here and all {len(draft['checks'])} checks hold. No agent read this contract.")
    return run("review.sheet", "settle", key, "--as", "trusted", "--who", who, "--note", note).splitlines()[-1]


def main():
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("recipe", choices=sorted(RECIPES))
    ap.add_argument("--one")
    ap.add_argument("--dry", action="store_true")
    ap.add_argument("--limit", type=int)
    ap.add_argument("--min-ord", type=int, default=0, help="only rows of your lane from this queue position on")
    ap.add_argument("--workers", type=int, default=4)
    ap.add_argument("--who", required=True)
    ap.add_argument("--recheck", action="store_true", help="unreviewed: requeue the rows WHO set aside that it would set aside no more")
    args = ap.parse_args()
    if args.recheck:
        return recheck(args.who) if args.recipe == "unreviewed" else ap.error("--recheck is for the unreviewed recipe")
    os.environ["ETH_RPC_URL"] = f"{GATEWAY}/{args.who}"
    if args.one:
        return print(one(args.recipe, args.one, args.who, args.dry))
    where, params = R.claimable(args.who)
    issues = RECIPES[args.recipe][0] if isinstance(RECIPES[args.recipe][0], tuple) else (RECIPES[args.recipe][0],)
    keys = [k for (k,) in R.db().execute(f"SELECT key FROM rows WHERE issue IN ({', '.join('?' * len(issues))}) AND {where} AND ord >= ? ORDER BY ord",
                                         list(issues) + params + [args.min_ord])][:args.limit]
    if args.recipe == "unreviewed":  # one read of the cards for every worker (named)
        (WORK / "recipes").mkdir(parents=True, exist_ok=True)
        (WORK / "recipes" / "corpus.bin").write_bytes(corpus())
        os.environ["PQ_CORPUS"] = str(WORK / "recipes" / "corpus.bin")

    def work(key):
        p = subprocess.run([sys.executable, "-m", "review.recipes", args.recipe, "--one", key, "--who", args.who] + ["--dry"] * args.dry,
                           capture_output=True, text=True, env=dict(os.environ))
        return key, ((p.stdout + p.stderr).strip().splitlines() or ["rejected: the worker said nothing"])[-1]
    REJECTED.parent.mkdir(parents=True, exist_ok=True)
    done, why, log = 0, {}, WORK / "recipes" / f"{'dry' if args.dry else 'run'}-{args.recipe}.tsv"
    with ThreadPoolExecutor(args.workers) as pool, open(os.devnull if args.dry else REJECTED, "a") as rej, open(log, "w") as out:
        for key, res in pool.map(work, keys):
            ok = res.startswith(("settled", "fits"))
            done += ok
            out.write(f"{key}\t{res}\n")
            out.flush()
            if not ok:
                reason = res.removeprefix("rejected: ")
                short = re.sub(r"\(.*?\)", "", reason)[:90]
                why[short] = why.get(short, 0) + 1
                rej.write(json.dumps({"key": key, "recipe": args.recipe, "reason": reason, "at": R.now()}) + "\n")
                rej.flush()
    print(f"{done:,} of {len(keys):,} rows " + ("would be written" if args.dry else "written and settled") + f" by the {args.recipe} recipe; {len(keys) - done:,} not"
          + f" ({log})")
    if args.recipe == "unreviewed" and not args.dry:
        write_list()
    for reason, n in sorted(why.items(), key=lambda x: -x[1])[:25]:
        print(f"{n:6,}  {reason}")


if __name__ == "__main__":
    main()
