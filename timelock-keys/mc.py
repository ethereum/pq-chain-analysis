exec(open('/tmp/w14/yr.py').read().split("R='0xb3bd")[0])
from eth_abi import decode
from eth_utils import keccak
S=lambda s:'0x'+keccak(text=s).hex()[:8]
import json
P=json.load(open('/tmp/w14/tl/who.json'));R=json.load(open('/tmp/w14/tl/roles.json'))
L={}
for w in [a for a,p in P.items() if p['kind']=='mcms']:
    s,q,pa=decode(['((address,uint8,uint8)[],uint8[32],uint8[32])'],bytes.fromhex(P[w]['config'][2:]))[0]
    def need(g):
        ms=[1 for x in s if x[2]==g]+[need(c) for c in range(1,32) if pa[c]==g and q[c]>0]
        ms.sort();return sum(ms[:q[g]]) if q[g] and len(ms)>=q[g] else 99
    L[w]=need(0);print(w,'signers',len(s),'root quorum',q[0],'groups',[(c,q[c],sum(x[2]==c for x in s),pa[c]) for c in range(32) if q[c]],'MIN KEYS',need(0))
    P[w]['min']=need(0);P[w]['cfg']=[[x[0] for x in s],list(q),list(pa)]
json.dump(P,open('/tmp/w14/tl/who2.json','w'))
print(json.dumps(R['0x44835bbba9d40deda9b64858095ecfb2693c9449']))
A='0x398dcddae394198e6f81d6d8f827cf93b60fb5ae'
for f in('delay()','owner()','getThreshold()','admin()','pendingOwner()','MINIMUM_DELAY()','proposer()','executor()'): print(f,(rpc('eth_call',[{'to':A,'data':S(f)},B]).get('result') or '')[-64:])
print('ex',(rpc('eth_getCode',[R['0x44835bbba9d40deda9b64858095ecfb2693c9449']['roles']['executor'][0],B])['result'])[:10])
for h in('0x7f2f87b0efc66fea0b7c30c61654e53c37993666',): print(P[h].get('thr'))
