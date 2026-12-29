"""RUGME 0x00ff3380 after its rug: refunds run without a signature, and nothing reopens the signed path."""
from cards import *
R='0x00ff33802cb62bf8fa7ee8c5ba61e6d8f5477382';WE='0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
b_=lambda t,h,o=None:int(ec(t,'0x'+cd('balanceOf(address)',['address'],[h]).hex()),16)
print('block',B,'WETH left',b_(WE,R)/1e18)
for h in ('0xd7d6dd1c9de5712def04f1f6d40f9f16d0c3ba2f','0x050faaabbfec84661334683998632a209f09b6bf','0x81077dea57decabfbbeb8648adca22d42d106c8c'):
    r=ec(h,'0x00000000',{h:{'code':seq([(R,cd('refund()',[],[]))],(WE,cd('balanceOf(address)',['address'],[h])))}})
    print(h,'holds',b_(R,h)/1e18,'direct refund()',ec(R,'0x'+sel('refund()'),None,h),'pays WETH',(int(r,16)-b_(WE,h))/1e18 if r[:3]!='ERR' else r)
o='0xfaded72464d6e76e37300b467673b36ecc4d2ccf'
print('rug again',ec(R,'0x'+cd('rug(bytes)',['bytes'],[b'\1'*65]).hex(),None,o));print('initialize again',ec(R,'0x'+sel('initialize()'),None,o))
# after everything the owner can call, the contract is still rugged and a holder is still paid
h='0xd7d6dd1c9de5712def04f1f6d40f9f16d0c3ba2f'
z=ec(o,'0x00000000',{o:{'code':seq([(R,cd('collectTradingFees()',[],[])),(R,cd('setOwner(address)',['address'],[h]))],(R,cd('rugged()',[],[])))}});print('rugged after the owner calls all it can:',z[-1:] if z[:3]!='ERR' else z)
c=rpc('eth_getCode',[R,hex(B)])[2:]
import re
bs=bytes.fromhex(c);i=0;ops=[]
while i<len(bs)-53:
    x=bs[i];ops.append(x);i+=x-0x5e if 0x60<=x<=0x7f else 1
print('DELEGATECALL',ops.count(0xf4),'CALLCODE',ops.count(0xf2),'SELFDESTRUCT',ops.count(0xff))
