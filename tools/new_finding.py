# /// script
# requires-python = ">=3.10"
# dependencies = ["pycryptodome"]
# ///
"""Scaffold one finding at one pinned block: facts read by tools, judgment left for a person or agent to write.

    uv run tools/new_finding.py ADDRESS --pattern PQ-n --issue SLUG --who TEXT [--study STUDY] [--block N] [--out DIR]
                                 [--txs-90d N] [--last YYYY-MM-DD]
    uv run tools/new_finding.py --selftest      known answers read from the node; run it before trusting a batch

Never hand-type a fact: every value this tool can read, it reads itself, at one block. Node (`ETH_RPC_URL`): one
request at a time, 60 s timeout, one retry; never eth_getLogs, never trace_*. Refuses to run if the address is
already filed under the same pattern, or the pattern or a named study does not exist. `read_facts` is what `tools/verify.py`
re-runs on a finished file.
"""

import argparse
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

from Crypto.Hash import keccak

sys.path.insert(0, str(Path(__file__).resolve().parent))
import find  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
TOKENS = json.loads((ROOT / "tools" / "tokens.json").read_text())
MULTICALL = "0xca11bde05977b3631167028862be2a173976ca11"  # Multicall3
STABLE = {"USDT", "USDC", "DAI", "USDS", "USDe", "PYUSD", "FDUSD", "USD1", "USDtb", "crvUSD", "GHO", "FRAX", "LUSD", "TUSD", "USDP", "RLUSD", "USD0", "frxUSD"}
MAX_FEED_AGE = 2 * 86400
PEGGED = {"M": "0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b"}  # symbol -> address: the only tokens a `peg` may price, each approved by the owner by name (M: 2026-12-25)


def k256(data: bytes) -> bytes:
    return keccak.new(digest_bits=256, data=data).digest()


def sel(sig: str) -> str:
    return k256(sig.encode())[:4].hex()


# Storage slots, computed from their definitions so that no digit can be mistyped (EIP-1967: the hash minus one).
slot_1967 = lambda name: (int.from_bytes(k256(f"eip1967.proxy.{name}".encode()), "big") - 1).to_bytes(32, "big").hex()
SLOT_1967_IMPL, SLOT_1967_ADMIN, SLOT_1967_BEACON = slot_1967("implementation"), slot_1967("admin"), slot_1967("beacon")
SLOT_1822 = k256(b"PROXIABLE").hex()
# ZeppelinOS's AdminUpgradeabilityProxy, which Circle's FiatTokenProxy and its copies use: the plain hash of the name
SLOT_ZOS_IMPL, SLOT_ZOS_ADMIN = k256(b"org.zeppelinos.proxy.implementation").hex(), k256(b"org.zeppelinos.proxy.admin").hex()
UPGRADE_SELECTORS = {bytes.fromhex(sel(s)) for s in ("upgradeTo(address)", "upgradeToAndCall(address,bytes)", "upgrade(address,address)")}
CLONE = re.compile(r"363d3d373d3d3d363d73([0-9a-f]{40})5af43d82803e903d91602b57fd5bf3")  # EIP-1167, the whole runtime code
SAFE_PROXY = "7fa619486e" + "00" * 28  # PUSH32 masterCopy(): the Safe proxy (1.x) answers it from slot 0


# --- RPC: one request at a time, 60 s timeout, one retry -------------------------------------------------------

def rpc_url() -> str:
    url = os.environ.get("ETH_RPC_URL")
    if not url:
        sys.exit("ETH_RPC_URL is not set: point it at the archive node before running this tool.")
    return url


def rpc(method: str, params: list):
    payload = json.dumps({"jsonrpc": "2.0", "id": 1, "method": method, "params": params}).encode()
    last = None
    for attempt in range(2):  # one try, one retry
        try:
            req = urllib.request.Request(rpc_url(), payload, {"content-type": "application/json"})
            r = json.loads(urllib.request.urlopen(req, timeout=60).read())
            if "error" in r:
                raise RuntimeError(f"{method}: {r['error']}")
            return r["result"]
        except RuntimeError:
            raise  # the node answered with an error: asking again gives the same answer
        except Exception as e:
            last = e
            if attempt == 0:
                time.sleep(1)
    raise last


def call(to: str, data: str, at: str) -> bytes | None:
    """eth_call; None on revert (never raises for a revert, since 'no answer' is itself a fact). A node that could not
    answer (a timeout, a pruned state, a gateway that did not reach it) raises: that is no fact about the contract."""
    try:
        return bytes.fromhex(rpc("eth_call", [{"to": to, "data": "0x" + data}, at])[2:])
    except RuntimeError as e:
        if re.search(r"did not answer|timeout|timed out|missing trie node|header not found|state.*not available|rate limit|too many", str(e), re.I):
            raise
        return None


def storage(address: str, slot: str, at: str) -> bytes:
    return bytes.fromhex(rpc("eth_getStorageAt", [address, "0x" + slot.removeprefix("0x"), at])[2:].rjust(64, "0"))


class Challenge(RuntimeError):
    """A Cloudflare managed challenge in place of the API's answer: the site gave no answer (an outage), never a negative."""


def challenged(headers, body: bytes) -> bool:
    return (headers.get("cf-mitigated") or "").lower() == "challenge" or b"<title>Just a moment...</title>" in body[:2000]


def http_get(url: str):
    """One external HTTP request, 60 s timeout, one retry. Returns (status, json-or-None); raises Challenge when
    Cloudflare answers with its challenge (403 with `cf-mitigated: challenge`, or the challenge page)."""
    last = None
    for attempt in range(2):
        try:
            req = urllib.request.Request(url, headers={"accept": "application/json", "user-agent": "pq-chain-analysis"})
            with urllib.request.urlopen(req, timeout=60) as r:
                body = r.read()
                if challenged(r.headers, body):
                    raise Challenge(f"Cloudflare challenge (HTTP {r.status})")
                return r.status, json.loads(body)
        except urllib.error.HTTPError as e:
            try:
                body = e.read() or b""
            except Exception:  # noqa: BLE001 - no body to read
                body = b""
            if challenged(e.headers or {}, body):
                raise Challenge(f"Cloudflare challenge (HTTP {e.code})") from None
            return e.code, None
        except Challenge:
            raise
        except Exception as e:
            last = e
            if attempt == 0:
                time.sleep(1)
    raise last


# --- bytecode -----------------------------------------------------------------------------------------------

def opcode_scan(code: bytes) -> tuple[set, bool]:
    """PUSH4 immediates (candidate selectors) and whether DELEGATECALL (0xf4) appears outside push data."""
    push4, delegatecall, i, n = set(), False, 0, len(code)
    while i < n:
        op = code[i]
        if 0x60 <= op <= 0x7f:  # PUSH1..PUSH32
            width = op - 0x5f
            if op == 0x63 and i + 5 <= n:
                push4.add(code[i + 1:i + 5])
            i += 1 + width
            continue
        if op == 0xf4:
            delegatecall = True
        i += 1
    return push4, delegatecall


# ERC-1271's isValidSignature(bytes32,bytes) selector as runtime code holds it: the bytes themselves, or as OpenZeppelin
# 5.6's SignatureChecker compiles it, 0x0b135d3f pushed and shifted left 225 bits (PUSH4 0b135d3f, PUSH1 0xe1, SHL),
# which is 0x1626ba7e << 224
ERC1271, ERC1271_SHIFTED = "1626ba7e", "630b135d3f60e11b"


def has_erc1271(code_hex: str) -> bool:
    """Whether runtime code (hex, no 0x) holds the ERC-1271 selector, in either form."""
    return ERC1271 in code_hex or ERC1271_SHIFTED in code_hex


def addr_from_slot(word: bytes) -> str | None:
    a = word[-20:]
    return "0x" + a.hex() if any(a) else None


def addr_from_call(raw: bytes | None) -> str | None:
    if raw is None or len(raw) < 32:
        return None
    if any(raw[:12]):  # not a clean zero-padded address
        return None
    return addr_from_slot(raw[:32])


# --- Sourcify / Blockscout / Etherscan / Routescan -----------------------------------------------------------

VERIFICATION_PAUSES = (5, 15)  # seconds before the second and third try when a site gave no answer


class VerificationOutage(RuntimeError):
    """No site supplied verified code and the negative answers did not settle whether it is verified."""


ROUTESCAN = "https://api.routescan.io/v2/network/mainnet/evm/1/etherscan/api"
ETHERSCAN = "https://api.etherscan.io/v2/api?chainid=1&"  # asked only when ETHERSCAN_API_KEY is set
BLOCKSCOUT_V1 = "https://eth.blockscout.com/api"
# addresses whose last `not verified` rests on Etherscan or Routescan alone (both Blockscout APIs gave no answer): it
# settles a `bytecode` fact, but cannot refute a `verified` one, since some code only Blockscout has the source of (its
# own verification or its bytecode matches; 0xb57c84aa on 2026-12-12)
SECOND_ONLY: set[str] = set()
# address -> the sites whose answer settled its last verification(), for the line of the check that rests on it
ANSWERED: dict[str, str] = {}
# addresses whose source Etherscan shows only as a Similar Match: verified at another address with the same bytecode
# (the value, a lead for the notes, never `verified` here; Blockscout and Routescan serve that twin's source unmarked,
# 0x09cc9fb4 on 2026-12-14, #2688)
TWINS: dict[str, str] = {}


def etherscan_key() -> str:
    """Etherscan answers only with a key; without one the twin check is skipped."""
    return os.environ.get("ETHERSCAN_API_KEY") or ""


ETHERSCAN_PACE = 0.4  # seconds between two calls: a free key allows 3 a second
ETHERSCAN_PAUSES = (1, 2, 4)  # seconds before asking again after a rate limit: other sessions may share the key
_ETHERSCAN_LAST = 0.0  # when this process last asked


def etherscan_get(query: str, key: str) -> tuple[int, object, str]:
    """One Etherscan request, paced, and asked again on a rate limit: (status, body, refusal). A refusal is Etherscan's
    own words when it answers NOTOK ("Max rate limit reached", "Invalid API Key"), without the key, else ""."""
    global _ETHERSCAN_LAST
    for pause in (0, *ETHERSCAN_PAUSES):
        time.sleep(max(pause, _ETHERSCAN_LAST + ETHERSCAN_PACE - time.monotonic(), 0))
        _ETHERSCAN_LAST = time.monotonic()
        status, body = http_get(f"{ETHERSCAN}{query}&apikey={key}")
        refusal = "HTTP 429, a rate limit" if status == 429 else ""
        if isinstance(body, dict) and str(body.get("status")) == "0":
            refusal = str(body.get("result") or body.get("message") or "NOTOK").replace(key, "...")[:80]
        if "rate limit" not in refusal.lower() or "daily" in refusal.lower():  # the day's limit outlasts any pause
            break
    return status, body, refusal


