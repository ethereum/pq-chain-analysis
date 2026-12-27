import sys,re,json; sys.path.insert(0,'../dlow'); import pyrevm
from role import rpc
from eth_abi import encode,decode; from eth_utils import keccak
from eth_account import Account; from eth_account.messages import encode_defunct
N=26660000; T0=int(rpc('eth_getBlockByNumber',[hex(N),False])['timestamp'],16); F='0x'+'fa'*20
S=lambda s:keccak(text=s)[:4]
K=sorted([Account.from_key(keccak(text='pq-standin-'+k)) for k in('sender','receiver','other')][:2],key=lambda k:int(k.address,16)); X=Account.from_key(keccak(text='pq-standin-other'))
P=[k.address.lower() for k in K]; E=10**18
class V:
    def __init__(s): s.e=pyrevm.EVM(fork_url='http://127.0.0.1:8546/s4338',fork_block=hex(N)); s.t=T0; s.n=N; s.env()
    def env(s,d=0): s.t+=d*12; s.n+=d; s.e.set_block_env(pyrevm.BlockEnv(number=s.n,timestamp=s.t,basefee=0,gas_limit=60000000))
    def call(s,fr,to,d,v=0,q=False):
        s.e.set_balance(fr,10**20) if not q and fr!=F and v else None
        if fr==F: s.e.set_balance(F,10**21)
        try: return 'ok',bytes(s.e.message_call(caller=fr,to=to,calldata=d,value=v,gas=12000000,is_static=q)).hex()
        except Exception as x: return 'REVERT',re.sub(r'(?:00){8,}','..',str(x))[-160:]
    def bal(s,a): return s.e.get_balance(a)
def rsv(k,h,eip191=True):
    g=k.sign_message(encode_defunct(h)) if eip191 else k.unsafe_sign_hash(h); return g
# ---- protobuf
def vi(n):
    o=b''
    while True:
        b=n&127; n>>=7; o+=bytes([b|(128 if n else 0)])
        if not n: return o
