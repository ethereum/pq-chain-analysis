import re,sys
from eth_utils import keccak
from eth_abi import encode
s=open('/tmp/ron4.py').read();exec(s[s.index('import json'):s.index('def S(b)')])
st=lambda t,sl,b:int(r('eth_getStorageAt',[t,sl,hex(b)]),16)
# he held 99.68372935397963 WETH after block 10314906 and 92.4 after 9178973; he sent 42,124 USDC at 10625358
SL={}
for n,b,want in(('WETH',10314910,99683729353979630000),('USDC',10625357,42124055449)):
    for i in range(0,12):
        k='0x'+keccak(encode(['address','uint256'],[w,i])).hex();v=st(TK[n],k,b);print(n,'slot',i,v,flush=True)
        if v>=want*999//1000 and v: SL[n]=k;break
for n,k in SL.items():
    for b in (10423758,10520000,10624217,10625357,10113342,10314866,10314941,10314942): print(n,b,st(TK[n],k,b)/(1e18 if n=='WETH' else 1e6),flush=True)
print('R7DONE')
