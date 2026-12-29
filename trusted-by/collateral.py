import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from node import *
from unpng import read
B=26732540
h=re.search(r'\\n\d+\\t([0-9a-f]+)',read('/tmp/w9/rain.png').decode()).group(1);L=['0x'+h[i:i+40] for i in range(0,len(h),40)];print(len(L))
C='0x2a6070558151d47410ce9e72f8a3483946e5cf35';U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';T='0xdac17f958d2ee523a2206206994597c13d831ec7'
P=lambda a:'0'*24+a[2:]
bu=multi([(U,sel('balanceOf(address)')+P(a)) for a in L],B);bt=multi([(T,sel('balanceOf(address)')+P(a)) for a in L],B)
f=multi([(a,sel('factory()')) for a in L],B);th=multi([(a,sel('adminThreshold()')) for a in L],B)
import collections
i=lambda x:int.from_bytes(x[1][:32],'big') if x[0] and x[1] else 0
fac=collections.Counter(adr(x) for x in f);print(fac)
for g in fac:
    if g:
        r=multi([(g,sel('coordinator()'))],B)[0];print(g,'coordinator',adr(r))
S=sorted(((i(a)+i(b),l,i(a),i(b),i(t)) for l,a,b,t in zip(L,bu,bt,th)),reverse=True)
print('total USDC',sum(i(x) for x in bu)/1e6,'USDT',sum(i(x) for x in bt)/1e6,'over $1',sum(s[0]>1e6 for s in S),'thresholds',collections.Counter(s[4] for s in S if s[0]>1e6))
for s in S[:8]:print(s)
top=S[0][1]
for k in range(8):print(k,rpc('eth_getStorageAt',[top,hex(k),hex(B)]))
