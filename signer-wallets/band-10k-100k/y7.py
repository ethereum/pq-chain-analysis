import sys;_h=sys.argv[1:];sys.argv=['y7','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/y6.py').read())
NAME='y7';DEAD='0x000000000000000000000000000000000000dead';HOME='0x'+'0'*34+'0a77b0'   # where the administrator sends the money
FX={}
def fix(x,nm,caller,calls,fin,real=(),extra=None):
    w=full[x];ex=dict(extra or {});ov={caller:{**ex.pop(caller,{}),'code':seq([(QM,b'')]+calls,fin)},**aliasr(list(real)),**ex};z=ecp(caller,ov)
    FX.setdefault(w,{})[nm]={'X':caller,'ov':ov,'r':z};print(x,nm,str(int(z,16)) if z[:3]!='ERR' and len(z)<=66 else z[:150],flush=True);yaml.safe_dump(FX,open('/tmp/w9/y7-%s.yaml'%x,'w'));return z
c=lambda s,*a:cd(s,s[s.index('(')+1:-1].split(',') if s[-2]!='(' else [],list(a))
B1=lambda t,a:(t,c('balanceOf(address)',a));BE=lambda a:(M,c('getEthBalance(address)',a))
def run7(x):
    w=full[x]
    if x=='97caca78':
        o=gA(w,'owner()');t=U;amt=bal(t,w);ac=[(t,0,tr(t,amt))];ts='(address,uint256,bytes)[]'
        st=[(w,c('setSolverSigner(address)',DEAD))]
        fix(x,'fix',o,st+[(w,c('rescueFunds(address,address,uint256)',t,HOME,amt))],B1(t,HOME))
        fix(x,'after',o,st+[(w,cd(f'performActions(uint256,{ts},bytes)',['uint256',ts,'bytes'],[987654321,ac,mark(0)]))],B1(t,X),[o])
    if x=='7ed67981':
        o=gA(w,'owner()');t=UT;amt=bal(t,w);st=[(w,c('setSignerAddresses(address)',DEAD))]
        fix(x,'fix',o,st+[(w,c('ownerWithdrawERC20(address)',t))],B1(t,o))
        fix(x,'after',o,[(w,c('setWithdrawerAddresses(address)',o))]+st+[(w,a_('0x9003afee')+encode(['address','uint256','address','bytes'],[X,amt,t,mark(0)]))],B1(t,X),[sa(w,2)])
    if x=='468ac716':
        o=gA(w,'owner()');r=keccak(b'MODERATOR_ROLE');k='0x7d8c603307490db85850f4d2365c0fc50bf5bcdb';amt=bal(U,w);st=[(w,cd('revokeRole(bytes32,address)',['bytes32','address'],[r,k]))];i4=a_('0x36372b07')
        fix(x,'fix',o,st+[(w,cd('withdrawByModerator(bytes4,address,address,uint256)',['bytes4','address','address','uint256'],[i4,U,HOME,amt]))],B1(U,HOME))
        fix(x,'after',o,st+[(w,cd('withdraw(bytes4,address,uint256,string,uint256,bytes)',['bytes4','address','uint256','string','uint256','bytes'],[i4,U,1,'forged',TS+3600,mark(0)]))],B1(U,o),[k])
    if x=='b9feaf34':
        o=gA(w,'owner()');amt=bal(U,w);st=[(w,c('setSigner(address)',DEAD))];u=X
        for v in (amt,):fix(x,'fix',o,st+[(w,cd('emergencyWithdraw(address,uint256,string)',['address','uint256','string'],[HOME,v,'move']))],B1(U,HOME))
        fix(x,'after',o,st+[(w,a_('0x1ecc0164')+encode(['uint256','uint256','uint256','bytes'],[amt,TS+3600,987654321,mark(0)]))],(w,a_('0x0964c95b')+pad(o)),[gA(w,'signer()')])
        fix(x,'cancel',o,[(w,c('cancelWithdrawal(address)','0x4fb0bdf955968bbcfa3f2ec9602ed7bbe6f5d5bb'))],B1(U,HOME))
    if x=='11ac75b6':
        o='0x4b339694df393ee9e1a06c422508d31529742ad2';t=WBTC;amt=bal(t,w);st=[(w,c('setPriceQuoteSigner(address)',DEAD))];v=vrs(mark(0))
        fix(x,'fix',o,st+[(w,a_('0x5f594a63')+pad(HOME)+W(1)),(w,c('withdraw(address,address,uint256)',t,HOME,amt))],B1(t,HOME))
        fix(x,'after',o,st+[(w,a_('0xff7268e9')+encode(['uint256','uint256','address','uint256','uint256','address','address','uint8','bytes32','bytes32'],[0,amt,o,987654321,TS+3600,UT,t,*v]))],B1(t,o),[sa(w,254)])
    if x=='5c29376a':
        o='0x725299a972572c60e3e83d51082c3fbae1f25dd4';amt=bal(UT,w);st=[(w,c('setClaimer(address)',DEAD))]
        fix(x,'fix',o,st+[(w,c('recoverERC20(address,uint256)',UT,amt)),(w,c('recoverETH()'))],B1(UT,o))
        fix(x,'after',o,st+[(w,cd('claimPartner(address[],string,uint256,uint8,bytes32,bytes32)',['address[]','string','uint256','uint8','bytes32','bytes32'],[[UT],'Pp1kDiMJD7X',TS+3600,*vrs(mark(0))]))],B1(UT,o),['0x'+sto(w,int(CLS,16))[-40:]] if CLS else ['0xbf43c0f8b73b4031bf75ccafd8c959abd96eef99'])
    if x=='7411f667':
        o='0x4e84774e08c979b00fe0f39edca0b1d732d03310';sg='0x6034a515bea3505e56cb8c0d062fb119df58762c';amt=bal(U,w);r=keccak(b'COW_SIGNER_ROLE');st=[(w,cd('revokeRole(bytes32,address)',['bytes32','address'],[r,sg]))]
        fix(x,'fix',o,st+[(w,c('withdraw(address,uint256)',U,amt))],B1(U,o))
        z=fix(x,'has',o,st,(w,cd('hasRole(bytes32,address)',['bytes32','address'],[r,sg])))
    if x=='10735575':
        o=gA(w,'operator()');st=[(w,c('setSigner(address)',DEAD))];h=keccak(b'q');sg=sa(w,3);sig=b'\x1b'+mark(0)[:64]+a_(X)+b'\0\0'
        fix(x,'before',o,[],(w,cd('isValidSignature(bytes32,bytes)',['bytes32','bytes'],[h,sig])),[sg])
        fix(x,'after',o,st,(w,cd('isValidSignature(bytes32,bytes)',['bytes32','bytes'],[h,sig])),[sg])
    if x=='7548fcd0':
        o=gA(w,'owner()');amt=bal(None,w);fix(x,'fix',o,[(w,c('setPaused(bool)',True)),(w,c('emergencyWithdrawNative(address,uint256)',HOME,amt))],BE(HOME))
        rt=gA(w,'settlementRouter()');ty=['bytes32','bytes32','address','uint256','address','address','bytes32','uint256']
        fix(x,'after',rt,[(w,cd('withdraw('+','.join(ty)+',bytes)',ty+['bytes'],[W(9),W(1),ZR,amt,X,X,W(5),TS+3600,mark(0)]))],BE(X),['0x7b99bed47a9faba58a431d5456d5edfde012d3a3'],{w:{'stateDiff':{PSL:PSV}}} if PSL else None)
    if x=='f4c27b8b':
        o=gA(w,'owner()');V_='0x8d7cdbecfbc01d98ca7fbfaf9a6cacb9bc82f032';a=27466465725000000000
        fix(x,'fix',o,[(w,c('pause()'))],(w,c('paused()')))
    if x=='2cbe14b7':
        o=gA(w,'owner()');fix(x,'fix',o,[(w,c('changeSequencer(address,address)',DEAD,DEAD))],(w,c('sequencer()')))
    if x=='e9c814cc':
        o='0x3b155c09802a124ffab2898a37f54614b37e5d1a';amt=bal(WETH,w);fix(x,'fix',o,[(w,a_('0x329946b6')+encode(['address[]'],[[WETH]]))],B1(WETH,gA(w,'COLD()')))
    if x=='0223b345':
        o='0xa9d635ef85bc37eb9ff9d6165481ea230ed32392';amt=bal(WETH,w);fix(x,'fix',o,[(w,c('rescue(address,uint256,address)',WETH,amt,HOME))],B1(WETH,HOME))
    if x=='86734d2f':
        ow=gA(w,'owner()');t=WETH;N1='0x'+'0'*34+'0a7801';N2='0x'+'0'*34+'0a7802';i1,i2=W(501),W(502);R='release(bytes32,address,address,uint256,bytes)';ty=['bytes32','address','address','uint256','bytes'];a1=10**18
        hand=[(w,c('setRelayer(address)',X)),(w,c('setVerifier(address)',N1)),(w,cd(R,ty,[i1,t,HOME,a1,mark(0)])),(w,c('setVerifier(address)',N2))]
        ex={w:{'stateDiff':{'0x'+W(0).hex():'0x'+pad(X).hex()}}}
        fix(x,'handover',ow,[(w,c('startOwnershipTransfer(address)',X))],(w,c('pendingOwner()')))
        fix(x,'route',X,hand,B1(t,HOME),[N1,N2],ex);fix(x,'after',X,hand+[(w,cd(R,ty,[i2,t,X,a1,mark(0)]))],B1(t,X),[N1,N2],ex)
    if x=='2f06f0df':
        N1='0x'+'0'*34+'0a7801';N2='0x'+'0'*34+'0a7802';amt=int(get(w,'totalClaimableAmount()'),16)//2;op=OPR
        cl=lambda to,a,m:(w,cd('claim(address,uint256,bytes)',['address','uint256','bytes'],[to,a,m]))
        hand=[(w,c('updateClaimGeneratorAddress(address)',N1)),cl(HOME,amt,mark(0)),(w,c('updateClaimGeneratorAddress(address)',N2))]
        fix(x,'handover',op,[(w,c('addOperator(address)',X))],(w,c('isOperator(address)',X)))
        fix(x,'route',op,hand,B1(WETH,HOME),[N1,N2]);fix(x,'after',op,hand+[cl(X,amt,mark(0))],B1(WETH,X),[N1,N2])
    if x=='1f2788f8':
        k=['0x'+'0'*34+'0a78%02x'%i for i in range(1,8)];C=X;ov0={w:{'stateDiff':{mp(z,0):one for z in [C]+k[:3]}}};amt=bal(None,w)
        def op(s,args,ix,nn): return (w,a_(s)+encode(['(bytes32,bytes32,uint8,address)[]','uint256','uint256','uint256','uint256'],[[(vrs(mark(i))[1],vrs(mark(i))[2],27,k[i]) for i in sorted(ix)],TS+3600,nn,*args]))
        A=lambda i:int(k[i],16);pay=lambda to,ix,nn:op('0x42d28a22',(amt//2,int(to,16)),ix,nn)
        rt=[op('0x850faf84',(A(3),1),[0,1],1),op('0x850faf84',(A(4),1),[0,1],2),pay(HOME,[0,1],3),op('0x7da26f52',(A(0),1),[0,1],4)]
        fix(x,'route',C,rt,BE(HOME),k,ov0)
        # a forger who now has the two revealed keys still falls short
        fix(x,'owners',C,rt,(w,a_('0x2f54bf6e')+pad(k[0])),k,ov0)
        for nm,cal,ix in(('after',k[1],[0]),('after2',k[1],[0,1])):
            f={w:{'stateDiff':{mp(z,0):one for z in [C]+k[1:5]}}};fix(x,nm,cal,[pay(Y,ix,9)],BE(Y),k,f)
CLS='';PSL='0x'+W(2).hex();PSV='0x000000000000000000000001dd17d9216bd1683c8076b13b045bd1331aadccd7';OPR='0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
if not _h or _h[0]!='lib':
    for x in(_h or '97caca78 7ed67981 468ac716 b9feaf34 11ac75b6 5c29376a 7411f667 10735575 7548fcd0 f4c27b8b 2cbe14b7 e9c814cc 0223b345 86734d2f 1f2788f8 2f06f0df'.split()):
        try:run7(x)
        except Exception as e:print('FAIL',x,type(e).__name__,str(e)[:150],flush=True)
