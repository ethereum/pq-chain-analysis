# limb 2 on money apart from what is judged: for payers whose money passed through an owner, the ETH they gave that owner, and its share of the owner's ETH at runs when transfers that were passed on are left out
import sys,collections,json;src=open('/home/user/workspace/repo/.amp/in/orb-backup/trust/passthru.py').read().split('for s in sys.argv[1:]:')[0];exec(src)
D=json.load(open('/tmp/w14/fl/pt2.json'));ETHL={'WETH','stETH','wstETH','aEthWETH','weETH','rETH','cbETH','aEthwstETH'}
J=collections.defaultdict(list)
for s,d in D.items():
    for z in d.get('ok') or []: J[z[2]].append((s,z[1],z[0]))
J['0xe77805e51f8c7dd32fa86a7adc9d3312ac27840f']=[('0xb12be28a24e11700bac8e9ab2117fafe3622eef3',p,v) for p,v in(('0x240cda79512c58f40a8e466186ae39bb5519d2ff',1807e3),('0x7b465368012542612165d93dc305f31fcb2a75d4',1237e3),('0x4a0027ee503681611c64768f80e9080983761d2b',401e3),('0xb38ce1bfb8077ad06814359ee3cc990845c9a9b9',41e3))]
for o,L in J.items():
    K=allp('tokentx',o);E,X=ledger(o,0);P={p for _,p,_ in L};SA={s for s,_,_ in L}
    out=[(int(t['blockNumber']),t['tokenSymbol'],int(t['value'])/10**int(t['tokenDecimal'] or 0),t['to']) for t in K if t['from']==o and t['to'] in SA]
    eo=[(e[0],'ETH',int(e[6]['value'])/1e18,e[6]['to']) for e in E if e[3]=='-' and e[6]['from']==o and (e[6]['to'] or '') in SA and int(e[6]['value'])>0]
    A=sorted(out+eo);print('== owner',o,'pays',collections.Counter(a[1][:9] for a in A).most_common(6),flush=True)
    # an ETH transfer counts as passed on when the owner paid ETH or a staked/wrapped form into the Safe within a week after it, unless it is under 2 ETH and under 5% of that payment
    def passed(b,v): 
        q_=[a for a in A if b<=a[0]<=b+WK and (a[1]=='ETH' or a[1] in ETHL)]
        return bool(q_) and not (v<2 and v<.05*max(a[2] for a in q_))
    pb=collections.Counter();pool=[];B={}
    for e in E:
        b,_,_,d,f,v,t=e
        if d=='-' and t.get('input','')[:10]=='0x6a761202' and (t['to'] or '') in SA:
            T=sum(pb.values());S2=sum(x[1] for x in pool);n2=collections.Counter()
            for a,x in pool:n2[a]+=x
            for p in P: B.setdefault((t['to'],p),[]).append((b,pb[p]/T if T else 0,n2[p]/S2 if S2 else 0,T))
        if d=='+':
            g=f if not(f in P and passed(b,v)) else 'passed';pb[g]+=v;pool.append([g,v])
        else:
            T=sum(pb.values());k=max(0,1-v/T) if T else 0
            for a in pb:pb[a]*=k
            left=v
            while pool and left>1e-15:
                u=min(left,pool[-1][1]);pool[-1][1]-=u;left-=u
                if pool[-1][1]<=1e-15:pool.pop()
    for s,p,v in L:
        et=[(e[0],round(e[5],3),'passed' if passed(e[0],e[5]) else 'apart') for e in E if e[3]=='+' and e[4]==p];tk=collections.Counter()
        for t in K:
            if t['from']==p and t['to']==o: tk[t['tokenSymbol'][:9]]+=int(t['value'])/10**int(t['tokenDecimal'] or 0)
        R=B.get((s,p),[]);ok=[r for r in R if r[1]>.5 and r[2]>.5]
        print('  ',s[2:10],p[2:10],round(v/1e3),'k | ETH given',et[:6],len(et),'| tokens',[(k,round(x,1)) for k,x in tk.most_common(3)],'| runs',len(R),'PASS at' if ok else 'FAIL best',[tuple(round(y,2) for y in r) for r in (ok[:1] or sorted(R,key=lambda r:-min(r[1],r[2]))[:1])],flush=True)
print('ADONE')
