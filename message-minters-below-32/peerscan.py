# Reads, for each OFT given, every peer set on Ethereum at block 26,740,000 (LayerZero v2 peers(uint32), or v1
# trustedRemoteLookup(uint16)), then on each EVM peer's chain (public RPC, state now): token(), the token's balance of
# the peer, and localSupply() when the contract has one. A peer whose token() is another contract holding a balance is a
# lockbox; one whose token() is itself with balance 0 burns and mints. Usage: peerscan.py v2|v1 ADDR... > record
import json, os, sys, urllib.request, time
ETH = 'http://127.0.0.1:8546/cperezz-helper'
BLOCK = hex(26740000)
meta = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'lzmeta.json')))
chains = {}  # eid -> (name, type, rpcs)
for k, v in meta.items():
    for dep in v.get('deployments', []):
        e = dep.get('eid')
        if e is None:
            continue
        chains.setdefault((int(dep.get('version', 0)), int(e)), (k, v.get('chainDetails', {}).get('chainType'), [r.get('url') for r in v.get('rpcs', []) if r.get('url', '').startswith('https')]))

def rpc(url, calls, timeout=20):
    body = json.dumps([{'jsonrpc': '2.0', 'id': i, 'method': m, 'params': p} for i, (m, p) in enumerate(calls)]).encode()
    req = urllib.request.Request(url, body, {'Content-Type': 'application/json', 'User-Agent': 'curl/8'})
    out = json.load(urllib.request.urlopen(req, timeout=timeout))
    out = out if isinstance(out, list) else [out]
    return [r.get('result') for r in sorted(out, key=lambda r: r.get('id', 0))]

def call(to, data, tag):
    return ('eth_call', [{'to': to, 'data': data}, tag])

def w(x):
    return x[2:].rjust(64, '0')

EXTRA = {'klaytn': ['https://public-en.node.kaia.io'], 'opbnb': ['https://opbnb-mainnet-rpc.bnbchain.org'], 'mantle': ['https://mantle-rpc.publicnode.com'],
         'ink': ['https://rpc-gel.inkonchain.com']}  # RPCs that answered when the metadata's first ones did not

mode, apps = sys.argv[1], [a.lower() for a in sys.argv[2:]]
eids = sorted(e for (ver, e), c in chains.items() if ver == (2 if mode == 'v2' else 1) and e < 40000 and e != (30101 if mode == 'v2' else 101))
print('| App on Ethereum | Peer chain (eid) | Peer | token() | Token balance of the peer | localSupply() | Reading |')
print('|---|---|---|---|---|---|---|')
for app in apps:
    if mode == 'v2':
        res = []
        for i in range(0, len(eids), 20):  # the node takes at most 20 requests in a batch
            res += rpc(ETH, [call(app, '0xbb0b6a53' + hex(e)[2:].rjust(64, '0'), BLOCK) for e in eids[i:i + 20]])
        peers = [(e, r) for e, r in zip(eids, res) if r and int(r, 16)]
    else:
        res = []
        for i in range(0, len(eids), 20):
            res += rpc(ETH, [call(app, '0x7533d788' + hex(e)[2:].rjust(64, '0'), BLOCK) for e in eids[i:i + 20]])
        peers = []
        for e, r in zip(eids, res):
            if r and len(r) > 130 and int(r[130:], 16):
                peers.append((e, '0x' + r[130:170].rjust(64, '0')))
    for e, p in peers:
        name, ctype, rpcs = chains[(2 if mode == 'v2' else 1, e)]
        if ctype != 'evm':
            print(f'| `{app}` | {name} ({e}) | `{p}` | | | | not read: not an EVM chain |')
            continue
        peer = '0x' + p[-40:]
        got = None
        for url in EXTRA.get(name, []) + rpcs[:8]:
            try:
                t, code = rpc(url, [call(peer, '0xfc0c546a', 'latest'), ('eth_getCode', [peer, 'latest'])])
                if t is None or len(t) < 66:
                    got = got or (url, None, None, None, code)  # an empty answer: some public RPCs answer so when they fail; ask the next
                    continue
                tok = '0x' + t[-40:]
                bal, ls = rpc(url, [call(tok, '0x70a08231' + w(peer), 'latest'), call(peer, '0x1b06ce92', 'latest')])
                got = (url, tok, int(bal, 16) if bal and bal != '0x' else None, int(ls, 16) if ls and ls != '0x' else None, code)
                break
            except Exception as ex:
                time.sleep(0.5)
                continue
        if not got:
            print(f'| `{app}` | {name} ({e}) | `{peer}` | | | | not read: no public RPC answered |')
            continue
        url, tok, bal, ls, code = got
        if tok is None:
            print(f'| `{app}` | {name} ({e}) | `{peer}` | no answer | | | code {max(0, (len(code or "0x") - 2) // 2)} bytes; read at {url} |')
            continue
        kind = 'burn and mint (token() is the peer itself)' if tok == peer else ('lockbox: holds the token' if bal else 'another token, balance 0')
        print(f'| `{app}` | {name} ({e}) | `{peer}` | `{tok}` | {bal} | {"" if ls is None else ls} | {kind}; read at {url} |')
