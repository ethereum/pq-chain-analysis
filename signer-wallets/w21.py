from cards import *
U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';UT='0xdac17f958d2ee523a2206206994597c13d831ec7';RL='0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
X='0x00000000000000000000000000000000000a77ac'
Y='0x00000000000000000000000000000000000a77ad'  # receives ETH; the caller's own code would answer the payment
K=sorted([0xA11CE+i for i in range(4)],key=addr)
pad=lambda a:bytes.fromhex('0'*24+a[2:]);mp=lambda a,s:'0x'+keccak(pad(a)+W(s)).hex();one='0x'+W(1).hex()
def get(a,s,*x): return ec(a,'0x'+sel(s)+''.join(x))
def bal(t,a): return int(ec(M,'0x'+sel('getEthBalance(address)')+pad(a).hex()),16) if t is None else int(ec(t,'0x'+sel('balanceOf(address)')+pad(a).hex()),16)
tr=lambda t,v:cd('transfer(address,uint256)',['address','uint256'],[X,v])
ms=lambda h:keccak(b'\x19Ethereum Signed Message:\n32'+h)
def run(name,w,t,mk,ks,ovf,n):
    """mk(keys)->calldata; ovf(addresses)->stateDiff; n=keys needed"""
    amt=bal(t,w);final=(M,cd('getEthBalance(address)',['address'],[Y])) if t is None else (t,cd('balanceOf(address)',['address'],[X]))
    R={'w':w,'t':t,'amt':amt,'n':n,'b0':bal(t,X if t else Y)}
    A=[addr(k) for k in ks[:n]]
    for nm,kk,o in (('take',ks[:n],True),('short',ks[:n-1],True),('real',ks[:n],False),('dup',ks[:n-1]+[ks[n-2]],True)):
        ov={X:{'code':seq([(w,mk(kk))],final)}}
        if o:ov[w]={'stateDiff':ovf(A[:n-1] if nm=='dup' else A)}
        z=ec(X,'0x00000000',ov);R[nm]=ov;R['r_'+nm]=z
    z=R['r_take'];ok=z[:3]!='ERR' and int(z,16)-R['b0']==amt
    print(name,w[:10],'amount',amt,'TAKEN' if ok else z,'| one key short:',R['r_short'][:90],'| one signature twice:',R['r_dup'][:70],'| keys not listed:',R['r_real'][:70],flush=True)
    return R
def rsv(k,h): s=sign(k,h);return s[64],s[:32],s[32:64]
RES={}
# MultiSign (verified): isSigner slot, weights slot
def multisign(w,t):
    known=decode(['address[]'],bytes.fromhex(get(w,'signers()')[2:]))[0];q=int(get(w,'quorum()'),16)
    sl=[s for s in range(12) if int(rpc('eth_getStorageAt',[w,mp(known[0],s),hex(B)]),16)==1];print('signers',len(known),'quorum',q,'slots',sl)
    DS=keccak(encode(['bytes32','bytes32','bytes32','uint256','address','bytes32'],[bytes.fromhex(get(w,'EIP712DOMAIN_TYPEHASH()')[2:]),bytes.fromhex(get(w,'NAME_HASH()')[2:]),bytes.fromhex(get(w,'VERSION_HASH()')[2:]),1,w,bytes.fromhex(get(w,'SALT()')[2:])]))
    n=int(get(w,'nonce()'),16);d=tr(t,bal(t,w))
    h=keccak(b'\x19\x01'+DS+keccak(encode(['bytes32','address','bytes32','uint256','address','uint256'],[bytes.fromhex(get(w,'MULTISIGN_TYPEHASH()')[2:]),t,keccak(d),n,X,500000])))
    def mk(ks):
        g=[rsv(k,h) for k in ks];return cd('execute(uint8[],bytes32[],bytes32[],address,address,uint256,bytes)',['uint8[]','bytes32[]','bytes32[]','address','address','uint256','bytes'],[[x[0] for x in g],[x[1] for x in g],[x[2] for x in g],X,t,500000,d])
    return run('MultiSign',w,t,mk,K,lambda A:{mp(a,s):one for a in A for s in sl},q)
def nxv(w,t):
    q=int(get(w,'getThreshold()'),16);ow=decode(['address[]'],bytes.fromhex(get(w,'getOwners()')[2:]))[0]
    sl=[s for s in range(12) if int(rpc('eth_getStorageAt',[w,mp(ow[0],s),hex(B)]),16)];print('owners',len(ow),'threshold',q,'slot',sl)
    d=tr(t,bal(t,w)) if t else b'';to=t or Y;v=0 if t else bal(None,w);nn=987654321
    h=bytes.fromhex(ec(w,'0x'+cd('getTransactionHash(address,uint256,bytes,uint8,uint256)',['address','uint256','bytes','uint8','uint256'],[to,v,d,0,nn]).hex())[2:])
    mk=lambda ks:cd('execTransaction(address,uint256,bytes,uint8,uint256,bytes)',['address','uint256','bytes','uint8','uint256','bytes'],[to,v,d,0,nn,b''.join(sign(k,h) for k in ks)])
    return run('NXV',w,t,mk,K,lambda A:{mp(a,s):one for a in A for s in sl[:1]},q)
