import sys;_a=sys.argv[1:];sys.argv=['y2','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/y1.py').read())
NAME='y2'
def smart(w):
    n=V[w];t=TK[max((k for k in n if k!='ETH'),key=n.get)];th=int(get(w,'getThreshold()'),16);ta=int(ec(w,'0x'+cd('getThresholdAmount(address)',['address'],[t]).hex()),16)
    mx={k:(int(ec(w,'0x'+cd('getThresholdAmount(address)',['address'],[TK[k]]).hex()),16),bal(TK[k],w)) for k in n if k!='ETH'};print('approvals',th,'limits',mx)
    r=keccak(b'MODERATOR_ROLE');c=int(ec(w,'0x'+cd('getRoleMemberCount(bytes32)',['bytes32'],[r]).hex()),16);mo=['0x'+ec(w,'0x'+cd('getRoleMember(bytes32,uint256)',['bytes32','uint256'],[r,i]).hex())[-40:] for i in range(c)];print('moderators',mo)
    amt=bal(t,w) if not(th and ta) else min(bal(t,w),ta-1);id4=a_('0x36372b07');nn='forged';ex=TS+3600
    h=ms(keccak(id4+a_(t)+a_(X)+W(amt)+nn.encode()+W(ex)+b'withdraw'+W(1)+a_(w)))
    return runp('SmartWallet',w,t,X,lambda ks:[(w,bytes.fromhex(sel('withdraw(bytes4,address,uint256,string,uint256,bytes)'))+encode(['bytes4','address','uint256','string','uint256','bytes'],[id4,t,amt,nn,ex,B0(ks,h)]))],[mo[0]],1,amt)
def crate(w):
    import re
    ns=[bytes.fromhex(x) for x in open('/tmp/w9/partners.txt').read().split()];E='0x'+'ee'*20;L=[E,U,UT];tot={x:[] for x in L}
    for x in L:
        for n,z in zip(ns,multi([(w,cd('partnerBalanceOf(address,string)',['address','string'],[x,n.decode('utf8','replace')]).hex()) for n in ns],B)): tot[x].append((int.from_bytes(z[1],'big'),n.decode('utf8','replace')))
    for x in L:print(x[:6],'sum',sum(a for a,_ in tot[x]),'held',bal(None if x==E else x,w),'top',sorted(tot[x],reverse=True)[:3])
    p=sorted(tot[UT],reverse=True)[0];amt=p[0];sg='0x'+get(w,'claimer()')[-40:] if get(w,'claimer()')[:3]!='ERR' else '0xe0a511f7faf4e4c184d43e8ad22c03c9f0ae98f8'
    CH=keccak(b'ClaimPartner(address[] tokens_,string partner_,address user_,uint256 deadline_)');dl=TS+3600
    h=keccak(b'\x19\x01'+dsep(b'Crate',b'1',w)+keccak(CH+keccak(pad(UT))+keccak(p[1].encode())+pad(X)+W(dl)))
    def mk(ks):
        g=rsv(ks[0],h) if ks else (27,W(1),W(1));return [(w,cd('claimPartner(address[],string,uint256,uint8,bytes32,bytes32)',['address[]','string','uint256','uint8','bytes32','bytes32'],[[UT],p[1],dl,*g]))]
    return runp('Crate',w,UT,X,mk,[sg],1,amt)
def stock(w):
    amt=bal(None,w);tk=a_('0x474d45'+'00'*29);sg=gA(w,'getAuthAddress()');print('auth',sg,'fee',get(w,'getFeeRate()'))
    b=lambda v:keccak(encode(['address','bytes32','uint256','uint256','uint256'],[X,tk,10**18,v,TS]));tot=amt+1
    def mk(ks):
        PR='0x1816327b28e73c67604532a81158fd356302b775'   # a little ETH buys the fee token in its open market
        r=[(WETH,cd('deposit()',[],[]),10**14),(WETH,cd('transfer(address,uint256)',['address','uint256'],[PR,10**14])),(PR,cd('swap(uint256,uint256,address,bytes)',['uint256','uint256','address','bytes'],[100*10**18,0,X,b''])),('0x35b55c25731e9b05b1d8480ba39463d52c9d0211',cd('approve(address,uint256)',['address','uint256'],[w,2**255]))]
        for f,v in(('buy',1),('sell',tot)):
            g=rsv(ks[0],b(v)) if ks else (27,W(1),W(1))
            r.append((w,cd('buy(bytes32,uint256,uint256,uint8,bytes32,bytes32)',['bytes32','uint256','uint256','uint8','bytes32','bytes32'],[tk,10**18,TS,*g]),1) if f=='buy' else (w,cd('sell(bytes32,uint256,uint256,uint256,uint8,bytes32,bytes32)',['bytes32','uint256','uint256','uint256','uint8','bytes32','bytes32'],[tk,10**18,v,TS,*g])))
            if f=='buy':r.append((gA(w,'stocks(bytes32)',tk.hex()),cd('approve(address,uint256)',['address','uint256'],[w,2**255])))
        return r
    tot=amt
    return runp('WStock3',w,None,X,mk,[sg],1,tot,X,{X:{'balance':hex(10**14+1)}},0)
def cow(w):
    S='0x9008d19f58aabd9ed0d60971565aa8510560ab41';sg='0x6034a515bea3505e56cb8c0d062fb119df58762c';t=top(w);amt=bal(t,w);st=U if t!=U else UT
    TH=a_(get(w,'COW_FILL_TYPEHASH()'));v=[W(9),W(8),st,t,1,amt,TS+3600];ty=['bytes32','bytes32','address','address','uint256','uint256','uint256']
    h=a_(ec(w,'0x'+cd('hashCowFill((%s))'%','.join(ty),['(%s)'%','.join(ty)],[tuple(v)]).hex()))
    return runp('CowResolver',w,t,S,lambda ks:[(st,cd('approve(address,uint256)',['address','uint256'],[w,1])),(w,cd('fillCow((%s),bytes)'%','.join(ty),['(%s)'%','.join(ty),'bytes'],[tuple(v),B0(ks,h)])),(t,tr(t,amt))],[sg],1,amt,X)
def channels(w):
    t=WETH;amt=int(get(w,'totalClaimableAmount()'),16);print('claimable',amt,'held',bal(t,w));h=ms(keccak(encode(['address','uint256'],[X,amt])))
    return runp('Channels',w,t,X,lambda ks:[(w,cd('claim(address,uint256,bytes)',['address','uint256','bytes'],[X,amt,B0(ks,h)]))],[gA(w,'claimGenerator()')],1,amt)
RUGS='0x00f01da987bab23cfe2dce67fe527631f108fb7c'
if not _a or _a[0]!='lib':
    for x,f in(('468ac716',smart),('5c29376a',crate),('15c5f0f1',stock),('7411f667',cow),('2f06f0df',channels),('00ff3380',rug)):
        if not _a or x in _a: go(x,f)
