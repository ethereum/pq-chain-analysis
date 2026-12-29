import sys;_m=sys.argv[1:];sys.argv=['cr','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/cr.py').read())
RT={}
def rec(x,nm,caller,calls,fin,ex=None):
    ov={caller:{'code':seq(calls,fin)},**(ex or {})};z=_ec(caller,'0x00000000',ov);RT.setdefault(full[x],{})[nm]={'X':caller,'ov':ov,'r':z};print(x,nm,z if z[:3]=='ERR' else int(z,16),flush=True);yaml.safe_dump(RT,open('/tmp/w9/cr3-%s.yaml'%x,'w'))
N1,N2=addr(KEY[0]),addr(KEY[1])
def r(x):
    w=full[x]
    if x=='86734d2f':
        t=WETH;a1=10**18;R='release(bytes32,address,address,uint256,bytes)';ty=['bytes32','address','address','uint256','bytes'];dg=lambda i,to:a_(ec(w,'0x'+cd('releaseDigest(bytes32,address,address,uint256)',['bytes32','address','address','uint256'],[i,t,to,a1]).hex()))
        hand=[(w,c('setRelayer(address)',X)),(w,c('setVerifier(address)',N1)),(w,cd(R,ty,[W(501),t,HOME,a1,sign(KEY[0],dg(W(501),HOME))])),(w,c('setVerifier(address)',N2))]
        ex={w:{'stateDiff':{'0x'+W(0).hex():'0x'+pad(X).hex()}}}
        rec(x,'route',X,hand,B1(t,HOME),ex);rec(x,'after',X,hand+[(w,cd(R,ty,[W(502),t,X,a1,sign(KEY[0],dg(W(502),X))]))],B1(t,X),ex)
    if x=='2f06f0df':
        amt=int(get(w,'totalClaimableAmount()'),16)//2;op=OPR;h=lambda to:ms(keccak(encode(['address','uint256'],[to,amt])));cl=lambda to:(w,cd('claim(address,uint256,bytes)',['address','uint256','bytes'],[to,amt,sign(KEY[0],h(to))]))
        hand=[(w,c('updateClaimGeneratorAddress(address)',N1)),cl(HOME),(w,c('updateClaimGeneratorAddress(address)',N2))]
        rec(x,'route',op,hand,B1(WETH,HOME));rec(x,'after',op,hand+[cl(X)],B1(WETH,X))
    if x=='1f2788f8':
        k=[addr(z) for z in KEY[:2]]+['0x'+'0'*34+'0a78%02x'%i for i in range(1,4)];ex={w:{'stateDiff':{mp(z,0):one for z in [X]+k[:3]}}};amt=bal(None,w)
        op=lambda s,args,ss,nn,kk=(0,1):(w,a_(s)+encode(['(bytes32,bytes32,uint8,address)[]','uint256','uint256','uint256','uint256'],[[(z[:32],z[32:64],z[64],k[i]) for z,i in zip(ss,kk)],TS+3600,nn,*args]));A=lambda i:int(k[i],16)
        mk=lambda s:[op('0x850faf84',(A(3),1),s[0:2],1),op('0x850faf84',(A(4),1),s[2:4],2),op('0x42d28a22',(amt//2,int(HOME,16)),s[4:6],3),op('0x7da26f52',(A(0),1),s[6:8],4)]
        fin=BE(HOME);D=solve(X,mk,8,ex,k[:2]*4,fin);S=[sign(KEY[i%2],d) for i,d in enumerate(D)]
        rec(x,'route',X,mk(S),fin,ex);rec(x,'gone',X,mk(S),(w,a_('0x2f54bf6e')+pad(k[0])),ex)
        # afterwards a forger holds both revealed keys: one is no longer an owner
        ex2={w:{'stateDiff':{mp(z,0):one for z in [X]+k[1:5]}}};mk2=lambda s:[op('0x42d28a22',(amt//2,int(Y,16)),s,9,(0,))]
        rec(x,'after',k[1],mk2([sign(KEY[0],keccak(b'x'))]),BE(Y),ex2)
if not _m or _m[0]!='lib':
    for x in _m or '86734d2f 2f06f0df 1f2788f8'.split():
        try:r(x)
        except Exception as e:print('FAIL',x,type(e).__name__,str(e)[:250],flush=True)
