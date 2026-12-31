# multisigs whose contracts hold $5M to $19M
import sys; from run import *
from eth_abi import encode
N=json.load(open('../dpow/nest.json')); I.update({k:tuple(v) for k,v in N['I'].items()}); KD.update(N['K'])
ME='0x00000000000000000000000000000000000a77ac'; hb_=lambda h:bytes.fromhex(h[2:]); z=bytes(32)
def E(sg,*a):
    t=[];q='';d=0
    for ch in sg[sg.index('(')+1:-1]:
        if ch==',' and d==0: t.append(q); q=''; continue
        d+=(ch=='(')-(ch==')'); q+=ch
    if q: t.append(q)
    return '0x'+(keccak(text=sg)[:4]+encode(t,list(a))).hex()
def step(n,x): print('  ',n+':',x['ok'] or why(x),flush=True); return x
USDC='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'; STETH='0xae7ab96520de3a18e5e111b5eaab095312d7fe84'; WE='0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'; XX='0x'+'44'*20
f=Fork(BLK,8685)
# a gas price above zero: one guard met before let every call without a gas price pass
def tx_(frm,to,data,value=0,gas=15000000):
    f.rpc('anvil_setBalance',[frm,hex(10**20)]) if frm!=ME else None; h=f.rpc('eth_sendTransaction',[{'from':frm,'to':to,'data':data,'gas':hex(gas),'gasPrice':'0x3b9aca00'}])
    if isinstance(h,dict): return {'ok':False,'why':h}
    for _ in range(400):
        x=f.rpc('eth_getTransactionReceipt',[h])
        if x: break
        time.sleep(.5)
    x['ok']=x['status']=='0x1'
    if not x['ok']: x['why']=f.rpc('eth_call',[{'from':frm,'to':to,'data':data,'gasPrice':'0x3b9aca00'},'latest'])
    return x
f.tx=tx_
import traceback
H=json.load(open('../downers/hold.json')); LOW=json.load(open('../dpow/low.json')); FM=lambda p:next(m for m in LOW if m.startswith('0x'+p)); PRI=json.load(open('../dten/val.json'))['price']
AY='0x'+'66'*20; AR='0x'+'77'*20; ADS='0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
def slot(a,s_): return f.rpc('eth_getStorageAt',[a,s_,'latest'])
def pa(a): return '0x'+slot(a,ADS)[-40:]
def toks(a): return [(s_,PRI[s_]['address'].lower()) for s_,_ in H[a] if s_ in PRI and s_!='ETH' and PRI[s_].get('address')]
def bal(t,a): return int(f.sc(t,'balanceOf(address)',(a,)),16) if t else int(f.rpc('eth_getBalance',[a,'latest']),16)
def before(a): return {**{s_:bal(t,a) for s_,t in toks(a)},'ETH':bal(None,a)}
def after(a,b):
    x=before(a); print('    ',a[:10],'before',{k:round(v/(1e18 if k=='ETH' else 10**PRI[k]['decimals']),3) for k,v in b.items() if v},'left',{k:v for k,v in x.items() if v>1},'| got',{k:round((bal(PRI[k]['address'].lower(),ME) if k!='ETH' else bal(None,ME)-10**19)/(1e18 if k=='ETH' else 10**PRI[k]['decimals']),3) for k,v in b.items() if v},flush=True)
def drain(a,b): step('the new code pays out',f.tx(ME,a,E('go(address[],address)',[t for _,t in toks(a)],ME))); after(a,b)
def direct(S,to,d,n='order'):
    step(n+', one key short',r.ms(S,to,d,short=True)); return step(n+', all keys',r.ms(S,to,d))
def upgrade(S,a,via=None):
    p=pa(a); b=before(a); print('  proxy admin',p,'owner','0x'+f.sc(p,'owner()')[-40:]); direct(S,p,upg(f,p,a),'new code'); drain(a,b)
def uups(S,a):
    b=before(a); d=E('upgradeToAndCall(address,bytes)',DI,b''); x=r.ms(S,a,d); 
    if not x['ok']: d=E('upgradeTo(address)',DI)
    step('new code, one key short',r.ms(S,a,d,short=True)); 
    if not x['ok']: x=r.ms(S,a,d)
    step('new code, all keys',x); drain(a,b)
def pendle(S):
    for a in LOW[S]:
        if int(pa(a),16): upgrade(S,a)
def morph(S):
    M='0xdc71366effa760804dcfc3edf87fa2a6f1623304'; T='0x542675e90e269f20ecbb9e0095d4751ac155b530'; P=pa(M); step('make itself a proposer, one key short',r.ms(S,T,E('grantRole(bytes32,address)',keccak(text='PROPOSER_ROLE'),S),short=True)); step('make itself a proposer',r.ms(S,T,E('grantRole(bytes32,address)',keccak(text='PROPOSER_ROLE'),S)))
    for a in LOW[S]:
        b=before(a); q=(P,0,hb_(upg(f,P,a)),z,z); step('order in the timelock',r.ms(S,T,E('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',*q,int(f.sc(T,'getMinDelay()'),16)))); step('run it at once',r.ms(S,T,E('execute(address,uint256,bytes,bytes32,bytes32)',*q))); drain(a,b)
