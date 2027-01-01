# forged messages against what two bridges' checkers guard elsewhere. usage: shared4.py PORT [amb symb]
# imports shared2.py, which is published here as second-escrows-2.py
import sys; from run import *
from shared2 import T_,ME,z,NOW,b,say,res,warp
K=[Account.from_key(keccak(b'test signer %d'%i)) for i in range(4)]
def sg(k,h): return Account.unsafe_sign_hash(h,k.key)
def ambsafe(f):
    '''the same Hop bridges, when the Safe that owns the validator list adds four test validators'''
    from shared import setup; S='0x42f38ec5a75accec50054671233dfac9c0e7a3f6'; setup(f,S); amb(f,Run(f))
def amb(f,by=None):
    A='0x4c36d2919e407f0cc2ee3c993ccf8ac26d9ce64e'; V='0xed84a648b3c51432ad0fd1c2cd2c45677e9d4064'; O='0x88ad09518695c6c3712ac10a214be5109a655671'; S='0x42f38ec5a75accec50054671233dfac9c0e7a3f6'; M9='0x95d4fae56f49c2fe6700a7135b6fb7a5aba5a450'
    L=f.sc(V,'validatorList()'); n=int(L[66:130],16); real=['0x'+L[130+64*i+24:130+64*i+64] for i in range(n)]
    if by:
        sh=f.rpc('evm_snapshot',[]); q=by.ms(S,V,cd('addValidator(address)',(K[0].address,)),short=True); f.rpc('evm_revert',[sh]); print('## Safe',S,'threshold',I[S][0],'of',len(I[S][1]),'keys used',len(keys(S)),'| one key short',str(res(q))[:60],'| adds four validators',[by.ms(S,V,cd('addValidator(address)',(k.address,)))['ok'] for k in K],flush=True)
    for k,r in (() if by else zip(K,real)): assert f.tx(S,V,cd('addValidator(address)',(k.address,)))['ok'] and f.tx(S,V,cd('removeValidator(address)',(r,)))['ok']
    print('## Gnosis AMB',A,'validators',n,'needs',int(f.sc(A,'requiredSignatures()'),16),'; four test keys stand in the places of four real ones',flush=True); seq=[10**9]
    def msg(sender,to,data,ks=K,gas=2000000):
        seq[0]+=1; mid=b'\0\5\0\0'+BID+seq[0].to_bytes(8,'big'); d=mid+hb(sender)+hb(to)+gas.to_bytes(4,'big')+b'\1\1\0'+b'\x64\x01'+hb(data); h=keccak(b'\x19Ethereum Signed Message:\n'+str(len(d)).encode()+d); q=[sg(k,h) for k in ks]
        r=f.tx(ME,A,cd('executeSignatures(bytes,bytes)',(d,bytes([len(q)])+bytes(x.v for x in q)+b''.join(x.r.to_bytes(32,'big') for x in q)+b''.join(x.s.to_bytes(32,'big') for x in q))),gas=6000000)
        if r.get('ok'): ok=int(f.sc(A,'messageCallStatus(bytes32)',(mid,)),16); return r if ok else {'ok':False,'why':'the bridge ran the message, the receiver refused'}
        return r
    BID=keccak(encode(['uint256','address'],[100,'0x'+'00'*20]))[:20]   # the bridge id isn't checked by the code
    far='0x'+f.sc(O,'mediatorContractOnOtherSide()')[-40:]; t=T_['USDC']; hn='handleNativeTokens(address,address,uint256)'
    sn=f.rpc('evm_snapshot',[]); say('Omnibridge, three signatures:',str(res(msg(far,O,cd(hn,(t,ME,10**9)),K[:3])))[:150]); say('a message in the name of a stranger:',str(res(msg(ME,O,cd(hn,(t,ME,10**9)))))[:150]); f.rpc('evm_revert',[sn])
    st={}
    for s,t in list(T_.items())+[('GNO','0x6810e776880c02933d47db1b9fc05908e5386b96')]:
        q=b(f,t,O) if not by else 0
        if q: st[s]=dict(t=t,q=q,day=int(f.sc(O,'executionDailyLimit(address)',(t,)),16),mx=int(f.sc(O,'executionMaxPerTx(address)',(t,)),16),mb=int(f.sc(O,'mediatorBalance(address)',(t,)),16),n=0,d=0,err='')
    for day in range(40):
        left=False
        for s,x in st.items():
            if x['err'] or not x['mb']: continue
            room=x['day']-1 if x['day'] else 0
            while room>0 and x['mb']:
                a=min(room,x['mx'],x['mb'],b(f,x['t'],O)); 
                if not a: x['err']='nothing per message'; break
                r=msg(far,O,cd(hn,(x['t'],ME,a)))
                if not r.get('ok'): x['err']=str(why(r))[:150]; break
                x['n']+=1; x['d']=day+1; room-=a; x['mb']=int(f.sc(O,'mediatorBalance(address)',(x['t'],)),16)
                if x['n']>60: x['err']='stopped after 60 messages'; break
            if x['mb'] and not x['err']: left=True
        if not left: break
        warp(f,86400)
    for s,x in sorted(st.items(),key=lambda y:-y[1]['q']): print('   Omnibridge',s,x['t'],'held',x['q'],'left',b(f,x['t'],O),'test account got',b(f,x['t'],ME),'| messages',x['n'],'on days',x['d'],'| most per day',x['day'],'per message',x['mx'],x['err'],flush=True)
    d=T_['DAI']; far9='0x'+f.sc(M9,'mediatorContractOnOtherSide()')[-40:]; q=b(f,d,M9); g0=b(f,d,ME)
    say('bridge',M9,'DAI held',q,str(res(msg(far9,M9,cd('handleBridgedTokens(address,address,uint256)',(d,ME,q)))))[:150],'left',b(f,d,M9),'test account got',b(f,d,ME)-g0)
    for n_,a,t in (('ETH','0xb8901acb165ed027e32754e0ffe830802919727f',None),('USDC','0x3666f603cc164936c1b87e207f36beba4ac5f18a',T_['USDC']),('DAI','0x3d4cc8a61c7528fd86c55cfe061a78dcba48edd1',T_['DAI']),('USDT','0x3e4a3a4796d16c0cd582c382691998f7c06420b6',T_['USDT'])):
        w='0x'+f.sc(a,'crossDomainMessengerWrappers(uint256)',(100,))[-40:]; l2='0x'+f.sc(w,'l2BridgeAddress()')[-40:]; q=b(f,t,a); owed=int(f.sc(a,'chainBalance(uint256)',(100,)),16); x=min(q,owed); leaf=keccak(encode(['uint256','address','uint256','bytes32','uint256','uint256','uint256'],[1,ME,x,z,0,0,0])); g0=b(f,t,ME)
        r1=msg(l2,a,cd('confirmTransferRoot(uint256,bytes32,uint256,uint256,uint256)',(100,leaf,1,x,1))); r2=f.tx(ME,a,cd('withdraw(address,uint256,bytes32,uint256,uint256,uint256,bytes32,uint256,uint256,bytes32[],uint256)',(ME,x,z,0,0,0,leaf,x,0,[],1)))
        say("Hop's",n_,'bridge',a,'held',q,'owed to Gnosis',owed,'| forged root',str(res(r1))[:150],'| withdrawal',str(res(r2))[:150],'| left',b(f,t,a),'test account got',b(f,t,ME)-g0)
