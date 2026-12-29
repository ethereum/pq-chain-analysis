import json
V=json.load(open('/tmp/w10/vaults.json'));A=json.load(open('/tmp/w10/assets.json'));px=json.load(open('/tmp/w9/px.json'));tk={}
def walk(x):
    if isinstance(x,dict):
        if x.get('address'):tk[x['address'].lower()]=x.get('symbol')
        for q in x.values():walk(q)
    elif isinstance(x,list):[walk(q) for q in x]
walk(json.load(open('/home/user/w6115/tools/tokens.json')))
P={a:px[s][0] for a,s in tk.items() if s in px and px[s][0]}
at=json.load(open('/tmp/w10/atok.json'))
for t in at:
    P.setdefault(t['u'],t['p']);P.setdefault(t['a'],t['p'])
D={a:v[0] for a,v in A.items()};known=dict(P);R=[];Vd={v[0]:v for v in V}
for _ in range(3):
    for v,a,t,s,d in V:
        if v not in known and a in known and D.get(a) is not None and s:
            val=t/10**D[a]*known[a];known[v]=t/10**D[a]*known[a]/(s/10**(d or 18));D.setdefault(v,d or 18)
at_={t['a'] for t in at}
for v,a,t,s,d in V:
    if v in tk or v in at_ or v not in known or a not in known or D.get(a) is None:continue
    val=t/10**D[a]*known[a]
    if 1e6<val<2e10:R.append((val,v,d,known[v]))
R.sort(reverse=True);print(len(R),sum(x[0] for x in R)/1e9,sum(x[0]>=5e6 for x in R))
un=[(v,a) for v,a,*_ in V if a not in known];import collections;print(collections.Counter(a for v,a in un).most_common(5))
json.dump(R,open('/tmp/w10/vsel.json','w'))
print(','.join('["%s",%d,%.5g]'%(v[2:],d or 18,p) for val,v,d,p in R[:0]))
for x in R[:12]:print(round(x[0]/1e6),x[1])
