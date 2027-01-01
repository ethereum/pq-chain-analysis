# escrows behind a carded contract's keys that don't go by a plain code change of the Safe's own proxy. usage: shared2.py PORT [hop custody gov celer]
import sys; from run import *
import run as R_
from shared import setup,EXT
T_={t['symbol']:t['address'].lower() for t in json.load(open('../../tools/tokens.json'))['tokens'] if t['symbol']!='ETH'}
ME=ATT; z=bytes(32); NOW=lambda f:int(f.rpc('eth_getBlockByNumber',['latest',False])['timestamp'],16)
def b(f,t,a): return int(f.rpc('eth_getBalance',[a,'latest']),16) if t is None else bal(f,t,a)
def say(*x): print('  ',*x,flush=True)
def res(r): return True if r.get('ok') else 'refused: '+why(r)
def warp(f,n): f.rpc('evm_increaseTime',[int(n)+1]); f.rpc('evm_mine',[])
def hop(f):
    S='0x1ec078551a5ac8f0f51fac57ffc48ea7d9a86e9d'; T='0x22e3f828b3f47dacfacd875d20bd5cc0879c96e7'; setup(f,S); r=Run(f); W='0x'+'97'*20; D=int(f.sc(T,'delay()'),16); print('## hop: Safe',S,'threshold',I[S][0],'keys used',len(keys(S)),'timelock wait',D,flush=True)
    ag='(address,uint256,string,bytes,uint256)'; C=[1,10,100,137,8453,42161,42170,59144]
    for n,a,t in (('USDC','0x3666f603cc164936c1b87e207f36beba4ac5f18a',T_['USDC']),('DAI','0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1',T_['DAI']),('USDT','0x3e4a3a4796d16c0cd582c382691998f7c06420b6',T_['USDT']),('MATIC','0x22b1cbb8d98a01a3b71d034bb899775a76eb1cc2','0x7d1afa7b718fb893db30a3abc0cfc608aacfebb0')):
        sn=f.rpc('evm_snapshot',[]); f.rpc('anvil_setCode',[W,'0x00']); q=b(f,t,a); owed={c:int(f.sc(a,'chainBalance(uint256)',(c,)),16) for c in C}; left=q; use=[]
        for c,v in sorted(owed.items(),key=lambda x:-x[1]):
            if left and v: x=min(left,v); use.append((c,x)); left-=x
        eta=NOW(f)+D+3600; ords=[cd('setCrossDomainMessengerWrapper(uint256,address)',(c,W)) for c,_ in use]; o=[]
        sh=f.rpc('evm_snapshot',[]); short=r.ms(S,T,cd('queueTransaction'+ag,(a,0,'',hb(ords[0]),eta)),short=True); f.rpc('evm_revert',[sh])
        for d in ords: o.append(res(r.ms(S,T,cd('queueTransaction'+ag,(a,0,'',hb(d),eta)))))
        r.ms(S,T,cd('executeTransaction'+ag,(a,0,'',hb(ords[0]),eta))); w0='0x'+f.sc(a,'crossDomainMessengerWrappers(uint256)',(use[0][0],))[-40:]; warp(f,D+3700)
        for d in ords: o.append(res(r.ms(S,T,cd('executeTransaction'+ag,(a,0,'',hb(d),eta)))))
        for c,x in use:
            leaf=keccak(encode(['uint256','address','uint256','bytes32','uint256','uint256','uint256'],[1,ME,x,z,0,0,0])); o.append(res(f.tx(ME,a,cd('confirmTransferRoot(uint256,bytes32,uint256,uint256,uint256)',(c,leaf,1,x,1))))); o.append(res(f.tx(ME,a,cd('withdraw(address,uint256,bytes32,uint256,uint256,uint256,bytes32,uint256,uint256,bytes32[],uint256)',(ME,x,z,0,0,0,leaf,x,0,[],1)))))
        say(n,a,'one key short',res(short),'| run before the wait took effect:',w0==W,'| chains used',[c for c,_ in use],'steps',o,'| before',q,'left',b(f,t,a),'test account got',b(f,t,ME)); f.rpc('evm_revert',[sn])
