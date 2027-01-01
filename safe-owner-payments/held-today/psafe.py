# owners' share of what a paying Safe under the same owners held at each payment: psafe.py -> /tmp/w14/pay/psafe.json
import sys;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/trust/pay','/tmp/w14/pay','/tmp/w14/apos','/tmp/w14/fl']
import json,os,rheld as Q,held as H,es
from lib import *
F3=json.load(open('/tmp/w14/pay/fin3.json'));OUT='/tmp/w14/pay/psafe.json';P=json.load(open(OUT)) if os.path.exists(OUT) else {}
EX={'gnosissafe-40e93a52-owner-ecdsa-keys':None,'safe-7dc3b586-owner-ecdsa-keys':None}
o=H.replay;G={}
def rp(a,d,t,m,B=26738500,upto=None): G['t']=t;G['d']=d;G['a']=a;return o(a,d,t,m,B,upto)
H.replay=rp
for n in [n for n,c in F3.items() if c['w'] in('mixed','operator')]:
    G.clear()
    try: Q.run(n)
    except Exception as e: print(n,'ERR',e);continue
    a,t,d=G['a'],set(G['t']),G['d']
    for p in {x for x in t if H.CODE.get(x)==100 and x!=a}:
        pay=sorted({(int(z['blockNumber']),z['hash']) for k in d for z in d[k] if z['from']==p and z['to']==a and int(z['value'])/10**int(z.get('tokenDecimal') or 18)*H.px(z['contractAddress'] if 'tokenSymbol' in z else 'ETH')>1000})
        if not pay or a+p in P: continue
        f=f'/tmp/w14/pay/{p}.json'
        if not os.path.exists(f):
            x={k:es.allp(q,p) for k,q in(('tok','tokentx'),('int','txlistinternal'),('tx','txlist'))};json.dump(x,open(f,'w'))
        x=json.load(open(f));y=mc([(p,bytes.fromhex('a0e67e2b'))])[0];ow=set(z.lower() for z in decode(['address[]'],bytes(y) if not isinstance(y,str) else bytes.fromhex(y[2:]))[0]) if y else set()
        big=[z[w] for k in x for z in x[k] for w in('from','to') if int(z['value'])/10**int(z.get('tokenDecimal') or 18)*H.px(z['contractAddress'] if 'tokenSymbol' in z else 'ETH')>1000];Q.codes(list(set(big)))
        ti={w for w in t if H.CODE.get(w)!=100}|ow
        r=[]
        for b,h in pay[:80]:
            s=[o(p,x,ti,m,b,h).mix() for m in('prop','lifo')];r.append((b,h,s))
        S=o(p,x,ti,'prop',pay[-1][0],pay[-1][1])
        P[a+p]=dict(n=n,p=p,own=sorted(ow),pay=r,ot=[(k[:42],round(v)) for k,v in S.ot.most_common(5)],rows=sum(map(len,x.values())));json.dump(P,open(OUT,'w'))
        print(n[:30],p[:10],'payments',len(pay),'shares',[(b,[None if q is None else round(q,2) for q in s]) for b,h,s in r[:6]],'OT',[(k[:10],v) for k,v in P[a+p]['ot'][:4]],flush=True)
print('END')
