# Mantle: forged operator keys stake pool ETH on a validator key an attacker registered first
exec(open('dep_lib.py').read())
EVP='0xd523794c879d9ec028960a231f866758e405be34'; M='0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'; K=[]
D='(bytes,bytes,bytes32)'
try:
    sg=bytes(96); al=lambda n:'0x'+f.sc(M,'getRoleMember(bytes32,uint256)',(b32(f.sc(M,n+'()')),0))[-40:]; a,i_=al('ALLOCATOR_SERVICE_ROLE'),al('INITIATOR_SERVICE_ROLE'); print('Mantle staking',M,'allocator',a,'initiator',i_,'free',int(f.sc(M,'unallocatedETH()'),16)/1e18,flush=True)
    N=int(f.sc(M,'unallocatedETH()'),16)//(32*10**18); q=N*32*10**18; c=cd('allocateETH(uint256,uint256,uint256)',(0,q,0)); x=f.tx(ST,M,c); print('   a stranger sets it aside for deposits:',x['ok'] or why(x)); x=f.tx(a,M,c); print('   the allocator sets',q//10**18,'ETH aside:',x['ok'] or why(x))
    ww='0x'+f.sc(M,'withdrawalWallet()')[-40:]; cr=b'\1'+bytes(11)+b32(ww); left=N; j=0
    P='(uint256,uint256,bytes,bytes,bytes,bytes32)'
    while left:
        n=min(left,36); r0=root(); pks=[pre(100+j+t) for t in range(n)]; j+=n; left-=n
        L=[(1,32*10**18,bytes(p),cr,sg,droot(p,cr,32*G,sg)) for p in pks]; mk=lambda r:cd('initiateValidatorsWithDeposits('+P+'[],bytes32)',(L,r))
        if j==n: x=f.tx(ST,M,mk(root()),gas=25000000); print('   a stranger names the attacker\'s keys:',x['ok'] or why(x)); x=f.tx(i_,M,mk(r0),gas=25000000); print('   the initiator, with the deposit root from before the attacker\'s deposits:',x['ok'] or why(x))
        x=f.tx(i_,M,mk(root()),gas=25000000); note(x); print('   the initiator stakes on',n,'of the attacker\'s keys:',x['ok'] or why(x),flush=True); K+= [('Mantle',p) for p in pks[:1]]
    print('   left for deposits',int(f.sc(M,'allocatedETHForDeposits()'),16)/1e18,'ETH, free',int(f.sc(M,'unallocatedETH()'),16)/1e18)
    beacon(K)
finally: print('END'); f.close()
