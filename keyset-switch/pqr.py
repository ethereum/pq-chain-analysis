import functools,sys; print=functools.partial(print,flush=True)
from fk import *
from eth_abi.packed import encode_packed
f=Fork.at(int(__import__("os").environ.get("FP","8611"))); I=lambda x:int(x,16) if isinstance(x,str) and len(x)>2 else x; ME='0x'+'be'*20; ANY='0x'+'44'*20; DEAD='0x'+'00'*18+'dead'
K1=Account.from_key(w(1)); K2=Account.from_key(w(2)); bx=lambda a:bytes.fromhex(a[2:])
bc=lambda n:json.load(open(f'pq/out/PQ.sol/{n}.json'))['bytecode']['object']
def dep(code):
    f.rpc('anvil_setBalance',[ANY,hex(10**20)]); h=f.rpc('eth_sendTransaction',[{'from':ANY,'data':code,'gas':hex(5000000),'gasPrice':'0x0'}]); 
    for _ in range(100):
        r=f.rpc('eth_getTransactionReceipt',[h])
        if r: return r['contractAddress']
        time.sleep(.2)
def why(r):
    if r.get('ok'): return 'ok'
    if 'ok' not in r: return str(r)[:200]
    d=str((r['why'].get('err') if isinstance(r['why'],dict) else r['why'])); return 'refused: '+d[:110]
sec=lambda n,i,b:keccak(b'secret %d %d %d'%(n,i,b))
def pk(n): return keccak(b''.join(keccak(sec(n,i,b)) for i in range(256) for b in(0,1)))
class Own:
    def __init__(s): s.n=0; s.a=dep(bc('PQ')+pk(0).hex())
    def data(s,calls,forge=None):
        nx=pk(s.n+1); m=int.from_bytes(keccak(encode(['address','bytes32','address[]','bytes[]'],[s.a,nx,[c[0] for c in calls],[bytes.fromhex(c[1][2:]) for c in calls]])),'big')
        if forge: calls=forge
        sg=[sec(s.n,i,m>>i&1) for i in range(256)]; ot=[keccak(sec(s.n,i,1-(m>>i&1))) for i in range(256)]
        return cd('go(bytes32,address[],bytes[],bytes32[256],bytes32[256])',(nx,[c[0] for c in calls],[bytes.fromhex(c[1][2:]) for c in calls],sg,ot))
    def go(s,calls,forge=None,gas=20000000):
        r=f.tx(ANY,s.a,s.data(calls,forge),gas=gas)
        if r.get('ok'): s.n+=1; s.gas=int(r['gasUsed'],16)
        return why(r)
pre=lambda h:keccak(b'\x19Ethereum Signed Message:\n32'+h)
def sg(h,k=K1): z=Account.unsafe_sign_hash(h,k.key); return w(z.r)+w(z.s)+bytes([z.v])
def warp(t): f.rpc('evm_increaseTime',[t]); f.rpc('evm_mine',[])
vi=lambda n:bytes([n]) if n<128 else bytes([n&127|128])+vi(n>>7)
by=lambda t,b:bytes([t<<3|2])+vi(len(b))+b
SIG='(bytes,bytes[],address[],uint256[])'; nn=[0]
def relay(tok,amt,to=ME): nn[0]+=1; return by(1,bx(to))+by(2,bx(to))+by(3,bx(tok))+by(4,amt.to_bytes(32,'big').lstrip(b'\0'))+bytes([5<<3])+vi(56)+bytes([6<<3])+vi(1)+by(7,keccak(b'q%d'%nn[0]))
def wd(tok,amt,to=ME): nn[0]+=1; return by(1,bx(tok))+by(2,bx(to))+by(3,amt.to_bytes(32,'big').lstrip(b'\0'))+by(4,bx(to))+bytes([5<<3])+vi(56)+by(6,keccak(b'q%d'%nn[0]))
dom=lambda a,s:keccak(w(1)+bx(a)+s)
USDC='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'; USDT='0xdac17f958d2ee523a2206206994597c13d831ec7'; WETH='0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
B=lambda t,a:I(f.sc(t,'balanceOf(address)',(a,)))
own=lambda a,o,n:why(f.tx(o,a,cd('transferOwnership(address)',(n,))))
ownr=lambda a:'0x'+f.sc(a,'owner()')[-40:]
