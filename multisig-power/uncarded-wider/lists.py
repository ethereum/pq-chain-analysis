# lists.py: saleable value = cash + market tokens where the wallet holds and the other listed wallets together hold at most 1% of the supply; the rest is an own or dominant supply, listed apart
import json
S=json.load(open('searchT.json'));T=open('/home/user/workspace/rmat/multisig-power/uncarded-safes-1m.tsv').read().lower()
import price
c=lambda s:s.encode('ascii','replace').decode()[:12]
def f(B,keep):
    O=[];Z={}
    for a in keep:
        for k,n in B[a]['tok'].items(): Z[k]=Z.get(k,0)+n*S[k]['px']
    for a in keep:
        x=B[a];s=x['eth']*1610;ap=0;t=[('ETH',s)] if s>5e4 else []
        for k,n in x['tok'].items():
            v=n*S[k]['px'];ok=S[k]['cash'] or Z[k]<=.01*S[k]['v']
            if ok: s+=v
            else: ap+=v
            t.append((c(S[k]['sym'])+('' if ok else '*')+('+' if S[k]['cash'] and v>.5*S[k]['v'] else ''),v))
        O.append(dict(a=a,sale=s,apart=ap,inlist=a in T,top=sorted(t,key=lambda y:-y[1])[:5]))
    return sorted(O,key=lambda o:-o['sale'])
K={o['a']:o for o in json.load(open('safeK.json')) if o['safe']}
L=f(json.load(open('safeB.json')),K)
for o in L: o['k']=K[o['a']]['k'];o['n']=len(K[o['a']]['own'])
N=f(json.load(open('nsB.json')),[l.strip() for l in open('/tmp/ns.lst')])
json.dump(dict(safes=L,others=N),open('lists.json','w'))
B=((1e7,9e99),(5e6,1e7),(2e6,5e6),(1e6,2e6))
for nm,Q in(('safes NEW',[o for o in L if not o['inlist']]),('safes in first list',[o for o in L if o['inlist']]),('others',N)):
    print(nm,[(f'{lo/1e6:.0f}M+',sum(lo<=o['sale']<hi for o in Q),round(sum(o['sale'] for o in Q if lo<=o['sale']<hi)/1e6,1)) for lo,hi in B])
Q=[o for o in L if not o['inlist']];ap=[o for o in Q if o['sale']<1e6];print('only own supply',len(ap),[sum(lo<=o['apart']<hi for o in ap) for lo,hi in B])
for o in [o for o in Q if o['sale']>=3e6]: print(o['a'],f"{o['sale']/1e6:.2f} apart {o['apart']/1e6:.1f} {o['k']}/{o['n']}",[(s,round(v/1e6,2)) for s,v in o['top'] if v>1e5])

print('--')
for o in N: print(o['a'],f"{o['sale']/1e6:.2f} apart {o['apart']/1e6:.1f}",[(s,round(v/1e6,2)) for s,v in o['top'] if v>1e5])
