import json,re,sys,os,urllib.request
from eth_abi import encode,decode
from eth_utils import keccak
U='NODE'
def rpc(m,p):
    for i in range(4):
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=60))
            if 'result' in r: return r['result']
            e=r.get('error')
        except Exception as x: e=type(x).__name__
    return None
MC='0xca11bde05977b3631167028862be2a173976ca11';EP='0x1a44076050125825900e736c501f859c50fe728c'
def s(x): return keccak(text=x)[:4]
def multi(calls,blk):
    d=s('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[[(a,True,c) for a,c in calls]])
    r=rpc('eth_call',[{'to':MC,'data':'0x'+d.hex()},hex(blk)])
    return decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0] if r else None
def ad(o): 
    ok,b=o
    return '0x'+b[12:32].hex() if ok and len(b)==32 and b[:12]==bytes(12) else None
R={r['f']:r for r in json.load(open('/tmp/m79.json'))};S=json.load(open('/tmp/sel.json'))
fs=sorted(set(sum((S[k] for k in('ccip','lz','hyp','worm','axl','circle')),[])))
OUT='/tmp/m79r.jsonl';done={json.loads(l)['f'] for l in open(OUT)} if os.path.exists(OUT) else set()

import collections
F=['owner()','endpoint()','lzEndpoint()','interchainSecurityModule()','mailbox()','getRouter()','router()','oApp()','admin()','governance()','authority()','pendingOwner()','defaultAdmin()','getOwner()']
G=collections.defaultdict(list)
for f in fs: G[int(R[f]['y']['block'])].append(f)
OUT='/tmp/m79r2.json';D={}
for b,l in G.items():
    for i in range(0,len(l),25):
        q=l[i:i+25];c=[]
        for f in q:
            a=R[f]['y']['contract']['address'];c+=[(a,s(x)) for x in F]+[(EP,s('delegates(address)')+encode(['address'],[a]))]
        m=multi(c,b)
        if not m: print('fail',b,i);continue
        for k,f in enumerate(q):
            w=m[k*15:k*15+15];D[f]={'a':R[f]['y']['contract']['address'],'b':b,**{x[:-2]:ad(v) for x,v in zip(F,w)},'delegate':ad(w[14])}
    json.dump(D,open(OUT,'w'))
# code sizes by initcode: loop calldata appended
def sizes(A,b):
    # code: for i: push20 a extcodesize push2 i*32 mstore
    c=''
    for i,a in enumerate(A): c+='73'+a[2:]+'3b61%04x52'%(i*32)
    c+='61%04x5ff3'%(len(A)*32)
    r=rpc('eth_call',[{'data':'0x'+c},hex(b)]);return [int(r[2+64*i:66+64*i],16) for i in range(len(A))] if r else [None]*len(A)
for b,l in G.items():
    A=sorted({D[f][k] for f in l if f in D for k in('owner','delegate','admin','authority','getOwner') if D[f].get(k) and int(D[f][k],16)})
    Z={}
    for i in range(0,len(A),100): Z.update(zip(A[i:i+100],sizes(A[i:i+100],b)))
    for f in l:
        if f in D: D[f]['sz']={k:Z.get(D[f][k]) for k in('owner','delegate','admin','authority','getOwner') if D[f].get(k)}
json.dump(D,open(OUT,'w'));print('done',len(D),len(fs),len(G))
