from run import *
import run as Q
HOLD='''4579a27af00a62c0eb156349f31b345c08386419 211cc4dd073734da055fbf44a2b4667d5e5fe5d2 bbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb b99a2c4c1c4f1fc27150681b740396f6ce1cbcf5 f1293141fc6ab23b2a0143acc196e3429e0b67a6 19d0d8e6294b7a04a2733fe433444704b791939a ed0c6079229e2d407672a117c22b62064f4a4312 9ea38e09f41a9de53972a68268ba0dcc6d2fadf8 6cae28b3d09d8f8fc74ccd496ac986fc84c0c24e 63f4cbbd88033c366507c3f6edf0ad64c32cb641 8c0824ffccbe9a3cdda4c3d409a0b7447320f364 7f86d8b6ac42503646c3ecb9ca4940332627a8e3 b22161a2222ae7008cb3c54f819025031b1bdc61 9cbf099ff424979439dfba03f00b5961784c06ce 5563cda70f7aa8b6c00c52cb3b9f0f45831a22b1 295f67fdb21255a3db82964445628a706fbe689e 487828727cc97172205faeb8d15b3ee5d9924599 9761ddf8e79930b334f1be1bd93abe3695061cca c89657cc18c66ffc01d758ed42e61f28c6be43aa 6e1784b360f1becb692fcf8393a699811af90733'''.split()
K=lambda n:keccak(text=n); b32=bytes(32)
def tlb(r,m,T,calls):
    f=r.f; d=int(f.sc(T,'getMinDelay()'),16); a=([t for t,_ in calls],[0]*len(calls),[hb(x) for _,x in calls],b32,keccak(b''.join(hb(x) for _,x in calls)))
    x=r.ms(m,T,cd('scheduleBatch(address[],uint256[],bytes[],bytes32,bytes32,uint256)',a+(d,)))
    if not x['ok']: return x
    e=cd('executeBatch(address[],uint256[],bytes[],bytes32,bytes32)',a)
    if not hasattr(r,'early'): sn=f.rpc('evm_snapshot',[]); r.early=r.ms(m,T,e)['ok']; f.rpc('evm_revert',[sn])
    r.skip(d); x=r.ms(m,T,e)
    if not x['ok']: y=f.tx('0x'+'22'*20,T,e); x=y if y['ok'] else x
    return x
ok=lambda x:x['ok'] or why(x)
def lighter(r,m,a,p):
    f=r.f; G=p[0]; mc=[]
    for i in range(8):
        x=f.sc(G,'managedContracts(uint256)',(i,))
        if not isinstance(x,str) or len(x)<66: break
        mc.append('0x'+x[-40:])
    o=[mc.index(a),len(mc)]; o.append(ok(r.ms(m,G,cd('startUpgrade(address[])',([DI if x==a else Z for x in mc],)))))
    x=r.ms(m,G,cd('startPreparation()')); o+=['early:',ok(x),int(f.sc(G,'upgradeStatus()'),16)]
    r.skip(21*86400); o.append(ok(r.ms(m,G,cd('startPreparation()')))); o.append(int(f.sc(G,'upgradeStatus()'),16)); o.append(ok(r.ms(m,G,cd('finishUpgrade(bytes[])',([b'']*len(mc),))))); return o
def scroll(r,m,a,p):
    f=r.f; SO,T=p[0],p[1]; PA='0x'+f.rpc('eth_getStorageAt',[a,'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103','latest'])[-40:]; u=upg(f,PA,a); rl=K('ANY_ROLE')
    x=tlb(r,m,T,[(SO,cd('grantRole(bytes32,address)',(rl,m))),(SO,cd('updateAccess(address,bytes4[],bytes32,bool)',(PA,[hb(u[:10])],rl,True)))]); o=[ok(x),'early:',getattr(r,'early',None)]
    return o+[ok(r.ms(m,SO,cd('execute(address,uint256,bytes,bytes32)',(PA,0,hb(u),rl))))]
def comp(r,m,p,to,data):
    f=r.f; T,TC=[x for x in p if x.startswith('0x6d903f60')][0],[x for x in p if x.startswith('0xefed08b7')][0]; d1=int(f.sc(TC,'getMinDelay()'),16); d2=int(f.sc(T,'delay()'),16); eta=r.now()+d1+d2+7200
    A=(to,0,'',hb(data),eta); q=cd('queueTransaction(address,uint256,string,bytes,uint256)',A); e=cd('executeTransaction(address,uint256,string,bytes,uint256)',A); s='schedule(address,uint256,bytes,bytes32,bytes32,uint256)'; x_='execute(address,uint256,bytes,bytes32,bytes32)'
    o=[ok(r.ms(m,TC,cd(s,(T,0,hb(q),b32,b32,d1)))),ok(r.ms(m,TC,cd(s,(T,0,hb(e),b32,b'\1'*32,d1))))]
    r.skip(d1+60); y=r.ms(m,TC,cd(x_,(T,0,hb(q),b32,b32))); y=y if y['ok'] else f.tx('0x'+'22'*20,TC,cd(x_,(T,0,hb(q),b32,b32))); o.append(ok(y))
    sn=f.rpc('evm_snapshot',[]); y=r.ms(m,TC,cd(x_,(T,0,hb(e),b32,b'\1'*32))); o+=['early:',y['ok']]; f.rpc('evm_revert',[sn])
    r.skip(eta-r.now()+30); y=r.ms(m,TC,cd(x_,(T,0,hb(e),b32,b'\1'*32))); y=y if y['ok'] else f.tx('0x'+'22'*20,TC,cd(x_,(T,0,hb(e),b32,b'\1'*32))); return o+[ok(y),'days',round((d1+d2)/86400,2)]
