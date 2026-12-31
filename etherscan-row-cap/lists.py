import sys,json,collections;sys.path.insert(0,'/tmp/w14/fl');sys.path.insert(0,'/tmp/w14/apos')
from es import q
import lib;from lib import *
def full(act,a,e,**x):
    out=[];sb=0;seen=set()
    while 1:
        r=q(module='account',action=act,address=a,startblock=sb,endblock=e,page=1,offset=1000,sort='asc');new=[t for t in r if str(t) not in seen];out+=new;seen|={str(t) for t in new}
        if not r: return out
        nb=int(r[-1]['blockNumber']);sb=nb if len(r)>=900 and nb>sb else nb+1
W='0x3a7dc718';import subprocess,re
def ad(p,d='fixed'): return re.search(p+'[0-9a-f]{32}',subprocess.run(f"git -C /home/user/workspace/repo grep -hoE '{p}[0-9a-f]{{32}}' origin/main -- {d} | head -1",shell=True,capture_output=True,text=True).stdout)[0]
a=ad(W);L=full('token1155tx',a,26438999);print('wrapper',a,len(L),collections.Counter((t['contractAddress'][:10],t['tokenName'][:20],t['to'].lower()==a) for t in L).most_common(8));
for c in {t['contractAddress'] for t in L}: print('  ids received',c[:10],len({t['tokenID'] for t in L if t['contractAddress']==c and t['to'].lower()==a}))
E='0x0fa75c2c49d7db7ed62c5fb70bf78ba614ae6a89';L=full('tokentx',E,26638000);T={t['contractAddress']:(t['tokenSymbol'][:12],int(t['tokenDecimal'] or 0)) for t in L if t['to'].lower()==E};lib.B=hex(26638000)
R=mc([(t,cd('balanceOf(address)',('address',),(E,))) for t in T]);print('escrow',len(L),'tokens',len(T),[(T[t],round(I(r)/10**T[t][1],4)) for t,r in zip(T,R) if r and I(r)][:30])
C=ad('0xaada05bd','findings');n=0;ow=set();p=0;fb=0
while 1:
    r=q(module='logs',action='getLogs',address='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',fromBlock=fb,toBlock=26600000,topic0='0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925',topic0_2_opr='and',topic2='0x'+C[2:].rjust(64,'0'),page=1,offset=1000)
    if not r: break
    ow|={'0x'+l['topics'][1][-40:] for l in r};n+=len(r);nb=int(r[-1]['blockNumber'],16);print('  logs',len(r),nb);fb=nb+1
print('circle',C,'approval logs',n,'owners',len(ow))
U=sorted(ow);lib.B=hex(26600000);USD='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
al=mc([(USD,cd('allowance(address,address)',('address','address'),(u,C))) for u in U]);z=[(u,I(r)) for u,r in zip(U,al) if r and I(r)];b=mc([(USD,cd('balanceOf(address)',('address',),(u,))) for u,_ in z]);print('non-zero',len(z),'with USDC covered',[(u[:10],v/1e6,I(r)/1e6) for (u,v),r in zip(z,b) if I(r)])
