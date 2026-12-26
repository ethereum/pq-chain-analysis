import os; os.environ['FP']='8613'
from pqr import *
SC='0xa13baf47339d63b743e7da8741db5456dac1e556'; M='0x6774bcbd5cecef1336b5300fb5186a12ddd8b367'; GW='0xd8a791fe2be73eb6e6cf1eb0cb3f36adc9b3f8f9'; REG='0x4cea3e866e7c57fd75cb0ca3e9f5f1151d4ead3f'; SO='0x798576400f7d662961ba15c6b3f3d813447a26a6'; TL='0x0cd4c0f24a0a9f3e2fe80ed385d8ad5a2ffeca44'; SAFE='0xcca54b0916cee2186b47e9709bedcb7041a8f761'
U='0xdac17f958d2ee523a2206206994597c13d831ec7'; bal=lambda a:int(f.rpc('eth_getBalance',[a,'latest']),16); RT='0x'+'c7'*20
S=f.rpc('evm_snapshot',[])
try:
    bi=int(f.sc(SC,'lastFinalizedBatchIndex()'),16); cb=f.sc(SC,'committedBatches(uint256)',(bi,)); s_=lambda i,p:keccak(w(i)+w(p)); g=lambda sl:f.rpc('eth_getStorageAt',[SC,'0x'+sl.hex(),'latest'])
    p=next(p for p in range(100,220) if g(s_(bi,p))==cb); print('last finalized',bi,'slot',p)
    md=[(q,g(w(q))) for q in range(p-3,p+12)]; q,v=next((q,v) for q,v in md if '%016x'%bi in v); lc=int(v,16)&(2**64-1); print('misc slot',q,v,'last committed',lc)
    provers=[x for x in ['0x6f9d816c4ec365fe8fc6898c785be0e2d51bec2c','0x054a47b9e2a22af6c0ce55020238c8fecd7d334b'] if int(f.sc(SC,'isProver(address)',(x,)),16)]; print('provers',provers)
    PR=ANY
    if not provers:
        for sl in range(100,220):
            z=keccak(w(int(ANY,16))+w(sl)); o=g(z); f.store(SC,'0x'+z.hex(),1)
            if int(f.sc(SC,'isProver(address)',(ANY,)),16): print('test prover planted, slot',sl); break
            f.store(SC,'0x'+z.hex(),int(o,16))
    else: PR=provers[0]
    vs={x:'0x'+f.sc(REG,'getVerifier(uint256,uint256)',(x,lc+1))[-40:] for x in (7,8,9,10,11)}; pv={x:'0x'+str(f.sc(a,'plonkVerifier()'))[-40:] for x,a in vs.items() if int(a,16)}; print('verifiers',vs,'\nplonk',pv)
    n=lc+1; par=bytes.fromhex(f.sc(SC,'committedBatches(uint256)',(lc,))[2:])
    def hdr(ver): return bytes([ver])+n.to_bytes(8,'big')+b'\5'*32+par
    def commit(ver): f.store(SC,'0x'+s_(n,p).hex(),int.from_bytes(keccak(hdr(ver)),'big')); f.store(SC,q,(int(v,16)>>64<<64)|n)
    cp='0x'+f.sc(GW,'counterpart()')[-40:]; l2='0xf55bec9cafdbe8730f096aa55dad6d22d44099df'
    E=bal(M); H=B(U,GW); print('messenger ETH',E/1e18,'USDT',H/1e6)
    def pay(fr,to,val,non,data): return cd('relayMessage(address,address,uint256,uint256,bytes)',(fr,to,val,non,data)),lambda:why(f.tx(ANY,M,cd('relayMessageWithProof(address,address,uint256,uint256,bytes,(uint256,bytes))',(fr,to,val,non,data,(n,pf_))),gas=3000000))
    a=pay(ME,RT,E,10**12,b''); b=pay(cp,GW,0,10**12+1,bytes.fromhex(cd('finalizeWithdrawERC20(address,address,address,address,uint256,bytes)',(U,l2,ME,RT,H,b''))[2:])); ha,hb=[keccak(bytes.fromhex(x[0][2:])) for x in(a,b)]; root=keccak(ha+hb)
    def fin(ver): return why(f.tx(PR,SC,cd('finalizeBundlePostEuclidV2(bytes,uint256,bytes32,bytes32,bytes)',(hdr(ver),0,b'\6'*32,root,bytes(1024))),gas=8000000))
    def claims():
        global pf_; pf_=hb; r1=a[1](); 
        globals()['pf_']=hb; print('   claims: ETH',r1,end=' ')
        x=cd('relayMessageWithProof(address,address,uint256,uint256,bytes,(uint256,bytes))',(cp,GW,0,10**12+1,bytes.fromhex(cd('finalizeWithdrawERC20(address,address,address,address,uint256,bytes)',(U,l2,ME,RT,H,b''))[2:]),(n,ha))); r2=why(f.tx(ANY,M,x,gas=3000000)); print('USDT',r2,'| paid',bal(RT)/1e18,B(U,RT)/1e6)
    s1=f.rpc('evm_snapshot',[]); commit(9); print('real v9 verifier',fin(9)[:110]); f.rpc('evm_revert',[s1])
    for z in set(pv.values()): f.rpc('anvil_setCode',[z,'0x600160005260206000f3'])
    for ver in (7,8,9,10):
        s1=f.rpc('evm_snapshot',[]); commit(ver); print('BEFORE v',ver,fin(ver)[:110]); claims() if ver in(7,9,10) else 0; f.rpc('evm_revert',[s1])
    Z=dep('0x6460006000fd6000526005601bf3'); print('reject code',f.rpc('eth_getCode',[Z,'latest']))
    ro=bytes.fromhex(f.sc(SO,'callableRoles(address,bytes4)',(REG,bytes.fromhex('95512306')))[2+128:]); 
    def setv(ver,frm=TL): return why(f.tx(frm,SO,cd('execute(address,uint256,bytes,bytes32)',(REG,0,bytes.fromhex(cd('updateVerifier(uint256,uint64,address)',(ver,n,Z))[2:]),ro))))
    print('stranger',setv(7,ANY)[:80]); s1=f.rpc('evm_snapshot',[])
    for vs_ in ((7,8),(9,)):
        print('SETTING reject',vs_,[setv(x) for x in vs_])
        for ver in (7,8,9,10): s2=f.rpc('evm_snapshot',[]); commit(ver); print('  forged v',ver,fin(ver)[:70]); (claims() if ver==10 else 0); f.rpc('evm_revert',[s2])
    f.rpc('evm_revert',[s1]); commit(9); print('forged first',fin(9)); print([setv(x) for x in(7,8,9)]); claims()
finally: print('back',f.rpc('evm_revert',[S]))