comet=lambda r,m,a,p:comp(r,m,p,p[0],upg(r.f,p[0],a))
cerc=lambda r,m,a,p:comp(r,m,p,a,cd('_setImplementation(address,bool,bytes)',(DI,False,b'')))
def ceth(r,m,a,p):
    o=comp(r,m,p,a,cd('_setComptroller(address)',(CI,))); b=int(r.f.rpc('eth_getBalance',[a,'latest']),16); return o+[ok(r.f.tx(ATT,a,cd('borrow(uint256)',(b,))))]
def usde(r,m,a,p): return oft(r,m,a,lambda to,d:r.tl(m,p[0],to,d),30110,False)+['early:',getattr(r,'early',None)]
def susde(r,m,a,p):
    f=r.f; T=p[0]; tot=int(f.sc(a,'totalSupply()'),16); hs=[h for h in ('0x'+x for x in HOLD) if bal(f,a,h)>10**24]
    cs=[(a,cd('grantRole(bytes32,address)',(K('BLACKLIST_MANAGER_ROLE'),T))),(a,cd('setCooldownDuration(uint24)',(0,)))]
    for h in hs: cs+=[(a,cd('addToBlacklist(address,bool)',(h,True))),(a,cd('redistributeLockedAmount(address,address)',(h,ATT)))]
    o=[len(hs),'holders',ok(tlb(r,m,T,cs)),'early:',getattr(r,'early',None)]; s=bal(f,a,ATT); o+=['shares taken',round(s/tot,4)]; U='0x'+f.sc(a,'asset()')[-40:]; b0=bal(f,U,a); x=f.tx(ATT,a,cd('redeem(uint256,address,address)',(s,ATT,ATT))); return o+[ok(x),'USDe taken',(b0-bal(f,U,a))/1e18,'of',b0/1e18]
def mint(r,m,a,p):
    f=r.f; h,_=r.held(a); o=[ok(tlb(r,m,p[0],[(a,cd('addCustodianAddress(address)',(ATT,))),(a,cd('grantRole(bytes32,address)',(K('COLLATERAL_MANAGER_ROLE'),ATT)))])),'early:',getattr(r,'early',None)]
    for n,(t,b) in h.items(): o+=[n,ok(f.tx(ATT,a,cd('transferToCustody(address,address,uint128)',(ATT,t,b))))]
    return o
def fx(r,m,a,p):
    f=r.f; h,_=r.held(a); T=p[0]; cs=[(a,cd('grantRole(bytes32,address)',(K('ASSET_MANAGER_ROLE'),m)))]+[(a,cd('alloc(address,address,uint96)',(t,CI,2**96-1))) for t,_ in h.values()]
    o=[ok(tlb(r,m,T,cs)),'early:',getattr(r,'early',None)]
    for n,(t,_) in h.items(): o+=[n,ok(r.ms(m,a,cd('manage(address,uint256)',(t,bal(f,t,a)))))]
    return o
F_=full
SP={F_('3b4d794a'):lighter,F_('6774bcbd'):scroll,F_('c3d688b6'):comet,F_('3afdc9bc'):comet,F_('a17581a9'):comet,F_('ccf4429d'):cerc,F_('4ddc2d19'):ceth,F_('5d3a1ff2'):usde,F_('9d39a5de'):susde,F_('e3490297'):mint,F_('250893ca'):fx}
UI='0x'+'33'*19+'03'
def usd3(r,m,a,p):
    f=r.f; f.rpc('anvil_setCode',[UI,json.load(open('fx/out/U.sol/U.json'))['deployedBytecode']['object']]); w_='0xd4fa2d31b7968e448877f69a96de69f5de8cd23e'
    mc='0x'+f.sc(a,'morphoCredit()')[-40:]; mid=hb(f.sc(a,'marketId()')); mp=decode(['address','address','address','address','uint256','address'],hb(f.sc(a,'marketParams()')))
    ta=int(f.sc(a,'totalAssets()'),16)/1e6; o=[ok(r.tl(m,p[1],p[0],upg(f,p[0],a,UI))),'early:',getattr(r,'early',None)]
    d=cd('take(address,bytes32,(address,address,address,address,uint256,address),address)',(mc,mid,mp,ATT)); v=f.call(a,d); x=f.tx(ATT,a,d); g=bal(f,w_,ATT)
    return o+[ok(x),'total assets USDC',ta,'deposit, free, taken in waUSDC',[int(v[2+64*i:66+64*i],16)/1e6 for i in range(3)] if isinstance(v,str) else v,'in USDC',int(f.sc(w_,'convertToAssets(uint256)',(g,)),16)/1e6]
SP['0x056b269eb1f75477a8666ae8c7fe01b64dd55ecc']=usd3