L=lambda t,b:vi(t<<3|2)+vi(len(b))+b
VV=lambda t,n:vi(t<<3)+vi(n)
ad=lambda a:bytes.fromhex(a[2:])
GT='0xc67952ca7ad48655a0c12d45a4472fe05c429adc'; OW='0x4d5f5ff50cc7fdbdc995d837ed467f6e99ca5d03'
def celer(A,old,mode='eth'):
    v=V(); amt=lambda n:n.to_bytes(8,'big')
    if mode=='owner': print(' owner allows 5 ETH:',v.call(OW,A,S('setDepositLimits(address[],uint256[])')+encode(['address[]','uint256[]'],[['0x'+'00'*20],[5*E]])))
    if mode=='gt':
        print(' owner sends peer 0 1 GT:',v.call(OW,GT,S('transfer(address,uint256)')+encode(['address','uint256'],[P[0],E]))); print(' approve',v.call(P[0],GT,S('approve(address,uint256)')+encode(['address','uint256'],[A,E])))
        v.bal=lambda a:int(v.call(F,GT,S('balanceOf(address)')+encode(['address'],[a]),0,True)[1],16)
    init=L(1,L(1,VV(1,2)+L(2,ad(GT)) if mode=='gt' else VV(1,1))+L(2,L(1,ad(P[0]))+L(2,amt(E)))+L(2,L(1,ad(P[1]))+L(2,b'\0')))+VV(2,99999999)+VV(3,100)+VV(4,0)
    sig=lambda m,ks:b''.join(L(2,bytes(rsv(k,keccak(m)).signature)) for k in ks)
    r=v.call(F,A,S('openChannel(bytes)')+encode(['bytes'],[L(1,init)+sig(init,K)]),0 if mode=='gt' else E); print(' open with 1 ETH from peer 0:',r[0],r[1][:100])
    if old: cid=next((x for x in (int.from_bytes(keccak(p)[s],'big') for p in (init+ad(A),ad(A)+init,keccak(init)+ad(A),ad(A)+keccak(init)) for s in (slice(-8,None),slice(0,8))) if int(v.call(F,A,S('getChannelStatus(uint64)')+encode(['uint64'],[x]),0,True)[1] or '0',16)),0); cb=VV(1,cid); ca=encode(['uint64'],[cid]); cs='uint64'
    else:
        w='0x'+v.call(F,A,S('getCelerWallet()'),0,True)[1][-40:]; h=keccak(init); cid=keccak(ad(w)+ad(A)+h); cb=L(1,cid); ca=cid; cs='bytes32'
    print(' status',v.call(F,A,S(f'getChannelStatus({cs})')+ca,0,True))
    def st(seq,out): return cb+L(2,ad(P[0]))+VV(3,seq)+L(4,L(2,L(2,amt(out))))+L(5,b'')+VV(6,0)
    def settle(m,ks): return S('intendSettle(bytes)')+encode(['bytes'],[L(1,L(1,m)+sig(m,ks))])
    a,b=st(1,E//10),st(2,E*9//10)
    print(' peer 0 disputes with old state (0.1 paid):',v.call(P[0],A,settle(a,K))[0])
    snap=v.e.snapshot()
    print(' newer state (0.9 paid), peer 0 signature not recovered:',v.call(P[1],A,settle(b,[X,K[1]])))
    v.env(120); b0=[v.bal(p) for p in P]; print(' confirm after the window:',v.call(F,A,S(f'confirmSettle({cs})')+ca)[0],'paid',[(v.bal(p)-x)/1e18 for p,x in zip(P,b0)])
    v.e.revert(snap); v.t=T0; v.n=N; v.env()
    print(' newer state, both signatures recovered:',v.call(P[1],A,settle(b,K))[0])
    v.env(120); b0=[v.bal(p) for p in P]; print(' confirm after the window:',v.call(F,A,S(f'confirmSettle({cs})')+ca)[0],'paid',[(v.bal(p)-x)/1e18 for p,x in zip(P,b0)])
CH='(address[],address,uint64,uint64)'; ST='(uint8,uint256,bytes,(address,address,uint256)[],(uint8,bytes32,bytes32)[])'; SG='(uint8,bytes32,bytes32)'
def nitro(A):
    v=V(); J='0x60f0c4f3c13a05fe37759b736e56dae9853ac0e8'; Z='0x'+'00'*20
    ch=(P,J,3600,777); cid=keccak(encode(['address[]','address','uint64','uint64','uint256'],[*ch,1]))
    def hs(i,n,x,y): return keccak(encode(['bytes32','uint8','uint256','bytes','(address,address,uint256)[]'],[cid,i,n,b'',al(x,y)]))
    al=lambda x,y:[(P[0],Z,x),(P[1],Z,y)]
    def sg(k,h): g=k.unsafe_sign_hash(h); return (g.v,g.r.to_bytes(32,'big'),g.s.to_bytes(32,'big'))
    def st(i,n,x,y,ks): return (i,n,b'',al(x,y),[sg(k,hs(i,n,x,y)) for k in ks])
    dep=lambda k:v.call(P[k],A,S('deposit(address,address,uint256)')+encode(['address','address','uint256'],[P[k],Z,E]),E)
    print(' deposit',dep(0),dep(1))
    r=v.call(P[0],A,S(f'create({CH},{ST})')+encode([CH,ST],[ch,st(1,0,E,E,K[:1])])); print(' create',r, r[1]==cid.hex())
    print(' join',v.call(P[1],A,S(f'join(bytes32,uint256,{SG})')+encode(['bytes32','uint256',SG],[cid,1,sg(K[1],hs(1,0,E,E))])))
    old,new,bad=st(0,1,E,E,K),st(0,2,E//10,2*E-E//10,K),st(0,2,E//10,2*E-E//10,[X,K[1]])
    cp=lambda s:S(f'checkpoint(bytes32,{ST},{ST}[])')+encode(['bytes32',ST,ST+'[]'],[cid,s,[]])
    q=lambda s,c:S(f'challenge(bytes32,{ST},{ST}[],{SG})')+encode(['bytes32',ST,ST+'[]',SG],[cid,s,[],c])
    g=sg(K[0],keccak(encode(['bytes32','string'],[hs(0,1,E,E),'challenge'])))
    print(' party 0 challenges with old state (1/1):',v.call(P[0],A,q(old,g)))
    snap=v.e.snapshot(); cl=S(f'close(bytes32,{ST},{ST}[])')+encode(['bytes32',ST,ST+'[]'],[cid,old,[]])
    acc=lambda:[int(v.call(F,A,S('getAccountsBalances(address[],address[])')+encode(['address[]','address[]'],[[p],[Z]]),0,True)[1][-64:] or '0',16)/1e18 for p in P]
    print(' newer (0.1/1.9), party 0 not recovered:',v.call(P[1],A,cp(bad)))
    v.env(400); print(' close:',v.call(F,A,cl)[0],'can withdraw',acc(),[v.call(p,A,S('withdraw(address,uint256)')+encode(['address','uint256'],[Z,n]))[0] for p,n in zip(P,(E,E))])
    v.e.revert(snap); v.t=T0; v.n=N; v.env()
    print(' newer, both recovered:',v.call(P[1],A,cp(new)))
    f=S('close(')  # after checkpoint the channel is active again; challenge on the new state, then close
    g=sg(K[1],keccak(encode(['bytes32','string'],[hs(0,2,E//10,2*E-E//10),'challenge'])))
    print(' party 1 challenges with it:',v.call(P[1],A,q(new,g))); v.env(400)
    print(' close:',v.call(F,A,S(f'close(bytes32,{ST},{ST}[])')+encode(['bytes32',ST,ST+'[]'],[cid,new,[]]))[0],[v.call(p,A,S('withdraw(address,uint256)')+encode(['address','uint256'],[Z,n]))[0] for p,n in zip(P,(E//10,2*E-E//10))])
for n,a,f in(('048ca8bb','0x048ca8bbb55d7734e35cb9ca315e52d3c1bf0545',lambda a:celer(a,0)),('51c905a9','0x51c905a93e546728eab9f4f916ef4b3721ef38b7',lambda a:(celer(a,1,'gt'),celer(a,1,'owner'))),('14f699f8','0x14f699f8b31a84cc38617b8c31b78a271099becd',nitro)):
    if len(sys.argv)<2 or n in sys.argv[1:]:
        print('##',n)
        try: f(a)
        except Exception as x: import traceback; print(traceback.format_exc()[-500:])
