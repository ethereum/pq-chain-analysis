import sys
args=sys.argv[1:];sys.argv=['x','']
from w21 import *
import w21
a=lambda x:bytes.fromhex(x[2:]);ts=int(rpc('eth_getBlockByNumber',[hex(B),False])['timestamp'],16);OUT={}
def callersig(w,t,slots,hashfn,mkfn,name):
    """2 of 3: K[0] is the caller, the other key signs"""
    C=addr(K[0]);X0=w21.X;w21.X=C
    try:
        amt=bal(t,w);h=hashfn(C if t else Y,amt)
        def mk(ks): return mkfn(C if t else Y,amt,sign(ks[-1],h))
        r=run(name,w,t,mk,K,slots,2);r['X']=C;return r
    finally:w21.X=X0
MAPS=lambda s:(lambda A:{mp(x,s):one for x in A})
def ARR(s): e=int.from_bytes(keccak(W(s)),'big');return lambda A:{f'0x{e+i:064x}':'0x'+pad(x).hex() for i,x in enumerate(A)}
def ws(w,t,slots,pre=False):
    exp=ts+3600;sq=int(get(w,'getNextSequenceId()'),16);print('seq',sq,'slot0',rpc('eth_getStorageAt',[w,'0x0',hex(B)])[-4:])
    if t: hf=lambda to,v:keccak(b'ERC20'+a(to)+W(v)+a(t)+W(exp)+W(sq));mf=lambda to,v,s:cd('sendMultiSigToken(address,uint256,address,uint256,uint256,bytes)',['address','uint256','address','uint256','uint256','bytes'],[to,v,t,exp,sq,s])
    else: hf=lambda to,v:keccak(b'ETHER'+a(to)+W(v)+W(exp)+W(sq));mf=lambda to,v,s:cd('sendMultiSig(address,uint256,bytes,uint256,uint256,bytes)',['address','uint256','bytes','uint256','uint256','bytes'],[to,v,b'',exp,sq,s])
    if pre: g=hf;hf=lambda to,v:ms(g(to,v))
    return callersig(w,t,slots,hf,mf,'WalletSimple')
def b97(w):
    exp=ts+3600;sq=int(get(w,'getNextSequenceId()'),16)
    hf=lambda to,v:keccak(b'ETHER'+a(to)+W(v)+W(exp)+W(sq))
    mf=lambda to,v,s:bytes.fromhex('97f6c448')+encode(['uint256','uint256','bytes','uint256','address','bytes'],[v,exp,b'',sq,to,s])
    return callersig(w,None,ARR(0),hf,mf,'97f6c448')
def sms(w):
    ds=a(rpc('eth_getStorageAt',[w,'0x0',hex(B)]));n=int(get(w,'nonce()'),16);q=int(get(w,'threshold()'),16);amt=bal(None,w)
    TH=keccak(b'MultiSigTransaction(address destination,uint256 value,bytes data,uint256 nonce,address executor,uint256 gasLimit)')
    h=keccak(b'\x19\x01'+ds+keccak(TH+pad(Y)+W(amt)+keccak(b'')+W(n)+pad(X)+W(500000)));print('threshold',q,'nonce',n)
    def mk(ks):
        g=[rsv(k,h) for k in ks];return cd('execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)',['uint8[]','bytes32[]','bytes32[]','address','uint256','bytes','address','uint256'],[[x[0] for x in g],[x[1] for x in g],[x[2] for x in g],Y,amt,b'',X,500000])
    return run('SimpleMultiSig',w,None,mk,K,MAPS(3),q)
def sp(w,t):
    q=int(rpc('eth_getStorageAt',[w,'0x4',hex(B)]),16);nn=int(rpc('eth_getStorageAt',[w,'0x3',hex(B)]),16);amt=bal(t,w);R=X if t else Y;tk=t or '0x'+'ee'*20
    m=a(rpc('eth_call',[{'to':w,'data':'0xc1278cc5'+(pad(R)+W(amt)+pad(tk)+W(nn)).hex()},hex(B)]));h=ms(m);print('signerNum',q,'nonce',nn)
    def mk(ks):
        g=[rsv(k,h) for k in ks];return bytes.fromhex('0adcf464')+encode(['address','uint256','address','uint8[]','bytes32[]','bytes32[]'],[R,amt,tk,[x[0] for x in g],[x[1] for x in g],[x[2] for x in g]])
    return run('spend',w,t,mk,K,MAPS(1),q)
J=dict(ws9=(ws,'0x999d6bbd1dd57e23ffde246fb2ca7afd5b36ac37',None,MAPS(0)),b7=(b97,'0x794c60af4541a30e6c7e9684c96331b1d55e282f'),c6=(ws,'0xc6e50432a79674e9b8ca0c158246302a658a067c',U,ARR(0)),c6p=(ws,'0xc6e50432a79674e9b8ca0c158246302a658a067c',U,ARR(0),True),e2=(sms,'0xe2d86d998a497211648db0a18883e6b9d25d0400'),s8=(sp,'0x8668ae237a1ce6ec475a1ca19b1415e56912f025',None))
if __name__=='__main__':
    for i in (args or J):
        f,w,*r=J[i];print('--',i,w,hold(w))
        try:
            x=f(w,*r)
            if x['r_take'][:3]!='ERR':OUT[w]=x
        except Exception as e:print('FAIL',w,type(e).__name__,str(e)[:200],flush=True)
    yaml.safe_dump(OUT,open('/tmp/w9/w4a.yaml','w'))
