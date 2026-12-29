import sys;_e=sys.argv[1:];sys.argv=['y5','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/y3.py').read())
NAME='y5'
JT='0x'+'0'*34+'0a77af'   # the attacker's own token: every call answers true
JK={JT:{'code':'0x60015f5260205ff3'}}
def show(nm,w,rs):print(nm,w[:10],*['| %s: %s'%(k,(str(int(z,16)) if z[:3]!='ERR' else z)[:90]) for k,z in rs.items()],flush=True)
def ethen(w):
    D=['0x8d7cdbecfbc01d98ca7fbfaf9a6cacb9bc82f032','0x9e52640cc331c67daddcd2bd89569ffc600d4342','0x60764ea8c2859e5304dee825911384cda36e252f','0x8d72385e8afb2d2865c08bdeb4e165d1d9d63a22','0xb8670992404a66a9fcaed334465516f8a7404ef1','0xcf354b73cd7c6d0101523bbcad6e368df8c814d9']
    b=[int(ec(w,'0x'+cd('balances(address)',['address'],[d]).hex()),16) for d in D];held=bal(None,w);print('depositors',b,'held',held,'paused',get(w,'paused()')[-1],'signer',gA(w,'signer()'),'owner',gA(w,'owner()'))
    take=b[0]*10**6//(10**6+int(get(w,'makeFee()'),16));fee=int(get(w,'takeFee()'),16);net=take-take*fee//10**6;V_=D[0]
    # the attacker deposits 10**18 worthless tokens and sells them to the depositor's forged buy order for the whole deposit
    def mk(o,t):
        return [(w,cd('depositToken(address,uint256)',['address','uint256'],[JT,10**18])),
          (w,cd('trade(uint256[],address[],bytes32[])',['uint256[]','address[]','bytes32[]'],[[0,1,27,TS+3600,987654321,take,10**18,TS+3600,27,10**18],[JT,V_],[t[:32],t[32:64],o[:32],o[32:64]]])),
          (w,cd('withdrawEther(uint256)',['uint256'],[net]))]
    fin=(M,cd('getEthBalance(address)',['address'],[X]));R={'w':w,'t':None,'amt':net,'victim':V_}
    for nm,a,b_,m in(('take',mark(0),mark(1),[V_,gA(w,'signer()')]),('order not signed',mark(9),mark(1),[V_,gA(w,'signer()')]),('server not signed',mark(0),mark(9),[V_,gA(w,'signer()')]),('unlisted',mark(0),mark(1),[])):
        ov={X:{'balance':'0x0','code':seq([(QM,b'')]+mk(a,b_),fin)},**aliasr(m),**JK};R[nm]=ov;R['r_'+nm]=ecp(X,ov)
    show('Ethen',w,{k[2:]:v for k,v in R.items() if k[:2]=='r_'});return R
def sport(w):
    D=['0x15f76bc8510b6573d4db6dbfe95eb337ac482578','0x609c1ee633d525bef97962218a0426d2bec17580','0x785eaf4ba566aace13f48e298f7c813b4872ee10','0xe297063d6ecbebf761174aa43202a49eaf09961a','0x6a443f7e0069f17f20f002c7e33aa033f2713db8','0x874533651a4c386f6662754049340de0d1f1aefb','0xc2b744aa852f79bb788efccaea1c96e7602842be','0x48995170fc3200965d46eda0bad5fc4345817b55']
    b=[int(ec(w,'0x'+cd('getBalance(address)',['address'],[d]).hex()),16) for d in D];held=bal(None,w);ow='0xf322f04196423ba7448615e62b98fce99faf1335';adm=int(ec(w,'0x'+cd('isAdmin(address)',['address'],[ow]).hex()),16)
    print('depositors',b,'held',held,'owner',ow,'owner is admin',adm);V_=D[0];st=b[0]//90;mid=int.from_bytes(keccak(b'attacker match')[:30],'big')<<16   # final price 0, funds recoverable at once
    packed=((TS+3600)<<(8*27))|(1<<(8*22))|(99<<(8*21))|(1<<(8*20))|int(V_,16)
    od=[mid,b[0],packed]
    def mk(o,t):
        return [(w,cd('deposit()',[],[]),st),(w,cd('trade(uint256,uint256[3],bytes32,bytes32,uint8)',['uint256','uint256[3]','bytes32','bytes32','uint8'],[st,od,o[:32],o[32:64],27])),
          (w,cd('claim(uint256,uint8,bytes32,bytes32,uint8)',['uint256','uint8','bytes32','bytes32','uint8'],[mid,0,t[:32],t[32:64],27])),(w,cd('withdraw(uint256)',['uint256'],[2**200]))]
    fin=(M,cd('getEthBalance(address)',['address'],[X]));R={'w':w,'t':None,'start':st,'victim':V_,'victim balance':b[0]}
    for nm,a,b_,m in(('take',mark(0),mark(1),[V_,ow]),('order not signed',mark(9),mark(1),[V_,ow]),('result not signed',mark(0),mark(9),[V_,ow]),('unlisted',mark(0),mark(1),[])):
        ov={X:{'balance':hex(st),'code':seq([(QM,b'')]+mk(a,b_),fin)},**aliasr(m)};R[nm]=ov;R['r_'+nm]=ecp(X,ov)
    print('stake',st);show('SportCrypt',w,{k[2:]:v for k,v in R.items() if k[:2]=='r_'});return R
