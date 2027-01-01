import json
from home import rpc,cd,X
M=json.load(open('lzm.json'));ST='0x9999999999999999999999999999999999999999'
def node(name,us=()):
    for u in list(us)+[r['url'] for k,v in M.items() if k==name for r in v.get('rpcs') or [] if r.get('url')]:
        b=rpc(u,'eth_blockNumber',[]).get('result')
        if b: return u,b
iv=lambda r:int(r['result'],16) if r.get('result') and len(r['result'])>2 else None
ad=lambda r:'0x'+r['result'][-40:] if r.get('result') and len(r['result'])>=66 else None
# TAC chain
r_=node('tac',['https://rpc.tac.build','https://rpc.ankr.com/tac','https://tac.therpc.io','https://tac-rpc.publicnode.com'])
if not r_: print('TAC no node')
u,b=r_ or ('https://arb1.arbitrum.io/rpc','latest');h='0x3b56716bde6ec5e960d9b294cfc8f0527452b967';c=lambda to,d,fr=None:rpc(u,'eth_call',[dict(to=to,data=d,**({'from':fr} if fr else {})),b])
if r_:
    t=ad(c(h,cd('token()')));nat=t=='0x'+'0'*40;ep=ad(c(h,cd('endpoint()')));bal=int(rpc(u,'eth_getBalance',[h,b])['result'],16) if nat else iv(c(t,cd('balanceOf(address)',h)));pb=c(h,cd('peers(uint32)',30102)).get('result')
    print('TAC',u,int(b,16),h,'token',t,'bal',bal/1e18,'approval',iv(c(h,cd('approvalRequired()'))),'peer bsc',pb,'owner',ad(c(h,cd('owner()'))),'eth peer',c(h,cd('peers(uint32)',30101)).get('result'))
    B_='0x0e7aeef4d4524bc5bcb1ccb4f38715a3c8d8944f'
    def rel(x,snd=B_,fr=ep,eid=30102): return c(h,cd('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(eid,bytes.fromhex(snd[2:].rjust(64,'0')),10**6),b'\1'*32,bytes.fromhex(X[2:].rjust(64,'0'))+x.to_bytes(8,'big'),X,b''),fr)
    s=lambda r:'PAID' if 'result' in r else 'refused: '+str(r.get('error'))[:120]
    cap=bal//10**12;print('  ',cap/1e6,s(rel(cap)),'| more',s(rel(cap+1)),'| other',s(rel(cap,snd=X)),'| caller',s(rel(cap,fr=X)))
# BounceBit
u,b=node('bouncebit',['https://fullnode-mainnet.bouncebitapi.com']);h='0xdc9b35d1b4160693827b54fe1f19fd349bbfd386';print('BB native in adapter',int(rpc(u,'eth_getBalance',[h,b])['result'],16)/1e18,'token code',len(rpc(u,'eth_getCode',['0x3fab32fa73207ef102019c1bf54c7cca1440f5c5',b])['result'])//2-1,'adapter code',len(rpc(u,'eth_getCode',[h,b])['result'])//2-1);tk='0x3fab32fa73207ef102019c1bf54c7cca1440f5c5'
c=lambda to,d,fr=None:rpc(u,'eth_call',[dict(to=to,data=d,**({'from':fr} if fr else {})),b]);print('  token native',int(rpc(u,'eth_getBalance',[tk,b])['result'],16)/1e18,[c(tk,cd(f)).get('result') for f in('symbol()','name()','totalSupply()')])
r=rpc(u,'eth_getLogs',[{'address':h,'fromBlock':hex(int(b,16)-5000),'toBlock':b}]);print('  logs',str(r)[:200])
# USDai withdraw on Arbitrum
u,b=node('arbitrum',['https://arb1.arbitrum.io/rpc']);T='0x0a1a1a107e45b7ced86833863f482bc5f4ed82ef';c=lambda to,d,fr=None:rpc(u,'eth_call',[dict(to=to,data=d,**({'from':fr} if fr else {})),b]);base=ad(c(T,cd('baseToken()')));H_='0x0B2b2B2076d95dda7817e785989fE353fe955ef9'.lower()
print('USDai base',base,c(base,cd('symbol()')).get('result')[-64:],'pot',iv(c(base,cd('balanceOf(address)',T)))/1e6,'sUSDai holds',iv(c(T,cd('balanceOf(address)',H_)))/1e18,'block',int(b,16));q=630547845563*10**12;print('  withdraw',{k:str(v)[:200] for k,v in c(T,cd('withdraw(uint256,address)',q,ST),H_).items() if k!='id'})
# WXTZ withdraw on Etherlink
u,b=node('etherlink',['https://node.mainnet.etherlink.com']);W='0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab'
for a in('0x90481dadc7163d984c4939691c113617fa27c383',): print('wxtz owner bal',int(rpc(u,'eth_call',[{'to':W,'data':cd('balanceOf(address)',a)},b])['result'],16)/1e18)
sl='0x'+__import__('eth_utils').keccak(__import__('eth_abi').encode(['address','uint256'],[ST,0])).hex()
r=rpc(u,'eth_call',[{'to':W,'data':cd('withdraw(uint256)',33026*10**18),'from':ST},b,{W:{'stateDiff':{sl:'0x'+f'{33026*10**18:064x}'}}}]);print('  withdraw override',str(r)[:200])
