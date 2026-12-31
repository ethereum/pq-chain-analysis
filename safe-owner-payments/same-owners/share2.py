# payers.jsonl: payers that are Safes whose shared owners meet both thresholds, or that are an owner of the wallet
import json,sys;sys.path.insert(0,'/tmp/w14/apos')
from lib import *
L=[json.loads(l) for l in open('/tmp/w14/hv/payers.jsonl')];al=sorted({d['s'] for d in L}|{x[1] for d in L for x in d['top'] if x[1]})
r=mc([(a,sel('getOwners()')) for a in al]);t=mc([(a,sel('getThreshold()')) for a in al]);ow={}
for a,b,c in zip(al,r,t):
    try: ow[a]=({x.lower() for x in decode(['address[]'],b)[0]},I(c)) if b and I(c) else None
    except Exception: ow[a]=None
for d in sorted(L,key=lambda d:-sum(x[0] for x in d['top'])):
    if not ow.get(d['s']): continue
    O,k=ow[d['s']];T=sum(x[0] for x in d['top']);h=[]
    for v,a,g in d['top']:
        if ow.get(a):
            n=len(O&ow[a][0])
            if n and n>=max(k,ow[a][1]): h.append((a,round(v/1e6,2),f'{v/T:.0%}',f'shared {n}, needs {k} and {ow[a][1]}'))
        elif a in O: h.append((a,round(v/1e6,2),f'{v/T:.0%}','OWNER'))
    if h: print(d['n'][:22],f'{k}/{len(O)}','left',round(T/1e6,1),'M',h)
print('read',len(L))