def etherscan_twin(address: str) -> tuple[bool | None, str]:
    """(True, name) when Etherscan has the source verified at this address, (False, twin) when only as a Similar Match
    of `twin`, (None, "") without a key or when it has no source, (None, "no answer"), with its refusal if it
    gave one, when it gave no usable answer. The URL carries the key: no error text is kept."""
    key = etherscan_key()
    if not key:
        return None, ""
    try:
        status, body, refusal = etherscan_get(f"module=contract&action=getsourcecode&address={address}", key)
    except Exception:  # noqa: BLE001 - a network error: no answer
        return None, "no answer"
    if status == 200 and isinstance(body, dict) and str(body.get("status")) == "1" \
            and isinstance(body.get("result"), list) and body["result"] and isinstance(body["result"][0], dict) \
            and isinstance(body["result"][0].get("SourceCode"), str):  # a record without that field says nothing
        item = body["result"][0]
        if not item["SourceCode"]:
            return None, ""
        twin = str(item.get("SimilarMatch") or "")
        if twin and twin.lower() != address.lower():
            return False, twin.lower()
        return True, item.get("ContractName") or ""
    return None, "no answer" + (f" ({refusal})" if refusal else "")


def blockscout_v1(address: str) -> tuple[bool | None, str]:
    """Blockscout's older Etherscan-compatible API (`getsourcecode`), asked when its v2 API gives no answer: (True,
    name) when it shows the source, (False, "") when it answers with none, (None, "") when it gives no answer. It is
    Blockscout's own answer, so it counts as Blockscout's both ways."""
    try:
        status, body = http_get(f"{BLOCKSCOUT_V1}?module=contract&action=getsourcecode&address={address}")
    except Exception:  # noqa: BLE001 - a network error: no answer
        return None, ""
    if status == 200 and isinstance(body, dict) and str(body.get("status")) == "1" \
            and isinstance(body.get("result"), list) and body["result"]:
        item = body["result"][0] or {}
        return (True, item.get("ContractName") or "") if item.get("SourceCode") else (False, "")
    return None, ""


def second_sources(address: str) -> tuple[dict[str, str] | None, str, str, str]:
    """(files, name, site, why): Etherscan when ETHERSCAN_API_KEY is set, then Routescan. An empty answer is kept
    aside and the next site asked; empty is returned only when no site has source, naming the first site that gave it.
    An Etherscan that was asked and gave no answer leaves an empty Routescan unsettled: it may hold the source (#5829)."""
    whys, empty, silent = [], "", False
    for site in (("Etherscan",) if os.environ.get("ETHERSCAN_API_KEY") else ()) + ("Routescan",):
        files, name, why = routescan_sources(address, site)
        if files:
            return files, name, site, ""
        if files == {}:
            empty = empty or site
        elif site == "Etherscan":
            silent = True
            whys.append(f"no answer from Etherscan ({why.removeprefix('Etherscan').lstrip(': ')})")
        else:
            whys.append(why)
    if empty and not silent:
        return {}, "", empty, ""
    return None, "", "", "; ".join(whys)


def routescan_own(address: str, args: str) -> tuple[bool | None, str]:
    """Whether Routescan's source with constructor arguments ARGS was recorded for ADDRESS: (True, "") when an account
    created it directly and that transaction's input ends with them, (False, why) when such an input ends otherwise,
    (None, why) when the creation record is incomplete or the creation went through another contract. Routescan marks
    no Similar Match: it serves a twin's record whole, constructor arguments included, as this address's (#5784)."""
    args = args.lower().removeprefix("0x")
    base = f"{ROUTESCAN}?module="
    try:
        status, body = http_get(f"{base}contract&action=getcontractcreation&contractaddresses={address}")
        rows = body.get("result") if status == 200 and isinstance(body, dict) else None
        row = rows[0] if isinstance(rows, list) and len(rows) == 1 and isinstance(rows[0], dict) else {}
        tx = str(row.get("txHash") or "")
        if str(row.get("contractAddress") or "").lower() != address.lower() or not re.fullmatch(r"0x[0-9a-fA-F]{64}", tx):
            return None, f"Routescan HTTP {status}, no creation record to tell its source from a twin's"
        status, body = http_get(f"{base}proxy&action=eth_getTransactionByHash&txhash={tx}")
        result = body.get("result") if status == 200 and isinstance(body, dict) else None
        data = str(result.get("input") or "").lower() if isinstance(result, dict) else ""
        if not data or "to" not in result or "contractFactory" not in row:
            return None, f"Routescan HTTP {status}, no complete creation record to tell its source from a twin's"
    except Exception as e:  # noqa: BLE001 - a network error: no answer
        return None, f"Routescan {type(e).__name__} on the creation record: {str(e)[:60]}"
    if result["to"] is not None or row["contractFactory"]:
        return None, "created through another contract, whose input does not show its constructor arguments: unsettled"
    if data.endswith(args):  # a plain deployment's input is the creation code, its constructor arguments last
        return True, ""
    return False, "Routescan's source names constructor arguments this address was not created with (a twin's)"


def routescan_sources(address: str, site: str = "Routescan") -> tuple[dict[str, str] | None, str, str]:
    """(files, name, why) from an Etherscan-style getsourcecode (Routescan, or Etherscan with its key). Empty files
    mean explicitly unverified; None means no usable answer. Preserve source paths and contents, including
    Etherscan's extra-braced standard JSON input. Routescan's source with constructor arguments counts only when they
    are this address's own (routescan_own): a twin's is empty, a creation it cannot read leaves no answer (#5784)."""
    query = f"module=contract&action=getsourcecode&address={address}"
    refusal = ""
    try:
        if site == "Etherscan":
            status, body, refusal = etherscan_get(query, os.environ.get("ETHERSCAN_API_KEY", ""))
        else:
            status, body = http_get(f"{ROUTESCAN}?{query}")
    except Exception as e:  # noqa: BLE001 - a network error: the site gave no answer
        return None, "", f"{site} {type(e).__name__}: {str(e)[:60]}"
    if status == 200 and isinstance(body, dict) and str(body.get("status")) == "1" \
            and isinstance(body.get("result"), list) and len(body["result"]) == 1 \
            and isinstance(body["result"][0], dict):
        item = body["result"][0]
        name, source = item.get("ContractName", ""), item.get("SourceCode")
        if isinstance(name, str) and isinstance(source, str):
            if not name and not source and "ContractName" in item:
                return {}, "", ""
            args = item.get("ConstructorArguments")
            if site == "Routescan" and source.strip() and isinstance(args, str) and args.strip().removeprefix("0x"):
                own, why = routescan_own(address, args.strip())
                if own is False:
                    return {}, "", ""
                if own is None:
                    return None, "", why
            if source.strip():
                if source.lstrip().startswith("{"):
                    try:
                        text = source.strip()
                        parsed = json.loads(text[1:-1] if text.startswith("{{") else text)
                        files = parsed.get("sources", parsed)
                        if isinstance(files, dict) and files and all(
                            isinstance(k, str) and isinstance(v, dict) and isinstance(v.get("content"), str)
                            for k, v in files.items()
                        ) and any(v["content"].strip() for v in files.values()):
                            return {k: v["content"] for k, v in files.items()}, name, ""
                    except (ValueError, AttributeError):
                        pass
                else:
                    return {item.get("FileName") or f"{name or 'contract'}.sol": source}, name, ""
        return None, "", f"{site} has missing or malformed source"
    if refusal:
        return None, "", f"{site}: {refusal}"
    return None, "", f"{site} HTTP {status}" + (", not a getsourcecode answer" if status == 200 else "")


def verification(address: str) -> tuple[bool, str]:
    """(verified, name): Sourcify or Blockscout verification, or usable source from Etherscan or Routescan, is
    positive. A negative needs Sourcify no match and Etherscan or Routescan explicitly unverified; Blockscout may be
    unavailable (#2050), or answer with a Cloudflare challenge. Always ask the second sources before returning
    negative, including when Blockscout answers not verified. Unsettled reads retry, then raise: an outage or malformed
    source is never evidence of unverified code. ANSWERED records which sites settled it.
    Source verified only at another address (Etherscan's Similar Match) is not verified here, unless Sourcify has this
    address (#2688); the twin goes into TWINS. While Sourcify gives no answer (a rate limit), a Similar Match, or an
    Etherscan that is down too, leaves the read unsettled: the other sites serve a twin's source unmarked (#5513). An
    Etherscan that is silent alone is asked again, and its source never counts without that answer (#5784)."""
    why, key = "", address.lower()
    was = key in SECOND_ONLY  # an outage settles nothing: it leaves the mark as it was (#4056)
    SECOND_ONLY.discard(key)
    TWINS.pop(key, None)
    for pause in (0, *VERIFICATION_PAUSES):
        time.sleep(pause)
        failed = []
        try:
            status, body = http_get(f"https://sourcify.dev/server/v2/contract/1/{address}?fields=compilation")
            if status == 200 and body and body.get("match"):
                ANSWERED[key] = "Sourcify"
                return True, body.get("compilation", {}).get("name") or ""
            if status != 404:
                failed.append(f"Sourcify HTTP {status}" + (", no match" if status == 200 else ""))
        except Exception as e:  # noqa: BLE001 - a network error: the site gave no answer
            failed.append(f"Sourcify {type(e).__name__}: {str(e)[:60]}")
        here, name = etherscan_twin(address)  # tells this address's own source from a twin's
        if here is True:
            ANSWERED[key] = "Etherscan"
            return True, name
        if here is False and not failed:  # Sourcify has no match
            TWINS[key] = name
            ANSWERED[key] = "Sourcify and Etherscan (a Similar Match only)"
            return False, ""
        # a twin while Sourcify is unread, or no answer from Etherscan: ask again; the last try goes on to the other sites
        if here is False or name and (failed or pause != VERIFICATION_PAUSES[-1]):
            failed.append(f"Etherscan shows only a Similar Match of {name}" if here is False else f"Etherscan gave {name}")
            why = "; ".join(failed)
            continue
        try:
            status, body = http_get(f"https://eth.blockscout.com/api/v2/smart-contracts/{address}")
            if status == 200 and body and body.get("is_verified"):
                ANSWERED[key] = "Blockscout"
                return True, body.get("name") or ""
            if not (status == 404 or (status == 200 and body)):  # a body without is_verified: not verified
                failed.append(f"Blockscout HTTP {status}" + (", empty body" if status == 200 else ""))
        except Exception as e:  # noqa: BLE001
            failed.append(f"Blockscout {type(e).__name__}: {str(e)[:60]}")
        blockscout_failed = any(s.startswith("Blockscout") for s in failed)
        if blockscout_failed:
            v1, v1_name = blockscout_v1(address)
            if v1 is True:
                ANSWERED[key] = "Blockscout's v1 API"
                return True, v1_name
            blockscout_failed = v1 is None
        silent = bool(name)  # Etherscan never said whether its source is a twin's
        files, name, site, second_why = second_sources(address)
        if files and silent and site == "Etherscan":
            why = "; ".join([*failed, "Etherscan has source, but did not say whether it is a Similar Match"])
            continue
        if files:
            ANSWERED[key] = site
            return True, name
        if files == {} and not any(s.startswith("Sourcify") for s in failed):
            if blockscout_failed:
                SECOND_ONLY.add(key)
            ANSWERED[key] = f"Sourcify and {site}" if blockscout_failed else f"Sourcify, Blockscout and {site}"
            return False, ""
        if second_why:
            failed.append(second_why)
        why = "; ".join(failed)
    if was:
        SECOND_ONLY.add(key)
    raise VerificationOutage(f"verification unsettled for {address} after {1 + len(VERIFICATION_PAUSES)} tries: {why}")


