# share of one payment that is the tied side's, at an account on the way: both accountings
import sys,json,os;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/trust/pay','/tmp/w14/pay','/tmp/w14/fl','/tmp/w14/apos']
import es,rheld as Q,held as H
from lib import *
def lst(a):
    f=f'/tmp/w14/pay/{a}.json'
    if not os.path.exists(f): json.dump({k:es.allp(q,a) for k,q in(('tok','tokentx'),('int','txlistinternal'),('tx','txlist'))},open(f,'w'))
    return json.load(open(f))
def val(z): return int(z['value'])/10**int(z.get('tokenDecimal') or 18)*H.px(z['contractAddress'] if 'tokenSymbol' in z else 'ETH')
def share(a,tied,h):
    d=lst(a);Q.codes(list({z[w] for k in d for z in d[k] for w in('from','to') if val(z)>1000}));out=[]
    z=max((z for k in d for z in d[k] if z['hash']==h and z['from']==a),key=val);t=z['contractAddress'] if 'tokenSymbol' in z else 'ETH';q=int(z['value'])/10**int(z.get('tokenDecimal') or 18)
    for m in('prop','lifo'):
        S=H.replay(a,d,tied,m,26738500,h);x,y=S.take(S.h[t],q);out.append(y/x if x else None)
    return z['blockNumber'],z.get('tokenSymbol','ETH'),round(q),z['to'],[None if s is None else round(s,3) for s in out]
if __name__=='__main__':
    K='0x700479d9abe9ac4bf13b7682a32f87f65836648b';F4='0x4911fd008a5c5788c72d84a71d3d602117c1e17d';A='0x79710df1525dc71a8fb83959c230250da5979ac7'
    O={'0xba3698e85aa8b607defd82f15721352591fff559','0x9786fb602bffe86864ae5f8c1aa918c6659f1449','0x5e76bf6bc737456f1270e507bd59247ab652726c'};T=O|{K}
    print('owners',[x[:10] for x in Q.OW.get(A,[])],Q.FM.get(A))
    M={'0x73a3a3e88ad35632cfae2d7ae8f0b9b1a3264452':None,'0x410656c2bdbaa99086c16e938fdbae89677d7f42':None,'0x0d51cc64a6a076519cfa9afadd250e9273812a03':None}
    for m in M:
        d=lst(m);print('==',m,{k:len(v) for k,v in d.items()})
        for k in d:
            for z in d[k]:
                if val(z)>100000: print('  ',z['blockNumber'],z['hash'][:12],z['from'][:10],z['to'][:10],z.get('tokenSymbol','ETH')[:8],round(val(z)))
        for k in d:
            for z in d[k]:
                if z['from']==m and val(z)>300000: print('  share',share(m,T,z['hash']))
    for k,L in lst(A).items():
        for z in L:
            if z['from']==F4 and val(z)>100000: print('F4 pays',share(F4,T|set(M),z['hash']))