def custody(f):
    S='0xc2a61fe73ae1542194027d0f6948a03898f7d0d6'; F='0xa69d9c4a01f3030ae00514616de6408fab9507be'; MS='0x813405be3b0e28cb52994770f84ecaae2c4785f6'; M3='0xca11bde05977b3631167028862be2a173976ca11'; setup(f,S); r=Run(f); V=open('vaults20.txt').read().split(); TK=[(n,T_[n]) for n in('USDT','USDC','WBTC','LINK','PAXG','XAUt','DAI','CRV','WETH') if n in T_]
    L=[(n,t,v,b(f,t,v)) for v in V for n,t in TK+[('ETH',None)]]; L=[x for x in L if x[3]]; print('## custody vaults of',MS,'by Safe',S,'threshold',I[S][0],'keys used',len(keys(S)),'vaults with money',len({x[2] for x in L}),flush=True)
    own={v:'0x'+f.sc(v,'owner()')[-40:] for v in V}; say('vaults that name the multisig as owner:',sum(o==MS for o in own.values()),'of',len(V)); d=cd('update(address)',(M3,))
    sh=f.rpc('evm_snapshot',[]); q=r.ms(S,F,d,short=True); f.rpc('evm_revert',[sh]); say('one key short',res(q)); say('new code for the multisig',res(r.ms(S,F,d)))
    cs=[(v,True,hb(cd('withdrawERC20(address,address,uint256)',(ME,t,x)) if t else cd('withdraw(address,uint256)',(ME,x)))) for n,t,v,x in L]; y=f.tx('0x'+'22'*20,MS,cd('aggregate3((address,bool,bytes)[])',(cs,)),gas=29000000); say('the new code withdraws',res(y))
    for v in dict.fromkeys(x[2] for x in L): say(v,'before',{n:x for n,t,w_,x in L if w_==v},'left',{n:b(f,t,v) for n,t,w_,x in L if w_==v})
def gov(f):
    G0='0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf'; ix=guards(f); N=json.load(open('fx/out/N.sol/N.json'))['bytecode']['object']; N=N if N.startswith('0x') else '0x'+N; seq=10**9
    def order(to,data,n=13,sg=13):
        nonlocal seq; seq+=1; p=b'GeneralPurposeGovernance'.rjust(32,b'\0')+b'\1'+(2).to_bytes(2,'big')+hb(G0)+hb(to)+len(hb(data)).to_bytes(2,'big')+hb(data); body_=(NOW(f)).to_bytes(4,'big')+(7).to_bytes(4,'big')+(1).to_bytes(2,'big')+(4).to_bytes(32,'big')+seq.to_bytes(8,'big')+b'\1'+p; return f.tx(ME,G0,cd('performGovernance(bytes)',(vaa(body_,ix,n),)))
    print('## Wormhole governance',G0,'13 test guardians in the places of the real ones',flush=True)
    for n,a,t in (('WETH','0x556790e948b9920a8868bcafcc87d25e82e8a075',T_['WETH']),('AAVE','0x197a0364267e48b9d46c5ff0e14d0a89c2d9fc1b',T_['AAVE'])):
        sn=f.rpc('evm_snapshot',[]); old='0x'+f.rpc('eth_getStorageAt',[a,'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc','latest'])[-40:]; f.rpc('anvil_setBalance',[ME,hex(10**20)]); h=f.rpc('eth_sendTransaction',[{'from':ME,'data':N+encode(['address'],[old]).hex(),'gas':hex(5000000)}]); new=next(x for x in iter(lambda:(__import__('time').sleep(.5),f.rpc('eth_getTransactionReceipt',[h]))[1],0) if x)['contractAddress']; q=b(f,t,a); u=cd('upgrade(address)',(new,))
        s12=order(a,u,12); x=order(a,u); y=f.tx(ME,a,cd('go(address[],address)',([t],ME))); say(n,a,'12 signatures',res(s12),'| 13 signatures, new code',res(x),'| pays',res(y),'| before',q,'left',b(f,t,a),'test account got',b(f,t,ME)); f.rpc('evm_revert',[sn])
