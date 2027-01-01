from home import rpc,cd,X
u='https://bsc-rpc.publicnode.com';h='0x0e7aeef4d4524bc5bcb1ccb4f38715a3c8d8944f';b=rpc(u,'eth_blockNumber',[])['result'];c=lambda to,d,fr=None:rpc(u,'eth_call',[dict(to=to,data=d,**({'from':fr} if fr else {})),b]);ep='0x'+c(h,cd('endpoint()'))['result'][-40:];E_='0xc20d9413bb7c03cb147a5590960ddaf389afaaa4'
for x in(5163608967601,3090022106462094):
    r=c(h,cd('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(30101,bytes.fromhex(E_[2:].rjust(64,'0')),10**6),b'\1'*32,bytes.fromhex(X[2:].rjust(64,'0'))+x.to_bytes(8,'big'),X,b''),ep);print('bsc block',int(b,16),x/1e6,'PAID' if 'result' in r else r)
q=c(h,cd('quoteSend((uint32,bytes32,uint256,uint256,bytes,bytes,bytes),bool)',(30377,bytes.fromhex(X[2:].rjust(64,'0')),10**18,0,bytes.fromhex('0003010011010000000000000000000000000003d090'),b'',b''),False));print('quote to TAC',q)
