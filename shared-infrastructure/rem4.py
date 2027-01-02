x=open('rem3.py').read();exec(x[:x.index('# routers of')])
sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/sgb')
from ext import es
R.update({2442541497099098535:('HyperEVM','https://rpc.hyperliquid.xyz/evm'),16468599424800719238:('Bittensor','https://lite.chain.opentensor.ai'),5406759801798337480:('sel5406',''),1556008542357238666:('Mantle','https://rpc.mantle.xyz')})
h=lambda t:'0x'+keccak(text=t).hex().replace('0x','')
CA=h('ChainAdded(uint64,bytes,(bool,uint128,uint128),(bool,uint128,uint128))');RP=h('RemotePoolAdded(uint64,bytes)')
res=[]
for nm,a in (('3300f27e','0x3300f27edeeeb59cc4c4203785406cbeafec8df3'),('d4304d2d',[d['a'] for d in json.load(open('/tmp/m79r2.json')).values() if d['a'].startswith('0xd4304d2d')][0])):
    T={};P={}
    for l in es(1,module='logs',action='getLogs',address=a,fromBlock=0,toBlock=26740000,topic0=CA,page=1,offset=1000):
        c,t=decode(['uint64','bytes'],bytes.fromhex(l['data'][2:]));T[c]='0x'+t.hex()[-40:]
    for l in es(1,module='logs',action='getLogs',address=a,fromBlock=0,toBlock=26740000,topic0=RP,page=1,offset=1000):
        P[int(l['topics'][1],16)]='0x'+decode(['bytes'],bytes.fromhex(l['data'][2:]))[0].hex()[-40:]
    for c in T:
        if c in R and R[c][1]:
            u=R[c][1];p=P.get(c);ow=A(raw(u,p,s('owner()'))) if p else None;rt=A(raw(u,p,s('getRouter()'))) if p else None
            print(nm,c,R[c][0],'token',T[c],'owner',A(raw(u,T[c],s('owner()'))),'pool',p,ow,'router owner',A(raw(u,rt,s('owner()'))) if rt else None)
        else: print(nm,c,'no rpc',T[c],P.get(c))
b=26738500
for o,t in (('0x7afe7088aff57173565f4b034167643aa8b9171c','0x53e63a31fd1077f949204b94f431bcab98f72bce'),('0xefc4a18af59398ff23bfe7325f2401ad44286f4d','0xafafd68afe3fe65d376eec9eab1802616cfaccb8')):
    cs=decode(['address','uint64','uint64','address'],multi([(o,s('getStaticConfig()'))],b)[0][1][:128]);u=R[cs[2]][1]
    p=A(raw(u,cs[3],s('getPoolBySourceToken(uint64,address)')+encode(['uint64','address'],[5009297550715157269,t])));print('ba0e1c1f',R[cs[2]][0],'token owner',A(raw(u,t,s('owner()'))),'pool',p,A(raw(u,p,s('owner()'))) if p else None)
