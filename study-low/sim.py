import json,urllib.request,pyrevm,re,sys
from Crypto.Hash import keccak
from eth_abi import encode,decode
from eth_keys import keys
U='http://127.0.0.1:8546/s4338'; N=26_700_000
def rpc(m,*p): return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=list(p))).encode(),{'content-type':'application/json'}),timeout=60)).get('result')
k=lambda b:keccak.new(digest_bits=256,data=b).digest(); sel=lambda s:k(s.encode())[:4]; bx=lambda a:bytes.fromhex(a[2:]); I=lambda y:int.from_bytes(y,'big'); w32=lambda a:bx(a).rjust(32,b'\0'); ad=lambda y:'0x'+y[-20:].hex()
def split(ty):
    T=[];d=0;cur=''
    for ch in ty:
        if ch==',' and d==0: T.append(cur);cur='';continue
        d+=(ch=='(')-(ch==')');cur+=ch
    return T+[cur] if cur else T
def cd(f,*a):
    T=split(re.findall(r'^\w+\((.*)\)$',f)[0]); return sel(f)+(encode(T,a) if T else b'')
ME='0x'+'be'*20
SK=[keys.PrivateKey(bytes([0x11+i])*32) for i in range(20)]; SK.sort(key=lambda s:s.public_key.to_canonical_address()); ADR=['0x'+s.public_key.to_canonical_address().hex() for s in SK]
def sig(i,h,v27=True):
    s=SK[i].sign_msg_hash(h); return s.r.to_bytes(32,'big')+s.s.to_bytes(32,'big')+bytes([s.v+(27 if v27 else 0)])
eth191=lambda h:k(b'\x19Ethereum Signed Message:\n32'+h)
class Sim:
    def __init__(s,n=N):
        s.b=rpc('eth_getBlockByNumber',hex(n),False); s.ts=int(s.b['timestamp'],16); s.n=n; s.e=pyrevm.EVM(fork_url=U,fork_block=hex(n),spec_id='PRAGUE'); s.warp(12)
    def warp(s,dt): s.now=s.ts+dt; s.e.set_block_env(pyrevm.BlockEnv(number=s.n+max(1,dt//12),timestamp=s.now,coinbase=s.b['miner'],basefee=0,gas_limit=10**9,prevrandao=b'\1'*32))
    def raw(s,to,data,fr=ME,val=0,st=False,gas=60_000_000):
        if not st and s.e.basic(fr).code and len(s.e.basic(fr).code)>1:
            i=s.e.basic(fr); s.e.insert_account_info(fr,pyrevm.AccountInfo(balance=i.balance,nonce=i.nonce))
        if val: s.e.set_balance(fr,s.e.get_balance(fr)+val)
        try: return bytes(s.e.message_call(caller=fr,to=to,calldata=data,value=val,gas=gas,is_static=st))
        except Exception as x: return 'FAIL '+str(x)[:420]
    def c(s,to,f,*a,fr=ME,val=0): return s.raw(to,cd(f,*a),fr,val)
    def v(s,to,f,*a): return s.raw(to,cd(f,*a),st=True)
    def vi(s,to,f,*a): r=s.v(to,f,*a); return I(r) if not isinstance(r,str) else r
    def va(s,to,f,*a): r=s.v(to,f,*a); return ad(r) if not isinstance(r,str) else r
    def bal(s,t,a): return s.vi(t,'balanceOf(address)',a)
    def st(s,a,slot,val): s.e.insert_account_storage(a,slot if isinstance(slot,int) else I(slot),val if isinstance(val,int) else I(val))
    def sl(s,a,slot): return s.e.storage(a,slot if isinstance(slot,int) else I(slot))
    def code(s,a,c): s.e.insert_account_info(a,pyrevm.AccountInfo(balance=s.e.get_balance(a),nonce=1,code=bytes.fromhex(c)))
RET1='600160005260206000f3'
ok=lambda x:x if isinstance(x,str) else 'ok'
TOK=dict(USDC=('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',6),USDT=('0xdac17f958d2ee523a2206206994597c13d831ec7',6),DAI=('0x6b175474e89094c44da98b954eedeac495271d0f',18),WETH=('0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2',18),WBTC=('0x2260fac5e5542a773aa44fbcfedf7c193bc2c599',8),wstETH=('0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0',18),weETH=('0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee',18))
