# small escrows that a carded Safe's keys empty without a change of code. usage: shared5.py PORT [near oft]
# imports shared2.py, which is published here as second-escrows-2.py
import sys; from run import *
from shared2 import T_,ME,b,say,res
from shared import setup
def near(f):
    S='0x2468603819bf09ed3fb6f3efeff24b1955f3cde1'; C='0x6bfad42cfc4efc96f529d786d643ff4a8b89fa52'; K='0x23ddd3e3692d1861ed57ede224608875809e127f'; setup(f,S); r=Run(f); print("## NEAR's two older bridges by Safe",S,'threshold',I[S][0],'of',len(I[S][1]),'keys used',len(keys(S)),flush=True)
    q=b(f,None,C); d=cd('adminSendEth(address,uint256)',(ME,q)); sh=f.rpc('evm_snapshot',[]); z=r.ms(S,C,d,short=True); f.rpc('evm_revert',[sh]); g=b(f,None,ME); x=r.ms(S,C,d); say('ETH',C,'held',q,'| one key short',str(res(z))[:60],'| the admin sends it out',str(res(x))[:120],'| left',b(f,None,C))
    for s,t in T_.items():
        q=b(f,t,K)
        if q: x=r.ms(S,K,cd('adminTransfer(address,address,uint256)',(t,ME,q))); say(s,t,K,'held',q,'| the admin sends it out',str(res(x))[:120],'| left',b(f,t,K),'test account got',b(f,t,ME))
b_=b
def oft_(f):
    S='0x45f16a36e11b60a15b7e524249eded7e1a084502'; setup(f,S); r=Run(f); print('## two more LayerZero bridges by Safe',S,'threshold',I[S][0],'of',len(I[S][1]),'keys used',len(keys(S)),flush=True)
    for a in ('0x672e6cabbb0de8c66f28270ffac50d707b770e15','0x7bb83ccb91aaee77f8e9bdcdd311e83aff6ff1f9'):
        t='0x'+f.sc(a,'token()')[-40:]; ep='0x'+f.sc(a,'lzEndpoint()')[-40:]; q=b(f,t,a); sd=int(f.sc(a,'sharedDecimals()'),16); dc=int(f.sc(t,'decimals()'),16); out=f.sc(a,'outboundAmount()'); out=int(out,16) if isinstance(out,str) and len(out)>2 else q; x=min(q,out)
        u=cd('setTrustedRemoteAddress(uint16,bytes)',(110,hb(ME))); sh=f.rpc('evm_snapshot',[]); z=r.ms(S,a,u,short=True); f.rpc('evm_revert',[sh]); g=b(f,t,ME); n=r.ms(S,a,u); left=x//10**(dc-sd); o=[]; k=0
        while left and k<20: y=min(left,2**64-1); left-=y; k+=1; w=f.tx(ep,a,cd('lzReceive(uint16,bytes,uint64,bytes)',(110,hb(ME)+hb(a),k,b'\0'+bytes(12)+hb(ME)+y.to_bytes(8,'big')))); o.append(res(w))
        say(t,a,'held',q,'out on other chains',out,'| one key short',str(res(z))[:60],'| names a trusted sender',res(n),'| its messages',o,'| left',b(f,t,a),'test account got',b(f,t,ME)-g)
if __name__=='__main__':
    f=Fork(BLK,int(sys.argv[1]))
    for n in sys.argv[2:] or ['near','oft_']:
        sn=f.rpc('evm_snapshot',[])
        try: globals()[n](f)
        except BaseException as e: import traceback; print('FAILED',n,type(e).__name__,str(e)[:300],traceback.format_exc()[-700:],flush=True)
        f.rpc('evm_revert',[sn])
    print('END',flush=True); f.close()
