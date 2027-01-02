import json,home10
from home10 import *
X0='0x00000000000000000000000000000000c7379001'
for w,(n,u,h,a) in {'COQ':('avalanche','https://api.avax.network/ext/bc/C/rpc','0x981dcf04d6ff923570b23190c896be28c7c50511','0x4afc4522e896aeacc83ea5322708ab64a9de5d1d'),'stNIBI':('nibiru','https://evm-rpc.nibiru.fi','0x76181c8945e8cf41b08784a6b67510388fe3da03','0xc56b154d3be72101d7c82122ad41ce00da264467')}.items():
    b=rpc(u,'eth_blockNumber',[])['result'];c=lambda to,d,fr=None:rpc(u,'eth_call',[dict(to=to,data=d,**({'from':fr} if fr else {})),b]);ad=lambda r:'0x'+r['result'][-40:]
    ep=ad(c(h,cd('endpoint()')));t=ad(c(h,cd('token()')));bal=int(c(t,cd('balanceOf(address)',h))['result'],16);sd=int(c(h,cd('sharedDecimals()'))['result'],16);dec=int(c(t,cd('decimals()'))['result'],16);cap=bal//10**(dec-sd)
    def rel(x,fr=ep,snd=a): return c(h,cd('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(30101,bytes.fromhex(snd[2:].rjust(64,'0')),10**6),b'\1'*32,bytes.fromhex(X0[2:].rjust(64,'0'))+x.to_bytes(8,'big'),X0,b''),fr)
    s=lambda r:'PAID' if 'result' in r else 'refused: '+str(r.get('error'))[:110]
    print(w,n,'block',int(b,16),'contract',h,'token',t,'locked',bal/10**dec,'| all:',s(rel(cap)),'| one unit more:',s(rel(cap+1)),'| another sender:',s(rel(cap,snd=X0)),'| not the endpoint:',s(rel(cap,fr=X0)))
