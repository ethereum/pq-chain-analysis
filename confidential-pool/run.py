"""The USDT confidential pool 0x29abf1a0: which key registers a user, and what its admin can change. Block 26,720,000.

    ETH_RPC_URL=<archive node> uv run --with eth-abi --with pycryptodome --with eth-utils python run.py

The reads and calls need only an archive node. The setters run on a fork of the same block:
anvil --fork-url <archive node> --fork-block-number 26720000 --auto-impersonate --port 8613"""
import json, os, time, urllib.request
from eth_abi import encode
from eth_utils import keccak
U, BLOCK = os.environ["ETH_RPC_URL"], hex(26720000)
POOL, ADMIN = "0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58", "0xa4ce902da7a007dbaa2bdfab82b64f3738d609ad"
P, Q = 21888242871839275222246405745257275088696311157297823662689037894645226208583, 21888242871839275222246405745257275088548364400416034343698204186575808495617
G = (0x077da99d806abd13c9f15ece5398525119d11e11e9836b2ee7d23f6159ad87d4, 0x01485efa927f2ad41bff567eec88f32fb0a0f706588b4e41a8d587d008b7f875)  # both words stand in the pool's code
def rpc(m, *p, url=None):
    q = urllib.request.Request(url or U, json.dumps({"jsonrpc": "2.0", "id": 1, "method": m, "params": p}).encode(), {"content-type": "application/json"})
    r = json.load(urllib.request.urlopen(q, timeout=60)); return r["result"] if "error" not in r else {"error": r["error"].get("message")}
def add(a, b):
    if a is None: return b
    if b is None: return a
    if a[0] == b[0]:
        if (a[1] + b[1]) % P == 0: return None
        l = 3 * a[0] ** 2 * pow(2 * a[1], -1, P)
    else: l = (b[1] - a[1]) * pow(b[0] - a[0], -1, P)
    x = (l * l - a[0] - b[0]) % P; return x, (l * (a[0] - x) - a[1]) % P
def mul(a, k):
    r = None; k %= Q
    while k: r = add(r, a) if k & 1 else r; a = add(a, a); k >>= 1
    return r
neg = lambda a: (a[0], -a[1] % P)
b32 = lambda x: x.to_bytes(32, "big")
def challenge(y, k): return int.from_bytes(keccak(encode(["address", "bytes32", "bytes32", "bytes32", "bytes32"], [POOL, b32(y[0]), b32(y[1]), b32(k[0]), b32(k[1])])), "big")
SEL = keccak(text="register((bytes32,bytes32),uint256,uint256)")[:4]
def register(y, c, s): return rpc("eth_call", {"from": "0x" + "11" * 20, "to": POOL, "data": "0x" + (SEL + b32(y[0]) + b32(y[1]) + b32(c) + b32(s)).hex()}, BLOCK)

print("generator on the curve y^2 = x^3 + 3:", (G[1] ** 2 - G[0] ** 3 - 3) % P == 0)
t = rpc("eth_getTransactionByHash", "0x71515d55721303b339ff6e8c28ba9e467aa14f2257d444a54ad84edac3b6ee02")["input"]
y = tuple(int(t[10 + 64 * i:74 + 64 * i], 16) for i in range(2)); c, s = (int(t[10 + 64 * i:74 + 64 * i], 16) for i in (2, 3))
print("a real user's key is on that curve:", (y[1] ** 2 - y[0] ** 3 - 3) % P == 0)
K = add(mul(G, s), neg(mul(y, c))); h = challenge(y, K)
print("its registration is a Schnorr proof of the key's discrete log to that generator:", h % Q == c)
x, k = 0x1234567890ABCDEF, 0xFEDCBA0987654321
y1 = mul(G, x); c1 = challenge(y1, mul(G, k)) % Q; s1 = (k + c1 * x) % Q
print("a fresh test key registers:", register(y1, c1, s1)); print("one digit of the proof changed:", register(y1, c1, s1 + 1))
print("without the secret (another key's proof):", register(mul(G, x + 1), c1, s1))

VERIFIERS = {5: "0x7799b0a8124cf91afd59650318c3433f80324951", 6: "0xcfcbec5e4dfcacdd47936f567330a8b4661ca102", "0 of both verifiers": "0x5cd277c8085748a4294f951fbdb686b2b257c645"}
for slot, v in VERIFIERS.items():
    code = bytes.fromhex(rpc("eth_getCode", v, BLOCK)[2:]); i, ops, calls = 0, set(), set()
    prev = [b"", b""]
    while i < len(code):
        x = code[i]; n = x - 0x5F if 0x60 <= x <= 0x7F else 0; v_ = code[i + 1:i + 1 + n]
        if x == 0xFA and prev[1] == b"gas" and prev[0]: calls.add(int.from_bytes(prev[0], "big"))
        prev = [prev[1], v_ if n else b"gas" if x == 0x5A else b""]; ops.add(x); i += 1 + n
    if isinstance(slot, int): same = all(rpc("eth_getStorageAt", POOL, hex(slot), at)[-40:] == v[2:] for at in (hex(11658570), BLOCK))
    else: same = all(rpc("eth_getStorageAt", VERIFIERS[i], "0x0", at)[-40:] == v[2:] for i in (5, 6) for at in (hex(11658570), BLOCK))
    print(f"slot {slot}: {v}, the same at blocks 11,658,570 and 26,720,000: {same}; precompiles it names: {sorted(calls)} | SSTORE {0x55 in ops} | DELEGATECALL {0xF4 in ops}")
F = "http://127.0.0.1:8613"
read = lambda: {i: rpc("eth_getStorageAt", POOL, hex(i), "latest", url=F) for i in range(40)}
def send(frm, data):
    rpc("anvil_setBalance", frm, hex(10**18), url=F); q = {"from": frm, "to": POOL, "data": data, "gas": hex(3_000_000)}; e = rpc("eth_call", q, "latest", url=F)
    if isinstance(e, dict): return e["error"]
    h = rpc("eth_sendTransaction", q, url=F)
    while not (r := rpc("eth_getTransactionReceipt", h, url=F)): time.sleep(.2)
    return "ok" if r["status"] == "0x1" else "failed"
for sig, args in (("setEpochBase(uint256)", (1,)), ("setEpochLength(uint256)", (77,)), ("setUnit(uint256)", (12345,)), ("setSuterAgency(address)", ("0x" + "99" * 20,)),
                  ("setTransferFeeStrategy(uint256,uint256)", (3, 7)), ("setBurnFeeStrategy(uint256,uint256)", (3, 7))):
    d = "0x" + (keccak(text=sig)[:4] + encode(sig[sig.index("(") + 1:-1].split(","), args)).hex(); undo = rpc("evm_snapshot", url=F); a = read(); other = send("0x" + "11" * 20, d); r = send(ADMIN, d); z = read()
    print(f"{sig}: by a stranger: {other} | by the admin: {r}, slots changed {[i for i in a if a[i] != z[i]]}, 5 and 6 unchanged: {all(a[i] == z[i] for i in (5, 6))}")
    rpc("evm_revert", undo, url=F)  # setSuterAgency hands the admin role itself to the new address