def sources_of(address: str, cache: Path | None = None) -> dict[str, str]:
    """Optional source input to the upgrade-hook reader: Sourcify, Blockscout, then Etherscan or Routescan.
    Empty when unavailable; verification(), not this optional read, settles the code fact."""
    if not re.fullmatch(r"0x[0-9a-fA-F]{40}", str(address)):  # it becomes a file name and part of a URL
        return {}
    hit = cache / f"{address}.json" if cache else None
    if hit and hit.exists():
        return json.loads(hit.read_text())
    out, _, _ = fetch_sources(address)
    out = out or {}
    if hit and out:
        hit.parent.mkdir(parents=True, exist_ok=True)
        hit.write_text(json.dumps(out))
    return out


def fetch_sources(address: str) -> tuple[dict[str, str] | None, str, str]:
    """(files, why, site): one source read across the sites, and which of them answered. A negative from Etherscan
    or Routescan while Blockscout gave no answer settles the read as empty, but marks the address SECOND_ONLY: it
    cannot refute a source check, since source may exist only on the unavailable Blockscout (#2071)."""
    failed, key = [], address.lower()
    was = key in SECOND_ONLY  # an outage settles nothing: it leaves the mark as it was (#4056)
    SECOND_ONLY.discard(key)
    try:
        status, body = http_get(f"https://sourcify.dev/server/v2/contract/1/{address}?fields=sources")
        if status == 200 and body and body.get("sources"):
            return {k: v.get("content", "") for k, v in body["sources"].items()}, "", "Sourcify"
        if status != 404:
            failed.append(f"Sourcify HTTP {status}, no sources")
    except Exception as e:  # noqa: BLE001
        failed.append(f"Sourcify {type(e).__name__}: {str(e)[:60]}")
    try:
        status, body = http_get(f"https://eth.blockscout.com/api/v2/smart-contracts/{address}")
        if status == 200 and body and body.get("is_verified") and body.get("source_code"):
            out = {body.get("file_path") or f"{body.get('name') or 'contract'}.sol": body["source_code"]}
            out.update({s["file_path"]: s["source_code"] for s in body.get("additional_sources") or []})
            return out, "", "Blockscout"
        if not (status == 404 or (status == 200 and body and not body.get("is_verified"))):
            failed.append(f"Blockscout HTTP {status}, no source")
    except Exception as e:  # noqa: BLE001
        failed.append(f"Blockscout {type(e).__name__}: {str(e)[:60]}")
    files, _, site, why = second_sources(address)
    if files:
        return files, "", site
    if files == {} and not failed:
        return files, "", f"Sourcify, Blockscout and {site}"
    if files == {} and all(s.startswith("Blockscout") for s in failed):
        SECOND_ONLY.add(key)
        return files, "", f"Sourcify and {site}"
    if was:
        SECOND_ONLY.add(key)
    return None, "; ".join([*failed, why] if why else failed), ""


# --- the upgrade hook of a UUPS implementation, read from its source -------------------------------------------

SOL_NOISE = re.compile(r'//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\\n])*"|\'(?:\\.|[^\'\\\n])*\'', re.S)
SOL_UNIT = re.compile(r"\b(contract|library|interface)\s+(\w+)([^{;]*)\{")
SOL_FN = re.compile(r"\b(function|modifier)\s+(\w+)\s*\(")
# what writes the implementation slot: OpenZeppelin's internal steps, the library call, or the slot named outright
SLOT_WRITE = re.compile(r"\b(?:_setImplementation|_upgradeTo|_upgradeToAndCall|_upgradeToAndCallUUPS|_upgradeToAndCallSecure)\s*\("
                        r"|\bERC1967Utils\s*\.\s*upgradeToAndCall\s*\(|IMPLEMENTATION_SLOT|" + SLOT_1967_IMPL)
SLOT_STEPS = {"_setImplementation", "_upgradeTo", "_upgradeToAndCall", "_upgradeToAndCallUUPS", "_upgradeToAndCallSecure", "upgradeToAndCall"}
NOT_MODIFIERS = {"internal", "external", "public", "private", "virtual", "override", "view", "pure", "payable", "returns"}


def _close(s: str, i: int, o: str, c: str) -> int:
    """Index just past the bracket closing the one at s[i]; -1 if it never closes."""
    depth = 0
    for j in range(i, len(s)):
        depth += (s[j] == o) - (s[j] == c)
        if depth == 0:
            return j + 1
    return -1


def sol_functions(files: dict[str, str]) -> tuple[list[dict], dict[str, set]]:
    """Every function and modifier in FILES (comments and strings blanked): kind, name, args (count), head (between
    the arguments and the body), body (None when it has none), unit (the contract it is in), path; and each
    contract's parents."""
    fns, parents = [], {}
    for path, raw in files.items():
        src = SOL_NOISE.sub(lambda m: '""' if m.group(0)[0] in "\"'" else " ", raw)
        units = []
        for m in SOL_UNIT.finditer(src):
            end = _close(src, m.end() - 1, "{", "}")
            units.append((m.start(), end, m.group(2), m.group(1)))
            bases = m.group(3).split(" is ", 1)[1] if " is " in f" {m.group(3)} " else ""
            parents[m.group(2)] = {b.split("(")[0].strip() for b in re.sub(r"\([^()]*\)", "", bases).split(",") if b.strip()}
        for m in SOL_FN.finditer(src):
            a_end = _close(src, m.end() - 1, "(", ")")
            if a_end < 0:
                continue
            args = src[m.end():a_end - 1].strip()
            stop = re.compile(r"[{;]").search(src, a_end)
            if not stop:
                continue
            body = None
            if stop.group(0) == "{":
                b_end = _close(src, stop.start(), "{", "}")
                body = src[stop.start() + 1:b_end - 1] if b_end > 0 else ""
            unit = next((u for u in units if u[0] < m.start() < u[1]), (0, 0, "", ""))
            fns.append({"kind": m.group(1), "name": m.group(2), "args": len(_top_split(args)) if args else 0,
                        "head": src[a_end:stop.start()], "body": body, "unit": unit[2], "unit_kind": unit[3], "path": path})
    return fns, parents


def _top_split(s: str) -> list[str]:
    """S split on its top-level commas."""
    out, depth, cur = [], 0, ""
    for ch in s:
        depth += (ch in "([") - (ch in ")]")
        if ch == "," and depth == 0:
            out.append(cur)
            cur = ""
        else:
            cur += ch
    return out + [cur]


def uups_hook_locked(files: dict[str, str]) -> tuple[bool | None, str]:
    """Whether a UUPS implementation can never be upgraded, from its verified source FILES: True when its most-derived
    `_authorizeUpgrade(address)` always reverts and nothing else writes the implementation slot, False when it can be
    upgraded, None when this reading cannot follow it. The reason comes second."""
    fns, parents = sol_functions(files)
    hooks = [f for f in fns if f["kind"] == "function" and f["name"] == "_authorizeUpgrade" and f["body"] is not None]
    if not hooks:
        return None, "no _authorizeUpgrade with a body"
    if any(h["args"] != 1 for h in hooks):
        return False, "a second _authorizeUpgrade takes other arguments"

    def above(unit: str, seen: set) -> set:
        for p in parents.get(unit, ()):
            if p not in seen:
                seen.add(p)
                above(p, seen)
        return seen

    overridden = set().union(*(above(h["unit"], set()) for h in hooks))
    last = [h for h in hooks if h["unit"] not in overridden]
    if len(last) != 1:
        return None, "cannot tell which _authorizeUpgrade is the most derived"
    hook = last[0]
    if not re.match(r"\s*(revert\b|require\s*\(\s*false\b|assert\s*\(\s*false\b)", hook["body"]):
        return False, f"_authorizeUpgrade in {hook['unit']} does not always revert"
    head = re.sub(r"\boverride\s*\([^)]*\)|\breturns\s*\([^)]*\)|\([^()]*\)", " ", hook["head"])
    for name in set(re.findall(r"\b\w+\b", head)) - NOT_MODIFIERS:
        defs = [f for f in fns if f["kind"] == "modifier" and f["name"] == name and f["body"] is not None]
        if not defs or any("_;" not in d["body"] or re.search(r"\b(if|return)\b|\?", d["body"]) for d in defs):
            return None, f"the modifier {name} of _authorizeUpgrade may skip its body"
    for f in fns:
        if f["body"] is None or f is hook or re.search(r"\b(view|pure)\b", f["head"]):
            continue
        if f["name"] in SLOT_STEPS and re.search(r"\b(internal|private)\b", f["head"]):
            continue  # one of the steps of an upgrade: what matters is who calls it
        if SLOT_WRITE.search(f["body"]) and not re.search(r"\b_authorizeUpgrade\s*\(", f["body"]):
            return False, f"{f['name']} in {f['unit']} writes the implementation without _authorizeUpgrade"
        if "openzeppelin" not in f["path"].lower() and re.search(
                r"\bsstore\s*\(|\.delegatecall\b|\bfunctionDelegateCall\s*\((?!\s*address\s*\(\s*this\s*\))", f["body"]):
            return None, f"{f['name']} in {f['unit']} writes storage by assembly or delegatecalls another contract"
    return True, f"_authorizeUpgrade in {hook['unit']} always reverts and no other function writes the implementation"



# --- value --------------------------------------------------------------------------------------------------

