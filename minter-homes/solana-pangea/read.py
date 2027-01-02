#!/usr/bin/env python3
"""Re-run the reads behind minter-homes/solana-pangea/README.md.

Solana: the OFT program, each token's OFT store, its escrow, its mint and its
PeerConfig for Ethereum (eid 30101), compared with solana.json.
Ethereum: the send-home eth_calls in send-home.json at block 26,740,000, with
ETH_RPC_URL set to an Ethereum node serving state at old blocks.

Only the Python standard library is used.
"""
import base64
import hashlib
import json
import os
import sys
import urllib.request
from pathlib import Path

HERE = Path(__file__).resolve().parent
SOLANA_RPC = os.environ.get("SOLANA_RPC")
ALPHA = "123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz"


def b58e(b):
    n = int.from_bytes(b, "big")
    s = ""
    while n:
        n, r = divmod(n, 58)
        s = ALPHA[r] + s
    for x in b:
        if x == 0:
            s = "1" + s
        else:
            break
    return s


def b58d(s):
    n = 0
    for c in s:
        n = n * 58 + ALPHA.index(c)
    b = n.to_bytes((n.bit_length() + 7) // 8, "big") if n else b""
    return b"\x00" * (len(s) - len(s.lstrip("1"))) + b


P = 2**255 - 19
D = (-121665 * pow(121666, P - 2, P)) % P


def is_on_curve(comp):
    y = int.from_bytes(comp, "little") & ((1 << 255) - 1)
    if y >= P:
        return False
    y2 = (y * y) % P
    x2 = ((y2 - 1) * pow((D * y2 + 1) % P, P - 2, P)) % P
    if x2 == 0:
        return True
    return pow(x2, (P - 1) // 2, P) == 1


def find_pda(seeds, program):
    for bump in range(255, -1, -1):
        h = hashlib.sha256(seeds + bytes([bump]) + program + b"ProgramDerivedAddress").digest()
        if not is_on_curve(h):
            return h
    raise RuntimeError("no pda")


def rpc(url, method, params):
    body = json.dumps({"jsonrpc": "2.0", "id": 1, "method": method, "params": params}).encode()
    req = urllib.request.Request(url, data=body, headers={"content-type": "application/json"})
    return json.loads(urllib.request.urlopen(req, timeout=60).read().decode())


def solana_acct(pub):
    r = rpc(SOLANA_RPC, "getAccountInfo", [pub, {"encoding": "base64", "commitment": "finalized"}])
    v = r["result"]["value"]
    return None if v is None else (v["owner"], base64.b64decode(v["data"][0]))


def read_solana():
    if not SOLANA_RPC:
        print("solana: SOLANA_RPC not set; skipped")
        return True
    want = json.loads((HERE / "solana.json").read_text())
    prog = want["program"]["address"]
    program = b58d(prog)
    pa = solana_acct(prog)
    pd_pub = b58e(pa[1][4:36])
    pd = solana_acct(pd_pub)
    got = {"program": {"address": prog, "programdata": pd_pub,
                       "upgrade_authority": b58e(pd[1][13:45]) if pd[1][12] else None}}
    problems = []
    if got["program"]["upgrade_authority"] != want["program"]["upgrade_authority"]:
        problems.append("program upgrade authority changed")
    for sym, t in want["tokens"].items():
        store = t["solana_oft_store"]
        a = solana_acct(store)
        raw = a[1]
        off = 8
        oft_type = raw[off]; off += 1
        ld2sd = int.from_bytes(raw[off:off + 8], "little"); off += 8
        token_mint = b58e(raw[off:off + 32]); off += 32
        token_escrow = b58e(raw[off:off + 32]); off += 32
        off += 32  # endpoint program
        off += 1   # bump
        tvl = int.from_bytes(raw[off:off + 8], "little"); off += 8
        admin = b58e(raw[off:off + 32]); off += 32
        off += 2   # default fee bps
        paused = bool(raw[off]); off += 1
        pf = raw[off]; off += 1
        pauser = b58e(raw[off:off + 32]) if pf else None; off += 32
        uf = raw[off]; off += 1
        unpauser = b58e(raw[off:off + 32]) if uf else None; off += 32
        esc = solana_acct(token_escrow)
        escrow_amt = int.from_bytes(esc[1][64:72], "little")
        pda = b58e(find_pda(b"Peer" + b58d(store) + (30101).to_bytes(4, "big"), program))
        pc = solana_acct(pda)[1]
        peer = "0x" + pc[8:40].hex()
        checks = {
            "oft_type": "Adapter" if oft_type == 1 else "Native",
            "token_mint": token_mint, "token_escrow": token_escrow,
            "escrow_balance_raw": str(escrow_amt), "tvl_ld_raw": str(tvl),
            "admin": admin, "paused": paused, "pauser": pauser, "unpauser": unpauser,
            "peer_30101": peer, "peer_30101_is_eth_token": peer == "0x" + "00" * 12 + t["eth_token"][2:].lower(),
        }
        for k, v in checks.items():
            if str(v) != str(t[k]):
                problems.append(f"{sym}.{k}: {v} != {t[k]}")
    print("solana:", "ok" if not problems else "DIFFERS", f"({len(want['tokens'])} stores)")
    for p in problems:
        print(" ", p)
    return not problems


def read_eth():
    url = os.environ.get("ETH_RPC_URL")
    if not url:
        print("eth: ETH_RPC_URL not set; skipped")
        return True
    want = json.loads((HERE / "send-home.json").read_text())
    block = hex(want["block"])
    ok = True
    for name, c in want["calls"].items():
        for kind in ("quote", "send"):
            tx = {"to": c[kind]["to"], "from": c[kind]["from"], "data": c[kind]["data"]}
            if kind == "send":
                tx["value"] = hex(c[kind]["value"])
            r = rpc(url, "eth_call", [tx, block])
            got = r.get("result")
            same = got == c[kind]["result"]
            ok = ok and same
            print(f"eth {name} {kind}:", "ok" if same else f"DIFFERS {str(r)[:120]}")
    return ok


if __name__ == "__main__":
    good = read_solana() and read_eth()
    sys.exit(0 if good else 1)
