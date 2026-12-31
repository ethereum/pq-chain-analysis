# which Safes have a payer that funded a busy signer in a transaction the first-1,000 list missed, before that signer last ran the Safe
import sys;sys.path.insert(0,'/tmp/w14/fl');import os;os.chdir('/tmp/w14/fl')
from es import allp
from an import *
TX=json.load(open('fund.json'));FU=json.load(open('fundfull.json'));L3=json.load(open('l3.json'))
for s in R:
    ow=set(O[s])|set((L3.get(s) or {}).get('former',{}))
    pay={a:x[0]-x[1] for a,x in F[s].items() if a not in O[s] and kind(a)!='c' and int(a,16) and x[0]-x[1]>1};T=sum(x[0]-x[1] for x in F[s].values() if x[0]>x[1])
    H=[]
    for o in ow:
        if o not in FU: continue
        old={y[1] for y in TX[o]};had={y[2] for y in TX[o]}
        for b,h,fr,v in FU[o]['x']:
            if h not in old and fr in pay and pay[fr]>.005*max(T,1): H.append((fr,o,b,h,v/1e18,fr in had))
    if not H: continue
    X=allp('txlist',s)
    for fr,o in sorted({(x[0],x[1]) for x in H}):
        run=max([int(t['blockNumber']) for t in X if t['to']==s and t['from']==o and t['input'][:10]=='0x6a761202' and t['isError']=='0'] or [0])
        Z=[x for x in H if x[0]==fr and x[1]==o and x[2]<run]
        if Z: print(s,R[s][1] or 'open',R[s][4][:5],'payer',fr,round(pay[fr]/1e3),'k of',round(T/1e3),'k signer',o,'ran',run,'missed fundings',len(Z),'ETH',round(sum(z[4] for z in Z),3),'known before',Z[0][5],flush=True)
print('EVDONE')
