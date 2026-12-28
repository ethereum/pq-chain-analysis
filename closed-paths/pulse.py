"""PulseChain requests to be paid on Ethereum by pool 0x06291eee, and which of them it has not marked as paid at block 26,700,000."""
import json, os, re, subprocess, time, urllib.request
POOL, SRC, MC = "0x06291eee038e94e8dec2b3bfb6e030c0b5615506", "0xe7ee706a6708b691a232452c9cb267d186942f09", "0xca11bde05977b3631167028862be2a173976ca11"
REQUEST = "0x162969265bab71a110839f8f14fab5a850bdcae670dd5598d82450eb6afa26be"  # topics: user, swap id; data: from chain, to chain, amount
cast = lambda *a: subprocess.run(["cast", *a], capture_output=True, text=True, check=True).stdout.strip()
def rpc(url, method, *params):
    for _ in range(5):
        try:
            body = json.dumps({"jsonrpc": "2.0", "id": 1, "method": method, "params": list(params)}).encode()
            return json.load(urllib.request.urlopen(urllib.request.Request(url, body, {"content-type": "application/json", "user-agent": "curl/8"}), timeout=40))["result"]
        except Exception as e: err = e; time.sleep(1)
    raise err
rows = []
for lo in range(25_300_000, 28_400_000, 100_000):
    for l in rpc("https://rpc.pulsechain.com", "eth_getLogs", {"address": SRC, "topics": [REQUEST], "fromBlock": hex(lo), "toBlock": hex(lo + 99_999)}):
        words = [int(l["data"][2 + i:66 + i], 16) for i in (0, 64, 128)]
        if words[1] == 1: rows.append((l["topics"][2], "0x" + l["topics"][1][-40:], words[2] / 1e6, int(l["blockNumber"], 16), l["transactionHash"]))
sel, unpaid = cast("sig", "isSwapIdUsed(bytes32)"), []
for i in range(0, len(rows), 250):
    part = rows[i:i + 250]
    data = cast("calldata", "aggregate3((address,bool,bytes)[])", "[" + ",".join(f"({POOL},true,{sel}{r[0][2:]})" for r in part) + "]")
    used = re.findall(r"\(true, (0x[0-9a-f]+)\)", cast("abi-decode", "f()((bool,bytes)[])", rpc(os.environ["ETH_RPC_URL"], "eth_call", {"to": MC, "data": data}, hex(26_700_000))))
    assert len(used) == len(part); unpaid += [r for r, x in zip(part, used) if int(x, 16) == 0]
print(len(rows), "requests,", len(unpaid), "not marked paid,", round(sum(r[2] for r in unpaid), 6), "USDC,", len({r[1] for r in unpaid}), "accounts")
