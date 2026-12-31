# ether.fi: the adapter's owner is a two-day timelock ordered by a 4-of-7 Safe; it names a new sender and lifts the rate limit
from run import *
A=full('cd2eb13d'); T='0xcd425f44758a08baab3c4908f3e3de5776e45d7a'; PR='0x2aca71020de61bb532008049e1bd41e451ae8adc'; U='0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'; EID=30110; EP='0x1a44076050125825900e736c501f859c50fe728c'; ME='0x00000000000000000000000000000000000a77ac'
W_=['de3bf1fa3b3829342bc4356592bb7cf3baad8264','e63794cf405678382764a4dec1e56c43b45605c9','566e58ac0f2c4bcaf6de63760c56cc3f825c48f5','84997ff27ef5d5e0a40a52aa06ddb7fcb35266ff','5dfb8bc4830ccf60d469d546aec36531c97b96b5','fa238cb37e58556b23ea45643ffe4da382162a53','5c8c76f2e990f194462dc5f8a8c76ba16966ed42']; I[PR]=(4,['0x'+x for x in W_]); [KD.setdefault('0x'+x,'eoa') for x in W_]
from eth_abi import encode
f=Fork(BLK,8674)
try:
    r=Run(f); b=int(f.sc(U,'balanceOf(address)',(A,)),16); D=int(f.sc(T,'getMinDelay()'),16); print('adapter owner','0x'+f.sc(A,'owner()')[-40:],'delay',D,'ordering Safe',PR[:10],int(f.sc(PR,'getThreshold()'),16),'of',len(W_),'| adapter holds',round(b/1e18,2),'weETH')
    peer=bytes(12)+bytes.fromhex(ME[2:]); p1=keccak(text='setPeer(uint32,bytes32)')[:4]+encode(['uint32','bytes32'],[EID,peer]); p2=keccak(text='setInboundRateLimits((uint32,uint256,uint256)[])')[:4]+encode(['(uint32,uint256,uint256)[]'],[[(EID,2**200,1)]])
    sg='(address[],uint256[],bytes[],bytes32,bytes32'; av=[[A,A],[0,0],[p1,p2],bytes(32),bytes(32)]; ty=['address[]','uint256[]','bytes[]','bytes32','bytes32']
    sch='0x'+(keccak(text='scheduleBatch'+sg+',uint256)')[:4]+encode(ty+['uint256'],av+[D])).hex(); ex='0x'+(keccak(text='executeBatch'+sg+')')[:4]+encode(ty,av)).hex()
    x=r.ms(PR,T,sch,short=True); print('1. order with three keys:',x['ok'] or why(x)); x=r.ms(PR,T,sch); print('   order with four keys:',x['ok'] or why(x)); x=r.ms(PR,T,ex); print('2. run at once:',x['ok'] or why(x)); f.rpc('evm_increaseTime',[D]); f.rpc('evm_mine',[]); x=r.ms(PR,T,ex); print('   after two days, by the same keys:',x['ok'] or why(x))
    dr=10**12; n=b//dr; cap=2**64-1; tot=0; k=0
    msg=peer+n.to_bytes(8,'big') if n<=cap else None; print('fits in one message:',n<=cap)
    d='0x'+(keccak(text='lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)')[:4]+encode(['(uint32,bytes32,uint64)','bytes32','bytes','address','bytes'],[(EID,peer,1),keccak(msg),msg,ME,b''])).hex()
    f.rpc('anvil_impersonateAccount',[EP]); x=f.tx(EP,A,d); print('3. a message of the new sender, as the endpoint delivers it:',x['ok'] or why(x)); print('   adapter now holds',int(f.sc(U,'balanceOf(address)',(A,)),16)/1e18,'| test account got',round(int(f.sc(U,'balanceOf(address)',(ME,)),16)/1e18,2),'weETH')
finally: print('END'); f.close()
