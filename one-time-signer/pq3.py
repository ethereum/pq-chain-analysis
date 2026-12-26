from pqr import *
S=f.rpc('evm_snapshot',[])
try:
    A='0x884edd7637165c24149aeb91aabb71e25d2a1edf'; T='0xbbd900e05b4af2124390d206f70bc4e583b1be85'; O=Own(); LV=dep(bc('Leave')+encode(['address'],[O.a]).hex())
    SG=['0xb2b68cabfbff48d02e6bceed78e59683f0ee1755']+sys.argv[1:]; print('signers',[(x[:8],f.sc(A,'isSigner(address)',(x,))[-1]) for x in SG]); print('a signer adds the contract',why(f.tx(SG[0],A,cd('addSigner(address)',(O.a,))))); print('both leave',[why(f.tx(x,A,cd('renounceSigner()'))) for x in SG])
    def run(n,amt,forge=None):
        k=Account.from_key(keccak(b'one-time %d'%n)); au=k.sign_authorization({'chainId':1,'address':__import__('eth_utils').to_checksum_address(LV),'nonce':0}); h=pre(keccak(encode_packed(['address','address','address','uint256','uint256','uint256','bytes32'],[A,O.a,T,amt,56,1,w(n)]))); z=Account.unsafe_sign_hash(h,k.key)
        c=lambda to:[(A,cd('addSigner(address)',(k.address,))),(A,cd('withdraw(address,uint256,uint256,bytes32,(uint8,bytes32,bytes32))',(T,amt,56,w(n),(z.v,w(z.r),w(z.s))))),(T,cd('transfer(address,uint256)',(to,amt*8//10))),(k.address,cd('leave(address)',(A,)))]
        a=au.model_dump() if hasattr(au,'model_dump') else dict(au); az={'chainId':'0x1','address':LV,'nonce':'0x0','yParity':hex(au.y_parity),'r':hex(au.r),'s':hex(au.s)}
        snd=Account.from_key(keccak(b'sender')); f.rpc('anvil_setBalance',[snd.address,hex(10**20)]); d=O.data(c(ME),c(forge) if forge else None)
        tx={'type':4,'chainId':1,'nonce':I(f.rpc('eth_getTransactionCount',[snd.address,'latest'])) or 0,'to':__import__('eth_utils').to_checksum_address(O.a),'value':0,'gas':6000000,'maxFeePerGas':10**9,'maxPriorityFeePerGas':0,'data':d,'authorizationList':[au]}
        tx['nonce']=int(f.rpc('eth_getTransactionCount',[snd.address,'latest']),16); q=f.rpc('eth_sendRawTransaction',['0x'+Account.sign_transaction(tx,snd.key).raw_transaction.hex().removeprefix('0x')]); 
        if isinstance(q,dict): return str(q)[:200]
        for _ in range(100):
            r=f.rpc('eth_getTransactionReceipt',[q])
            if r: break
            time.sleep(.2)
        if r['status']=='0x1': O.n+=1
        if r['status']!='0x1': print('   trace',str(f.rpc('debug_traceTransaction',[q,{'tracer':'callTracer'}]))[-900:])
        return r['status'],'left',B(T,A)/1e9,'receiver',B(T,ME)/1e9,'key still signer',f.sc(A,'isSigner(address)',(k.address,))[-1]
    b=B(T,A); print('held',b/1e9); print('receiver changed',run(1,b//2,ANY)); print('batch',run(2,b//2)); print('batch',run(3,B(T,A)))
finally: print('back',f.rpc('evm_revert',[S]))
