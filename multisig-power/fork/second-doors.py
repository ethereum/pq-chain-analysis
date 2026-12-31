# four groups the count had set aside: orders by real Safe transactions on a fork
import sys; from run import *
from eth_abi import encode
N=json.load(open('../dpow/nest.json')); I.update({k:tuple(v) for k,v in N['I'].items()}); KD.update(N['K'])
ME='0x00000000000000000000000000000000000a77ac'; E=lambda sg,*a:'0x'+(keccak(text=sg)[:4]+encode([x for x in sg[sg.index('(')+1:-1].split(',') if x] if '(uint256,uint256))' not in sg else ['address','(uint256,uint256)'],list(a))).hex(); hb_=lambda h:bytes.fromhex(h[2:])
LINK='0x514910771af9ca656af840dff83e8264ecf986ca'; USDC='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'; USDT='0xdac17f958d2ee523a2206206994597c13d831ec7'; WBTC='0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'; M3='0xca11bde05977b3631167028862be2a173976ca11'
def step(n,x): print('  ',n+':',x['ok'] or why(x),flush=True); return x
f=Fork(BLK,8675)
try:
    r=Run(f); b=lambda t,a:int(f.sc(t,'balanceOf(address)',(a,)),16) if t else int(f.rpc('eth_getBalance',[a,'latest']),16)
    W=sys.argv[1:] or ['eth','comet','fact','link']
    if 'eth' in W:
        V='0x19449f0f696703aa3b1485dfa2d855f33659397a'; S='0x482baa3f0c683dcb8d7c518cfd6fd5ad716d34c5'; q=b(None,V); d=E('sendEth(address,uint256)',ME,q); print('## ETH vault',V[:10],'by',S[:10],'keys',len(keys(S))); step('one key short',r.ms(S,V,d,short=True)); step('all keys',r.ms(S,V,d)); print('   before',q/1e18,'ETH, left',b(None,V)/1e18,'test account got',b(None,ME)/1e18)
    if 'comet' in W:
        C='0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'; S='0x4f05f11ca5de8946958d58ad765f16755f23b113'; A=[USDC]+['0x'+f.sc(C,'getAssetInfo(uint8)',(i,))[2+64+24:2+128] for i in range(int(f.sc(C,'numAssets()'),16))]; print('## Compound market',C[:10],'by',S[:10],'keys',len(keys(S)))
        for i,a in enumerate(A):
            q=b(a,C); d=E('approveThis(address,address,uint256)',ME,a,q)
            if i==0: step('one key short',r.ms(S,C,d,short=True))
            x=r.ms(S,C,d); f.rpc('anvil_setBalance',[ME,hex(10**19)]); y=f.tx(ME,a,E('transferFrom(address,address,uint256)',C,ME,q)); print('  ',a[:10],'approved',x['ok'],'taken',y['ok'],'before',q,'left',b(a,C),flush=True)
    if 'fact' in W:
        S='0xc2a61fe73ae1542194027d0f6948a03898f7d0d6'; D='0xa69d9c4a01f3030ae00514616de6408fab9507be'; MS='0x813405be3b0e28cb52994770f84ecaae2c4785f6'; v1,v2='0x4f0894033e21621ebb64d70e738558463622f105','0xf56eb5350306233247aa7d477e1a1116dd2c29ca'; L=[(USDT,v1),(WBTC,v1),(None,v1),(USDT,v2),(USDC,v2)]; q=[b(t,a) for t,a in L]; print('## custody factory',D[:10],'by',S[:10],'keys',len(keys(S))); d=E('update(address)',M3); step('one key short',r.ms(S,D,d,short=True)); step('new code for the multisig, all keys',r.ms(S,D,d))
        cs=[(a,False,hb_(E('withdrawERC20(address,address,uint256)',ME,t,x)) if t else hb_(E('withdraw(address,uint256)',ME,x))) for (t,a),x in zip(L,q)]; y=step('the new code withdraws from two vaults',f.tx('0x'+'22'*20,MS,'0x'+(keccak(text='aggregate3((address,bool,bytes)[])')[:4]+encode(['(address,bool,bytes)[]'],[cs])).hex())); print('   before',q,'left',[b(t,a) for t,a in L],'test account got',[b(t,ME) for t in(USDT,WBTC,USDC)])
    if 'link' in W:
        S='0x7e10a625710ce59d9039b25d3d7d4a7dd5891c68'; T='0xf5df3d2750e3b18b1caa2b7e30796973bb9be715'; P='0xa1d76a7ca72128541e9fcacafbda3a92ef94fdc5'; ops=json.load(open('../dten/clops.json')); q=b(LINK,P); D=int(f.sc(T,'getMinDelay()'),16); print('## Chainlink operator pool',P[:10],'by',S[:10],'keys',len(keys(S)),'delay',D); a=E('addSlasher(address,(uint256,uint256))',ME,(1,2**100))
        z=bytes(32); cl=[(P,0,hb_(a))]
        src=f.rpc('eth_getCode',[T,'latest']); batch='(address,uint256,bytes)[],bytes32,bytes32'; has=keccak(text='scheduleBatch('+batch+',uint256)')[:4].hex() in src; D=int(f.rpc('eth_call',[{'to':T,'data':'0x'+(keccak(text='getMinDelay((address,uint256,bytes)[])')[:4]+encode(['(address,uint256,bytes)[]'],[cl])).hex()},'latest']),16); print('   wait for this call',D,'seconds')
        if has: sch=keccak(text='scheduleBatch('+batch+',uint256)')[:4]+encode(['(address,uint256,bytes)[]','bytes32','bytes32','uint256'],[cl,z,z,D]); ex=keccak(text='executeBatch('+batch+')')[:4]+encode(['(address,uint256,bytes)[]','bytes32','bytes32'],[cl,z,z])
        else: sch=keccak(text='schedule(address,uint256,bytes,bytes32,bytes32,uint256)')[:4]+encode(['address','uint256','bytes','bytes32','bytes32','uint256'],[P,0,hb_(a),z,z,D]); ex=keccak(text='execute(address,uint256,bytes,bytes32,bytes32)')[:4]+encode(['address','uint256','bytes','bytes32','bytes32'],[P,0,hb_(a),z,z])
        sch,ex='0x'+sch.hex(),'0x'+ex.hex(); step('order, one key short',r.ms(S,T,sch,short=True)); step('order, all keys',r.ms(S,T,sch)); step('run at once',r.ms(S,T,ex)); f.rpc('evm_increaseTime',[D]); f.rpc('evm_mine',[]); step('run after the wait',r.ms(S,T,ex)); f.rpc('anvil_setBalance',[ME,hex(10**19)])
        step('the new slasher pays itself',f.tx(ME,P,E('slashAndReward(address[],address,uint256,uint256)',ops,ME,2**100//len(ops),2**100),gas=29000000)); print('   before',q/1e18,'LINK, left',b(LINK,P)/1e18,'test account got',b(LINK,ME)/1e18)
finally: print('END'); f.close()
