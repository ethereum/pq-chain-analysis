from pqr import *
S=f.rpc('evm_snapshot',[])
try:
    C='0xc578cbaf5a411dfa9f0d227f97dadaa4074ad062'; O=Own(); print('c578 owner',ownr(C),'transfer',own(C,ownr(C),O.a))
    T=[t for t in(USDC,USDT,WETH) if B(t,C)]; print('held',{t[:6]:B(t,C) for t in T},'relay token WETH pays ETH')
    ntf=(C,cd('notifyResetSigners()')); rst=(C,cd('resetSigners(address[],uint256[])',([K1.address],[1])))
    lock=lambda:(C,cd('updateSigners(address[],uint256[],bytes[],address[],uint256[])',([DEAD],[1],[sg(pre(keccak(w(int(DEAD,16))+w(1))))],[K1.address],[1])))
    def pay(t,amt,to=ME): m=relay(t,amt,to); return (C,cd('relay'+SIG,(m,[sg(pre(keccak(m)))],[K1.address],[1])))
    print('notify',O.go([ntf])); warp(12)
    L=[rst]+[pay(t,B(t,C)//2) for t in T]+[lock(),ntf]; bad=[rst]+[pay(t,B(t,C)//2,ANY) for t in T]+[lock(),ntf]
    print('receiver changed',O.go(L,forge=bad)); p=pay(USDC,1,ANY); print('known-key signature sent straight',why(f.tx(ANY,C,p[1])))
    e0=I(f.rpc('eth_getBalance',[ME,'latest'])); print('signed batch',O.go(L),O.gas,'gas; left',{t[:6]:B(t,C) for t in T},'receiver',[B(t,ME) for t in T],I(f.rpc('eth_getBalance',[ME,'latest']))-e0)
    print('known key after it',why(f.tx(ANY,C,pay(USDC,1,ANY)[1]))); warp(12)
    L=[rst]+[pay(t,B(t,C)) for t in T]+[lock(),ntf]; print('second batch next block',O.go(L),'left',{t[:6]:B(t,C) for t in T})
    f.rpc('evm_revert',[S]); S=f.rpc('evm_snapshot',[])
    C='0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'; V='0xb37d31b2a74029b5951a2778f959282e2d518595'; V2='0x7510792a3b1969f9307f3845ce88e39578f2bae1'; O=Own()
    for a in(C,V,V2): print(a[:8],'owner',ownr(a),'transfer',own(a,ownr(a),O.a),'USDC',B(USDC,a)/1e6)
    ntf=(C,ntf[1]); rst=(C,rst[1]); lt=[0]
    def lock():
        t=I(f.rpc('eth_getBlockByNumber',['latest',False])['timestamp']); d=dom(C,b'UpdateSigners')+w(t)+w(int(DEAD,16))+w(1); return (C,cd('updateSigners(uint256,address[],uint256[],bytes[],address[],uint256[])',(t,[DEAD],[1],[sg(pre(keccak(d)))],[K1.address],[1])))
    def pay(a,t,amt,to=ME):
        m=relay(t,amt,to) if a==C else wd(t,amt,to); x=dom(a,b'Relay' if a==C else b'Withdraw')+m; return (a,cd(('relay' if a==C else 'withdraw')+SIG,(m,[sg(pre(keccak(x)))],[K1.address],[1])))
    caps=[q for a in(C,V,V2) for q in((a,cd('addGovernor(address)',(O.a,))),(a,cd('setEpochVolumeCaps(address[],uint256[])',([USDC],[2**255]))),(a,cd('setDelayThresholds(address[],uint256[])',([USDC],[2**255]))))]
    print('caps lifted, notice',O.go(caps+[ntf])); warp(6*86400); hv=[a for a in(C,V,V2) if B(USDC,a)]
    mk=lambda k,to=ME:[rst]+[pay(a,USDC,B(USDC,a)//k,to) for a in hv]+[lock(),ntf]
    print('after 6 days',O.go(mk(2))); warp(86400); L=mk(2); print('receiver changed',O.go(L,forge=mk(2,ANY))); print('known-key signature sent straight',why(f.tx(ANY,V,pay(V,USDC,1,ANY)[1])))
    print('after 7 days',O.go(mk(2)),'left',[B(USDC,a)/1e6 for a in(C,V,V2)]); print('known key after it',why(f.tx(ANY,V,pay(V,USDC,1,ANY)[1]))); warp(60); print('second batch at once',O.go(mk(1))); warp(7*86400+60); print('second batch 7 days later',O.go(mk(1)),'left',[B(USDC,a)/1e6 for a in(C,V,V2)])
finally: print('back',f.rpc('evm_revert',[S]))
