import os; os.environ['FP']='8613'
from pqr import *
X='0xbee3211ab312a8d065c4fef0247448e17a8da000'; OW='0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569'; P2='0x000000000022d473030f116ddee9f6b43ac78ba3'; TH='0x'+'c7'*20; T={'WETH':('0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2',18),'USDC':('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',6),'USDT':('0xdac17f958d2ee523a2206206994597c13d831ec7',6)}
bc2=json.load(open('pq/out/P1271.sol/P1271.json'))['bytecode']['object']; ow='0x'+f.sc(X,'owner()')[-40:]; print('owner',ow,'signer',f.call(X,'0x61acbdcb')[-40:],'holds',{k:B(a,X)/10**d for k,(a,d) in T.items()},'allow',{k:int(f.sc(a,'allowance(address,address)',(X,P2)),16)>10**30 for k,(a,d) in T.items()}); S=f.rpc('evm_snapshot',[])
DS=bytes.fromhex(f.sc(P2,'DOMAIN_SEPARATOR()')[2:]); TP=keccak(text='TokenPermissions(address token,uint256 amount)'); PT=keccak(text='PermitTransferFrom(TokenPermissions permitted,address spender,uint256 nonce,uint256 deadline)TokenPermissions(address token,uint256 amount)')
def dig(tok,am,non): return keccak(b'\x19\x01'+DS+keccak(PT+keccak(TP+encode(['address','uint256'],[tok,am]))+encode(['address','uint256','uint256'],[TH,non,2**40])))
def lam(m):
    m=int.from_bytes(m,'big'); return b''.join(sec(0,i,m>>i&1) for i in range(256))+b''.join(keccak(sec(0,i,1-(m>>i&1))) for i in range(256))
def pull(tok,am,non,sg): return f.tx(TH,P2,cd('permitTransferFrom(((address,uint256),uint256,uint256),(address,uint256),address,bytes)',(((tok,am),non,2**40),(TH,am),X,sg)),gas=9000000)
eth=lambda h:keccak(b'\x19Ethereum Signed Message:\n32'+h)
def ek(h,k=K1): z=Account.unsafe_sign_hash(eth(h),k.key); return w(z.r)+w(z.s)+bytes([z.v])
try:
    st=lambda a,fr=ow:why(f.tx(fr,X,'0x61bb41a7'+a[2:].lower().rjust(64,'0')))
    print('real signer, forged sig',why(pull(T['USDC'][0],10**6,1,ek(dig(T['USDC'][0],10**6,1))))[:90])
    print('test key planted as signer'); f.store(X,0x9a,int(K1.address,16)); s1=f.rpc('evm_snapshot',[])
    for i,(k,(a,d)) in enumerate(T.items()): h=B(a,X); print('BEFORE forged permit',k,why(pull(a,h,10+i,ek(dig(a,h,10+i)))),B(a,TH)/10**d)
    f.rpc('evm_revert',[s1]); s1=f.rpc('evm_snapshot',[]); Q=dep(bc2+pk(0).hex()); print('stranger',st(Q,ANY)[:70],'| SETTING owner names a hash-based signer',st(Q),f.call(X,'0x61acbdcb')[-40:])
    a,d=T['USDC']; print('AFTER forged ECDSA',why(pull(a,10**6,30,ek(dig(a,10**6,30))))[:90]); hh=dig(a,10**6,31); ok_=[why(pull(a,10**6,31,lam(m)))[:80] for m in (eth(hh),)]; print('hash-signed',ok_); 
    if ok_!=['ok']: print('hash-signed raw',why(pull(a,10**6,31,lam(hh)))[:90])
    print('owner withdraws anyway',why(f.tx(ow,X,cd('emergencyWithdraw(address,uint256)',(a,10**6))))[:90],B(a,ow)/1e6)
finally: print('back',f.rpc('evm_revert',[S]))