class Value:
    def __init__(self, at: str, now: int):
        self.at, self.now, self.feed_cache, self.tokens, self.aave4 = at, now, {}, None, None

    def feed_price(self, pair: str) -> float | None:
        if pair in self.feed_cache:
            return self.feed_cache[pair]
        addr = TOKENS["feeds"][pair]
        desc = call(addr, sel("description()"), self.at)
        if desc is None or _text(desc).strip().upper() != pair.upper():
            self.feed_cache[pair] = None
            return None
        dec = call(addr, sel("decimals()"), self.at)
        r = call(addr, sel("latestRoundData()"), self.at)
        if dec is None or r is None or len(r) < 128:
            self.feed_cache[pair] = None
            return None
        answer = int.from_bytes(r[32:64], "big", signed=True)
        updated = int.from_bytes(r[96:128], "big")
        if answer <= 0 or self.now - updated > MAX_FEED_AGE:
            self.feed_cache[pair] = None
            return None
        price = answer / 10 ** int.from_bytes(dec, "big")
        self.feed_cache[pair] = price
        return price

    def price_of(self, symbol: str, spec: dict, done: dict) -> float | None:
        if "peg" in spec:  # no feed: a fixed price, refused for any token the owner has not approved by name
            return float(spec["peg"]) if PEGGED.get(symbol) == spec.get("address", "").lower() else None
        if "feed" in spec:
            price = self.feed_price(spec["feed"])
            if price is None:
                return None
            if "via" in spec:
                p2 = self.feed_price(spec["via"])
                if p2 is None:
                    return None
                price *= p2
        else:
            under = done.get(spec["of"])
            if under is None:
                return None
            addr = spec["address"]
            arg = (10 ** under["decimals"]).to_bytes(32, "big").hex() if "uint256" in spec["rate"] else ""
            raw = call(addr, sel(spec["rate"]) + arg, self.at)
            if raw is None or len(raw) < 32:
                return None
            rate = int.from_bytes(raw[:32], "big") / 10 ** under["decimals"]
            price = rate * under["usd"]
        if symbol in STABLE and not (0.9 <= price <= 1.1):
            return None
        return price

    def priced(self) -> dict:
        """symbol -> {address, decimals, usd, peg} for every token of tokens.json that passes its checks; read once."""
        if self.tokens is None:
            self.tokens = {}
            for spec in TOKENS["tokens"]:
                symbol, addr = spec["symbol"], spec["address"]
                got_symbol = call(addr, sel("symbol()"), self.at)
                if got_symbol is None or _text(got_symbol).strip().upper() != symbol.upper():
                    continue
                dec_raw = call(addr, sel("decimals()"), self.at)
                if dec_raw is None:
                    continue
                price = self.price_of(symbol, spec, self.tokens)
                if price is None:
                    continue
                self.tokens[symbol] = {"address": addr, "decimals": int.from_bytes(dec_raw, "big"), "usd": price, "peg": "peg" in spec,
                                       "late": "added" in spec}
        return self.tokens

    def usd(self, address: str) -> tuple[float | None, float, int, dict]:
        """(total usd or None, eth held, number of priced tokens held, symbol -> usd of the part of the total priced by
        peg, not by a feed). The total includes what the address has on deposit: an Aave or Spark token at 1:1 of its
        underlying, less the debt the address owes that lender and never below zero, and a vault share at the vault's
        convertToAssets; and its positions on Morpho Blue, Aave v4 and Compound v3, each market net of its own loan
        (`markets_usd`). `self.deposits` is that part, in usd, `self.morpho` what of it is on Morpho and `self.lenders` what
        of it is on Aave v4 and Compound v3. `self.was` is the total as this tool gave it before: without those two lenders
        and the tokens `added` for them (#7548), then also without Morpho (#7425), then also without deposits (#6905)."""
        self.deposits = self.morpho = self.lenders = 0
        self.was, self.notes = [0, 0, 0], []
        eth_usd = self.feed_price("ETH / USD")
        eth = int(rpc("eth_getBalance", [address, self.at]), 16) / 1e18
        if eth_usd is None:
            return None, eth, 0, {}
        total, late, held, pegged = eth * eth_usd, 0, 0, {}
        for symbol, t in self.priced().items():
            bal_raw = call(t["address"], sel("balanceOf(address)") + "000000000000000000000000" + address[2:], self.at)
            bal = int.from_bytes(bal_raw, "big") if bal_raw else 0
            if bal:
                worth = bal / 10 ** t["decimals"] * t["usd"]
                total += worth
                held += 1
                late += worth if t.get("late") else 0
                if t["peg"]:
                    pegged[symbol] = worth
        lent: dict[str, float] = {}  # lender -> usd of the address's deposits there
        shares = TOKENS["deposits"] + TOKENS["vaults"]
        for spec, bal in zip(shares, balances([d["address"] for d in shares], address, self.at)):
            worth = self.share_usd(spec, bal) if bal else None
            if worth is None:
                continue
            if lender := spec.get("market"):
                lent[lender] = lent.get(lender, 0) + worth
            else:
                self.deposits += worth
            held += 1
        self.deposits += sum(max(0, usd - self.debt(lender, address, eth_usd)) for lender, usd in lent.items())
        bare, before = total - late, self.deposits
        blue = morpho_positions(address, self.at)
        self.morpho, self.lenders = self.markets_usd(blue), self.markets_usd(self.aave4_positions(address) + compound_positions(address, self.at))
        if int(self.at, 16) > TOKENS["morpho"]["through"]:
            self.notes.append(f"Morpho markets created after block {TOKENS['morpho']['through']:,} are not in the list and were not read")
        self.was = [bare + before + self.markets_usd(blue, late=False), bare + before, bare]
        self.deposits += self.morpho + self.lenders
        return total + self.deposits, eth, held, pegged

    def share_usd(self, spec: dict, amount: int) -> float | None:
        """AMOUNT of a deposit token or vault share of tokens.json in usd, or None when it names another underlying."""
        under, lender = self.priced().get(spec["of"]), spec.get("market")
        of = call(spec["address"], sel("UNDERLYING_ASSET_ADDRESS()" if lender else "asset()"), self.at) if under else None
        if not of or "0x" + of[12:32].hex() != under["address"].lower():
            return None
        if not lender:
            worth = call(spec["address"], sel("convertToAssets(uint256)") + f"{amount:064x}", self.at)
            if not worth:
                return None
            amount = int.from_bytes(worth[:32], "big")
        return amount / 10 ** under["decimals"] * under["usd"]

    def token_usd(self, token: str, amount: int, late: bool = True) -> float | None:
        """AMOUNT of any token in usd, or None when tokens.json has no price for it; without LATE, none for a token `added`."""
        t = next((t for t in self.priced().values() if t["address"].lower() == token), None)
        if t:
            return amount / 10 ** t["decimals"] * t["usd"] if late or not t.get("late") else None
        spec = next((d for d in TOKENS["deposits"] + TOKENS["vaults"] if d["address"].lower() == token), None)
        return self.share_usd(spec, amount) if spec else None

    def markets_usd(self, positions: list[tuple[str, list[tuple[str, int, str]]]], late: bool = True) -> float:
        """What an address has in the lending markets of POSITIONS in usd: in each what it lent plus its collateral, less
        its loans there and never below zero, so a loan takes nothing off another market. A part without a price is left
        out and named in `self.notes`; a market with a loan that has no price is left out whole, because what the address
        has there can't be told. Without LATE, as before the tokens `added` had a price, and nothing is noted."""
        total = 0.0
        for market, parts in positions:
            worth = 0.0
            for token, n, what in parts:
                usd = self.token_usd(token, n, late) if n else 0.0
                if usd is None and late:
                    self.notes.append(f"no price for {_amount(token, n, self.at)} {what} in {market}"
                                      + (", so that market is left out whole" if what == "owed" else ""))
                if usd is None and what == "owed":
                    worth = float("-inf")
                worth += -(usd or 0) if what == "owed" else usd or 0
            total += max(0.0, worth)
        return total

    def aave4_positions(self, address: str) -> list[tuple[str, list[tuple[str, int, str]]]]:
        """ADDRESS's open positions on Aave v4, by spoke: a spoke is one account there, whose collateral stands for its loans
        alone. A share of a hub's ERC-4626 vault, Aave v4's only deposit token, is a market of its own."""
        if self.aave4 is None:
            self.aave4 = aave4_markets(self.at)
        reserves, vaults = self.aave4
        who = "0" * 24 + address[2:]
        got = multicall([(spoke, sel(f) + f"{i:064x}" + who) for spoke, i, _ in reserves
                         for f in ("getUserSuppliedAssets(uint256,address)", "getUserTotalDebt(uint256,address)")], self.at)
        spokes: dict[str, list] = {}
        for k, (spoke, _, token) in enumerate(reserves):
            for raw, what in zip(got[2 * k:2 * k + 2], ("lent", "owed")):
                if n := int.from_bytes(raw, "big"):
                    spokes.setdefault(f"Aave v4 spoke {spoke[:10]}", []).append((token, n, what))
        for (vault, token), shares in zip(vaults, balances([v for v, _ in vaults], address, self.at)):
            if shares:
                worth = call(vault, sel("convertToAssets(uint256)") + f"{shares:064x}", self.at)
                spokes[f"Aave v4 vault {vault[:10]}"] = [(token, int.from_bytes(worth or b"", "big"), "lent")]
        return list(spokes.items())

    def debt(self, lender: str, address: str, eth_usd: float) -> float:
        """What ADDRESS owes LENDER in usd, from the lender's own account data at the block."""
        pool = TOKENS["lenders"][lender]
        raw = call(pool["address"], sel("getUserAccountData(address)") + "0" * 24 + address[2:], self.at)
        if not raw:
            raise RuntimeError(f"{lender} did not answer for the debt of {address}")
        owed = int.from_bytes(raw[32:64], "big")
        return owed / 1e18 * eth_usd if pool["unit"] == "ETH" else owed / 1e8

    def supply_usd(self, address: str) -> float | None:
        """A priced token's whole supply in USD at the block: the upper bound a forged permit can reach. An Aave
        aToken is priced as its underlying (1:1). None if neither is a token of tokens.json that passes its checks."""
        t = next((t for t in self.priced().values() if t["address"].lower() == address.lower()), None)
        if t is None:
            under = call(address, sel("UNDERLYING_ASSET_ADDRESS()"), self.at)
            u = "0x" + under[12:32].hex() if under and len(under) >= 32 else None
            t = next((t for t in self.priced().values() if u and t["address"].lower() == u), None)
        raw = call(address, sel("totalSupply()"), self.at) if t else None
        return int.from_bytes(raw[:32], "big") / 10 ** t["decimals"] * t["usd"] if raw else None


def multicall(calls: list[tuple[str, str]], at: str) -> list[bytes]:
    """The answer of each (to, calldata) in one Multicall3 aggregate3 call; empty for a call that fails."""
    if not calls:
        return []
    word = lambda n: n.to_bytes(32, "big")  # noqa: E731
    items = []
    for to, data in calls:
        raw = bytes.fromhex(data)
        items.append(word(int(to, 16)) + word(1) + word(96) + word(len(raw)) + raw + bytes(-len(raw) % 32))
    heads, offset = b"", 32 * len(items)
    for item in items:
        heads, offset = heads + word(offset), offset + len(item)
    raw = call(MULTICALL, "82ad56cb" + (word(32) + word(len(items)) + heads + b"".join(items)).hex(), at)
    if raw is None:
        raise RuntimeError(f"Multicall3 did not answer at block {at}")
    at_ = lambda o: int.from_bytes(raw[o:o + 32], "big")  # noqa: E731
    out = []
    for i in range(len(items)):
        item = 64 + at_(64 + 32 * i)  # (success, bytes)
        out.append(raw[item + 96:item + 96 + at_(item + 64)] if at_(item) else b"")
    return out


def balances(tokens: list[str], holder: str, at: str) -> list[int]:
    """HOLDER's balance of each of TOKENS; 0 for a token that does not answer."""
    got = multicall([(t, sel("balanceOf(address)") + "0" * 24 + holder[2:]) for t in tokens], at)
    return [int.from_bytes(raw, "big") if len(raw) == 32 else 0 for raw in got]


