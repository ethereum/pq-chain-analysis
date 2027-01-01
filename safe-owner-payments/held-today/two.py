# 40e93a52 and 7dc3b586: a paying Safe under the same owners whose own money passes in part (census 8269811141)
import sys;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/trust/pay','/tmp/w14/pay','/tmp/w14/apos','/tmp/w14/fl']
import json,os,rheld as Q,held as H,es
from lib import *
def lst(a):
    f=f'/tmp/w14/pay/{a}.json'
    if not os.path.exists(f): json.dump({k:es.allp(q,a) for k,q in(('tok','tokentx'),('int','txlistinternal'),('tx','txlist'))},open(f,'w'))
    return json.load(open(f))
def own(a):
    y=mc([(a,bytes.fromhex('a0e67e2b'))])[0];return {z.lower() for z in decode(['address[]'],y)[0]}
def val(z): return int(z['value'])/10**int(z.get('tokenDecimal') or 18)*H.px(z['contractAddress'] if 'tokenSymbol' in z else 'ETH')
def go(name,a,p,extra=()):
    d=lst(a);x=lst(p);print(name,'rows',sum(map(len,d.values())),sum(map(len,x.values())),flush=True)
    for L in(d,x): Q.codes(list({z[w] for k in L for z in L[k] for w in('from','to') if val(z)>1000}))
    for nm,L,ad in(('wallet',d,a),('payer',x,p)):
        import collections
        U=collections.Counter(z['tokenSymbol'][:12]+' '+z['contractAddress'][:10] for z in L['tok'] if not H.PX.get(z['contractAddress']));print('  unpriced',nm,U.most_common(8))
    oa,op=own(a),own(p);ti=oa|op;al={z['from'] for k in x for z in x[k]};ti|={q for q in al if q[:10] in extra}
    pay=sorted({(int(z['blockNumber']),z['hash']) for k in d for z in d[k] if z['from']==p and z['to']==a and val(z)>1000});print(' payments',len(pay),'shared',len(oa&op))
    step=max(1,len(pay)//60);last=0
    for i,(b,h) in enumerate(pay):
        if i%step==0:
            s=[H.replay(p,x,ti,m,b,h).mix() or 0 for m in('prop','lifo')];last=min(s)
            if i<6 or i%(10*step)==0: print('  ',b,h[:10],[round(q,3) for q in s],flush=True)
        H.SH[(p,h)]=last
    S=H.replay(p,x,ti,'prop',pay[-1][0],pay[-1][1]);print('  payer OT',[(k[:10],round(w)) for k,w in S.ot.most_common(6)],{t[:8]:(round(sum(l[0] for l in L)*H.px(t)),round(sum(l[0]*l[1] for l in L)/max(1e-9,sum(l[0] for l in L)),2)) for t,L in S.h.items() if sum(l[0] for l in L)*H.px(t)>1e5})
    for m in('prop','lifo','own'):
        S=H.replay(a,d,oa|{p}|{q for q in {z['from'] for k in d for z in d[k]} if q[:10] in extra},m)
        v=sum(l[0]*H.px(t) for t,L in S.h.items() for l in L);print(' ',m,'owners share',S.mix(),'ledger',round(v),'OT',[(k[:10],round(w)) for k,w in S.ot.most_common(4)],flush=True)
CARDS={'40e93a52':('0xd164a2e919ba9e3e51efde85ceba29dc2aa21781',()),'7dc3b586':('0x7be29fddb841584468fd5dc15bb7ab0b45a2bf4f',('0x0eab74d4',))}
H.PX['0x2d62109243b87c4ba3ee7ba1d91b0dd0a074d7b1']=H.PX['0xa1290d69c65a6fe4df752f95823fae25cb99e5a7']
for F in('/tmp/w14/sf/llama21.json','/tmp/w14/nws/pr.json'):
    for t_,v_ in json.load(open(F)).items():
        p_=v_[0] if isinstance(v_,list) else v_
        if p_ and t_.lower() not in H.PX: H.PX[t_.lower()]=p_
import glob,re
for k,(p,e) in CARDS.items():
    f=[g for g in glob.glob(f'/home/user/wfu/*/*{k}*owner-ecdsa*')][0];a=re.search(r'address: ["\']?(0x\w{40})',open(f).read())[1].lower()
    try: go(k,a,p,e)
    except SystemExit as x: print(k,'STOP',x)
print('END')
