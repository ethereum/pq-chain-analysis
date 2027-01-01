from home import rpc,cd
from eth_abi import encode
from eth_utils import keccak
u='https://node.mainnet.etherlink.com';b=rpc(u,'eth_blockNumber',[])['result'];W='0xc9b53ab2679f573e480d01e0f49e2b5cfb7a3eab';ST='0x9999999999999999999999999999999999999999';q=33026*10**18;print(int(b,16))
for i in range(0,10):
    sl='0x'+keccak(encode(['address','uint256'],[ST,i])).hex();ov={W:{'stateDiff':{sl:'0x'+f'{q:064x}'}}}
    r=rpc(u,'eth_call',[{'to':W,'data':cd('balanceOf(address)',ST)},b,ov]).get('result')
    if r and int(r,16)==q: print('slot',i,str(rpc(u,'eth_call',[{'to':W,'data':cd('withdraw(uint256)',q),'from':ST},b,ov]))[:300]);break
