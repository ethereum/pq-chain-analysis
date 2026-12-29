import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from node import *
from unpng import read
B=26732540;MOD='0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
K=set()
for f in('am1','am2'):
    for l in read(f'/tmp/w9/{f}.png').decode().split('\n'):
        m=re.search(r'\\n(?:\d+\\t)?([0-9a-f]{120,})',l)
        if m:
            h=m.group(1)
            for i in range(0,len(h)-119,120):K.add(h[i:i+120])
K=sorted(K);P=lambda x:'0'*24+x
print('triples',len(K),'safes',len({k[:40] for k in K}))
S=sorted({k[:40] for k in K})
en=dict(zip(S,multi([('0x'+s,sel('isModuleEnabled(address)')+P(MOD[2:])) for s in S],B)))
al=multi([(MOD,sel('getTokenAllowance(address,address,address)')+P(k[:40])+P(k[40:80])+P(k[80:])) for k in K],B)
de=multi([(MOD,sel('delegates(address,uint48)')+P(k[:40])+hex(int(k[40:80],16)&(2**48-1))[2:].zfill(64)) for k in K],B)
bal=multi([((M,sel('getEthBalance(address)')+P(k[:40])) if int(k[80:],16)==0 else ('0x'+k[80:],sel('balanceOf(address)')+P(k[:40]))) for k in K],B)
dl=sorted({k[40:80] for k in K});cd=codes(['0x'+d for d in dl],B)
T=json.load(open('/home/user/w6115/tools/tokens.json'))['tokens'];sy={t['address'].lower()[2:]:t['symbol'] for t in T};sy['0'*40]='ETH'
D={'USDT':6,'USDC':6,'WBTC':8,'cbBTC':8,'LBTC':8,'syrupUSDC':6,'syrupUSDT':6,'EURC':6,'PYUSD':6,'USDG':6}
px={'ETH':1800,'WETH':1800,'stETH':1800,'wstETH':2200,'weETH':1950,'rETH':2000,'WBTC':65000,'cbBTC':65000,'LBTC':65000,'tBTC':65000,'LINK':9,'AAVE':90,'UNI':4,'COMP':20,'MKR':1300,'LDO':.4,'CRV':.3,'SKY':.06}
R=[];now=1;live=0
import collections
for k,a,d,x in zip(K,al,de,bal):
    s,g,t=k[:40],k[40:80],k[80:]
    if not(en[s][0] and en[s][1] and int.from_bytes(en[s][1],'big')==1):continue
    if not(d[0] and d[1][12:32].hex()==g):continue
    amt,spent=int.from_bytes(a[1][:32],'big'),int.from_bytes(a[1][32:64],'big');b=int.from_bytes(x[1][:32],'big') if x[0] and len(x[1])>=32 else 0
    left=max(0,amt-spent)
    if left==0 or b==0:continue
    live+=1
    q=sy.get(t);v=min(left,b)
    size,first=cd['0x'+g];kind='eoa' if size==0 else 'deleg' if first[:3]==b'\xef\x01\x00' else 'code'
    if q:R.append((v/10**D.get(q,18)*px.get(q,1),'0x'+s,'0x'+g,q,round(v/10**D.get(q,18),2),kind))
    else:R.append((0,'0x'+s,'0x'+g,'0x'+t,v,kind))
R.sort(reverse=True)
print('module enabled safes',sum(1 for s in S if en[s][0] and en[s][1] and int.from_bytes(en[s][1],'big')==1),'live allowances',live,'priced',sum(r[0]>0 for r in R),'USD',round(sum(r[0] for r in R)),collections.Counter(r[5] for r in R),'USD with key delegates',round(sum(r[0] for r in R if r[5]!='code')))
for r in R[:25]:print(round(r[0]),*r[1:])
json.dump(R,open('/tmp/w9/allow.json','w'))
