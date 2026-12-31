# Derive's Safe with a gas price above zero: its guard asks a registry that lets every call with gas price 0 pass
from run import *
import run
S=full('62c004a8'); IN='0x5f8d40613d49179376a200cc808d322f4331453a'; A='0x2e7df4faf35a1599979c7e764444e112d936ec42'; P=full('4ecbfabf'); G='0xe5e3114df218f912f0f03f9b2fad4db8ba7cc1f0'; RG='0xbac71fe7a8c78f49eeb2d33b250988224796af70'; BU='0x275065450ecb7f1b5f6919c4508029fb3acd6af4'; MO='0x466ba3323793c1244563fb81383f92b056d46e75'
f=Fork(BLK,8671)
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
    f.rpc('anvil_setCode',[DI,json.load(open('fx/out/D.sol/D.json'))['deployedBytecode']['object']]); r=Run(f); u=upg(f,P,A)
    PR=full('169a99b9') if False else '0x169a99b9958386a5d91e732ed08b344946a92391'; TL='0x12d612647e8bcacec9148e477cade67bd07abc78'; E=['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address']; ET='execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)'
    raw=f.sc(PR,'getOwners()'); ow=sorted('0x'+raw[2:][i*64+24:(i+1)*64] for i in range(2,2+int(raw[66:130],16))); t=int(f.sc(PR,'getThreshold()'),16); print('ordering Safe',PR[:10],t,'of',len(ow),'guard','0x'+f.rpc('eth_getStorageAt',[PR,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8','latest'])[-40:]); own=ow[1:1+t]; print('keys used',own)
    own1=lambda a: p32(a)+bytes(32)+b'\1'; go=cd(ET,(P,0,hb(u),0,0,0,0,Z,Z,own1(TL))); sch=cd('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',(S,0,hb(go),bytes(32),bytes(32),86400)); ex=cd('execute(address,uint256,bytes,bytes32,bytes32)',(S,0,hb(go),bytes(32),bytes(32)))
    n=int(f.sc(PR,'nonce()'),16); h=hb(f.sc(PR,'getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',(TL,0,hb(sch),0,0,0,0,Z,Z,n)))
    for o in own[:t-1]: tx(o,PR,cd('approveHash(bytes32)',(h,)))
    order=lambda k: cd(ET,(TL,0,hb(sch),0,0,0,0,Z,Z,b''.join(own1(o) for o in own[:k])))
    def marked(frm,to,data):
        ts=r.now()+12; f.rpc('evm_setAutomine',[False]); f.rpc('evm_setNextBlockTimestamp',[ts]); h1=tx(BU,RG,cd('markCurrentBlockCredible(uint256)',(ts,)),wait=False); h2=tx(frm,to,data,wait=False); f.rpc('evm_mine',[]); f.rpc('evm_setAutomine',[True]); q=[f.rpc('eth_getTransactionReceipt',[z]) for z in(h1,h2)]; return [z['status'] for z in q],[int(z['transactionIndex'],16) for z in q]
    x=order(t); print('1. two keys, in a marked block:',marked('0x'+'22'*20,PR,x)); tx(own[-1],PR,cd('approveHash(bytes32)',(h,)))
    y=tx('0x'+'22'*20,PR,x); print('2. three keys, unmarked block:',y.get('ok') or y.get('why')); print('   three keys, marked block:',marked('0x'+'22'*20,PR,x))
    y=tx(own[0],TL,ex); print('3. execute at once:',y.get('ok') or y.get('why')); f.rpc('evm_increaseTime',[86400]); f.rpc('evm_mine',[])
    y=tx('0x'+'22'*20,TL,ex); print('   after a day, by a stranger:',y.get('ok') or str(y.get('why'))[:200]); y=tx(own[0],TL,ex); print('   by one of the three, unmarked block:',y.get('ok') or str(y.get('why'))[:200]); print('   by one of the three, marked block:',marked(own[0],TL,ex))
    q,h_,e=r.drain(A); print('   pays',q['ok'],'before',dec(f,h_),'left',dec(f,r.held(A)[0]),flush=True)
finally: print('END'); f.close()
