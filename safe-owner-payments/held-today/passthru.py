# for each payment by an owner: what reached that owner in the week before from accounts that aren't the owners'
import sys,json,os,collections;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/trust/pay','/tmp/w14/pay','/tmp/w14/fl','/tmp/w14/apos']
import es,rheld as Q,held as H
from lib import *
for F in('/tmp/w14/sf/llama21.json','/tmp/w14/nws/pr.json'):
    for t_,v_ in json.load(open(F)).items():
        p_=v_[0] if isinstance(v_,list) else v_
        if p_ and t_.lower() not in H.PX: H.PX[t_.lower()]=p_
def val(z): return int(z['value'])/10**int(z.get('tokenDecimal') or 18)*H.px(z['contractAddress'] if 'tokenSymbol' in z else 'ETH')
def lst(a):
    f=f'/tmp/w14/pay/{a}.json'
    if not os.path.exists(f): json.dump({k:es.allp(q,a) for k,q in(('tok','tokentx'),('int','txlistinternal'),('tx','txlist'))},open(f,'w'))
    return json.load(open(f))
def inf(p):
    if p not in Q.NN: Q.NN[p]=[len(rr('eth_getCode',[p,B]) or '0x')//2-1,int(rr('eth_getTransactionCount',[p,B]),16)]
    return Q.NN[p]
for x in sys.argv[1:]:
    n=[k for k in Q.CS if x in k and '-owner-ecdsa' in k][0];G={};o=H.replay
    def rp(a,d,t,m,B=26738500,upto=None): G.update(a=a,d=d,t=set(t));return o(a,d,t,m,B,upto)
    H.replay=rp;Q.run(n);H.replay=o;a,d=G['a'],G['d'];T=G['t'];own=set(Q.OW.get(a,[]))|set(Q.FM.get(a,{}))
    print('==',n,'owners',[p[:10] for p in own]);P=collections.defaultdict(list)
    for k in d:
        for z in d[k]:
            if z['to']==a and z['from'] in T and val(z)>20000 and z['from']!=a: P[z['from']].append((int(z['blockNumber']),z.get('tokenSymbol','ETH'),round(val(z)),z['hash']))
    for p,L in P.items():
        if inf(p)[1]>20000: print(' payer',p,'busy, skipped',sum(q[2] for q in L));continue
        L.sort();print(' payer',p,'owner' if p in own else 'tied','payments',len(L),'total',sum(q[2] for q in L),L[0][0],L[-1][0]);w=lst(p);seen=set()
        for k in w:
            for z in w[k]:
                b=int(z['blockNumber'])
                if z['to']!=p or z['from'] in T|{a,p} or val(z)<20000: continue
                hit=[q for q in L if q[0]-50400<=b<=q[0]]
                if not hit: continue
                c,nn=inf(z['from'])
                seen.add((b,z['from'],c,nn,z.get('tokenSymbol','ETH')[:10],round(val(z)),z['hash'][:12],hit[0][0]))
        for s in sorted(seen): print('    ',*s)
        for q in L: print('       pays',*q[:3],q[3][:12])