def opyn(S):
    B2='0x65852e9cf13d1a3f330be2b95b2c1b4396d562e7'; a='0x684404f2aebad87a6803f13741b1d638bfe2c671'; b=before(a); direct(S,B2,E('updateImpl(bytes32,address)',keccak(text='MARGIN_POOL'),DI),'new code'); drain(a,b)
def buidl(S):
    a='0x9f205e1ac7698f59edbaa0a28c4a4c4ed605b722'; b=before(a); W=None
    for R_ in (keccak(text='WITHDRAWER_ROLE'),): direct(S,a,E('grantRole(bytes32,address)',R_,ME),'a new withdrawer')
    step('it withdraws',f.tx(ME,a,E('withdrawToken(address,uint256)',USDC,b['USDC']))); after(a,b)
def otb(S):
    a=list(LOW[S])[0]; c=int(f.sc(a,'remoteChainId()'),16); ep='0x'+f.sc(a,'lzEndpoint()')[-40:]; b=before(a); path=bytes.fromhex(ME[2:])+bytes.fromhex(a[2:]); direct(S,a,E('setTrustedRemoteAddress(uint16,bytes)',c,bytes.fromhex(ME[2:])),'a new trusted sender'); f.rpc('anvil_impersonateAccount',[ep]); f.rpc('anvil_setBalance',[ep,hex(10**20)]); n=1
    for s_,t in toks(a):
        q=bal(t,a); tv=int(f.sc(a,'totalValueLockedSD(address)',(t,)),16); rate=int(f.sc(a,'LDtoSDConversionRate(address)',(t,)),16); sd=min(tv,q//rate); pl=encode(['uint8','address','address','uint256','uint256','bool'],[1,t,ME,sd,sd,False]); n+=1; step('its message releases '+s_,f.tx(ep,a,E('lzReceive(uint16,bytes,uint64,bytes)',c,path,n,pl)))
    after(a,b)
def setcode(S):
    a=list(LOW[S])[0]; b=before(a); d=E('setCode(bytes)',hb_(json.load(open('fx/out/D.sol/D.json'))['deployedBytecode']['object'])); direct(S,a,d,'new code'); drain(a,b)
def zklink(S):
    a=list(LOW[S])[0]; K_='0xfbd68679271fda6ca9bf6f20993cd39e20072753'; b=before(a); n=0
    n=2; print('  managed contracts',n); direct(S,K_,E('startUpgrade(address[])',[Z,DI]),'start'); print('  after start: status',int(f.sc(K_,'upgradeStatus()'),16),'next',[f.sc(K_,'nextTargets(uint256)',(i,)) for i in range(2)],'managed',[f.sc(K_,'managedContracts(uint256)',(i,)) for i in range(2)],'version',f.sc(K_,'versionId()')); step('finish at once',r.ms(S,K_,E('finishUpgrade()'))); print('  after: status',int(f.sc(K_,'upgradeStatus()'),16),'version',f.sc(K_,'versionId()')); print('  impl',slot(a,'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'),'args',S,toks(a)[:7]); [print('   try',k,str(f.rpc('eth_call',[{'from':ME,'to':a,'data':E('go(address[],address)',v,ME)},'latest']))[:160]) for k,v in [('none',[])]+[(s_,[t]) for s_,t in toks(a)]]; drain(a,b)
def across(S):
    a=list(LOW[S])[0]; b=before(a); direct(S,a,E('setCrossChainContracts(uint256,address,address)',10,AY,ME),'an adapter of its own'); step('run the adapter',r.ms(S,a,E('relaySpokePoolAdminFunction(uint256,bytes)',10,encode(['address[]'],[[t for _,t in toks(a)]])))); after(a,b)
def enzyme(S):
    AZ='0x'+'88'*20; f.rpc('anvil_setCode',[AZ,O('Z','Z')]); FD='0x4f1c53f096533c04d8157efb6bca3eb22ddc6360'; D=int(f.sc(FD,'getReconfigurationTimelock()'),16); print('  wait for new settings',D)
    for a in LOW[S]:
        c='0x'+f.sc(a,'getAccessor()')[-40:]; IMG='0x'+f.sc(c,'getIntegrationManager()')[-40:]; b=before(a); ls=[t for _,t in toks(a) if bal(t,a)>0]; ar=encode(['address','bytes4','bytes'],[AZ,b'\x12\x34\x56\x78',encode(['address[]'],[ls])]); d=E('callOnExtension(address,uint256,bytes)',IMG,0,ar); step('a trade with its own adapter today',r.ms(S,c,d))
        q=E('createReconfigurationRequest(address,address,uint256,bytes,bytes)',a,'0x'+f.sc(c,'getDenominationAsset()')[-40:],0,b'',b''); direct(S,FD,q,'ask for settings without rules'); ex=E('executeReconfiguration(address)',a); step('switch at once',r.ms(S,FD,ex)); f.rpc('evm_increaseTime',[D]); f.rpc('evm_mine',[]); step('switch after the wait',r.ms(S,FD,ex)); c='0x'+f.sc(a,'getAccessor()')[-40:]; step('the trade under the new settings',r.ms(S,c,d)); print('    ',a[:10],'before',{k:v for k,v in b.items() if v},'left',before(a),'adapter got',[bal(t,AZ) for t in ls],flush=True)
def oft(S):
    a=list(LOW[S])[0]; AM='0x43c42e363a5fc9ba71c5633ee455f232c718f084'; P2='0xa0a3df268ec7fa8315f932fe6314f27fe136af21'; M3='0xca11bde05977b3631167028862be2a173976ca11'; b=before(a); p=pa(a); direct(S,P2,upg(f,P2,AM,M3),'new code for the access manager'); cs=[(p,False,hb_(upg(f,p,a)))]; step('it gives the bridge new code',f.tx(ME,AM,'0x'+(keccak(text='aggregate3((address,bool,bytes)[])')[:4]+encode(['(address,bool,bytes)[]'],[cs])).hex())); drain(a,b)
import hashlib
sh=lambda b:hashlib.sha256(b).digest()
def droot(pk,wc,amt,sig):
    p=sh(pk+bytes(16)); s1=sh(sig[:64]); s2=sh(sig[64:]+bytes(32)); s_=sh(s1+s2); return sh(sh(p+wc)+sh((amt//10**9).to_bytes(8,'little')+bytes(24)+s_))
STK='0xe3cbd06d7dadb3f4e6557bab7edd924cd1489e8f'; URM='0x38fdf7b489316e03ed8754ad339cb5c4483fdcf9'
def tlrun(S,T,cs):
    D=int(f.sc(T,'getMinDelay()'),16); ar=([c[0] for c in cs],[0]*len(cs),[hb_(c[1]) for c in cs],z,z); sc=E('scheduleBatch(address[],uint256[],bytes[],bytes32,bytes32,uint256)',*ar,D); ex=E('executeBatch(address[],uint256[],bytes[],bytes32,bytes32)',*ar); print('  wait',D); direct(S,T,sc); step('run at once',r.ms(S,T,ex)); f.rpc('evm_increaseTime',[D]); f.rpc('evm_mine',[]); step('run after the wait',r.ms(S,T,ex))
def methup(S):
    T=pa(STK); bs=[before(a) for a in(STK,URM)]; tlrun(S,T,[(a,E('upgradeToAndCall(address,bytes)',DI,b'')) for a in(STK,URM)]); [drain(a,b) for a,b in zip((STK,URM),bs)]
def methrole(S):
    T='0xd3f5f1c86ed68bac6ebc9be19eac6aa60c0186d2'; R_=[keccak(text=x) for x in('STAKING_MANAGER_ROLE','ALLOCATER_SERVICE_ROLE','INITIATOR_SERVICE_ROLE')]; b=bal(None,STK); tlrun(S,T,[(STK,E('grantRole(bytes32,address)',x,ME)) for x in R_]); f.rpc('anvil_setBalance',[ME,hex(10**20)])
    step('the new manager names his own withdrawal account',f.tx(ME,STK,E('setWithdrawalWallet(address)',ME))); un=int(f.sc(STK,'unallocatedETH()'),16); al=int(f.sc(STK,'allocatedETHForDeposits()'),16); mn=int(f.sc(STK,'minimumDepositAmount()'),16); mx=int(f.sc(STK,'maximumDepositAmount()'),16); print('  staking holds',b/1e18,'unallocated',un/1e18,'for deposits',al/1e18,'deposit size',mn/1e18,mx/1e18)
    step('he allocates it to deposits',f.tx(ME,STK,E('allocateETH(uint256,uint256,uint256)',0,un,0))); tot=un+al; amt=min(mx,max(mn,32*10**18)); n=tot//amt; wc=b'\x01'+bytes(11)+bytes.fromhex(ME[2:]); vs=[]
    for k in range(n): pk=sh(b'k%d'%k)+sh(b'l%d'%k)[:16]; sg=bytes(96); vs.append((0,amt,pk,wc,sg,droot(pk,wc,amt,sg)))
    DC_='0x00000000219ab540356cbb839cbe05303d7705fa'; done=0; b0=bal(None,DC_)
    for q in range(0,n,20):
        rt=hb_(f.sc(DC_,'get_deposit_root()')); sg_='initiateValidatorsWithDeposits((uint256,uint256,bytes,bytes,bytes,bytes32)[],bytes32)'; x=f.tx(ME,STK,'0x'+(keccak(text=sg_)[:4]+encode(['(uint256,uint256,bytes,bytes,bytes,bytes32)[]','bytes32'],[vs[q:q+20],rt])).hex(),gas=29000000)
        if not x['ok']: print('  stopped',why(x)); break
        done+=len(vs[q:q+20])
    print('  validators made with his withdrawal account',done,'of',n,'| deposit contract got',(bal(None,DC_)-b0)/1e18,'| staking left',bal(None,STK)/1e18,flush=True)
def okc(frm,to,d):
    x=f.rpc('eth_call',[{'from':frm,'to':to,'data':d,'gas':hex(15000000)},'latest']); return not isinstance(x,dict)
def via(S,actors):
    # which upgrade call works for which actor
    pass
def way(a,who):
    p=pa(a)
    if int(p,16):
        d=upg(f,p,a)
        if okc(who,p,d): return p,d,'proxy admin'
        if okc(who,a,E('upgradeTo(address)',DI)) and p==who: return a,E('upgradeTo(address)',DI),'admin itself'
    for d in(E('upgradeToAndCall(address,bytes)',DI,b''),E('upgradeTo(address)',DI)):
        if okc(who,a,d) and not okc('0x'+'99'*20,a,d): return a,d,'its own upgrade function'
def auto(S):
    for a,h in LOW[S].items():
        b=before(a); w=way(a,S); done=False
        if w:
            print('  ',a[:10],'way: Safe >',w[2]); step('new code, one key short',r.ms(S,w[0],w[1],short=True)); step('new code',r.ms(S,w[0],w[1])); drain(a,b); continue
        for T in h:
            md=f.sc(T,'getMinDelay()'); w=way(a,T)
            if not w or md=='0x' or isinstance(md,dict): continue
            D=int(md,16); q=(w[0],0,hb_(w[1]),z,z); sc=E('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',*q,D); ex=E('execute(address,uint256,bytes,bytes32,bytes32)',*q); print('  ',a[:10],'way: Safe > timelock',T,D,'>',w[2]); step('order, one key short',r.ms(S,T,sc,short=True)); x=step('order',r.ms(S,T,sc)); y=step('run at once',r.ms(S,T,ex)); f.rpc('evm_increaseTime',[D]); f.rpc('evm_mine',[]); 
            if not y['ok']:
                y=step('run after the wait',r.ms(S,T,ex))
                if not y['ok']: y=step('run by a stranger',f.tx('0x'+'22'*20,T,ex))
            drain(a,b); done=True; break
        if not done: print('  ',a[:10],'NO UPGRADE WAY',h)
JOBS=[(m[2:10],auto) for m in sorted(LOW,key=lambda m:-sum(sum(x for _,x in H[a]) for a in LOW[m]))[25:85]]
FM=lambda p:next(m for m in list(LOW)+list(N['I']) if m.startswith('0x'+p))
try:
    r=Run(f); f.rpc('anvil_setBalance',[ME,hex(10**19)]); O=lambda n,c_:json.load(open(f'fx/out/{n}.sol/{c_}.json'))['deployedBytecode']['object']; f.rpc('anvil_setCode',[DI,O('D','D')]); f.rpc('anvil_setCode',[AY,O('Y','A')])
    for p,j in JOBS:
        if sys.argv[1:] and p not in sys.argv[1:]: continue
        S=FM(p)
        if S not in I:
            o_=f.sc(S,'getOwners()')[2:]; ow_=['0x'+o_[128+64*i+24:192+64*i] for i in range(int(o_[64:128],16))]; t_=f.sc(S,'getThreshold()'); t_=t_ if isinstance(t_,str) and len(t_)>2 else f.sc(S,'required()'); I[S]=(int(t_,16),ow_); cs_={x:f.rpc('eth_getCode',[x,'latest']) for x in ow_}; KD.update({x:'eoa' for x in ow_ if len(cs_[x])<4 or cs_[x].startswith('0xef0100')}); print('  owners with code',[x for x in ow_ if x not in KD])
        sn=f.rpc('evm_snapshot',[]); 
        try: nk=len(keys(S))
        except Exception as e: print('##',p,'OWNERS',repr(e)[:150],[(o,KD.get(o)) for o in I[S][1]]); continue
        print('##',p,nk,'keys, guard',slot(S,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8')[-8:],flush=True)
        try: j(S)
        except Exception as e: print('  FAILED',repr(e)[:300],traceback.format_exc()[-300:].replace(chr(10),' | '))
        f.rpc('evm_revert',[sn])
finally: print('END'); f.close()
