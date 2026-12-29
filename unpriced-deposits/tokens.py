import sys,json;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/trust')
from cards import *
from eth_abi import decode
B=26738500
def c1(to,sig,ty=(),va=()):
    r=multi([(to,('0x'+cd(sig,list(ty),list(va)).hex())[2:])],B)[0];return r[1] if r[0] else None
def many(cs):
    o=[]
    for i in range(0,len(cs),200):o+=multi([(t,cd(s,list(ty),list(v)).hex()) for t,s,ty,v in cs[i:i+200]],B)
    return [x[1] if x[0] else None for x in o]
P={'v3core':('0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2','0x54586be62e3c3580375ae3723c145253060ca0c2'),'v3prime':('0x4e033931ad43597d96d6bcc25c280717730b58b1','0xe3c061981870c0c7b1f3c4f4bb36b95f1f260be6'),'v3etherfi':('0x0aa97c284e98396202b6a04024f5e2c65026f3c0','0x43b64f28a678944e0655404b0b98e443851cc34f'),'v2':('0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9','0xa50ba011c48153de246e5192c8f9258a2ba79ca9'),'spark':('0xc13e21b648a5ee794902342038ff3adab66be987','0x8105f69d9c41644c6a0803fda7d03aa70996cfd9')}
T=[]
for n,(p,o) in P.items():
    r=c1(p,'getReservesList()')
    if not r:print(n,'none');continue
    L=decode(['address[]'],r)[0]
    rd=many([(p,'getReserveData(address)',['address'],[a]) for a in L]);pr=many([(o,'getAssetPrice(address)',['address'],[a]) for a in L])
    k=7 if n=='v2' else 8
    at=['0x'+x[32*k+12:32*k+32].hex() for x in rd];sy=many([(a,'symbol()',(),()) for a in at]);de=many([(a,'decimals()',(),()) for a in at]);su=many([(a,'totalSupply()',(),()) for a in at])
    eth=int.from_bytes(c1('0x54586be62e3c3580375ae3723c145253060ca0c2','getAssetPrice(address)',['address'],['0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2']),'big')/1e8
    for a,u,q,s,d,t in zip(at,L,pr,sy,de,su):
        pu=int.from_bytes(q,'big')/(1e18/eth if n=='v2' else 1e8) if q else 0;dd=int.from_bytes(d,'big')
        T.append(dict(pool=n,a=a,u=u,s=decode(['string'],s)[0],d=dd,p=pu,tvl=int.from_bytes(t,'big')/10**dd*pu))
    print(n,len(L),round(sum(x['tvl'] for x in T if x['pool']==n)/1e9,2),'bn')
json.dump(T,open('/tmp/w10/atok.json','w'))
T=[t for t in T if t['tvl']>1e6];print(len(T))
print(json.dumps([[t['a'],t['d'],float('%.4g'%t['p'])] for t in T]).replace(' ',''))
