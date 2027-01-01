from lib import *
import json
D=json.load(open('ded.json'));N=json.load(open('nft.json'));S=json.load(open('S.json'));O={}
def add(s,k,t,v,**x): O.setdefault(s,[]).append(dict(k=k,t=t,v=v,**x))
for s,l in D.items():
    for x in l:
        if x['k'].startswith('aave4'):
            b=mc([(x['c'],cd('getReserve(uint256)',['uint256'],[x['r']]))])[0];w=[b[i:i+32].hex() for i in range(0,len(b),32)] if b else []
            a=['0x'+y[24:] for y in w if y[:24]=='0'*24 and int(y,16)>2**80];add(s,x['k'],a[0] if a else None,x['v'],c=x['c'])
# uniswap4
PM='0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e';SV='0x7ffe42c4a5deea5b0fec41c94c136cf115597227'
for s,l in N.items():
    ids=[int(i) for i in (l.get(PM) or [0,[]])[1]]
    for i in ids:
        r=mc([(PM,cd('getPoolAndPositionInfo(uint256)',['uint256'],[i])),(PM,cd('getPositionLiquidity(uint256)',['uint256'],[i]))])
        L=I(r[1])
        if not r[0] or not L: continue
        c0,c1,fee,ts,hk,info=decode(['address','address','uint24','int24','address','uint256'],r[0]);pid=keccak(encode(['address','address','uint24','int24','address'],[c0,c1,fee,ts,hk]))
        sq=I(mc([(SV,sel('getSlot0(bytes32)')+pid)])[0])/2**96;sg=lambda v:v-2**24 if v>>23 else v;hi=sg(info>>32&0xffffff);lo=sg(info>>8&0xffffff);a=1.0001**(lo/2);b=1.0001**(hi/2)
        if lo<-887272 or hi>887272 or not sq: print('odd',s,i,lo,hi,sq);continue
        p=min(max(sq,a),b);add(s,'uniswap4',c0,int(L*(1/p-1/b)),id=i);add(s,'uniswap4',c1,int(L*(p-a)),id=i)
FN='0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d'
for s,l in N.items():
    if l.get(FN): add(s,'fluid',None,0,n=len(l[FN][1]))
for x,fn in(('0x1a0fc0b843afd9140267d25d4e575cb37a838013','x'),): pass
json.dump(O,open('more.json','w'))
for s,l in O.items():
    for x in l: print(s[2:10],x)
