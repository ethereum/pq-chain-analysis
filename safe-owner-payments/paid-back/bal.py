import sys;sys.path.insert(0,'/tmp/w14/apos')
from lib import *
import json,os,collections
O={}
for p in('/tmp/w14/pay/b/out.json','/tmp/w14/pay/out.json'): O.update(json.load(open(p)))
C=json.load(open('/tmp/w14/cset.json'));PX={}
for q in('/tmp/w14/pay/b/c_px.json','/tmp/w14/pay/c_px.json'): PX.update({k:v for k,v in json.load(open(q)).items() if v})
A={C[k]['a']:k for k in O if 'staked-eth' not in k};print(len(A));dup=0;gaps=[];n=0;W=set()
for a,k in A.items():
    d=json.load(open(f'/tmp/w14/pay/{a}.json'));N=collections.Counter();V=collections.Counter();dec={};sym={};rows=collections.Counter()
    for t in d['tok']:
        c=t['contractAddress'];x=int(t['value']);dec[c]=int(t['tokenDecimal'] or 0);sym[c]=t['tokenSymbol'][:12]
        if t['to']==a: N[c]+=x
        if t['from']==a: N[c]-=x
        V[c]+=x/10**dec[c]*PX.get(c,0)
        if PX.get(c): rows[(t['hash'],c,t['from'],t['to'],x)]+=1
    dd=[r for r,m in rows.items() if m>1 and r[4]>0]
    if dd: dup+=len(dd);W.add(a)
    T=[c for c in V if V[c]>100000];B_=mc([(c,cd('balanceOf(address)',('address',),(a,))) for c in T]) if T else []
    for c,b in zip(T,B_):
        n+=1;b=I(b) if b else None
        if b is None: gaps.append((k,sym[c],'no answer'));continue
        g=(N[c]-b)/10**dec[c]*PX[c]
        if abs(g)>max(20000,.002*V[c]): gaps.append((k,sym[c],round(g),round(V[c]),round(b/10**dec[c]*PX[c])))
    del d
json.dump(gaps,open('/tmp/w14/pay/gaps.json','w'));print('tokens',n,'same-tx repeated rows kept',dup,'in wallets',len(W),'gaps',len(gaps),'wallets',len({g[0] for g in gaps}))
c=collections.Counter(g[1] for g in gaps);print(c.most_common(80))
