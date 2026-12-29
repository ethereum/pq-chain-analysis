import sys
ARGS=sys.argv[1:];sys.argv=['x','']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/w6.py').read().split("if __name__")[0])
def quorum(w,member,banker,caller,sigv,innerhash,t=U):
    """two forged members add a test key to the signer list and USDC to the caller list, then USDC pays on the test key's signature"""
    amt=bal(t,w);nn=b'\x55'*32;vb=ts+3600;BK=0xBA4E;D=a_(get(U,'DOMAIN_SEPARATOR()'))
    TH=keccak(b'TransferWithAuthorization(address from,address to,uint256 value,uint256 validAfter,uint256 validBefore,bytes32 nonce)')
    h=keccak(b'\x19\x01'+D+keccak(TH+encode(['address','address','uint256','uint256','uint256','bytes32'],[w,X,amt,0,vb,nn])))
    def step(sel_,act,ctr,addrs,ks):
        c=int(rpc('eth_getStorageAt',[w,hex(ctr),hex(B)]),16);q=innerhash(act,keccak(W(c)+b''.join(pad(x) for x in addrs)))
        return (w,bytes.fromhex(sel_)+encode(['address[]','bytes','bytes'],[addrs]+[sigv(sign(k,q)) for k in ks]))
    pay=(U,cd('transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,bytes)',['address','address','uint256','uint256','uint256','bytes32','bytes'],[w,X,amt,0,vb,nn,sigv(sign(BK,ms(h)))]))
    R={'w':w,'t':t,'amt':amt,'n':2,'b0':bal(t,X)};final=(t,cd('balanceOf(address)',['address'],[X]))
    for nm,ks,A in(('take',K[:2],K[:2]),('short',[K[0],0xBAD],K[:2]),('dup',[K[0],K[0]],K[:1]),('real',K[:2],[])):
        ov={X:{'code':seq([step(*banker,[addr(BK)],ks),step(*caller,[U],ks),pay],final)}}
        if A:ov[w]={'stateDiff':{mp(addr(k),member):one for k in A}}
        R[nm]=ov;R['r_'+nm]=ec(X,'0x00000000',ov)
    ok=R['r_take'][:3]!='ERR' and int(R['r_take'],16)-R['b0']==amt;R['ok']=ok
    print(w[:10],amt,'TAKEN' if ok else R['r_take'][:160],'| short',R['r_short'][:80],'| twice',R['r_dup'][:80],'| not listed',R['r_real'][:80],flush=True)
    if ok:OUT[w]=R
def ca0():
    w='0xca0f3f9200e14c07ff848ef42e2a678c2189eb24'
    quorum(w,6,('fa428fba',9,0x13),('356fbfe1',0xd,0x17),lambda s:s[64:]+s[:64],lambda act,H:ms(keccak(b'\x19'+bytes([act])+W(1)+a_(w)+H)))
def a89():
    w='0x00000000a892451ab99290edbf4179f0c90f078f'
    for c in('729df14c','7643dd76'):
        quorum(w,5,('fa428fba',9,0x12),(c,0xd,0x16),lambda s:s[64:]+s[:64],lambda act,H:keccak(b'\x19'+bytes([act])+W(1)+a_(w)+H))
if __name__=='__main__':
    for i in ARGS:globals()[i]()
    yaml.safe_dump(OUT,open('/tmp/w9/w8-%s.yaml'%'-'.join(ARGS),'w'))
