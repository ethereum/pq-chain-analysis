import json
from lib7 import *
M=json.load(open('lzm.json'));E=sorted({int(d['eid']):k for k,v in M.items() for d in (v.get('deployments') or []) if str(d.get('version'))=='2' and d.get('eid') and 30000<int(d['eid'])<40000 and d.get('stage','mainnet')=='mainnet'}.items());print(len(E),'eids')
P={}
for w,a in A.items():
    r=[]
    for i in range(0,len(E),150): r+=mc([(a,cd('peers(uint32)',e)) for e,_ in E[i:i+150]])
    P[w]={str(e):x[1].hex() for (e,n),x in zip(E,r) if x[0] and any(x[1])};print(w,{dict(E)[int(e)]:h[-40:][:8] for e,h in P[w].items()})
json.dump(P,open('peers.json','w'))
