# /// script
# dependencies = ["coincurve", "pycryptodome", "rlp"]
# ///
"""Accounts on each delegate at block 26,650,000, from the chain.

blocks.txt: the blocks where XATU says these accounts last changed code. For each block, every type-4 transaction's
authorisations to one of the delegates are recovered to their authority; then each authority's code at the block must
be 0xef0100 + the delegate, and its balance is read there. Resumable: progress is kept in $WORK (default /tmp/7702-accounts); the files go to $OUT (default $WORK/out).
"""
import json, os, sys, time, urllib.request
import rlp
from coincurve import PublicKey
from Crypto.Hash import keccak

HERE = os.path.dirname(os.path.abspath(__file__))
U = os.environ["RPC"]
AT = hex(26650000)
W = os.environ.get("WORK", "/tmp/7702-accounts"); os.makedirs(W, exist_ok=True)
N = 0xFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEBAAEDCE6AF48A03BBFD25E8CD0364141


def k(b): h = keccak.new(digest_bits=256); h.update(b); return h.digest()


def rpc(m, p):
    for i in range(8):
        try:
            r = json.load(urllib.request.urlopen(urllib.request.Request(U, json.dumps({"jsonrpc": "2.0", "id": 1, "method": m, "params": p}).encode(),
                                                                            {"Content-Type": "application/json"}), timeout=120))
            if "result" in r: return r["result"]
            err = r
        except Exception as e:
            err = e
        time.sleep(2 * (i + 1))
    raise RuntimeError(f"{m} {p}: {err}")


def authority(a):
    chain, nonce = int(a["chainId"], 16), int(a["nonce"], 16)
    r, s, y = int(a["r"], 16), int(a["s"], 16), int(a["yParity"], 16)
    if y > 1 or s > N // 2 or r == 0 or s == 0: return None
    msg = k(b"\x05" + rlp.encode([chain, bytes.fromhex(a["address"][2:]), nonce]))
    try:
        pub = PublicKey.from_signature_and_message(r.to_bytes(32, "big") + s.to_bytes(32, "big") + bytes([y]), msg, hasher=None)
    except Exception:
        return None
    return "0x" + k(pub.format(compressed=False)[1:])[12:].hex()


def main():
    dels = {}
    for line in open(os.environ.get("DELS", os.path.join(HERE, "delegates.tsv"))).read().splitlines()[1:]:
        d, n, acct = line.split("	")[:3]
        dels[d.lower()] = (int(n), acct.lower())
    blocks = [int(x) for x in open(os.environ.get("BLOCKS", os.path.join(HERE, "blocks.txt"))).read().split()]
    # 1. authorisations
    cpath = os.path.join(W, "cands.jsonl")
    done = set()
    if os.path.exists(cpath):
        for line in open(cpath):
            done.add(json.loads(line)["block"])
    with open(cpath, "a") as out:
        for i, b in enumerate(blocks):
            if b in done: continue
            blk = rpc("eth_getBlockByNumber", [hex(b), True])
            found = []
            for tx in blk["transactions"]:
                if tx.get("type") != "0x4": continue
                for a in tx.get("authorizationList") or []:
                    d = a["address"].lower()
                    if d in dels and int(a["chainId"], 16) in (0, 1):
                        au = authority(a)
                        if au: found.append([au, d, tx["hash"]])
            out.write(json.dumps({"block": b, "found": found}) + "\n"); out.flush()
            if i % 200 == 0: print(f"blocks {i}/{len(blocks)}", flush=True)
    cands = {}
    for line in open(cpath):
        for au, d, _ in json.loads(line)["found"]:
            cands.setdefault(au, set()).add(d)
    print(f"candidates: {len(cands)}", flush=True)
    # 2. code and balance at the block
    spath = os.path.join(W, "state.jsonl")
    state = {}
    if os.path.exists(spath):
        for line in open(spath):
            j = json.loads(line); state[j["a"]] = j
    with open(spath, "a") as out:
        for i, a in enumerate(sorted(cands)):
            if a in state: continue
            code = rpc("eth_getCode", [a, AT]).lower()
            j = {"a": a, "code": code}
            if len(code) == 48 and code.startswith("0xef0100") and "0x" + code[8:] in cands[a]:
                j["bal"] = int(rpc("eth_getBalance", [a, AT]), 16)
            state[a] = j
            out.write(json.dumps(j) + "\n"); out.flush()
            if i % 500 == 0: print(f"state {i}/{len(cands)}", flush=True)
    # 3. one file per delegate
    od = os.environ.get("OUT", os.path.join(W, "out")); os.makedirs(od, exist_ok=True)
    per = {d: [] for d in dels}
    for a, j in state.items():
        if "bal" in j: per["0x" + j["code"][8:]].append((a, j["bal"]))
    summ = []
    for d, rows in sorted(per.items()):
        rows.sort()
        with open(os.path.join(od, f"{d}.tsv"), "w") as f:
            f.write("address\tbalance_wei\n" + "".join(f"{a}\t{v}\n" for a, v in rows))
        n, acct = dels[d]
        summ.append(f"{d}\t{n}\t{len(rows)}\t{acct in dict(rows)}\t{'ok' if n == len(rows) else 'DIFF'}")
    open(os.path.join(od, "summary.tsv"), "w").write("delegate\tcard_copies\tlisted\tcard_account_listed\tmatch\n" + "\n".join(summ) + "\n")
    print("\n".join(summ))


if __name__ == "__main__":
    main()
