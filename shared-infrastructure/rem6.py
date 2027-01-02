x=open('rem3.py').read();exec(x[:x.index('# routers of')])
u='https://api.roninchain.com/rpc';p='0xd27f88501e62d0bdc70b20d6ed06d8e0ff8c3812'
ow=A(raw(u,p,s('owner()')));rt=A(raw(u,p,s('getRouter()')));t=A(raw(u,p,s('getToken()')))
print('ANIMA Ronin pool owner',ow,'router',rt,A(raw(u,rt,s('owner()'))) if rt else None,'token',t,'owner',A(raw(u,t,s('owner()'))) if t else None)
import urllib.request
a=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps(dict(jsonrpc='2.0',id=1,method='eth_blockNumber',params=[])).encode(),{'content-type':'application/json'}),timeout=9)) if 0 else 0
S='0x08d71c2f24f77c2e46574c999bf24e4e3f0a3d54'
for n,pp in (('STABLE','0x581ced7408860a33e47ce6ca93e2cbb4bb48c9c7'),('USDFI','0xe727f7975bef908c49d0591724669f05f7dad811')):
    for c in (11344663589394136015,4949039107694359620):
        q=multi([(pp,s('getRemoteToken(uint64)')+encode(['uint64'],[c]))],26740000)[0];
        try: tt='0x'+decode(['bytes'],q[1])[0].hex()[-40:]
        except Exception: print(n,c,'none');continue
        r=raw(R[c][1],tt,s('hasRole(bytes32,address)')+bytes(32)+encode(['address'],[S]));print(n,R[c][0],tt,'Safe is admin',r and int(r,16))
