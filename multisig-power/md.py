from post import *
import io
C=json.load(open(O+'cards.json')); full_={k:(f(k) if k[:8]+'' not in X and '+' not in k else None) for k in P}
full_['8d358b8a']='0x8d358b8ae881f8ea92c3d07783abca21727c6309'; full_['33333333']='0x33333333bd7045f1a601a1e289d7ab21036fb5ef'; full_['eb009215+']=f('eb009215')
def card(k):
    if k in('ca302172','60589964'): return 'says it: the same keys own the wallet'
    if k in X: return 'none'
    ms=[full_[k]]; q=[x for m in ms for a in R[m] for x in C[m]['tcard'][a] if not x.startswith('fixed')]
    if not q: return 'none'
    return 'does not say it'
fl=[]
def table(n):
    out=['| | Multisig | Keys | What it reaches | $M | Power that ran | Wait | Card of what it reaches |','|--:|---|---|---|--:|---|---|---|']
    for i,r in enumerate(rows[:n],1):
        v,k,nm,h,w,t,o,z=r; a=full_[k]; ks=f'{t} of {o}'+(f' ({z} keys)' if z and z!=t else '')
        lab=f'[`{a[2:10]}`](https://etherscan.io/address/{a})'+(' and 4 more Safes with the same owners' if '+' in k else '')
        out.append(f'| {i} | {lab} | {ks} | {nm} | {v:,.0f} | {h} | {w} | {card(k)} |')
    return '\n'.join(out)
from collections import Counter
print(Counter(card(r[1]) for r in rows),Counter(card(r[1]) for r in rows[:30]),'non safes',[k for k in P if full_[k] in R and full_[k] not in safe])
s23=[r for r in rows if r[4]=='none']; print(len(s23), 'none & no card', [(r[1],round(r[0])) for r in s23 if card(r[1])=='none'])
open('/tmp/table.md','w').write(table(30)); open('/tmp/tableall.md','w').write(table(99))
