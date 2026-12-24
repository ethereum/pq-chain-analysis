"""Batch reads through one eth_call per chunk, with the Lens contract placed by a state override.

RPC: $ETH_RPC_URL (an archive node). Block: $LENS_BLOCK (default 26650000).
"""
import json, os, time, urllib.request
from eth_abi import encode, decode
from eth_utils import keccak, to_checksum_address

RPC = os.environ["ETH_RPC_URL"]
BLOCK = hex(int(os.environ.get("LENS_BLOCK", "26650000")))
LENS = "0x000000000000000000000000000000000000Le55".replace("Le55", "1e55")
CODE = open(os.path.join(os.path.dirname(__file__), "Lens.hex")).read().strip()


def sel(sig):
    return keccak(text=sig)[:4]


def rpc(method, params):
    body = json.dumps({"jsonrpc": "2.0", "id": 1, "method": method, "params": params}).encode()
    for attempt in range(6):
        try:
            req = urllib.request.Request(RPC, body, {"content-type": "application/json"})
            out = json.loads(urllib.request.urlopen(req, timeout=120).read())
            if "error" in out:
                raise RuntimeError(str(out["error"])[:300])
            return out["result"]
        except Exception as e:  # retry transport errors; never print the URL
            if attempt == 5:
                raise RuntimeError(f"{method} failed: {str(e)[:200]}")
            time.sleep(2 * (attempt + 1))


def call(data, gas=None):
    tx = {"to": LENS, "data": "0x" + data.hex()}
    if gas:
        tx["gas"] = hex(gas)
    return bytes.fromhex(rpc("eth_call", [tx, BLOCK, {LENS: {"code": CODE}}])[2:])


def accounts(addrs, chunk=400):
    """-> {address: (code_size, kind, delegate, balance_wei)}; kind is none, delegation or code."""
    res = {}
    for i in range(0, len(addrs), chunk):
        part = [to_checksum_address(a) for a in addrs[i:i + chunk]]
        out = call(sel("accounts(address[])") + encode(["address[]"], [part]))
        size, head, bal = decode(["uint256[]", "bytes32[]", "uint256[]"], out)
        for a, s, h, b in zip(part, size, head, bal):
            if s == 0:
                kind, d = "none", ""
            elif h[:3] == b"\xef\x01\x00":
                kind, d = "delegation", "0x" + h[3:23].hex()
            else:
                kind, d = "code", ""
            res[a.lower()] = (s, kind, d, b)
    return res


def calls(target, datas, chunk=300):
    """Same target, many calldatas -> list of (ok, returndata)."""
    res = []
    for i in range(0, len(datas), chunk):
        part = datas[i:i + chunk]
        out = call(sel("calls(address,bytes[])") + encode(["address", "bytes[]"], [to_checksum_address(target), part]))
        ok, ret = decode(["bool[]", "bytes[]"], out)
        res.extend(zip(ok, ret))
    return res
