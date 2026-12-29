from pqr import *
W='0x5dc76fd132354be5567ad617fd1fe8fb79421d82'; S='0x5b64d8b8459b37e3d1e8ae59d4a6d4fd6d207698'; BTC='0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
SN=f.rpc('evm_snapshot',[]); adr=lambda t,x:decode([t],bytes.fromhex(x[2:]))[0]
try:
    ow=list(adr('address[]',f.sc(S,'getOwners()'))); print('safe owners',len(ow),'threshold',I(f.sc(S,'getThreshold()')),'version',adr('string',f.sc(S,'VERSION()')))
    O=Own(); one='0x'+'00'*19+'01'
    # step 1: the Safe votes its own keys out and an owner contract with a hash-based check in
    print('add C',why(f.tx(S,S,cd('addOwnerWithThreshold(address,uint256)',(O.a,1)))))
    for i in range(len(ow)): print('remove',i,why(f.tx(S,S,cd('removeOwner(address,address,uint256)',(O.a,ow[i],1)))))
    print('safe owners now',adr('address[]',f.sc(S,'getOwners()'))==(O.a.lower(),))
    MSEND='0x40a2accbd92bca938b02010e17a5b8929b49130d'  # MultiSendCallOnly 1.3.0
    z='0x'+'00'*20
    def safe(calls,fr=None):
        b=b''.join(b'\0'+bx(t)+w(0)+w(len(d)//2-1)+bytes.fromhex(d[2:]) for t,d in calls)
        d=bytes.fromhex(cd('multiSend(bytes)',(b,))[2:]); sig=w(int(O.a,16))+w(0)+b'\1'
        return (S,cd('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)',(MSEND,0,d,1,0,0,0,z,z,sig)))
    olds=list(adr('address[]',f.sc(W,'getOwners()'))); hold=B(BTC,W); print('bridge owners',len(olds),'WBTC',hold/1e8)
    def pay(amt,op,k=K1,to=ME):
        d=bytes.fromhex(cd('transfer(address,uint256)',(to,amt))[2:]); h=bytes.fromhex(f.sc(W,'getTransactionHash(address,uint256,bytes,string)',(BTC,0,d,op))[2:])
        return (W,cd('execTransaction(address,uint256,bytes,string,bytes)',(BTC,0,d,op,sg(pre(h),k))))
    A=lambda sigx,*a:(W,cd(sigx,a))
    # step 2: shut out the five keys: one owner nobody has a key for
    lst=[A('addOwnerWithThreshold(address,uint256)',DEAD,1)]+[A('removeOwner(address,address,uint256)',DEAD,o,1) for o in olds]
    print('old keys out',O.go([safe(lst)]),adr('address[]',f.sc(W,'getOwners()')))
    batch=lambda amt,op,to=ME:[safe([A('swapOwner(address,address,address)',one,DEAD,K1.address),pay(amt,op,to=to),A('swapOwner(address,address,address)',one,K1.address,DEAD)])]
    print('receiver changed',O.go(batch(hold//2,'op1'),forge=batch(hold//2,'op1',ANY)))
    print('one-time key before its payout',why(f.tx(ANY,W,pay(1,'opX',to=ANY)[1])))
    print('payout',O.go(batch(hold//2,'op1')),O.gas,'gas; paid',B(BTC,ME)/1e8)
    print('one-time key after it',why(f.tx(ANY,W,pay(1,'opY',to=ANY)[1])))
    print('second payout',O.go(batch(B(BTC,W),'op2')),'left',B(BTC,W),'paid',B(BTC,ME)/1e8,'owners',adr('address[]',f.sc(W,'getOwners()')))
finally: print('back',f.rpc('evm_revert',[SN]))
