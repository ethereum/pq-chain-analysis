import sys;sys.path.insert(0,'/tmp/w14/apos')
from lib import *
import json
O={}
for p in('/tmp/w14/pay/b/out.json','/tmp/w14/pay/out.json'): O.update(json.load(open(p)))
C=json.load(open('/tmp/w14/cset.json'));A={C[k]['a']:k for k in O if 'staked-eth' not in k};L=list(A)
B_=mc([(MC,cd('getEthBalance(address)',('address',),(a,))) for a in L]);n=0
for a,b in zip(L,B_):
    d=json.load(open(f'/tmp/w14/pay/{a}.json'));s=v=0
    for t in d['tx']+d['int']:
        if t.get('isError')=='1' or int(t['blockNumber'])>26738500: continue
        x=int(t['value']);v+=x*((t['to']==a)|(t['from']==a));s+=x*((t['to']==a)-(t['from']==a))
    g=(s-I(b))/1e18
    if abs(g)>max(5,.002*v/1e18): n+=1;print(A[a][:34],O[A[a]]['w'],'gap',round(g,1),'moved',round(v/1e18),'bal',round(I(b)/1e18,1))
print('wallets',len(L),'gaps',n)
