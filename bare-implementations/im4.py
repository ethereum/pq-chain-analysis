import json,subprocess,collections,re
from node import *
b=26732540
C=json.load(open('/tmp/w9/cards.json'));by=collections.defaultdict(list)
for c in C: by[c['address']].append(c)
P=[l.split() for l in open('/tmp/w9/ptr1.txt')];full={a[2:10]:a for a in by if a[2:10] in {p[0] for p in P} and any((c['run'] or {}).get('p') for c in by[a])}
rows=set()
g=subprocess.run("git -C /home/user/wmain grep -h -i -o -E '0x[0-9a-f]{40}' HEAD -- review | sort -u",shell=True,capture_output=True,text=True).stdout.split()
rows=set(x.lower() for x in g)
calls=[]
S=['360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc','7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3','c5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7','0'*64]
rd='0x'+''.join(f'7f{s}5460{32*i:02x}52' for i,s in enumerate(S))+'60805ff3'
Q={}
PP=sorted({p for _,p in P})
d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(a,True,b'') for a in PP]]).hex()
for a,x in zip(PP,decode(['(bool,bytes)[]'],bytes.fromhex(rpc('eth_call',[{'to':M,'data':d,'gas':'0x3b9aca00'},hex(b),{a:{'code':rd} for a in PP}])[2:]))[0]): Q[a]=[x[1][32*k+12:32*k+32].hex() for k in range(4)]
out=[]
for i,p in P:
    a=full[i];v=Q[p]
    now=a[2:] in v;own=len(by.get(p,[]))
    out.append((i,p,now,[c['dir']+'/'+c['id']+' '+c['pattern'] for c in by.get(p,[])],p in rows))
res=collections.OrderedDict()
for i,p,now,cs,r in out: res.setdefault(i,[]).append((p[:10],'now' if now else 'moved','cards:'+','.join(cs) if cs else 'NO CARD'+(' (row/ref)' if r else '')))
for i,v in res.items(): print([c['dir']+'/'+c['id'] for c in by[full[i]]],v)
json.dump(out,open('/tmp/w9/im4.json','w'))