def ownbit(w,t,kind):
    q=int(get(w,'getRequired()'),16);ow=decode(['address[]'],bytes.fromhex(get(w,'getOwners()')[2:]))[0];nn=int(get(w,'getSpendNonce()'),16)
    sl=[s for s in range(4) if int(rpc('eth_getStorageAt',[w,mp(ow[0],s),hex(B)]),16)==1];print('owners',len(ow),'required',q,'nonce',nn,'slot',sl)
    a=lambda x:bytes.fromhex(x[2:]);amt=bal(t,w)
    if kind=='old':
        h=ms(keccak(a(w)+a(t)+a(X)+W(amt)+W(nn)))
        mk=lambda ks:cd('spendERC20(address,address,uint256,uint8[],bytes32[],bytes32[])',['address','address','uint256','uint8[]','bytes32[]','bytes32[]'],[X,t,amt]+[[g(k)[i]-(27 if i==0 else 0) for k in ks] if i==0 else [g(k)[i] for k in ks] for i in range(3)])
    else:
        to,v,d=(t,0,tr(t,amt)) if t else (Y,amt,b'')
        h=ms(keccak(a(w)+a(to)+W(v)+d+W(nn)+(W(1) if kind=='chain' else b'')))
        mk=lambda ks:cd('spend(address,uint256,uint8[],bytes32[],bytes32[],bytes)',['address','uint256','uint8[]','bytes32[]','bytes32[]','bytes'],[to,v]+[[g(k)[0]-27 for k in ks],[g(k)[1] for k in ks],[g(k)[2] for k in ks]]+[d])
    g=lambda k:rsv(k,h)
    return run('Ownbit',w,t,mk,K,lambda A:{mp(x,sl[0]):one for x in A},q)
def msw(w,t):
    q=int(get(w,'required()'),16);amt=bal(t,w);d=tr(t,amt) if t else b'';to,v=(t,0) if t else (Y,amt);tx=(123456789,to,v,d,False)
    h=bytes.fromhex(ec(w,'0x'+cd('getTransactionMessage((uint256,address,uint256,bytes,bool))',['(uint256,address,uint256,bytes,bool)'],[tx]).hex())[2:])
    def mk(ks): return cd('batchSignature((uint256,address,uint256,bytes,bool),(address,uint8,bytes32,bytes32)[])',['(uint256,address,uint256,bytes,bool)','(address,uint8,bytes32,bytes32)[]'],[tx,[(addr(k),)+rsv(k,h) for k in ks]])
    print('required',q,'owners',len(decode(['address[]'],bytes.fromhex(get(w,'getOwners()')[2:]))[0]),'hold',bal(None,w),bal(U,w),bal(UT,w));return run('MultiSigWallet',w,t,mk,K,lambda A:{mp(a,2):one for a in A},q)
def zk(w,t):
    amt=bal(t,w);ts=int(rpc('eth_getBlockByNumber',[hex(B),False])['timestamp'],16)+3600;oid=99887766;a=lambda x:bytes.fromhex(x[2:])
    print('hold',bal(None,w),bal(U,w),bal(UT,w),[rpc('eth_getStorageAt',[w,hex(i),hex(B)])[-6:] for i in range(5)])
    if t: h=ms(keccak(b'ERC20'+a(X)+W(amt)+a(t)+W(ts)+W(oid)+a(w)+W(1)));mk=lambda ks:cd('withdrawErc20(address,uint256,address,uint256,uint256,address[],bytes[])',['address','uint256','address','uint256','uint256','address[]','bytes[]'],[X,amt,t,ts,oid,[addr(k) for k in ks],[sign(k,h) for k in ks]])
    else: h=ms(keccak(b'ETHER'+a(X)+W(amt)+W(ts)+W(oid)+a(w)+W(1)));mk=lambda ks:cd('withdrawETH(address,uint256,uint256,uint256,address[],bytes[])',['address','uint256','uint256','uint256','address[]','bytes[]'],[X,amt,ts,oid,[addr(k) for k in ks],[sign(k,h) for k in ks]])
    s0=[s for s in range(5) if int(rpc('eth_getStorageAt',[w,hex(s),hex(B)]),16)==3][0];e=int.from_bytes(keccak(W(s0)),'big')
    return run('zkLink pool',w,t,mk,K,lambda A:{f'0x{e+i:064x}':'0x'+pad(x).hex() for i,x in enumerate(A)},2)
def hold(w): return {n:bal(t,w) for n,t in (('ETH',None),('USDC',U),('USDT',UT),('RLUSD',RL))}
if __name__=='__main__':
    J=[(multisign,'0xd48ede10152fcad67621fc5a6ae30b5b79fedd68',RL),(multisign,'0xf8a1c5c010c4028123fcbe75391f588b74e69b83',RL),(multisign,'0xa2eea193444b16fe2d18cfe977aceeea6dd9c367',RL),(nxv,'0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d',UT),(nxv,'0xe7bfde727524f913118cb7756cde33af1ff29071',UT),(nxv,'0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81',UT),(ownbit,'0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754',UT,'n'),(ownbit,'0x5481fd7c9b121135f2425c58bc55972621e3e44f',UT,'n'),(ownbit,'0x38968cd2ab1630c74769f7a90d173c243c6a3dcd',None,'chain'),(ownbit,'0xac48c3712cc677d59566c37e6eb5eccccd207d1b',UT,'old'),(msw,'0x139cfd93dbaf2682b2ceae7aef2465470cfb9ee3',UT),(zk,'0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1',UT)]
    for f,w,*r in [J[int(i)] for i in sys.argv[1].split(',')]:
        print('--',w,hold(w))
        try:RES[w]=f(w,*r)
        except Exception as e:print('FAIL',w,type(e).__name__,str(e)[:200],flush=True)
    yaml.safe_dump(RES,open(f'/tmp/w9/w21-{sys.argv[1]}.yaml','w'))
