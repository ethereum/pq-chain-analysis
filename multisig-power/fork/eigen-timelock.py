# EigenLayer: the timelock that co-owns its upgrade Safe, ordered and run by a 3-of-5 Safe
from run import *
S=full('369e6f59'); TL='0xc06fd4f821eac1ff1ae8067b36342899b57baa2d'; PR='0x461854d84ee845f905e0ecf6c288ddeeb4a9533f'; A=full('93c4b944')
import run; W_='ae4aba6838d4622af1ad024eb351ea4d4fde22b3 9229c290f60f303884073f28eb8e81f9b82506d5 02088a44674ece0a5cd03ed032ffaf4a09235fe5 c5280e368648b0e192b355c7d8330593ba7af700 10d6ce86113d00ccf071d02c5289e420a14c963f'.split(); I[PR]=(3,['0x'+x for x in W_]); [KD.setdefault('0x'+x,'eoa') for x in W_]
f=Fork(BLK,8672)
try:
    f.rpc('anvil_setCode',[DI,json.load(open('fx/out/D.sol/D.json'))['deployedBytecode']['object']]); r=Run(f); P='0x'+f.rpc('eth_getStorageAt',[A,'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103','latest'])[-40:]; u=upg(f,P,A); print('proxy admin',P,'owner','0x'+f.sc(P,'owner()')[-40:])
    ET='execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)'; go=cd(ET,(P,0,hb(u),0,0,0,0,Z,Z,p32(TL)+bytes(32)+b'\1')); D=int(f.sc(TL,'getMinDelay()'),16); print('delay',D)
    sch=cd('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',(S,0,hb(go),bytes(32),bytes(32),D)); ex=cd('execute(address,uint256,bytes,bytes32,bytes32)',(S,0,hb(go),bytes(32),bytes(32)))
    print('ordering Safe',PR[:10],int(f.sc(PR,'getThreshold()'),16),'keys'); x=r.ms(PR,TL,sch,short=True); print('1. order with two keys:',x['ok'] or why(x)); x=r.ms(PR,TL,sch); print('   order with three keys:',x['ok'] or why(x))
    x=r.ms(PR,TL,ex); print('2. run at once:',x['ok'] or why(x)); f.rpc('evm_increaseTime',[D]); f.rpc('evm_mine',[]); x=r.ms(PR,TL,ex); print('   after the wait, by the same three keys:',x['ok'] or why(x))
    q,h_,e=r.drain(A); print('   pays',q['ok'],'before',dec(f,h_),'left',dec(f,r.held(A)[0]),flush=True)
finally: print('END'); f.close()
