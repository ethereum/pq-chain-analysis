# wallets that fall to fewer keys than they ask for, because an owner that is a Safe obeys keys that are owners too
from run import *
Z='0x'+'0'*40; f=Fork(26740000,8683)
A='0xf9862efc1704ac05e687f66e5cd8c130e5663ce2'; Bb='0x6c927e5b7b895e7f41fbe8b35328ad2d5e324e79'; C='0x8cba03426478b7877a7426277654ab3506bbc932'
ks=['0xd66a0fc924fab7476d35afe5941856ef76ba0839','0xcfcf3c9ed3d97db54c99bdd197e59952a0973f6e','0xb51f89dea7df709cebb4809b40c6431361e61d0d']; X='0x'+'44'*20
SG='(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,'
def ex(s,own,to,d,by):
    n=int(f.sc(s,'nonce()'),16); h=hb(f.sc(s,'getTransactionHash'+SG+'uint256)',(to,0,hb(d),0,0,0,0,Z,Z,n))); return h,cd('execTransaction'+SG+'bytes)',(to,0,hb(d),0,0,0,0,Z,Z,b''.join(bytes(12)+hb(o)+bytes(32)+b'\1' for o in sorted(own,key=lambda x:int(x,16)))))
def approve(s,h,keys): return [f.tx(o,s,cd('approveHash(bytes32)',(h,)))['ok'] for o in keys]
def go(to,d,n,bridge=True):
    # n keys approve on A; with bridge, C orders B to approve on A too
    u=ks[:n]; hA,eA=ex(A,u+([Bb] if bridge else []),to,d,None); approve(A,hA,u)
    if bridge:
        hB,eB=ex(Bb,[C],A,cd('approveHash(bytes32)',(hA,)),None); hC,eC=ex(C,u,Bb,eB,None); approve(C,hC,u); x=f.tx(u[0],C,eC); print('     the inner Safes approve:',x['ok'] and int(f.sc(A,'approvedHashes(address,bytes32)',(Bb,hA)),16)==1)
    return f.tx(u[0],A,eA)
try:
    for a in(A,Bb,C): print(a[:10],'needs',int(f.sc(a,'getThreshold()'),16))
    for o in ks: f.rpc('anvil_setBalance',[o,hex(10**19)])
    for nm,P in(('apxUSD','0x0e9ca42bc60be25f9a67f52173067cc0bb405bb5'),('apyUSD','0x0f1bac2ea0311130da778c1ca287204338739f73')):
        T='0x'+f.sc(P,'getToken()')[-40:]; b=int(f.sc(T,'balanceOf(address)',(P,)),16); d=cd('setRebalancer(address)',(X,)); print(nm,'pool holds',b/1e18)
        sn=f.rpc('evm_snapshot',[]); x=go(P,d,3,False); print('  three keys without the inner Safes:','passed' if x['ok'] else 'refused'); f.rpc('evm_revert',[sn]); sn=f.rpc('evm_snapshot',[])
        x=go(P,d,2); print('  two keys with them:','passed' if x['ok'] else 'refused'); f.rpc('evm_revert',[sn])
        x=go(P,d,3); print('  three keys with them name a stranger the rebalancer:','passed' if x['ok'] else 'refused'); f.rpc('anvil_setBalance',[X,hex(10**19)]); y=f.tx(X,P,cd('withdrawLiquidity(uint256)',(b,))); print('  the stranger takes',int(f.sc(T,'balanceOf(address)',(X,)),16)/1e18,'| left',int(f.sc(T,'balanceOf(address)',(P,)),16))
finally: print('END'); f.close()
