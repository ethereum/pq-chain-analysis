# Scroll: the second timelock of the same Safe, which has no wait and already holds the role that upgrades the messenger
from run import *
S=full('cca54b09'); T0='0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44'; SO='0x798576400f7d662961ba15c6b3f3d813447a26a6'; A=full('6774bcbd'); RL=keccak(text='SECURITY_COUNCIL_NO_DELAY_ROLE')
f=Fork(BLK,8673)
try:
    f.rpc('anvil_setCode',[DI,json.load(open('fx/out/D.sol/D.json'))['deployedBytecode']['object']]); r=Run(f); P='0x'+f.rpc('eth_getStorageAt',[A,'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103','latest'])[-40:]; u=upg(f,P,A); print('proxy admin',P,'owner','0x'+f.sc(P,'owner()')[-40:],'| timelock',T0[:10],'delay',int(f.sc(T0,'getMinDelay()'),16),'holds the role',int(f.sc(SO,'hasRole(bytes32,address)',(RL,T0)),16))
    ex0=cd('execute(address,uint256,bytes,bytes32)',(P,0,hb(u),RL)); a=(SO,0,hb(ex0),bytes(32),bytes(32)); sch=cd('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',a+(0,)); ex=cd('execute(address,uint256,bytes,bytes32,bytes32)',a)
    t0=r.now(); x=r.ms(S,T0,sch,short=True); print('1. order with two keys:',x['ok'] or why(x)); x=r.ms(S,T0,sch); print('   order with three keys:',x['ok'] or why(x)); x=r.ms(S,T0,ex); print('2. run it at once:',x['ok'] or why(x),'| seconds since the start',r.now()-t0)
    q,h_,e=r.drain(A); print('   pays',q['ok'],'before',dec(f,h_),'ETH',round(e/1e18,2) if isinstance(e,int) else e,'left',dec(f,r.held(A)[0]),int(f.rpc('eth_getBalance',[A,'latest']),16),flush=True)
finally: print('END'); f.close()
