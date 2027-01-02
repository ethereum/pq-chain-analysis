import sys,json,os; O='/home/user/workspace/repo/.amp/in/orb-backup'; sys.path[:0]=[O+'/t4654',O+'/t4582']
import mc as M; from mc import mc,W,A,k,decode,encode,rpc
N=26700000; P=json.load(open('/tmp/dv/ccip_pools.json')); J=json.load(open('/tmp/dv/ccip.json')); K=json.load(open('/tmp/t10/known.json')); TR='0xb22764f98dd05c789929716d677382df22c05cb6'
s4=lambda f:k(f)[:8]; ow=lambda b:'0x'+b[-20:].hex() if b and len(b)>=32 else None
def col(f,ps): return mc([(p,s4(f)) for p in ps],n=N)
ps=[x['p'] for x in P]; ts=[x['t'] for x in P]
reg=mc([(TR,s4('getPool(address)')+A(t)) for t in ts],n=N)
R={'owner':col('owner()',ps),'router':col('getRouter()',ps),'rla':col('getRateLimitAdmin()',ps),'tv':col('typeAndVersion()',ps),'ch':col('getSupportedChains()',ps),'dec':col('decimals()',ts),'sup':col('totalSupply()',ts),'bal':mc([(t,s4('balanceOf(address)')+A(p)) for t,p in zip(ts,ps)],n=N),'max':col('maxSupply()',ts),'cap':col('cap()',ts),'sym':col('symbol()',ts)}
out=[]
for i,x in enumerate(P):
    d=dict(p=x['p'],t=x['t'],sym=x['sym'],tv=x['tv'],reg=ow(reg[i])==x['p'],owner=ow(R['owner'][i]),router=ow(R['router'][i]),rla=ow(R['rla'][i]),dec=(W(R['dec'][i]) or [18])[0],sup=(W(R['sup'][i]) or [0])[0],bal=(W(R['bal'][i]) or [0])[0],max=(W(R['max'][i]) or [None])[0],cap=(W(R['cap'][i]) or [None])[0])
    try: d['ch']=list(decode(['uint64[]'],R['ch'][i])[0])
    except Exception: d['ch']=[]
    d['card']=[c[0] for c in K.get(x['p'],[])]; out.append(d)
L=[(i,s) for i,d in enumerate(out) for s in d['ch']]; print('lanes',len(L))
a=mc([(out[i]['p'],s4('getCurrentInboundRateLimiterState(uint64)')+'%064x'%s) for i,s in L],n=N)
b=mc([(out[i]['p'],s4('getCurrentRateLimiterState(uint64,bool)')+'%064x'%s+'0'*64) for i,s in L],n=N)
rp=mc([(out[i]['p'],s4('getRemotePools(uint64)')+'%064x'%s) for i,s in L],n=N); rq=mc([(out[i]['p'],s4('getRemotePool(uint64)')+'%064x'%s) for i,s in L],n=N)
from collections import defaultdict
RT=defaultdict(list)
for s,o in J['of']: RT[s].append(o)
for j,(i,s) in enumerate(L):
    l=None
    if a[j] and len(a[j])>=160: l=W(a[j])[:5]
    elif b[j] and len(b[j])>=320: l=W(b[j])[5:10]
    r=None
    for q,ty in((rp[j],'bytes[]'),(rq[j],'bytes')):
        try:
            z=decode([ty],q)[0]; z=z[0] if ty=='bytes[]' else z
            if z: r=z.hex(); break
        except Exception: pass
    out[i].setdefault('L',[]).append(dict(s=s,lim=l,rp=r,of=RT.get(s,[])))
json.dump(out,open('/tmp/t10/pools.json','w'))
import collections
print('registered',sum(d['reg'] for d in out),'carded',sum(bool(d['card']) for d in out),'no chains',sum(not d['ch'] for d in out),'no live off-ramp',sum(not any(l['of'] for l in d.get('L',[])) for d in out),'limit unread',sum(1 for d in out for l in d.get('L',[]) if l['lim'] is None))
print(collections.Counter(d['router'] for d in out).most_common(6))
