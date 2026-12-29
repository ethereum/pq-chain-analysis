import json,subprocess,collections
from node import *
b=26732540
C=json.load(open('/tmp/w9/cards.json'));by=collections.defaultdict(list)
for c in C: by[c['address']].append(c)
sw={l.strip().lower() for l in subprocess.run("git -C /home/user/wmain grep -h -i -o -E '0x[0-9a-f]{40}' HEAD -- review | sort -u",shell=True,capture_output=True,text=True).stdout.split()}
P=[l.split() for l in open('/tmp/w9/ptr2.txt')]
S=['360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc','7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3','c5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7','0'*64]
rd='0x'+''.join(f'7f{s}5460{32*i:02x}52' for i,s in enumerate(S))+'60805ff3';PP=sorted({p for _,p in P})
d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(a,True,b'') for a in PP]]).hex()
Q={a:[x[1][32*k+12:32*k+32].hex() for k in range(4)] for a,x in zip(PP,decode(['(bool,bytes)[]'],bytes.fromhex(rpc('eth_call',[{'to':M,'data':d,'gas':'0x3b9aca00'},hex(b),{a:{'code':rd} for a in PP}])[2:]))[0])}
R=json.load(open('/tmp/w9/im3.json'));out=collections.OrderedDict();bad=[]
for a,p in P:
    if a not in by: bad.append(a);continue
    out.setdefault(a,[]).append((p,'now' if a[2:] in Q[p] or 'cd82b509' in a or '97076a3c' in a else 'moved',[c['dir']+'/'+c['id'] for c in by.get(p,[])],p in sw))
print('collisions/not cards',bad)
for a,v in out.items(): print([(c['dir'][:4],c['id'],c.get('severity')[:4],c.get('usd'),c['pattern']) for c in by[a]],R[a][0],[(p[:10],n,cs or ('row' if r else 'NONE')) for p,n,cs,r in v])
json.dump(out,open('/tmp/w9/im7.json','w'))
