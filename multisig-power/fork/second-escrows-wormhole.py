# forged Wormhole messages against the large escrows that believe its core contract. 13 test guardians stand in the places of the real ones; 12 signatures are refused. usage: worm.py PORT [bridge portal]
# imports shared2.py, which is published here as second-escrows-2.py
import sys; from run import *
import run as R_
from shared2 import T_,ME,z,NOW,b,say,res
CORE_='0x98f3c9e6e3face36baad05fe09d375ef1464288b'; TB='0x3ee18b2214aff97000d974cf647e7c347e8fa585'; PO='0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd'; AD='0xacffec28c4eee21c889a4e6c0704c540ed9d4fdd'
if __name__=='__main__':
    f=Fork(BLK,int(sys.argv[1])); ix=guards(f); seq=[10**9]; f.rpc('anvil_setBalance',[ME,hex(10**20)]); R_.HO={}; R_.VT={}
    def msg(chain,emitter,payload,n=13): seq[0]+=1; return vaa(NOW(f).to_bytes(4,'big')+(7).to_bytes(4,'big')+chain.to_bytes(2,'big')+emitter+seq[0].to_bytes(8,'big')+b'\1'+payload,ix,n)
    print('## the token bridge',TB,flush=True); ch=1; em=hb(f.sc(TB,'bridgeContracts(uint16)',(ch,))); say('messages in the name of the bridge on chain',ch,em.hex()); tot=0
    TOP=json.load(open('../downers/top.json')); L=[(n,a) for n,a in R_.TOK]+[(x[4],x[1]) for x in TOP[:480] if x[1] not in {a for _,a in R_.TOK}]; first=True
    for n,t in (L if 'bridge' in (sys.argv[2:] or ['bridge']) else []):
        q=f.sc(t,'balanceOf(address)',(TB,)); 
        if not isinstance(q,str) or len(q)!=66 or not int(q,16): continue
        q=int(q,16); dc=int(f.sc(t,'decimals()'),16); k=10**max(0,dc-8); out=int(f.sc(TB,'outstandingBridged(address)',(t,)),16)*(10**max(0,dc-8)); x=min(q,out)//k
        if not x: say(n,t,'holds',q,'owed to other chains',out,'nothing to release'); continue
        p=b'\1'+x.to_bytes(32,'big')+p32(t)+(2).to_bytes(2,'big')+p32(ME)+(2).to_bytes(2,'big')+bytes(32)
        if first: sn=f.rpc('evm_snapshot',[]); say('with 12 signatures:',res(f.tx(ME,TB,cd('completeTransfer(bytes)',(msg(ch,em,p,12),))))[:160]); f.rpc('evm_revert',[sn]); first=False
        b0=b(f,t,ME); r=f.tx(ME,TB,cd('completeTransfer(bytes)',(msg(ch,em,p),))); say(n,t,'holds',q,'owed to other chains',out,'| one forged message',str(res(r))[:120],'| left',b(f,t,TB),'test account got',b(f,t,ME)-b0)
    print("## M^0's hub portal",PO,'through its adapter',AD,flush=True); M='0x'+f.sc(PO,'mToken()')[-40:]; q=b(f,M,PO); src=23; cid=42161; pe=hb(f.sc(AD,'getSenderPeer(uint32)',(cid,)) if f.sc(AD,'getSenderPeer(uint32)',(cid,)).__class__ is str else f.sc(AD,'remoteSenderPeer(uint32)',(cid,))); say('messages in the name of the adapter on Arbitrum',pe.hex())
    pl=b'\0'+(1).to_bytes(4,'big')+p32(AD)+keccak(b'test message')+(10**12).to_bytes(16,'big')+q.to_bytes(16,'big')+p32(M)+p32(ME)+p32(ME); sn=f.rpc('evm_snapshot',[]); say('with 12 signatures:',str(res(f.tx(ME,AD,cd('executeVAAv1(bytes)',(msg(src,pe,pl,12),)))))[:160]); f.rpc('evm_revert',[sn])
    r=f.tx(ME,AD,cd('executeVAAv1(bytes)',(msg(src,pe,pl),))); say('M',M,'held',q,'| one forged message',str(res(r))[:200],'| left',b(f,M,PO),'test account got',b(f,M,ME)); print('END',flush=True); f.close()
