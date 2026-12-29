# Decodes the members the second Sui bridge's committee 0x6ca573c3 was created with, from its creation transaction.
# Run: ETH_RPC_URL=<node> uv run --with eth_abi --with requests python members.py
import os,requests
from eth_abi import encode,decode
T='0xba6fc8a261746d79ba17a368533f52c03a7a220ec80f30f883c2ed7a8f1ace15'
t=requests.post(os.environ['ETH_RPC_URL'],json={'jsonrpc':'2.0','id':1,'method':'eth_getTransactionByHash','params':[T]}).json()['result']
d=bytes.fromhex(t['input'][2:]); sel=bytes.fromhex('409ac647'); i=d.rindex(sel)
m,s,q=decode(['address[]','uint16[]','uint16'],d[i+4:])
print('block',int(t['blockNumber'],16),'members',len(m),'distinct',len(set(m)),'stake',sum(s),'minimum',q)
x=sorted(s,reverse=True); n=lambda k:next(j for j in range(1,len(x)+1) if sum(x[:j])>=k)
print('fewest for a transfer (3,334):',n(3334),sum(x[:n(3334)]),' for an upgrade (5,001):',n(5001),sum(x[:n(5001)]))
for a,b in zip(m,s): print(a,b)
