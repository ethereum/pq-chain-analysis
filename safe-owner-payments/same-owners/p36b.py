# second pass: each paying Safe's largest sources: a Safe under the same owners, or a plain account that gave an owner ETH (whatever its nonce)
import sys,json,collections;sys.path.insert(0,'/tmp/w14/fl');sys.path.insert(0,'/tmp/w14/apos')
from es import allp
from lib import *
D=[json.loads(l) for l in open('/tmp/w14/sf/pay36.jsonl')];D=[d for d in D if 'err' not in d];L={json.loads(l)['n'][:22]:json.loads(l)['s'] for l in open('/tmp/w14/hv/payers.jsonl')}
def ow(s):
    r=mc([(s,sel('getOwners()')),(s,sel('getThreshold()'))])
    try: return ({x.lower() for x in decode(['address[]'],r[0])[0]},I(r[1])) if r[0] and I(r[1]) else None
    except Exception: return None
IN={}
def got(o):
    if o not in IN:
        c=collections.Counter()
        for t in allp('txlist',o)+allp('txlistinternal',o):
            if (t['to'] or '')==o and int(t['value'])>0: c[t['from']]+=int(t['value'])/1e18
        IN[o]=c
    return IN[o]
for d in D:
    P=d['p'];wal=[L[x[0]] for x in d['of']];op=ow(P);O=set(op[0])
    for w in wal: O|=ow(w)[0]
    T=d['T'] or 1;hit=[]
    for v,a in d['top']:
        if v<.03*T or v>1e12 or not int(a,16): continue
        c=rr('eth_getCode',[a,hex(26738500)]) or '0x'
        if len(c)>50:
            q=ow(a)
            if q: k=len(q[0]&op[0]);hit.append((a,round(v/1e6,2),f'Safe shared {k} needs {op[1]},{q[1]}','SAME' if k>=max(op[1],q[1]) else ''))
            continue
        n=int(rr('eth_getTransactionCount',[a,hex(26738500)]),16);g=[(o[:10],round(got(o)[a],3),f'{got(o)[a]/sum(got(o).values()):.0%}') for o in O if got(o)[a]>0]
        if a in O: g=['OWNER']
        hit.append((a,round(v/1e6,2),f'plain n{n}',g))
    print(P,[(x[0],x[1],x[2]) for x in d['of']],'T',round(T/1e6,1),flush=True)
    for h in hit: print('    ',h,flush=True)
print('PBDONE')
