from p2 import *; import p2, collections
D=json.load(open('/tmp/t10/pools3.json')); p2.D=D; P=json.load(open('/tmp/t10/llama.json'))
S=json.load(open('/tmp/t10/sim.json')); ok=collections.defaultdict(set)
for i,s,of,a,o,x in S:
    if o: ok[(i,s)].add(of)
# bisection of the largest amount each (pool,lane) pays; mint pools only
st={}
for i,d in enumerate(D):
    if d['card'] or not d['best'] or d['lock']: continue
    for l in d['L']:
        if not ok[(i,l['s'])]: continue
        cap=l['lim'][0] if l['lim'] and l['lim'][2] else 10**9*max(d['sup'],10**d['dec'])
        st[(i,l['s'])]=[l,sorted(ok[(i,l['s'])])[0],1,cap,None]
R=run([(i,v[0],v[1],v[3]) for (i,s),v in st.items() if v[3]])
for (i,s),v in st.items():
    r=R.get((i,s,v[1],v[3])); 
    if r and r[0]: v[2]=v[3]; v[4]='full'
    else: v[4]=r and r[1][:8]
print('first pass',flush=True)
for _ in range(24):
    T=[(k_,v) for k_,v in st.items() if v[4]!='full' and D[k_[0]]['px'] and v[3]>v[2]*1.1+1]
    print('left',len(T),flush=True)
    if not T: break
    J=[]
    for (i,s),v in T:
        m=int((v[2]*v[3])**.5) if v[3]>v[2]*4 else (v[2]+v[3])//2; J.append((i,v[0],v[1],m)); v.append(m)
    R=run(J)
    for (i,s),v in T:
        m=v.pop(); r=R[(i,s,v[1],m)]
        if r[0]: v[2]=m
        else: v[3]=m; v[4]=r[1][:8]
for i,d in enumerate(D):
    if d['card'] or not d['best'] or d['lock']: continue
    q=[(v[2],v[4],bool(v[0]['lim'] and v[0]['lim'][2]),v[0]['lim']) for (j,s),v in st.items() if j==i]
    d['maxpay']=max(x[0] for x in q); d['nolimit']=any(x[1]=='full' and not x[2] for x in q); d['why']=sorted({x[1] for x in q}); d['daily']=sum((min(x[3][4]*86400,10**60)) for x in q if x[2]); d['now']=sum(x[0] for x in q if x[2])
# owners
O=sorted({d['owner'] for d in D if d['owner']}); th=mc([(o,k('getThreshold()')[:8]) for o in O],n=N); dl=mc([(o,k('getMinDelay()')[:8]) for o in O],n=N); ow=mc([(o,k('getOwners()')[:8]) for o in O],n=N)
own={}
for o,a,b,c in zip(O,th,dl,ow):
    code=rpc('eth_getCode',o,hex(N)); n=int(rpc('eth_getTransactionCount',o,hex(N)),16)
    if int(o,16)<2**20 or o.endswith('dead'): t='dead'
    elif code=='0x': t=f'account (nonce {n})'
    elif code.startswith('0xef0100'): t='7702 account'
    elif a and len(a)==32: t=f"Safe {int.from_bytes(a,'big')}/{len(decode(['address[]'],c)[0]) if c else '?'}"
    elif b and len(b)==32: t=f"timelock {int.from_bytes(b,'big')//3600}h"
    else: t='contract'
    own[o]=t
for d in D: d['own']=own.get(d['owner'],'none')
json.dump(D,open('/tmp/t10/pools4.json','w')); print('done',len(st))
