from lz2 import *
MYEID=30101; EXP=4*10**9
KEYS=sorted([Account.from_key(kk(b'uncarded test key %d'%i)) for i in range(12)],key=lambda a:int(a.address,16))
EPT='(uint32,address,bytes,uint256,bytes)'
def dvn_ov(d,n): return {d:{'stateDiff':{'0x'+mpa(x.address,w(s)).hex():'0x'+w(1).hex() for x in KEYS[:n] for s in range(0,16)}}}
def sigs(vid,target,cd,q):
    h=kk(vid.to_bytes(4,'big')+bytes.fromhex(target[2:])+w(EXP)+cd); m=kk(b'\x19Ethereum Signed Message:\n32'+h); return b''.join(Account.unsafe_sign_hash(m,x.key).signature for x in KEYS[:q])
def steps(a,eid,msg,skip=(),forge=True,drop=None):
    lib,peer,u,ln,ino=info(a,eid); nonce=ino+1; dv=list(u[4])+list(u[5])[:u[3]]
    guid=kk(nonce.to_bytes(8,'big')+eid.to_bytes(4,'big')+peer+MYEID.to_bytes(4,'big')+bytes.fromhex(a[2:]).rjust(32,b'\0'))
    hdr=b'\1'+nonce.to_bytes(8,'big')+eid.to_bytes(4,'big')+peer+MYEID.to_bytes(4,'big')+bytes.fromhex(a[2:]).rjust(32,b'\0'); ph=kk(guid+msg); calls=[]; ov={}; notes=[]
    for i,d in enumerate(dv):
        q=dc(mm([(d,'quorum()',())])[0],'uint64'); vid=dc(mm([(d,'vid()',())])[0],'uint32'); n=q if d!=drop else q-1
        if forge: ov.update(dvn_ov(d,n))
        cd=encode(['address'],[ST]); calls.append((d,k(f'quorumChangeAdmin({EPT})')[:4]+encode([EPT],[(vid,d,cd,EXP,sigs(vid,d,cd,q))])))
        cv=k('verify(bytes,bytes32,uint64)')[:4]+encode(['bytes','bytes32','uint64'],[hdr,ph,2**60]); calls.append((d,k(f'execute({EPT}[])')[:4]+encode([EPT+'[]'],[[(vid,lib,cv,EXP,sigs(vid,lib,cv,q))]])))
        notes.append((d[:10],q))
    calls.append((lib,k('commitVerification(bytes,bytes32)')[:4]+encode(['bytes','bytes32'],[hdr,ph])))
    calls.append((E2,k('lzReceive((uint32,bytes32,uint64),address,bytes32,bytes,bytes)')[:4]+encode(['(uint32,bytes32,uint64)','address','bytes32','bytes','bytes'],[(eid,peer,nonce),a,guid,msg,b''])))
    return calls,ov,notes
def bal_run(calls,ov,t,to=T):
    q=(k('balanceOf(address)')[:4]+encode(['address'],[to])).ljust(64,b'\0'); f=b''
    c=b''.join(blk(x,y)+b'\x50' for x,y in calls)+push(q[:32])+b'\x5f\x52'+push(q[32:])+push(b'\x20')+b'\x52'+push(b'\x20')+b'\x5f'+push(b'\x24')+b'\x5f\x5f'+push(bytes.fromhex(t[2:]))+b'\x5a\xf1\x50'+push(b'\x20')+b'\x5f\xf3'
    r=rpc('eth_call',[{'from':T,'to':ST,'data':'0x00000000','gas':hex(30000000)},B,{ST:{'code':'0x'+c.hex()},**ov}]); return int(r,16) if isinstance(r,str) and len(r)==66 else str(r)[:200]
def oft(to,am,d,rate): return bytes.fromhex(to[2:]).rjust(32,b'\0')+(am//rate).to_bytes(8,'big')
if __name__=='__main__':
    a='0xafc34e2ed3037d5d52209ed27a93d6df46c07c35'; t=dc(mm([(a,'token()',())])[0],'address'); rate=dc(mm([(a,'decimalConversionRate()',())])[0],'uint256'); bal=dc(mm([(t,'balanceOf(address)',(a,))])[0],'uint256'); print('UB held',bal/1e18,rate)
    m=oft(T,bal,18,rate); dv0=None
    c,ov,n=steps(a,30184,m); print('dvns',n); print('all keys  :',bal_run(c,ov,t))
    print('one key short on the second verifier:',bal_run(*steps(a,30184,m,drop='0xd56e4eab23cb81f43168f9f45211eb027b9ac7cc')[:2],t))
    c2,ov2,_=steps(a,30184,m); print('no keys set:',bal_run(c2,{},t))
    # step by step success
    for i in range(1,len(c)+1):
        r=rpc('eth_call',[{'from':T,'to':ST,'data':'0x00000000','gas':hex(30000000)},B,{ST:{'code':'0x'+(b''.join(blk(x,y)+(b'\x50' if j<i-1 else b'\x5f\x52\x60\x20\x5f\xf3') for j,(x,y) in enumerate(c[:i]))).hex()},**ov}]); print(' step',i,c[i-1][0][:10],r[-1] if isinstance(r,str) else str(r)[:120])
