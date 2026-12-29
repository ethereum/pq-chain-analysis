"""Add up what the vaults in vaults-635c7e2d.tsv hold at a block, in batches of 400 vaults.
ETH_RPC_URL=<archive node> python3 sum_vaults.py [token address] [block]     (no token: ETH)
Each batch is one eth_call: a helper replaces the code of an unused address for that call only."""
import json, os, sys, urllib.request
HELPER = "0x60205b3681101561005457803560601c5f3561001b573161003c565b6370a0823160e01b5f526004525f6040526020604060245f5f355afa506040515b81602090036014900460200260800152601401610002565b60209003601490046020026080f3"
token = sys.argv[1] if len(sys.argv) > 1 else "0x0"
block = hex(int(sys.argv[2]) if len(sys.argv) > 2 else 26734000)
vaults = [l.split("\t")[0][2:] for l in open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "vaults-635c7e2d.tsv"))][1:]
total = holders = 0
for i in range(0, len(vaults), 400):
    data = "0x" + token[2:].rjust(64, "0") + "".join(vaults[i:i + 400])
    to = "0x000000000000000000000000000000000000c0de"
    body = {"jsonrpc": "2.0", "id": 1, "method": "eth_call", "params": [{"to": to, "data": data, "gas": hex(45000000)}, block, {to: {"code": HELPER}}]}
    req = urllib.request.Request(os.environ["ETH_RPC_URL"], json.dumps(body).encode(), {"content-type": "application/json", "user-agent": "sum-vaults"})
    raw = json.load(urllib.request.urlopen(req, timeout=120))["result"][2:]
    got = [int(raw[j:j + 64], 16) for j in range(0, len(raw), 64)]
    total, holders = total + sum(got), holders + sum(x > 0 for x in got)
print(total, "smallest units in", holders, "of", len(vaults), "vaults")