def symb(f):
    B_='0x5523985926aa12ba58dc5ad00ddca99678d7227e'; P='0xb8f275fbf7a959f4bce59999a2ef122a099e81a8'; mpc='0x'+f.sc(B_,'mpc()')[-40:]; k=K[0]
    i=next(i for i in range(400) if f.rpc('eth_getStorageAt',[B_,hex(i),'latest'])[-40:]==mpc[2:]); f.store(B_,i,int(k.address,16)); say_=f.sc(B_,'mpc()')[-40:]; print('## Symbiosis BridgeV2',B_,'MPC key',mpc,'replaced by a test key in slot',i,say_==k.address[2:].lower(),'; Portal paused:',str(f.sc(P,'paused()'))[-1:],flush=True); u='unsynthesize(uint256,bytes32,bytes32,address,uint256,address)'
    for s,t in list(T_.items()):
        q=b(f,t,P)
        if not q: continue
        fl=int(f.sc(P,'reserveFloor(address)',(t,)),16); tr=int(f.sc(P,'balanceOf(address)',(t,)),16); x=min(q-fl,tr) if q>fl else 0; d=hb(cd(u,(0,keccak(text=s),z,t,x,ME))); h=hb(f.sc(B_,'getRequestHash(bytes,address)',(d,P))); w=sg(k,h); g=w.r.to_bytes(32,'big')+w.s.to_bytes(32,'big')+bytes([w.v]); w2=sg(K[1],h); g2=w2.r.to_bytes(32,'big')+w2.s.to_bytes(32,'big')+bytes([w2.v]); c=lambda y:cd('receiveRequestV2Signed(bytes,address,bytes)',(d,P,y)); bad=res(f.tx(ME,B_,c(g2))); r=f.tx(ME,B_,c(g)); say(s,t,'held',q,'tracked',tr,'floor',fl,'| another key',str(bad)[:60],'| one forged request',str(res(r))[:120],'| left',b(f,t,P),'test account got',b(f,t,ME))
if __name__=='__main__':
    f=Fork(BLK,int(sys.argv[1]))
    for n in sys.argv[2:] or ['amb','symb']:
        sn=f.rpc('evm_snapshot',[])
        try: globals()[n](f)
        except BaseException as e: import traceback; print('FAILED',n,type(e).__name__,str(e)[:300],traceback.format_exc()[-700:],flush=True)
        f.rpc('evm_revert',[sn])
    print('END',flush=True); f.close()
