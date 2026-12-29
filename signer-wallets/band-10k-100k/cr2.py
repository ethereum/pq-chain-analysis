import sys;_k=sys.argv[1:];sys.argv=['cr','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/cr.py').read())
IS=lambda who,w,val,rng=20:next(i for i in range(rng) if int(rpc('eth_getStorageAt',[w,mp(who,i),hex(B)]),16)==val)
SGS=lambda w:0x0b5ee1db3fb62099df
def crun0(name,x,t,caller,mk,ks,sd,fin,want=None,val=0,dg=None):return crun(name,x,t,caller,mk,ks,sd,X,val=val,dg=dg)
def b(x):
    w=full[x]
    if x=='f4c27b8b':
        V0='0x8d7cdbecfbc01d98ca7fbfaf9a6cacb9bc82f032';v=27466465725000000000;sb=IS(V0,w,v);ss=next(i for i in range(20) if sto(w,i)[-40:]==gA(w,'signer()')[2:]);print('slots',sb,ss)
        V_=addr(KEY[0]);take=v*10**6//(10**6+int(get(w,'makeFee()'),16));fee=int(get(w,'takeFee()'),16);net=take-take*fee//10**6
        mk=lambda s:[(w,cd('depositToken(address,uint256)',['address','uint256'],[JT,10**18])),(w,cd('trade(uint256[],address[],bytes32[])',['uint256[]','address[]','bytes32[]'],[[0,1,s[1][64],TS+3600,987654321,take,10**18,TS+3600,s[0][64],10**18],[JT,V_],[s[1][:32],s[1][32:64],s[0][:32],s[0][32:64]]])),(w,cd('withdrawEther(uint256)',['uint256'],[net]))]
        BUYH=keccak(a_(w)+b'BUY'+a_(JT)+W(987654321)+W(take)+W(10**18)+W(TS+3600));H0=keccak(a_(get(w,'ETH_SIGN_TYPED_DATA_ARGHASH()'))+BUYH)
        H1=keccak(keccak(a_(w)+a_(X)+b'\0'+a_(JT)+W(1)+W(TS+3600))+H0+W(10**18))
        return crun('Ethen',x,None,X,mk,KEY[:2],lambda A:{w:{'stateDiff':{mp(V_,sb):'0x'+W(v).hex(),'0x'+W(ss).hex():'0x'+pad(addr(KEY[1])).hex()}},**JK},X,dg=[H0,H1])
    if x=='37304b0a':
        V0='0x15f76bc8510b6573d4db6dbfe95eb337ac482578';v=3984556350626118069;sb=IS(V0,w,v);sa_=IS('0xf322f04196423ba7448615e62b98fce99faf1335',w,1);print('slots',sb,sa_);V_=addr(KEY[0]);st=v//90
        mid=int.from_bytes(keccak(b'attacker match')[:30],'big')<<16;od=[mid,v,((TS+3600)<<(8*27))|(1<<(8*22))|(99<<(8*21))|(1<<(8*20))|int(V_,16)]
        mk=lambda s:[(w,cd('deposit()',[],[]),st),(w,cd('trade(uint256,uint256[3],bytes32,bytes32,uint8)',['uint256','uint256[3]','bytes32','bytes32','uint8'],[st,od,s[0][:32],s[0][32:64],s[0][64]])),(w,cd('claim(uint256,uint8,bytes32,bytes32,uint8)',['uint256','uint8','bytes32','bytes32','uint8'],[mid,0,s[1][:32],s[1][32:64],s[1][64]])),(w,cd('withdraw(uint256)',['uint256'],[2**200]))]
        H0=ms(keccak(a_(w)+b''.join(W(z) for z in od)));H1=ms(keccak(a_(w)+W(mid)+b'\0'))
        return crun('SportCrypt',x,None,X,mk,KEY[:2],lambda A:{w:{'stateDiff':{mp(V_,sb):'0x'+W(v).hex(),mp(addr(KEY[1]),sa_):one}}},X,val=st,dg=[H0,H1])
    if x=='88888888':
        v=115*10**18;V_=addr(KEY[0]);q=10**9;st=v//(q-1)+10;wi=keccak(W(5)+W(1)+W(0));mid=int.from_bytes(keccak(wi+W(1)+W(0)+pad(X)),'big');p0=(int(V_,16)<<96)|(1<<80)|((TS+3600)<<40)|TS;p1=(v<<128)|((q-1)<<96)|7
        al=lambda o,s_:'0x'+keccak(pad(s_)+keccak(pad(o)+W(3))).hex()
        def mk(s): return [(DAI,cd('approve(address,uint256)',['address','uint256'],[w,2**200])),(w,cd('trade(uint256,uint256,uint256,address,uint256[4][])',['uint256','uint256','uint256','address','uint256[4][]'],[st,0,mid,DAI,[[p0,p1,int.from_bytes(s[0][:32],'big'),int.from_bytes(s[0][32:64],'big')|((s[0][64]-27)<<255)]]])),(w,cd('recoverFunds(uint256,uint256,uint256,uint256,uint256,address[])',['uint256']*5+['address[]'],[5,1,0,1,0,[X]])),(w,cd('claimFinalized(uint256,uint256[])',['uint256','uint256[]'],[mid,[(1<<255)|int(DAI,16),int(X,16)]]))]
        return crun('Degens',x,DAI,X,mk,KEY[:1],lambda A:{DAI:{'stateDiff':{mp(X,2):'0x'+W(st).hex(),mp(V_,2):'0x'+W(v).hex(),al(V_,w):'0x'+W(2**200).hex()}}},X)
    if x=='2cbe14b7':
        V0='0x0f045a0d77d24c326316e0315354e7df28b4ac50';v=5*10**17;sb=IS(V0,w,v);sq=gA(w,'sequencer()');ss=next(i for i in range(20) if sq[2:] in sto(w,i));old_=sto(w,ss);V_=addr(KEY[0]);print('slots',sb,ss,old_)
        at=b'\1'*32;aid=a_(ec(w,'0x'+cd('calculateAuctionHash(address,address,bytes32,uint256,uint256)',['address','address','bytes32','uint256','uint256'],[X,JT,at,1,1]).hex()));OF='(uint8,bytes32,bytes32,address,uint256,uint256,uint256,uint256,uint256)';AT='(uint8,bytes32,bytes32,bytes32,uint256,address,address,uint256)'
        of=lambda s:(s[64],s[:32],s[32:64],JT,1,v,TS+3600,2**255,987654321)
        mk=lambda s:[(w,cd('createAuction(address,uint256,bytes32,uint256,uint256)',['address','uint256','bytes32','uint256','uint256'],[JT,86400,at,1,1])),(w,bytes.fromhex(sel(f'matchOrders({OF},{OF},{AT},address,bytes32,uint256,uint256)'))+encode([OF,OF,AT,'address','bytes32','uint256','uint256'],[of(mark(9)),of(s[0]),(s[1][64],s[1][:32],s[1][32:64],aid,v,V_,X,TS+3600),JT,at,1,1]))]
        ds=a_(get(w,'DOMAIN_SEPARATOR()'));hh=lambda z:keccak(b'\x19\x01'+ds+keccak(z))
        H0=hh(encode(['bytes32','address','uint256','uint256','uint256','uint256','uint256'],[keccak(b'BuyOffer(address nftContract,uint256 nftId,uint256 amount,uint256 deadline,uint256 counter,uint256 nonce)'),JT,1,v,TS+3600,2**255,987654321]))
        H1=hh(encode(['bytes32','bytes32','uint256','address','address','uint256'],[keccak(b'OfferAttestation(bytes32 auctionId,uint256 amount,address buyer,address seller,uint256 deadline)'),aid,v,V_,X,TS+3600]))
        return crun('SealedArt',x,None,X,mk,KEY[:2],lambda A:{w:{'stateDiff':{mp(V_,sb):'0x'+W(v).hex(),'0x'+W(ss).hex():old_.replace(sq[2:],addr(KEY[1])[2:])}},**JK},X,dg=[H0,H1])
    if x=='e9c814cc':
        amt=bal(WETH,w);cc=rpc('eth_getCode',[w,hex(B)]);sg='2cf84c0e03b9ada9b9f8d5a885c06fe7ccbef8b9';print('signer in code',cc.count(sg))
        def mk(s): v=vrs(s[0]);return [(w,a_('0x09ded174')+encode(['address','address','uint256','uint256','uint256','uint256','uint8','bytes32','bytes32'],[WETH,X,amt,amt,987654321,TS+3600,*v]))]
        return crun('Treasury',x,WETH,'0x0000000021526b5c055653a55df60b21b73da999',mk,KEY[:1],lambda A:{w:{'code':cc.replace(sg,A[0][2:])}},X)
    if x=='0223b345':
        cc=rpc('eth_getCode',[w,hex(B)]);sg='a9d635ef85bc37eb9ff9d6165481ea230ed32392';amt=bal(WETH,w);print('signer in code',cc.count(sg));S='0x9008d19f58aabd9ed0d60971565aa8510560ab41';vt=TS+600;app=a_('0x19ae18d38f43af60db3bc23235ee677affddad261919e26e38d0e92370a64eff');er=keccak(b'erc20');T_=['address[]','uint256[]','(uint256,uint256,address,uint256,uint256,uint32,bytes32,uint256,uint256,uint256,bytes)[]','(address,uint256,bytes)[][3]']
        def mk(s):
            o=pad(WETH)+pad(JT)+pad(w)+W(amt)+W(1)+W(vt)+app+W(0)+a_('0xf3b277728b3fee749481eb3e0b3b48980dbbab78658fc419025cb16eee346775')+W(0)+er*2+W(0x1a0)+W(65)+s[0]+b'\0'*31
            return [(S,a_('0x13d79a0b')+encode(T_,[[WETH,JT],[1,amt],[(0,1,w,amt,1,vt,app,0,64,amt,a_(w)+o)],[[],[(WETH,0,tr(WETH,amt))],[]]]))]
        ds=a_(get(S,'domainSeparator()'));TH=a_('0xd5a25ba2e97094ad7d83dc28a6572da797d6b3e7fc6663bd93efb789fc17e489')
        hs=keccak(b'\x19\x01'+ds+keccak(TH+pad(WETH)+pad(JT)+pad(w)+W(amt)+W(1)+W(vt)+app+W(0)+a_('0xf3b277728b3fee749481eb3e0b3b48980dbbab78658fc419025cb16eee346775')+W(0)+er*2))
        for dg in (None,[hs],[ms(hs)]):
            try:
                z=crun('CoW vault',x,WETH,'0xa7842153fde380a864726d0e91f14f6ffab7d46c',mk,KEY[:1],lambda A:{w:{'code':cc.replace(sg,A[0][2:])},**JK},X,dg=dg)
                if z['amt']:return z
            except Exception as e:print(str(e)[:120])
    if x=='10735575':
        amt=bal(WETH,w);E2='0x080bf510fcbf18b91105470639e9561022937712';OT='(address,address,address,address,uint256,uint256,uint256,uint256,uint256,uint256,bytes,bytes)';ad=lambda q_:a_('0xf47261b0')+pad(q_)
        def mk(s): return [(E2,bytes.fromhex(sel(f'fillOrder({OT},uint256,bytes)'))+encode([OT,'uint256','bytes'],[(w,ZR,ZR,ZR,amt,1,0,0,TS+3600,77,ad(WETH),ad(JT)),1,bytes([s[0][64]])+s[0][:64]+a_(X)+b'\0\0\x04']))]
        ex=lambda A:{w:{'stateDiff':{'0x'+W(3).hex():'0x'+pad(A[0]).hex()}},**JK}
        # the wallet's own digest, read by asking it directly for the order hash the exchange gives
        OI=ec(E2,'0x'+sel(f'getOrderInfo({OT})')+encode([OT],[(w,ZR,ZR,ZR,amt,1,0,0,TS+3600,77,ad(WETH),ad(JT))]).hex());oh=a_(OI)[32:64]
        D=[]
        mk2=lambda s:[(w,cd('isValidSignature(bytes32,bytes)',['bytes32','bytes'],[oh,b'\x1b'+s[0][:64]+a_(X)+b'\0\0']))]
        D=solve(X,mk2,1,ex([addr(KEY[0])]),[addr(KEY[0])],(M,c('getEthBalance(address)',X)))
        return crun('0x maker',x,WETH,X,mk,KEY[:1],ex,X,dg=D)
    if x=='d5e22e22':
        amt=15379575347
        return crun('vouchers',x,U,X,lambda s:[(w,a_('0x7f60e776')+pad(U)+W(amt)+W(987654321)+s[0][:32]+s[0][32:64]+W(s[0][64]))],KEY[:1],SL(x,1))
    if x=='1f2788f8':
        amt=bal(None,w);A_=[addr(k_) for k_ in KEY[:2]];own='0x82b8320626dae4f3b7c8b19e25887cc4ed05650c'
        mk=lambda s:[(w,a_('0x42d28a22')+encode(['(bytes32,bytes32,uint8,address)[]','uint256','uint256','uint256','address'],[[(z[:32],z[32:64],z[64],A_[i if j!=2 else 0]) for i,z in enumerate(s) for j in [0]],TS+3600,0,amt,Y]))]
        return crun('multisig',x,None,own,mk,KEY[:2],MP(x,0),Y,quorum=True)
    if x=='b9feaf34':
        amt=bal(U,w);s_=SGS(w);pre=sto(w,s_)[2:26];print('slot',s_)
        mk=lambda s:[(w,a_('0x1ecc0164')+encode(['uint256','uint256','uint256','bytes'],[amt,TS+3600,987654321,s[0]]))];fin=(w,a_('0x0964c95b')+pad(X));ex=SL(x,s_,pre)([addr(KEY[0])])
        D=[bytes.fromhex(open('/tmp/w9/b9dg').read())];S=[sign(KEY[0],D[0])];R={'w':w,'t':U,'X':X,'held':amt,'amt':amt,'n':1}
        for nm,s,e in(('take',S,ex),('real',S,{}),('short',[sign(0xBAD,D[0])],ex)):
            ov={X:{'code':seq(mk(s),fin)},**e};z=_ec(X,'0x00000000',ov);R[nm]=ov;R['r_'+nm]=z;print('pool',nm,z[:140] if z[:3]=='ERR' else int(z,16))
        usr='0x4fb0bdf955968bbcfa3f2ec9602ed7bbe6f5d5bb';b0_=int(mp(usr,0x0b5ee1db3fb62099e7),16);ts_=int(rpc('eth_getBlockByNumber',[hex(26582546),False])['timestamp'],16)
        real=[int(rpc('eth_getStorageAt',[w,hex((b0_+k_)%2**256),hex(26582546)]),16) for k_ in range(6)];print('real record',real,'made at',ts_)
        # the record the forged request writes, as it stands a day later
        mine=int(mp(X,0x0b5ee1db3fb62099e7),16);rw=[amt if v==0xb28720 else (TS-86401 if v==ts_ else (TS-1 if v==ts_+86400 else v)) for v in real];print('mine',rw)
        ov={X:{'code':seq([(w,c('finalizeWithdrawal()'))],(U,c('balanceOf(address)',X)))},w:{'stateDiff':{'0x%064x'%((mine+k_)%2**256):'0x'+W(v).hex() for k_,v in enumerate(rw) if v}}}
        z=_ec(X,'0x00000000',ov);R['paid']=ov;R['r_paid']=z;print('paid after a day',z[:200] if z[:3]=='ERR' else int(z,16))
        yaml.safe_dump({w:R},open(f'/tmp/w9/cr-{x}.yaml','w'))
if not _k or _k[0]!='lib':
    for x in _k or '37304b0a f4c27b8b 88888888 2cbe14b7 e9c814cc 0223b345 10735575 d5e22e22 1f2788f8 b9feaf34'.split():
        try:b(x)
        except Exception as e:print('FAIL',x,type(e).__name__,str(e)[:250],flush=True)
