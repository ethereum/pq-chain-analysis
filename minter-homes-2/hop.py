# second hop: where else the far end can send to
import json
from home import rpc,cd
P=json.load(open('peers.json'));M=json.load(open('lzm.json'));E={}
for k,v in M.items():
    for d in v.get('deployments') or []:
        if str(d.get('version'))=='2' and d.get('eid') and 30000<int(d['eid'])<40000: E[int(d['eid'])]=k
from eth_abi import encode,decode
from eth_utils import keccak
MC='0xca11bde05977b3631167028862be2a173976ca11'
for w,e,u in (('c20d9413',30102,'https://bsc-rpc.publicnode.com'),('d88611a6',30184,'https://base-rpc.publicnode.com'),('288741b4',30184,'https://base-rpc.publicnode.com'),('012eade4',30184,'https://base-rpc.publicnode.com')):
    h='0x'+P[w][str(e)][-40:];L=sorted(E);d='0x'+(keccak(text='aggregate3((address,bool,bytes)[])')[:4]+encode(['(address,bool,bytes)[]'],[[(h,True,bytes.fromhex(cd('peers(uint32)',x)[2:])) for x in L]])).hex()
    r=rpc(u,'eth_call',[{'to':MC,'data':d},'latest'])
    if 'result' not in r: print(w,r);continue
    print(w,h,{E[x]:v[1].hex()[-40:] for x,v in zip(L,decode(['(bool,bytes)[]'],bytes.fromhex(r['result'][2:]))[0]) if v[0] and any(v[1])})
