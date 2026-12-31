# for single-owner Safes: private accounts whose tokens passed through the owner into the Safe, and their share of the owner's ETH at each run (proportional and newest-first)
import sys,collections,json;sys.path.insert(0,'/tmp/w14/fl');sys.path.insert(0,'/tmp/w14/apos')
from es import allp
from lib import *
LL=json.load(open('/tmp/w14/sf/llama21.json'));PR=json.load(open('/tmp/w14/nws/pr.json'));WK=50400
def pr(c): return (LL.get(c.lower()) or PR.get(c.lower()) or [0])[0] or 0
def ledger(o,upto):
    X=allp('txlist',o);Y=allp('txlistinternal',o);E=[]
    for i,t in enumerate(X):
        b=int(t['blockNumber']);ix=int(t['transactionIndex']);f=t['from'];v=int(t['value'])/1e18 if t['isError']=='0' else 0
        if f==o: E.append((b,ix,1,'-',None,v+int(t['gasUsed'])*int(t['gasPrice'])/1e18,t))
        elif v: E.append((b,ix,0,'+',f,v,t))
    H={t['hash']:int(t['transactionIndex']) for t in X}
    for t in Y:
        v=int(t['value'])/1e18
        if v and t['isError']=='0': E.append((int(t['blockNumber']),H.get(t['hash'],999),2,'+' if (t['to'] or '')==o else '-',t['from'] if (t['to'] or '')==o else None,v,t))
    E.sort(key=lambda e:e[:3]);return E,X
for s0 in sys.argv[1:]:
  s,*DV=s0.split(':');ALLO=DV[1:] if len(DV)>1 else None;dest=DV[0] if DV and DV[0] else s
  OW=ALLO or None
  for o1 in (OW or [x.lower() for x in decode(['address[]'],mc([(s,sel('getOwners()'))])[0])[0]]):
    o=[o1] #[x.lower() for x in decode(['address[]'],mc([(s,sel('getOwners()'))])[0])[0]];o=o[0]
    o=o1;s=dest;print('==',s0[:12],'owner',o,flush=True)
    K=allp('tokentx',o);E,X=ledger(o,0)
    pay=[];ins=[]
    for t in K:
        v=int(t['value'])/10**int(t['tokenDecimal'] or 0)*pr(t['contractAddress']);b=int(t['blockNumber'])
        if v<1000: continue
        if t['from']==o and t['to']==s: pay.append((b,v))
        elif t['to']==o and t['from']!=s: ins.append([b,v,t['from'],t['tokenSymbol'][:8]])
    for e in E:
        v=e[5]*1533
        if v<1000: continue
        t=e[6]
        if e[3]=='-' and (t['to'] or '')==s and t['from']==o: pay.append((e[0],int(t['value'])/1e18*1533))
        elif e[3]=='+' and e[4]!=s: ins.append([e[0],v,e[4],'ETH'])
    ks=sorted({i[2] for i in ins});cs={k:(rr('eth_getCode',[k,hex(26738500)]) or '0x') for k in ks};pl={k for k,c in cs.items() if c=='0x' or c.startswith('0xef01')}
    ins=[i for i in ins if i[2] in pl];ins.sort();used=[0]*len(ins);P=collections.Counter();B=collections.defaultdict(list)
    for b,v in sorted(pay):
        left=v
        for i,(bb,vv,f,sy) in enumerate(ins):
            if b-WK<=bb<=b and used[i]<vv and left>0: u=min(vv-used[i],left);used[i]+=u;left-=u;P[f]+=u;B[f].append((bb,round(u/1e3)))
    print(' paid in',round(sum(v for _,v in pay)/1e6,2),'M; passed through from private accounts',round(sum(P.values())/1e6,2),'M');runs=[]
    pool=[];pb=collections.Counter();first=None;R={}
    for e in E:
        b,_,_,d,f,v,t=e
        if d=='-' and t.get('input','')[:10]=='0x6a761202' and t['to']==s:
            T=sum(pb.values());S2=sum(x[1] for x in pool);n2=collections.Counter()
            for a,x in pool: n2[a]+=x
            R[b]=(T,{a:(pb[a]/T if T else 0,n2[a]/S2 if S2 else 0) for a in P})
        if d=='+': pb[f]+=v;pool.append([f,v])
        else:
            T=sum(pb.values());k=max(0,1-v/T) if T else 0
            for a in pb: pb[a]*=k
            left=v
            while pool and left>1e-15:
                u=min(left,pool[-1][1]);pool[-1][1]-=u;left-=u
                if pool[-1][1]<=1e-15: pool.pop()
    for a,v in P.most_common(12):
        q_=[b for b in R if b>min(x for x,_ in B[a])]or[0];g=[(b,)+R[b][1][a]+(R[b][0],) for b in R if R[b][1][a][0]>0]
        best=max(g,key=lambda z:min(z[1],z[2])) if g else None
        print('  ',a,round(v/1e3),'k nonce',int(rr('eth_getTransactionCount',[a,hex(26738500)]),16),'| first run after its ETH:',g[0] if g else 'none','| best run',best,flush=True)
    print(' runs',len(R))