def celer(f):
    B_='0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'; A=[Account.from_key(keccak(b'test signer %d'%i)) for i in range(3)]; A.sort(key=lambda k:int(k.address,16)); from eth_abi.packed import encode_packed as ep
    cur=f.sc(B_,'ssHash()'); sl=next(i for i in range(40) if f.rpc('eth_getStorageAt',[B_,hex(i),'latest'])==cur); ad=[k.address for k in A]; pw=[1,1,1]; f.store(B_,sl,int.from_bytes(keccak(b''.join(hb(x).rjust(32,b'\0') for x in ad)+b''.join(p.to_bytes(32,'big') for p in pw)),'big')); print('## Celer: the cBridge',B_,'signer set replaced by three test keys, slot',sl,flush=True)
    vi=lambda n:(bytes([n]) if n<128 else bytes([n&127|128])+vi(n>>7)); ld=lambda k,v:vi(k<<3|2)+vi(len(v))+v; f.rpc('anvil_setBalance',[ME,hex(10**21)]); RX='0x'+'c7'*20; w_='withdraw(bytes,bytes[],address[],uint256[])'; n_=0; first=True
    for V in ('0x7510792a3b1969f9307f3845ce88e39578f2bae1','0xb37d31b2a74029b5951a2778f959282e2d518595'):
        print('   vault',V,'asks',next((('0x'+r[-40:]) for r in(f.sc(V,'sigsVerifier()'),) if isinstance(r,str)),None),'paused',str(f.sc(V,'paused()'))[-1:],flush=True); ep_=int(f.sc(V,'epochLength()'),16); per=int(f.sc(V,'delayPeriod()'),16)
        for s,t in T_.items():
            q=b(f,t,V)
            if not q: continue
            cap=int(f.sc(V,'epochVolumeCaps(address)',(t,)),16); dl=int(f.sc(V,'delayThresholds(address)',(t,)),16); k=0; er=''; n0=NOW(f); few=cap and q>50*cap; e0=b(f,None,RX); g0=b(f,t,RX)
            if few: say(s,t,'held',q,'cap per epoch of',ep_,'seconds',cap,'| not tried: more than 50 epochs'); continue
            while k<50:
                x=min(cap or 2**255,b(f,t,V))
                if not x: break
                n_+=1; rid=keccak(b'ref %d'%n_); req=ld(1,hb(t))+ld(2,hb(RX))+ld(3,x.to_bytes((x.bit_length()+7)//8,'big'))+ld(4,hb(RX))+vi(5<<3)+vi(137)+ld(6,rid); dom=keccak(ep(['uint256','address','string'],[1,V,'Withdraw'])); h=keccak(b'\x19Ethereum Signed Message:\n32'+keccak(dom+req)); sg=[(lambda s:s.r.to_bytes(32,'big')+s.s.to_bytes(32,'big')+bytes([s.v]))(Account.unsafe_sign_hash(h,a.key)) for a in A]
                if first: say('two of three signatures (not over two thirds)',str(res(f.tx(ME,V,cd(w_,(req,sg[:2],ad,pw)))))[:110]); first=False
                r=f.tx(ME,V,cd(w_,(req,sg,ad,pw)))
                if not r['ok']: er=str(why(r))[:150]; break
                if dl and x>dl:
                    warp(f,per+1); a_=['address','address','uint256','address','uint64','bytes32']; v_=[RX,t,x,RX,137,rid]; ids=[keccak(ep(a_+['address'],v_+[V])),keccak(ep(a_,v_))]; r2=[f.tx(ME,V,cd('executeDelayedTransfer(bytes32)',(i,))) for i in ids]
                    if not any(y['ok'] for y in r2): er='delayed: '+str(why(r2[0]))[:120]; break
                k+=1; warp(f,ep_+1)
            say(s,t,'held',q,'cap per epoch of',ep_,'seconds',cap,'delay above',dl,'| withdrawals',k,'in',round((NOW(f)-n0)/3600,1),'hours | left',b(f,t,V),'test account got',b(f,t,RX)-g0,'and wei of ETH',b(f,None,RX)-e0,er)
if __name__=='__main__':
    f=Fork(BLK,int(sys.argv[1]))
    for n in sys.argv[2:] or ['hop','custody','gov','celer']:
        sn=f.rpc('evm_snapshot',[])
        try: globals()[n](f)
        except BaseException as e: import traceback; print('FAILED',n,type(e).__name__,str(e)[:300],traceback.format_exc()[-700:],flush=True)
        f.rpc('evm_revert',[sn])
    print('END',flush=True); f.close()