def morpho_positions(holder: str, at: str) -> list[tuple[str, list[tuple[str, int, str]]]]:
    """HOLDER's open positions in the markets of tokens.json's `morpho`: (market, [(token, amount in its own units, what it
    is)]). Morpho rounds what was lent down and what is owed up. The totals are those of the market's last transaction, so
    the interest since then is missing on both sides."""
    blue, markets = TOKENS["morpho"]["address"], TOKENS["morpho"]["markets"]
    words = lambda raw: [int.from_bytes(raw[i:i + 32], "big") for i in range(0, len(raw), 32)]  # noqa: E731
    found = []
    for i in range(0, len(markets), 1000):  # a part at a time: a node bounds the gas of one call
        part = markets[i:i + 1000]
        got = multicall([(blue, sel("position(bytes32,address)") + m[2:] + "0" * 24 + holder[2:]) for m in part], at)
        found += [(m, words(raw)) for m, raw in zip(part, got) if any(raw)]
    if not found:
        return []
    got = multicall([(blue, sel(f) + m[2:]) for m, _ in found for f in ("market(bytes32)", "idToMarketParams(bytes32)")], at)
    out = []
    for k, (m, (supply_shares, borrow_shares, collateral)) in enumerate(found):
        totals, params = words(got[2 * k]), got[2 * k + 1]
        lent = supply_shares * (totals[0] + 1) // (totals[1] + 10**6)
        owed = -(-borrow_shares * (totals[2] + 1) // (totals[3] + 10**6))
        loan, pledged = "0x" + params[12:32].hex(), "0x" + params[44:64].hex()
        out.append((f"Morpho market {m[:10]}", [(loan, lent, "lent"), (loan, owed, "owed"), (pledged, collateral, "of collateral")]))
    return out


def aave4_markets(at: str) -> tuple[list[tuple[str, int, str]], list[tuple[str, str]]]:
    """Aave v4 at the block, read from the hubs of tokens.json's `aave4`: every reserve (spoke, its number there, token) and
    every ERC-4626 vault (vault, token). A hub names its spokes, so a new spoke or reserve needs no new entry."""
    num = lambda raw: int.from_bytes(raw, "big") if len(raw) == 32 else 0  # noqa: E731
    hubs = TOKENS["aave4"]["hubs"]
    assets = [(h, i) for h, raw in zip(hubs, multicall([(h, sel("getAssetCount()")) for h in hubs], at)) for i in range(num(raw))]
    counts = multicall([(h, sel("getSpokeCount(uint256)") + f"{i:064x}") for h, i in assets], at)
    named = multicall([(h, sel("getSpokeAddress(uint256,uint256)") + f"{i:064x}{k:064x}")
                       for (h, i), raw in zip(assets, counts) for k in range(num(raw))], at)
    spokes = list(dict.fromkeys("0x" + raw[12:32].hex() for raw in named if len(raw) == 32))
    got = multicall([(s, sel(f)) for s in spokes for f in ("getReserveCount()", "asset()")], at)
    reserves = [(s, i) for k, s in enumerate(spokes) for i in range(num(got[2 * k]))]
    tokens = multicall([(s, sel("getReserve(uint256)") + f"{i:064x}") for s, i in reserves], at)
    return ([(s, i, "0x" + raw[12:32].hex()) for (s, i), raw in zip(reserves, tokens) if raw],
            [(s, "0x" + got[2 * k + 1][12:32].hex()) for k, s in enumerate(spokes) if len(got[2 * k + 1]) == 32])


def compound_positions(holder: str, at: str) -> list[tuple[str, list[tuple[str, int, str]]]]:
    """HOLDER's open positions in the Compound v3 markets of tokens.json's `compound3`, in the shape of `morpho_positions`. A
    market's own token is what the holder lent there, so it is not counted among the tokens held; the collateral is apart."""
    num = lambda raw: int.from_bytes(raw, "big") if len(raw) == 32 else 0  # noqa: E731
    markets, who = TOKENS["compound3"]["markets"], "0" * 24 + holder[2:]
    reads = ("baseToken()", "numAssets()", "balanceOf(address)", "borrowBalanceOf(address)")
    got = multicall([(m["address"], sel(f) + (who if "address" in f else "")) for m in markets for f in reads], at)
    rows = [(m, *got[4 * k:4 * k + 4]) for k, m in enumerate(markets)]
    infos = [(m["address"], i) for m, _, assets, *_ in rows for i in range(num(assets))]
    pledged: dict[str, list] = {}
    tokens = ["0x" + raw[44:64].hex() for raw in multicall([(c, sel("getAssetInfo(uint8)") + f"{i:064x}") for c, i in infos], at)]
    for (c, _), token, raw in zip(infos, tokens, multicall(
            [(c, sel("userCollateral(address,address)") + who + "0" * 24 + t[2:]) for (c, _), t in zip(infos, tokens)], at)):
        if n := int.from_bytes(raw[:32], "big"):  # (balance, reserved)
            pledged.setdefault(c, []).append((token, n, "of collateral"))
    out = []
    for m, base, _, lent, owed in rows:
        parts = [("0x" + base[12:32].hex(), num(raw), what) for raw, what in ((lent, "lent"), (owed, "owed")) if num(raw)]
        if parts := parts + pledged.get(m["address"], []):
            out.append((f"Compound {m['symbol']}", parts))
    return out


def _amount(token: str, n: int, at: str) -> str:
    """N units of TOKEN as a reader sees them, or the raw number when the token gives no decimals."""
    name = _text(call(token, sel("symbol()"), at) or b"") or token
    decimals = call(token, sel("decimals()"), at)
    return f"{n / 10 ** int.from_bytes(decimals, 'big'):,.2f} {name}" if decimals else f"{n} units of {token}"


def _text(raw: bytes) -> str:
    if len(raw) >= 96 and int.from_bytes(raw[:32], "big") == 32:
        n = int.from_bytes(raw[32:64], "big")
        return raw[64:64 + n].decode(errors="replace")
    return raw[:32].rstrip(b"\0").decode(errors="replace")


# --- the facts of one address at one block --------------------------------------------------------------------

def read_facts(address: str, block_no: int, names: bool = True, valuer: Value | None = None) -> tuple[dict, list[str]]:
    """What this tool reads about ADDRESS at BLOCK_NO: the log of the reads, and `questions` for a person to settle.
    Empty or None = not established.

    code_bytes, code_hash, delegation (the target of an EIP-7702 account; its proxy_of only when the delegate is a proxy
    that runs the account's EIP-1967 slot), proxy_of, proxy_kind, upgradeable
    ("yes", "no" or ""), admin, verified (None when `names` is off), name, value_usd, eth, tokens_held (None without a
    `valuer`). Rules for `upgradeable`, all conservative:
      a proxy with the EIP-1967 admin slot set (ZeppelinOS's for its proxies)        yes, admin = that address
      a proxy without it whose implementation has an upgrade function: yes, admin = owner() if it answers; but no
        when the implementation's verified source shows its `_authorizeUpgrade(address)` always reverts and nothing
        else writes the implementation slot (a question when the source cannot be followed, or `names` is off)
      a beacon proxy whose beacon answers owner()                                   yes, admin = that owner
      a fixed clone (EIP-1167), or no proxy: the code that runs has no DELEGATECALL
        and no upgrade function                                                     no
      anything else                                                                 left empty
    """
    at, log = hex(block_no), []
    code = bytes.fromhex(rpc("eth_getCode", [address, at])[2:])
    f = {"code_bytes": len(code), "code_hash": "0x" + k256(code).hex() if code else None, "delegation": None, "proxy_of": None,
         "proxy_kind": None, "upgradeable": "", "admin": "", "verified": None, "name": "", "value_usd": None, "eth": None, "tokens_held": None,
         "questions": []}
    if not code:
        log.append(f"eth_getCode at block {block_no:,}: no code")
        return f, log
    if len(code) == 23 and code.startswith(b"\xef\x01\x00"):
        f["delegation"] = "0x" + code[3:].hex()
    log.append(f"eth_getCode at block {block_no:,}: {len(code):,} bytes" + (f" (an EIP-7702 delegation to {f['delegation']})" if f["delegation"] else ""))
    # An EIP-7702 account keeps what earlier delegates wrote to its storage, so its proxy slots name the code that runs
    # only when the delegate is itself a proxy that runs the EIP-1967 slot: it pushes the slot, has a DELEGATECALL and
    # no upgrade function of its own (an upgradeable implementation also pushes the slot, to write it). Else the code
    # that runs is the delegate's.
    proxy_delegate = False
    if f["delegation"]:
        dcode = bytes.fromhex(rpc("eth_getCode", [f["delegation"], at])[2:])
        push4, delegatecall = opcode_scan(dcode)
        proxy_delegate = ("7f" + SLOT_1967_IMPL) in dcode.hex() and delegatecall and not push4 & UPGRADE_SELECTORS
        log.append(f"the delegate {f['delegation']} " + ("is a proxy that runs the account's EIP-1967 slot" if proxy_delegate else
                   "is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read"))

    impl, admin_slot = storage(address, SLOT_1967_IMPL, at), storage(address, SLOT_1967_ADMIN, at)
    beacon_slot, uups = storage(address, SLOT_1967_BEACON, at), storage(address, SLOT_1822, at)
    clone = CLONE.fullmatch(code.hex())
    beacon = None
    if f["delegation"] and not (proxy_delegate and any(impl)):
        if proxy_delegate:
            log.append(f"EIP-1967 implementation slot at block {block_no:,}: empty")
    elif any(impl):
        f["proxy_of"], f["proxy_kind"] = addr_from_slot(impl), "eip1967"
        log.append(f"EIP-1967 implementation slot at block {block_no:,}: {f['proxy_of']}")
    elif any(beacon_slot):
        beacon = addr_from_slot(beacon_slot)
        f["proxy_of"], f["proxy_kind"] = addr_from_call(call(beacon, sel("implementation()"), at)), "beacon"
        log.append(f"EIP-1967 beacon slot at block {block_no:,}: beacon {beacon}, implementation() {f['proxy_of']}")
    elif any(uups):
        f["proxy_of"], f["proxy_kind"] = addr_from_slot(uups), "eip1822"
        log.append(f"EIP-1822 slot at block {block_no:,}: {f['proxy_of']}")
    elif any(zos := storage(address, SLOT_ZOS_IMPL, at)):
        f["proxy_of"], f["proxy_kind"] = addr_from_slot(zos), "zeppelinos"
        admin_slot = storage(address, SLOT_ZOS_ADMIN, at)
        log.append(f"ZeppelinOS implementation slot at block {block_no:,}: {f['proxy_of']}")
    elif clone:
        f["proxy_of"], f["proxy_kind"] = "0x" + clone.group(1), "clone"
        log.append(f"EIP-1167 clone of {f['proxy_of']} (fixed in the code)")
    elif len(code) < 400 and SAFE_PROXY in code.hex() and addr_from_slot(slot0 := storage(address, "0x0", at)):
        # a Safe proxy keeps its singleton in slot 0 and answers masterCopy(); the owners can change it by a Safe
        # transaction, so `upgradeable` is not decided here
        f["proxy_of"], f["proxy_kind"] = addr_from_slot(slot0), "safe"
        log.append(f"Safe proxy: slot 0 at block {block_no:,} holds the singleton {f['proxy_of']}")
    else:
        log.append("EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone")

    def fixed(runs: bytes, what: str) -> bool:
        push4, delegatecall = opcode_scan(runs)
        if not delegatecall and not (push4 & UPGRADE_SELECTORS):
            log.append(f"{what}: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector")
            return True
        log.append(f"{what}: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty")
        return False

    owner = addr_from_call(call(address, sel("owner()"), at))
    if f["proxy_kind"] in ("eip1967", "eip1822", "zeppelinos"):
        if any(admin_slot):
            f["upgradeable"], f["admin"] = "yes", addr_from_slot(admin_slot)
            log.append(f"{'ZeppelinOS' if f['proxy_kind'] == 'zeppelinos' else 'EIP-1967'} admin slot at block {block_no:,}: {f['admin']}")
        elif f["proxy_of"]:
            icode = bytes.fromhex(rpc("eth_getCode", [f["proxy_of"], at])[2:])
            if opcode_scan(icode)[0] & UPGRADE_SELECTORS:
                f["upgradeable"], f["admin"] = "yes", owner or ""
                log.append(f"EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block {block_no:,}: {owner or 'no answer'}")
                files = sources_of(f["proxy_of"]) if names else {}
                locked, why = uups_hook_locked(files) if files else (None, "its source was not read" if not names else "its source is not verified")
                if locked:
                    f["upgradeable"] = "no"
                    log.append(f"not upgradeable: in the verified source of {f['proxy_of']}, {why}")
                elif locked is None:
                    f["questions"].append(f"Is the implementation {f['proxy_of']} upgradeable? The tool did not follow its upgrade path ({why}); upgradeable says yes until a person reads it.")
                else:
                    log.append(f"the verified source of {f['proxy_of']} can upgrade: {why}")
            else:
                log.append("EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty")
    elif f["proxy_kind"] == "beacon":
        bowner = addr_from_call(call(beacon, sel("owner()"), at))
        if bowner:
            f["upgradeable"], f["admin"] = "yes", bowner
        log.append(f"owner() of the beacon at block {block_no:,}: {bowner or 'no answer'}")
    else:
        runs = bytes.fromhex(rpc("eth_getCode", [f["proxy_of"], at])[2:]) if clone else code
        if not f["delegation"] and fixed(runs, "the clone's target" if clone else "not a proxy"):
            f["upgradeable"] = "no"
        getter = "owner()"
        if not owner:
            owner, getter = addr_from_call(call(address, sel("admin()"), at)), "admin()"
        f["admin"] = owner or ""
        log.append(f"{getter} at block {block_no:,}: {owner}" if owner else f"owner() and admin() at block {block_no:,}: no answer")

    if names:
        ok, name = verification(address)
        log.append(f"{ANSWERED.get(address.lower(), 'Sourcify/Blockscout/Etherscan/Routescan')} for {address}: {'verified, name ' + name if ok else 'not verified'}"
                   + (f"; Etherscan shows only a Similar Match of {TWINS[address.lower()]}, a lead" if address.lower() in TWINS else ""))
        logic = f["proxy_of"] or f["delegation"]
        iok, iname = (False, "")
        if logic:
            iok, iname = verification(logic)
            log.append(f"{ANSWERED.get(logic.lower(), 'Sourcify/Blockscout/Etherscan/Routescan')} for {logic}: {'verified, name ' + iname if iok else 'not verified'}"
                       + (f"; Etherscan shows only a Similar Match of {TWINS[logic.lower()]}, a lead" if logic.lower() in TWINS else ""))
        # verified means the code that runs: behind a proxy or clone, the implementation's (a verified proxy shell
        # running unverified logic is bytecode); behind an EIP-7702 delegation, the delegate's, or the implementation's
        # when the delegate is a proxy that runs the account's EIP-1967 slot (never a slot an earlier delegate left); a
        # delegated account takes no name from its delegate, only from the implementation such a proxy runs
        f["verified"] = iok if logic else ok
        f["name"] = iname if iok and f["proxy_of"] else (name if ok and not f["proxy_of"] else "")
    if valuer is not None:
        usd, f["eth"], f["tokens_held"], pegged = valuer.usd(address)
        f["value_usd"] = None if usd is None else round(usd)
        f["deposits_usd"], f["morpho_usd"], f["lenders_usd"] = round(valuer.deposits), round(valuer.morpho), round(valuer.lenders)
        f["was_usd"] = [round(n) for n in valuer.was]
        log.append(f"value: ETH/USD feed unavailable; {f['eth']:,.2f} ETH held" if usd is None
                   else f"value at block {block_no:,}: {f['eth']:,.2f} ETH + {f['tokens_held']} priced token{'s' if f['tokens_held'] != 1 else ''} = ${round(usd):,}"
                   + (f", of it ${f['deposits_usd']:,} on deposit, net of debt" if f["deposits_usd"] else "")
                   + "".join(f" (${n:,} of it on {where})" for n, where in
                             ((f["morpho_usd"], "Morpho"), (f["lenders_usd"], "Aave v4 and Compound v3")) if n)
                   + "".join(f"; the {s} part, ${round(v):,}, is priced by peg, not by a feed" for s, v in pegged.items())
                   + "".join(f"; {note}" for note in valuer.notes))
    return f, log


def block_time(block_no: int | None) -> tuple[int, int]:
    blk = rpc("eth_getBlockByNumber", [hex(block_no) if block_no is not None else "latest", False])
    return int(blk["number"], 16), int(blk["timestamp"], 16)


# --- self-test: answers known from elsewhere, read through this tool ----------------------------------------------

def selftest_second_sources() -> list[str]:
    """An empty answer from one site is kept aside while the next site is asked; empty only when no site has source."""
    global http_get
    address = "0x" + "e1" * 20
    source = {"Coin.sol": "contract Coin {}\n"}
    answer = lambda name, code: (200, {"status": "1", "result": [{"ContractName": name, "SourceCode": code,
                                                                   "FileName": "Coin.sol"}]})
    empty = answer("", "")
    refused = lambda says: (200, {"status": "0", "message": "NOTOK", "result": says})
    limited, invalid = refused("Max calls per sec rate limit reached (3/sec)"), refused("Invalid API Key (#err2)|test-key")
    old_http, old_sleep, old_key = http_get, time.sleep, os.environ.get("ETHERSCAN_API_KEY")
    wrong = []
    try:
        time.sleep = lambda _: None
        os.environ["ETHERSCAN_API_KEY"] = "test-key"
        for what, etherscan, routescan, expected in (
            ("Etherscan empty, Routescan with source", empty, answer("Coin", "contract Coin {}\n"),
             (source, "Coin", "Routescan", "")),
            ("all sites empty", empty, empty, ({}, "", "Etherscan", "")),
            ("Etherscan with source, Routescan empty", answer("Coin", "contract Coin {}\n"), empty,
             (source, "Coin", "Etherscan", "")),
            # a refusal is no answer: a rate limit is asked again, and neither lets Routescan's empty answer settle (#5829)
            ("Etherscan rate-limited once, then with source", [limited, answer("Coin", "contract Coin {}\n")], empty,
             (source, "Coin", "Etherscan", "")),
            ("Etherscan rate-limited, Routescan empty", limited, empty,
             (None, "", "", "no answer from Etherscan (Max calls per sec rate limit reached (3/sec))")),
            ("Etherscan refuses the key, Routescan empty", [invalid], empty,
             (None, "", "", "no answer from Etherscan (Invalid API Key (#err2)|...)")),
            ("Etherscan rate-limited, Routescan with source", limited, answer("Coin", "contract Coin {}\n"),
             (source, "Coin", "Routescan", "")),
        ):
            def get(url, etherscan=etherscan, routescan=routescan):
                if "etherscan.io" in url:  # a list: one answer for each call it may get
                    return etherscan.pop(0) if isinstance(etherscan, list) else etherscan
                return routescan
            http_get = get
            got = second_sources(address)
            if got != expected:
                wrong.append(f"selftest: {what}: got {got!r}, expected {expected!r}")
    finally:
        http_get, time.sleep = old_http, old_sleep
        if old_key is None:
            os.environ.pop("ETHERSCAN_API_KEY", None)
        else:
            os.environ["ETHERSCAN_API_KEY"] = old_key
    return wrong


def selftest_deposits() -> list[str]:
    """What is on deposit, on a stand-in node: an aToken 1:1, a vault share at convertToAssets, a debt taken off its own
    lender's deposits only and never below zero, a deposit token that names another underlying left out, and positions on
    Morpho, Aave v4 and Compound v3, each market net of its own loan and never below zero."""
    global call, rpc
    usdc, holder = "0x" + "c1" * 20, "0x" + "aa" * 20
    lend = {d["symbol"]: d["address"].lower() for d in TOKENS["deposits"]}
    vault = next(v for v in TOKENS["vaults"] if v["of"] == "USDC")["address"].lower()
    pools = {pool["address"].lower(): lender for lender, pool in TOKENS["lenders"].items()}
    word = lambda n: n.to_bytes(32, "big")  # noqa: E731
    held, owed, under, blue = {}, {}, {}, {}
    usdx, listed = "0x" + "c2" * 20, TOKENS["morpho"]["markets"]  # a token without a price
    late = "0x" + "c3" * 20  # a token `added` later, at $2
    hub, comets = TOKENS["aave4"]["hubs"][0], [m["address"] for m in TOKENS["compound3"]["markets"]]
    spokes, shares = ["0x" + "d1" * 20, "0x" + "d2" * 20], "0x" + "d3" * 20  # two spokes with a reserve of each token, and a share vault
    v4: dict = {}  # (spoke, reserve) -> (lent, owed); a comet -> (lent, owed, collateral)

    def fake_call(to: str, data: str, at: str) -> bytes | None:
        to, name = to.lower(), data[:8]
        if to == MULTICALL:
            raw, calls = bytes.fromhex(data[8:]), []
            at_ = lambda o: int.from_bytes(raw[o:o + 32], "big")  # noqa: E731
            for i in range(at_(32)):
                item = 64 + at_(64 + 32 * i)
                calls.append(("0x" + raw[item + 12:item + 32].hex(), raw[item + 128:item + 128 + at_(item + 96)].hex()))
            out, heads = b"", b""
            for answer in (fake_call(*c, at) or b"" for c in calls):
                heads += word(32 * len(calls) + len(out))
                out += word(1) + word(64) + word(len(answer)) + answer + bytes(-len(answer) % 32)
            return word(32) + word(len(calls)) + heads + out
        if to == TOKENS["morpho"]["address"]:
            loan, collateral, lent, loaned, pledged = blue.get("0x" + data[8:72], (usdc, usdc, 0, 0, 0))
            if name == sel("position(bytes32,address)"):  # a share is a millionth of a unit
                return word(lent * 10**6) + word(loaned * 10**6) + word(pledged)
            if name == sel("market(bytes32)"):
                return word(10**15) + word(10**21) + word(10**15) + word(10**21) + word(0) * 2
            return word(int(loan, 16)) + word(int(collateral, 16)) + word(0) * 3
        n = int(data[8:72], 16) if len(data) >= 72 else 0
        if name == sel("getAssetCount()"):
            return word(2) if to == hub else word(0)
        if name == sel("getSpokeCount(uint256)"):  # both assets name the same spokes
            return word(3)
        if name == sel("getSpokeAddress(uint256,uint256)"):
            return word(int([*spokes, shares][int(data[72:], 16)], 16))
        if name == sel("getReserveCount()"):
            return word(3) if to in spokes else None
        if name == sel("getReserve(uint256)"):
            return word(int((usdc, usdx, late)[n], 16)) + word(int(hub, 16))
        if name in (sel("getUserSuppliedAssets(uint256,address)"), sel("getUserTotalDebt(uint256,address)")):
            return word(v4.get((to, n), (0, 0))[name == sel("getUserTotalDebt(uint256,address)")])
        if to in comets:
            lent, loaned, pledged = v4.get(to, (0, 0, 0))
            return {sel("baseToken()"): word(int(usdc, 16)), sel("numAssets()"): word(1), sel("balanceOf(address)"): word(lent),
                    sel("borrowBalanceOf(address)"): word(loaned), sel("getAssetInfo(uint8)"): word(0) + word(int(usdx if to == comets[1] else usdc, 16)) + word(0) * 6,
                    sel("userCollateral(address,address)"): word(pledged) + word(0)}.get(name)
        if to in spokes:
            return None
        if name in (sel("symbol()"), sel("decimals()")):
            return b"USDX".ljust(32, b"\0") if name == sel("symbol()") else word(6)
        if name == sel("getUserAccountData(address)"):
            return word(0) + word(owed.get(pools[to], 0)) + word(0) * 4
        if name in (sel("UNDERLYING_ASSET_ADDRESS()"), sel("asset()")):
            return word(int(under.get(to, usdc), 16))
        if name == sel("convertToAssets(uint256)"):
            return word(int(data[8:], 16) * 3 // 2 // 10**12)  # an 18-decimal share worth 1.5 USDC
        return word(held.get(to, 0)) if name == sel("balanceOf(address)") else None

    def value(balances_: dict, debts: dict = {}, other: dict = {}, markets: dict = {}, lenders: dict = {}) -> tuple[int, int]:
        held.clear(), owed.clear(), under.clear(), blue.clear(), v4.clear()
        held.update(balances_), owed.update(debts), under.update(other), blue.update(markets), v4.update(lenders)
        v = Value(at, 0)
        v.feed_cache["ETH / USD"] = 2000.0
        v.tokens = {"USDC": {"address": usdc, "decimals": 6, "usd": 1.0, "peg": False},
                    "LATE": {"address": late, "decimals": 6, "usd": 2.0, "peg": False, "late": True}}
        total = v.usd(holder)[0]
        was[:] = [round(n) for n in v.was]
        notes[:] = v.notes
        return round(total), round(v.deposits)

    at, notes, was, M, (first, *_, last) = hex(TOKENS["morpho"]["through"]), [], [], 10**6, listed
    (one, other), (comet, comet2, *_) = spokes, comets
    aave, spark, two = lend["aEthUSDC"], lend["spUSDC"], lend["aUSDC"]
    cases = [  # what, (balances, debts, other underlyings), (total, of it on deposit); the holder has 100 USDC throughout
        ("no deposit", ({},), (100, 0)),
        ("an aToken 1:1", ({aave: 50 * 10**6},), (150, 50)),
        ("a vault share at convertToAssets", ({vault: 40 * 10**18},), (160, 60)),
        ("a debt taken off", ({aave: 50 * 10**6}, {"Aave v3": 20 * 10**8}), (130, 30)),
        ("a debt above the deposit stops at zero", ({aave: 50 * 10**6}, {"Aave v3": 70 * 10**8}), (100, 0)),
        ("a debt to one lender leaves another's deposit", ({aave: 50 * 10**6, spark: 30 * 10**6}, {"Aave v3": 70 * 10**8}), (130, 30)),
        ("a debt leaves a vault share alone", ({aave: 50 * 10**6, vault: 40 * 10**18}, {"Aave v3": 70 * 10**8}), (160, 60)),
        ("Aave v2 states a debt in ETH", ({two: 5000 * 10**6}, {"Aave v2": 10**18}), (3100, 3000)),
        ("a deposit token of another underlying", ({aave: 50 * 10**6}, {}, {aave: "0x" + "ee" * 20}), (100, 0)),
        ("a vault of another asset", ({vault: 40 * 10**18}, {}, {vault: "0x" + "ee" * 20}), (100, 0)),
        ("lent on Morpho", ({}, {}, {}, {first: (usdc, usdx, 50 * M, 0, 0)}), (150, 50)),
        ("collateral on Morpho, less the loan", ({}, {}, {}, {last: (usdc, usdc, 0, 20 * M, 50 * M)}), (130, 30)),
        ("a vault share as collateral on Morpho", ({}, {}, {}, {first: (usdc, vault, 0, 20 * M, 40 * 10**18)}), (140, 40)),
        ("a loan on Morpho above its collateral leaves another market alone",
         ({}, {}, {}, {first: (usdc, usdc, 0, 70 * M, 50 * M), last: (usdc, usdx, 30 * M, 0, 0)}), (130, 30)),
        ("a loan on Morpho leaves an Aave deposit alone", ({aave: 50 * M}, {}, {}, {first: (usdc, usdc, 0, 70 * M, 50 * M)}), (150, 50)),
        ("a debt to Aave leaves Morpho alone", ({aave: 50 * M}, {"Aave v3": 70 * 10**8}, {}, {first: (usdc, usdx, 30 * M, 0, 0)}), (130, 30)),
        ("lent on Aave v4", ({}, {}, {}, {}, {(one, 0): (50 * M, 0)}), (150, 50)),
        ("lent on Aave v4, less a loan of another token there", ({}, {}, {}, {}, {(one, 0): (50 * M, 0), (one, 2): (0, 10 * M)}), (130, 30)),
        ("a loan on one spoke of Aave v4 leaves another alone", ({}, {}, {}, {}, {(one, 0): (50 * M, 70 * M), (other, 0): (30 * M, 0)}), (130, 30)),
        ("a share of an Aave v4 vault", ({shares: 40 * 10**18},), (160, 60)),
        ("lent on Compound v3", ({}, {}, {}, {}, {comet: (50 * M, 0, 0)}), (150, 50)),
        ("collateral on Compound v3, less the loan", ({}, {}, {}, {}, {comet: (0, 20 * M, 50 * M)}), (130, 30)),
        ("a loan on Compound v3 leaves another market, Aave v4 and Morpho alone",
         ({}, {}, {}, {first: (usdc, usdx, 30 * M, 0, 0)}, {comet: (0, 70 * M, 50 * M), comet2: (10 * M, 0, 0), (one, 0): (20 * M, 0)}), (160, 60)),
    ]
    before = [  # what, the arguments, the total as it was without Aave v4 and Compound v3, without Morpho, without deposits
        ("every kind of deposit", ({aave: 50 * M, late: 5 * M}, {}, {}, {first: (usdc, late, 30 * M, 0, 4 * M)}, {(one, 0): (20 * M, 0), comet: (7 * M, 0, 0)}), 225, [180, 150, 100]),
        ("a loan on Morpho in a token added later", ({}, {}, {}, {first: (late, usdc, 0, 5 * M, 50 * M)}), 140, [100, 100, 100]),
    ]
    unpriced = [  # what, markets, total, what the notes must name
        ("collateral without a price", {first: (usdc, usdx, 30 * M, 20 * M, 9 * M)}, 110, ["9.00 USDX of collateral"]),
        ("a loan without a price", {first: (usdx, usdc, 0, 20 * M, 50 * M)}, 100, ["left out whole"]),
        ("a deposit on Aave v4 without a price", {(one, 1): (9 * M, 0), (one, 0): (30 * M, 20 * M)}, 110, ["9.00 USDX lent in Aave v4 spoke"]),
        ("a loan on Aave v4 without a price", {(one, 1): (0, 9 * M), (one, 0): (30 * M, 0)}, 100, ["9.00 USDX owed in Aave v4 spoke 0xd1d1d1d1, so that market is left out whole"]),
        ("collateral on Compound v3 without a price", {comet2: (0, 0, 9 * M)}, 100, ["9.00 USDX of collateral in Compound cWETHv3"]),
    ]
    old, wrong = (call, rpc), []
    call, rpc = fake_call, lambda method, params: "0x0"
    try:
        for what, args, expected in cases:
            args = ({usdc: 100 * 10**6, **args[0]}, *args[1:])
            if (got := value(*args)) != expected:
                wrong.append(f"deposits, {what}: got {got}, expected {expected}")
        for what, markets, expected, named in unpriced:
            got = value({usdc: 100 * M}, markets=markets, lenders=markets)[0]
            if got != expected or len(notes) != len(named) or any(n not in note for n, note in zip(named, notes)):
                wrong.append(f"lending markets, {what}: got {got} and {notes}, expected {expected} and {named}")
        for what, args, total, earlier in before:
            args = ({usdc: 100 * M, **args[0]}, *args[1:])
            if (got := (value(*args)[0], [*was])) != (total, earlier):
                wrong.append(f"the value as it was, {what}: got {got}, expected {(total, earlier)}")
        at = hex(TOKENS["morpho"]["through"] + 1)
        value({})
        if len(notes) != 1 or "created after block" not in notes[0]:
            wrong.append(f"Morpho, a block after the list of markets ends: got {notes}")
    finally:
        call, rpc = old
    return wrong


def selftest() -> int:
    """Each expected value below was read independently of this tool (the literals from EIP-1967 and EIP-1822; the
    implementation and admin with `cast storage`; the names on Etherscan). Block 26,438,999."""
    block, bad = 26438999, []
    bad += selftest_second_sources()
    bad += selftest_deposits()

    def want(what, got, expected):
        if got != expected:
            bad.append(f"{what}: got {got!r}, expected {expected!r}")

    want("EIP-1967 implementation slot", SLOT_1967_IMPL, "360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc")
    want("EIP-1967 admin slot", SLOT_1967_ADMIN, "b53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103")
    want("EIP-1967 beacon slot", SLOT_1967_BEACON, "a3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50")
    want("EIP-1822 slot", SLOT_1822, "c5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7")
    want("ZeppelinOS implementation slot", SLOT_ZOS_IMPL, "7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3")
    want("ZeppelinOS admin slot", SLOT_ZOS_ADMIN, "10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b")
    want("selector of transfer(address,uint256)", sel("transfer(address,uint256)"), "a9059cbb")
    m = "0x866A2BF4E572CbcF37D5071A7a58503Bfb36be1b"
    want("a peg for a token the owner approved", Value("latest", 0).price_of("M", {"address": m, "peg": 1}, {}), 1.0)
    want("a peg for a token the owner did not approve", Value("latest", 0).price_of("USDX", {"address": m, "peg": 1}, {}), None)
    want("a peg for an approved symbol at another address", Value("latest", 0).price_of("M", {"address": "0x" + "de" * 20, "peg": 1}, {}), None)
    # aEthweETH of the vault 0xf0bb2086 at the block, read with cast; the second address holds no deposit
    want("balances of deposit tokens", balances(["0xbdfa7b7893081b35fb54027489e2bc7a38275129", m], "0xf0bb20865277abd641a307ece5ee04e79073416c", hex(block)), [401798588774157447916971, 0])
    # safe-7ee29373 at block 26,740,000, read with `cast`: 80,604.31 wstETH of collateral against a loan of USDT
    want("positions on Morpho", morpho_positions("0x7ee29373f075ee1d83b1b93b4fe94ae242df5178", hex(26740000)), [(
        "Morpho market 0xe7e9694b", [("0xdac17f958d2ee523a2206206994597c13d831ec7", 0, "lent"), ("0xdac17f958d2ee523a2206206994597c13d831ec7", 52373182748145, "owed"),
                                     ("0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0", 80604309149784340231334, "of collateral")])])
    # the amounts with `cast call` on the spoke and the market, the tokens on Etherscan
    want("Aave v4 position of 0x4b45d73b", Value(hex(26740000), 0).aave4_positions("0x4b45d73b83686e69d08e61105fdb7f7b51f41bc1"),
         [("Aave v4 spoke 0x94e7a5dc", [("0xcacd6fd266af91b8aed52accc382b4e165586e29", 13_837_812_349_956_466_982_846_747, "lent")])])
    want("Compound v3 position of 0xb1748c79", compound_positions("0xb1748c79709f4ba2dd82834b8c82d4a505003f27", hex(26740000)),
         [("Compound cUSDTv3", [("0xdac17f958d2ee523a2206206994597c13d831ec7", 20_011_805_086_246, "owed"),
                                ("0xa663b02cf0a4b149d2ad41910cb81e23e1c41c32", 32_550_927_989_188_964_083_475_517, "of collateral")])])
    for what, files, expected in HOOK_FIXTURES:
        want(what, uups_hook_locked(files)[0], expected)
    for name, address, expected in SELFTEST:
        f, _ = read_facts(address, block, names=False)
        for key, value in expected.items():
            want(f"{name} {address} {key}", f[key], value)
    for name, address, expected in SELFTEST_NAMED:
        f, _ = read_facts(address, block)
        for key, value in expected.items():
            want(f"{name} {address} {key}", f[key], value)
    print("\n".join(bad) if bad else f"selftest passed: {len(SELFTEST) + len(SELFTEST_NAMED)} contracts at block {block:,}")
    return 1 if bad else 0


SELFTEST = [
    ("EtherDelta, no proxy", "0x8d12a197cb00d4747a1fe03395095ce2a5cc6819",
     {"code_bytes": 6613, "proxy_of": None, "upgradeable": "no", "admin": "0x1ed014aec47fae44c9e55bac7662c0b78ae61798"}),
    ("tBTC WalletRegistry, EIP-1967 proxy with an admin", "0x46d52e41c2f300bc82217ce22b920c34995204eb",
     {"proxy_kind": "eip1967", "proxy_of": "0x14fad0c11c83ac736e5929d5661bba7e6bb9c0d6", "upgradeable": "yes",
      "admin": "0x7affa05f726d293eb1193807a91617318292008e"}),
    ("an EIP-1822 proxy", "0xddf58ae26b751c6a3f0b04670e10d6c66a69ce72",
     {"proxy_kind": "eip1822", "proxy_of": "0x802fcf40c7b8dbfa9dc6e52f05c2a47916341833"}),
    ("USDC, a ZeppelinOS proxy (FiatTokenProxy)", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48",
     {"proxy_kind": "zeppelinos", "proxy_of": "0x43506849d7c04f9138d1a2050bbf3a0c054402dd", "upgradeable": "yes",
      "admin": "0x807a96288a1a408dbc13de2b1d087d10356395d2"}),
    ("an EIP-1167 clone of code that cannot change", "0x095af1ebbd5006f1a61a010e9c1f2b72f95d8143",
     {"code_bytes": 45, "proxy_kind": "clone", "proxy_of": "0xd5fe1c1f216b775dfd30638fa7164d41321ef79b", "upgradeable": "no"}),
    ("an EIP-7702 account", "0x235c1b67c56280e0904b244204e0897537033b63",
     {"code_bytes": 23, "delegation": "0x1e68c71fa1b7c3efd4a576b5551d2e8004f96ea7", "proxy_of": None, "upgradeable": ""}),
    ("a Safe proxy, its singleton in slot 0", "0x690f0581ececcf8389c223170778cd9d029606f2",
     {"code_bytes": 170, "proxy_kind": "safe", "proxy_of": "0xd9db270c1b5e3bd161e8c8503c55ceabee709552", "upgradeable": ""}),
]
SELFTEST_NAMED = [  # read with Sourcify/Blockscout
    ("SehemModularPrivateDeals, a UUPS proxy whose upgrade hook always reverts", "0x4b20f19d2c3f24d2dfe12ed5354a445822ccb693",
     {"proxy_of": "0x64723cd66fddd06a836dbab11f31e4e3e4321f1d", "upgradeable": "no", "questions": []}),
    # an EIP-7702 account keeps the storage of an earlier delegate: its EIP-1967 slot names CoinbaseSmartWallet
    # 0x000100ab..., but the delegate that runs (unverified) never reads it (#1650)
    ("an EIP-7702 account whose delegate ignores a stale EIP-1967 slot", "0x003717b41801f3444ef79bc9c704e28200c5f9d0",
     {"delegation": "0x37f0f29696cf81b41ed5a35ea7a278f6c8409a90", "proxy_kind": None, "proxy_of": None, "upgradeable": "",
      "verified": False, "name": ""}),
    ("an EIP-7702 account delegated to Coinbase's EIP7702Proxy, which runs its EIP-1967 slot", "0x96732e45457c78e34d02fcea65c99420dbc45219",
     {"delegation": "0x7702cb554e6bfb442cb743a7df23154544a7176c", "proxy_kind": "eip1967",
      "proxy_of": "0x000100abaad02f1cfc8bbe32bd5a564817339e72", "verified": True, "name": "CoinbaseSmartWallet"}),
]
_UUPS = """abstract contract UUPSUpgradeable {
    function upgradeToAndCall(address newImplementation, bytes memory data) public payable virtual onlyProxy {
        _authorizeUpgrade(newImplementation);
        _upgradeToAndCallUUPS(newImplementation, data);
    }
    function _authorizeUpgrade(address newImplementation) internal virtual;
    function _upgradeToAndCallUUPS(address newImplementation, bytes memory data) private {
        ERC1967Utils.upgradeToAndCall(newImplementation, data);
    }
    modifier onlyProxy() { _checkProxy(); _; }
}
"""
_LOCKED = """contract Locked is UUPSUpgradeable, Base(1) {
    // function upgradeTo(address a) external { _upgradeToAndCallUUPS(a, ""); }
    function _authorizeUpgrade(address) internal override onlyProxy { revert("Rules locked {"); }
}
"""
_SIG = """
contract WithSig is Locked {
    function upgradeToWithSig(address a, bytes calldata sig) external {
        _authorizeUpgrade(a, sig);
        _upgradeToAndCallUUPS(a, "");
    }
    function _authorizeUpgrade(address a, bytes calldata sig) internal view { require(check(a, sig)); }
}
"""
HOOK_FIXTURES = [  # (what, source files, expected): the source shapes of #345 and #346
    ("hook always reverts, no other writer", {"oz/UUPS.sol": _UUPS, "Locked.sol": _LOCKED}, True),
    ("hook reverts but upgradeToWithSig writes the slot", {"oz/UUPS.sol": _UUPS, "Locked.sol": _LOCKED + _SIG}, False),
    ("hook reverts but executeUpgrade writes the slot", {"oz/UUPS.sol": _UUPS, "Locked.sol":
        """contract Locked is UUPSUpgradeable, Base(1) {
    function _authorizeUpgrade(address) internal override onlyProxy { revert("Rules locked"); }
    function executeUpgrade(address a) external onlyOwner { ERC1967Utils.upgradeToAndCall(a, ""); }
}
"""}, False),
    ("hook checks the caller", {"oz/UUPS.sol": _UUPS, "Locked.sol": _LOCKED.replace('revert("Rules locked {")', "require(msg.sender == owner)")}, False),
    ("hook overridden by a child", {"oz/UUPS.sol": _UUPS, "Locked.sol": _LOCKED + "contract Open is Locked {\n"
                                    "    function _authorizeUpgrade(address) internal override {}\n}\n"}, False),
    ("hook's modifier may skip it", {"oz/UUPS.sol": _UUPS.replace("_checkProxy(); _;", "if (x) _;"), "Locked.sol": _LOCKED}, None),
]


# --- scaffolding ---------------------------------------------------------------------------------------------

def main():
    if sys.argv[1:] == ["--selftest"]:
        sys.exit(selftest())
    p = argparse.ArgumentParser()
    p.add_argument("address")
    p.add_argument("--pattern", required=True)
    p.add_argument("--study", help="the study that flagged it, when one did: a folder in studies/")
    p.add_argument("--issue", required=True)
    p.add_argument("--block", type=int)
    p.add_argument("--who", required=True)
    p.add_argument("--out", default="triage")
    p.add_argument("--txs-90d", type=int)
    p.add_argument("--last")
    args = p.parse_args()

    address = args.address.lower()
    if not re.fullmatch(r"0x[0-9a-f]{40}", address):
        sys.exit(f"not an address: {args.address}")
    if args.study and not (ROOT / "studies" / args.study).is_dir():
        sys.exit(f"no such study: studies/{args.study}/")
    if not re.search(rf"^## {re.escape(args.pattern)}:", (ROOT / "patterns.md").read_text(), re.M):
        sys.exit(f"no such pattern: {args.pattern} (patterns.md)")
    hits = find.scan([address])[address]
    dup = [h for h in hits if args.pattern in h["patterns"]]
    if dup:
        sys.exit(f"{address} is already filed under {args.pattern}: {dup[0]['folder']}/{dup[0]['file']}")

    block_no, timestamp = block_time(args.block)
    as_of = datetime.fromtimestamp(timestamp, tz=timezone.utc).date().isoformat()
    f, checks = read_facts(address, block_no, valuer=Value(hex(block_no), timestamp))
    questions = "".join(f"\n\n### Questions\n\n" + "\n".join(f"- {q_}" for q_ in f["questions"])) if f["questions"] else ""
    if not f["code_bytes"]:
        sys.exit(f"{address} has no code at block {block_no:,}")
    name, proxy_of, upgradeable, admin, usd = f["name"], f["proxy_of"], f["upgradeable"], f["admin"], f["value_usd"]
    txs_90d, last = args.txs_90d, args.last
    if txs_90d is not None or last is not None:
        checks.append(f"activity (txs_90d={txs_90d}, last={last}) given by the caller")

    slug = re.sub(r"[^a-z0-9]+", "-", (name or "contract").lower()).strip("-") or "contract"
    file_id = f"{slug}-{address[2:10]}-{args.issue}"
    out_dir = Path(args.out)
    out_dir.mkdir(parents=True, exist_ok=True)
    out_path = out_dir / f"{file_id}.md"
    if out_path.exists():
        sys.exit(f"refusing to overwrite {out_path}")
    today = datetime.now(timezone.utc).date().isoformat()

    def q(v):  # a JSON string is a valid YAML double-quoted scalar, whatever it holds
        return "" if v in (None, "") else json.dumps(v) if isinstance(v, str) else str(v)

    empty_fields = ["title", "severity", "justification", "category", "value.whose", "contract.project", "contract.label"]
    for label, v_ in (("contract.name", name), ("contract.proxy_of", proxy_of), ("contract.upgradeable", upgradeable),
                      ("contract.admin", admin), ("value.usd", usd), ("activity.txs_90d", txs_90d), ("activity.last", last),
                      ("impact", None), ("action", None), ("evidence_level", None)):
        if v_ in (None, ""):
            empty_fields.append(label)

    checks_md = "\n".join(f"- {c}" for c in checks)
    reporter = (f"- study: {args.study}\n  who: " if args.study else "- who: ") + q(args.who)
    body = f"""---
id: {file_id}
format: 2
title:
status: candidate
severity:
justification:
category:
pattern: {args.pattern}
study: {args.study or ""}
as_of: {as_of}
block: {block_no}
contract:
  address: "{address}"
  name: {q(name)}
  project:
  label:
  code: {"verified" if f["verified"] else "bytecode"}
  code_url: https://etherscan.io/address/{(f["proxy_of"] or f["delegation"]) if f["delegation"] and f["verified"] else address}#code
  proxy_of: {q(proxy_of)}
  copies: 1
  family:
  upgradeable: {q(upgradeable)}
  admin: {q(admin)}
value:
  usd: {"" if usd is None else usd}
  whose:
  basis: held
activity:
  txs_90d: {"" if txs_90d is None else txs_90d}
  last: {"" if last is None else last}
impact:
action:
evidence_level:
sources:
{reporter}
  date: {today}
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

TODO: what this contract does, where it trusts the signature, what goes wrong.

## Evidence

TODO: one fact that shows the problem, with a link.

## Reviewer notes

### Mechanism

TODO: the path through the code, for this contract.

### Checks

{checks_md}

### History

- {today}: scaffolded by tools/new_finding.py at block {block_no}.{questions}
"""
    out_path.write_text("\n".join(line.rstrip() for line in body.split("\n")))
    print(str(out_path))
    print("empty fields: " + ", ".join(empty_fields))


if __name__ == "__main__":
    main()
