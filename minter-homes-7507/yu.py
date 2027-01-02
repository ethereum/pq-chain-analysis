import sys,time
sys.path.insert(0,'../sgb')
from ext import es as E0
from lib7 import *
import lib7
from home10 import cd as CD
lib7.B=hex(26740000);C=lambda s,*v:bytes.fromhex(CD(s,*v)[2:])
def es(*a,**k):
    for i in range(6):
        r=E0(*a,**k)
        if not(isinstance(r,str) and 'rate' in r): return r
        time.sleep(1.5)
Y='0xe868084cf08f3c3db11f4b73a95473762d9463f7'
r=mc([(Y,C(x+'()')) for x in('factory','stabilityPoolAddress','borrowerOperationsAddress','gasPool')]);A_=[ad(x) for x in r];print(A_)
F=A_[0]
l=es(1,module='logs',action='getLogs',address=F,fromBlock=0,toBlock=26740000,page=1,offset=200)
c=set()
for x in l:
    print(int(x['blockNumber'],16),x['topics'][0][:12],[t[-40:] for t in x['topics'][1:]],x['data'][:200])
    import re
    for w in [x['data'][2:][i:i+64] for i in range(0,len(x['data'])-2,64)]+[t[2:] for t in x['topics'][1:]]:
        if w.startswith('0'*24) and int(w,16)>2**100: c.add('0x'+w[-40:])
c=sorted(c);q=mc([(Y,C('psm(address)',a)) for a in c]+[(Y,C('troveManager(address)',a)) for a in c])
U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';T='0xdac17f958d2ee523a2206206994597c13d831ec7'
for i,a in enumerate(c):
    p,t=nu(q[i]),nu(q[len(c)+i]);b=mc([(U,C('balanceOf(address)',a)),(T,C('balanceOf(address)',a)),(Y,C('balanceOf(address)',a))]);print(a,'psm',p,'tm',t,[nu(x) for x in b])