def sealed(w):
    D='0xb618aacb9dcdc21ca69d310a6fc04674d293a193 0x193c82adf4e514d443735710fdc79f50de6f58a0 0x02feb744ca516fd6e41d940ae2d0f7cb6fcb1ac3 0x843cfe444bac3002c5f22ea188e58ffb034c20a6 0xdcf9ad9017e389f91f6a66d2a09bc9ea54eb7e13 0x1123e0ea9738187897ae67966f353ca4516db6ed 0x938a0af4b86057489bc651dd02c080890d8ed5e5 0x5ab2d1f5069dd2f9aeec3b0a8e923b1cdbe7fc44 0xd09c4442c6162fbc0f71af8ab062f84c8b244ac3 0x694648f01dfc79a7ae6938eac430998766b8bb44 0x1fe034700b4800290795a49b89c67ffe561353fd 0x0f045a0d77d24c326316e0315354e7df28b4ac50'.split()
    b=sorted([(int(ec(w,'0x'+cd('balanceOf(address)',['address'],[d]).hex()),16),d) for d in D],reverse=True);amt,V_=b[0];sq=gA(w,'sequencer()');fm=int(get(w,'feeMultiplier()'),16);net=amt-amt*fm//10**18
    print('victim',V_,amt,'held',bal(None,w),'sequencer',sq,'fee',fm,'owner',gA(w,'owner()'))
    at=b'\1'*32;aid=a_(ec(w,'0x'+cd('calculateAuctionHash(address,address,bytes32,uint256,uint256)',['address','address','bytes32','uint256','uint256'],[X,JT,at,1,1]).hex()))
    OF='(uint8,bytes32,bytes32,address,uint256,uint256,uint256,uint256,uint256)';AT='(uint8,bytes32,bytes32,bytes32,uint256,address,address,uint256)'
    of=lambda s:(27,s[:32],s[32:64],JT,1,amt,TS+3600,2**255,987654321)
    def mk(o,t): return [(w,cd('createAuction(address,uint256,bytes32,uint256,uint256)',['address','uint256','bytes32','uint256','uint256'],[JT,86400,at,1,1])),(w,bytes.fromhex(sel(f'matchOrders({OF},{OF},{AT},address,bytes32,uint256,uint256)'))+encode([OF,OF,AT,'address','bytes32','uint256','uint256'],[of(mark(9)),of(o),(27,t[:32],t[32:64],aid,amt,V_,X,TS+3600),JT,at,1,1]))]
    fin=(M,cd('getEthBalance(address)',['address'],[X]));R={'w':w,'t':None,'amt':net,'victim':V_}
    for nm,a,b_,m in(('take',mark(0),mark(1),[V_,sq]),('order not signed',mark(9),mark(1),[V_,sq]),('server not signed',mark(0),mark(9),[V_,sq]),('unlisted',mark(0),mark(1),[])):
        ov={X:{'balance':'0x0','code':seq([(QM,b'')]+mk(a,b_),fin)},**aliasr(m),**JK};R[nm]=ov;R['r_'+nm]=ecp(X,ov)
    show('SealedArt',w,{k[2:]:v for k,v in R.items() if k[:2]=='r_'});return R
if not _e or _e[0]!='lib':
    for x,f in(('f4c27b8b',ethen),('37304b0a',sport),('2cbe14b7',sealed)):
        if not _e or x in _e: go(x,f)
