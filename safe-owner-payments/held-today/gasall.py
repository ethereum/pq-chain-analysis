# beea's gas.py for every plain owner of a wallet (also former ones): funders with more than half of an owner's ETH at a run, in both accountings
import sys,json,os,collections;sys.path[:0]=['/tmp/w14/apos','/tmp/w14/fl']
import es
from lib import *
def owners(a):
    O=json.load(open('/tmp/w14/pay/c_own.json'));O.update(json.load(open('/tmp/w14/pay/b/c_own.json')));Fm=json.load(open('/tmp/w14/pay/c_former.json'));return list(dict.fromkeys(list(O.get(a,[]))+list(Fm.get(a,{}))))
def gas(o,a):
    E=[]
    for act in('txlist','txlistinternal'):
        try: L=es.allp(act,o)
        except SystemExit as x: print('  ',o[:10],x);return None
        for z in L:
            E.append(((int(z['blockNumber']),int(z.get('transactionIndex') or 0)),act,z['hash'],z['from'],z['to'],0 if z.get('isError')=='1' else int(z['value'] or 0)/1e18,int(z['gasUsed'])*int(z['gasPrice'])/1e18 if act=='txlist' and z['from']==o else 0,z.get('traceId','')))
    E=sorted(set(E));P=collections.Counter();S=[];C=collections.Counter();runs=0;ex={}
    for k,act,h,f,t,v,g,_ in E:
        if t==a and f==o and act=='txlist':
            runs+=1;tp=sum(P.values());L=collections.Counter()
            for p,q in S: L[p]+=q
            tl=sum(L.values())
            if tp>1e-9 and tl>1e-9:
                for p in P:
                    if P[p]/tp>.5 and L[p]/tl>.5: C[p]+=1;ex.setdefault(p,(k[0],h,round(tp,3),round(P[p]/tp,2),round(L[p]/tl,2)))
        out=(v if f==o and t!=o else 0)+g
        if out>0:
            T=sum(P.values())
            if T>0:
                r=max(0,1-out/T)
                for p in P: P[p]*=r
            x=out
            while x>1e-12 and S:
                u=min(x,S[-1][1]);S[-1][1]-=u;x-=u
                if S[-1][1]<1e-12: S.pop()
        if t==o and f!=o and v>0: P[f]+=v;S.append([f,v])
    return runs,C,ex,len(E)
if __name__=='__main__':
    for a in sys.argv[1:]:
        print('==',a)
        for o in owners(a):
            if int(rr('eth_getTransactionCount',[o,B]),16)==0 and len(rr('eth_getCode',[o,B]) or '0x')<4: continue
            r=gas(o,a)
            if r: print('  owner',o[:10],'events',r[3],'runs',r[0],[(p,c,r[2][p]) for p,c in r[1].most_common(4)],flush=True)
