# limb2.py SAFE PAYER OWNER...: share of each owner's ETH that is PAYER's at every run of SAFE, in proportion and newest first
import sys,collections;src=open('/home/user/workspace/repo/.amp/in/orb-backup/trust/passthru.py').read().split('for s in sys.argv[1:]:')[0]
A=sys.argv[1:];exec(src)
S,P,*OW=A
for o in OW:
    E,X=ledger(o,0);pb=collections.Counter();pool=[];R=[]
    for b,_,_,d,f,v,t in E:
        if d=='-' and t.get('input','')[:10]=='0x6a761202' and (t['to'] or '')==S:
            T=sum(pb.values());Z=sum(x[1] for x in pool);n=sum(x for a,x in pool if a==P);R.append((b,round(pb[P]/T,2) if T else 0,round(n/Z,2) if Z else 0,round(T,3)))
        if d=='+': pb[f]+=v;pool.append([f,v])
        else:
            T=sum(pb.values());k=max(0,1-v/T) if T else 0
            for a in pb: pb[a]*=k
            l=v
            while pool and l>1e-15:
                u=min(l,pool[-1][1]);pool[-1][1]-=u;l-=u
                if pool[-1][1]<=1e-15: pool.pop()
    g=[(b,f[:10],round(v,3)) for b,_,_,d,f,v,t in E if d=='+' and f==P]
    ok=[r for r in R if r[1]>.5 and r[2]>.5];print(o[:10],'gifts',g[:5],'runs',len(R),'first',R[:2],'PASS' if ok else 'FAIL',len(ok),ok[:2],'best',sorted(R,key=lambda r:-min(r[1],r[2]))[:1],flush=True)
