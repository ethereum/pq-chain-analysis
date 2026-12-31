# Derive's Safe with a gas price above zero: its guard asks a registry that lets every call with gas price 0 pass
from run import *
import run
S=full('62c004a8'); IN='0x5f8d40613d49179376a200cc808d322f4331453a'; A='0x2e7df4faf35a1599979c7e764444e112d936ec42'; P=full('4ecbfabf'); G='0xe5e3114df218f912f0f03f9b2fad4db8ba7cc1f0'; RG='0xbac71fe7a8c78f49eeb2d33b250988224796af70'; BU='0x275065450ecb7f1b5f6919c4508029fb3acd6af4'; MO='0x466ba3323793c1244563fb81383f92b056d46e75'
f=Fork(BLK,8669)
def tx(frm,to,data,value=0,gas=15000000,wait=True):
    f.rpc('anvil_setBalance',[frm,hex(10**20)]); h=f.rpc('eth_sendTransaction',[{'from':frm,'to':to,'data':data,'gas':hex(gas),'gasPrice':'0x3b9aca00'}])
    if isinstance(h,dict): return h
    if not wait: return h
    for _ in range(400):
        r=f.rpc('eth_getTransactionReceipt',[h])
        if r: break
        time.sleep(.5)
    r['ok']=r['status']=='0x1'
    if not r['ok']: r['why']=f.rpc('eth_call',[{'from':frm,'to':to,'data':data,'gasPrice':'0x3b9aca00'},'latest'])
    return r
f.tx=lambda frm,to,data,value=0,gas=15000000:tx(frm,to,data,value,gas)
try:
    f.rpc('anvil_setCode',[DI,json.load(open('fx/out/D.sol/D.json'))['deployedBytecode']['object']]); r=Run(f); u=upg(f,P,A); print('keys',len(keys(S)),'fail-open after',int(f.sc(G,'failOpenBlockThreshold()'),16),'blocks; last marked',int(f.sc(RG,'lastCredibleBlock()'),16),'now',int(f.rpc('eth_blockNumber',[]),16))
    sn=f.rpc('evm_snapshot',[]); x=r.ms(S,P,u); print('1. in an unmarked block:',x['ok'] or why(x),'(NonCredibleBlock is',keccak(text='NonCredibleBlock()')[:4].hex()+')',flush=True); f.rpc('evm_revert',[sn])
    sn=f.rpc('evm_snapshot',[]); n=int(f.sc(S,'nonce()'),16); h=hb(f.sc(S,'getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',(P,0,hb(u),0,0,0,0,Z,Z,n))); print('approved by the inner Safe',r.ms(IN,S,cd('approveHash(bytes32)',(h,)))['ok'])
    ts=r.now()+12; f.rpc('evm_setAutomine',[False]); f.rpc('evm_setNextBlockTimestamp',[ts]); h1=tx(BU,RG,cd('markCurrentBlockCredible(uint256)',(ts,)),wait=False); h2=tx('0x'+'22'*20,S,cd('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)',(P,0,hb(u),0,0,0,0,Z,Z,p32(IN)+bytes(32)+b'\1')),wait=False); f.rpc('evm_mine',[]); f.rpc('evm_setAutomine',[True])
    rr=[f.rpc('eth_getTransactionReceipt',[q]) for q in(h1,h2)]; print('2. in a block the builder marks:',[q['status'] for q in rr],[int(q['transactionIndex'],16) for q in rr]); q,h_,e=r.drain(A); print('   pays',q['ok'],'before',dec(f,h_),'left',dec(f,r.held(A)[0]),flush=True); f.rpc('evm_revert',[sn])
    f.rpc('evm_setAutomine',[True]); x=r.ms(IN,MO,cd('queue()'),short=True); print('3. queue with five keys:',x['ok'] or why(x)); x=r.ms(IN,MO,cd('queue()')); print('   queue with six keys:',x['ok'] or why(x)); y=tx('0x'+'22'*20,MO,cd('execute()')); print('   remove the guard at once:',y['ok'] or why(y)); r.skip(7*86400); y=tx('0x'+'22'*20,MO,cd('execute()')); print('   after seven days, by a stranger:',y['ok'] or why(y),'guard',int(f.rpc('eth_getStorageAt',[S,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8','latest']),16))
    x=r.ms(S,P,u); q,h_,e=r.drain(A); print('   then the upgrade:',x['ok'] or why(x),'pays',q['ok'],'before',dec(f,h_),'left',dec(f,r.held(A)[0]),flush=True)
finally: print('END'); f.close()
