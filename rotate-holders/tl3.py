"""Timelocks: who holds the proposer and executor roles at the card's block, and can they act?"""
import sys,json;sys.argv=['x','/tmp/x.out'];sys.path.insert(0,'../rotate')
import scan
from node import *
RD=json.load(open('/tmp/w8/rd2.json'))
RG='0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
P=keccak(text='PROPOSER_ROLE').hex().removeprefix('0x');X=keccak(text='EXECUTOR_ROLE').hex().removeprefix('0x');BY=keccak(text='BYPASSER_ROLE').hex().removeprefix('0x');AD='0'*64;TA=keccak(text='TIMELOCK_ADMIN_ROLE').hex().removeprefix('0x')
import safes_lib as S
out={}
for r in RD:
    if (r['delay'] or [None])[0] is None: continue
    a,b=r['a'],r['b'];who=set()
    for pg in range(1,4):
        L=scan.es(f'module=logs&action=getLogs&address={a}&fromBlock=0&toBlock={b}&topic0={RG}&page={pg}&offset=1000')
        if not isinstance(L,list): break
        who|={(l['topics'][1][2:],'0x'+l['topics'][2][-40:]) for l in L if len(l['topics'])>2}
        if len(L)<1000: break
    q=[(a,'91d14854'+ro+'0'*24+w[2:]) for ro,w in who]+[(a,'91d14854'+X+'0'*64)]
    z=multi(q,b);live=[(ro,w) for (ro,w),x in zip(who,z) if x[0] and int.from_bytes(x[1],'big')==1];openx=z[-1][0] and int.from_bytes(z[-1][1] or b'\0','big')==1
    res={}
    for nm,ro in(('proposer',P),('executor',X),('bypasser',BY),('admin',AD),('tadmin',TA)):
        res[nm]={w:S.verdict(w,b) for x,w in live if x==ro}
    res['open executor']=bool(openx);out[a+'|'+str(b)]=res
    print(a,r['name'],r['delay'][0],len(r['cards']),{k:({w[:10]:v for w,v in x.items()} if isinstance(x,dict) else x) for k,x in res.items() if x},flush=True)
json.dump(out,open('/tmp/w8/tl2.json','w'))
