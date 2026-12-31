# Pools whose next validator key is listed on chain: the secret of that key (BLS) is enough, or with one operator key
import sys; W=sys.argv[1]
import subprocess as _s; _P=_s.Popen; _s.Popen=lambda a,*x,**k:_P(a+['--steps-tracing'] if a[0]=='anvil' else a,*x,**k)
src=open('dep_lib.py').read(); BL={'ever':26556700,'frax':26740000,'kiln1':26094030,'kiln2':26736093,'kiln3':26650090,'lc':26736021,'etherfi':26740000,'stader':26740000}[W]
exec(src.replace('8678',str(8690+list('ever frax kiln1 kiln2 kiln3 lc etherfi stader'.split()).index(W))).replace('Fork(BLK,','Fork(%d,'%BL)); exec(open('bls_lib.py').read()); K=[]
gi=lambda a,s,*x:int(f.sc(a,s,x),16); ad=lambda a,s,*x:'0x'+f.sc(a,s,x)[-40:]; U='0x'+'44'*20
def user(to,d,val,who=U,gas=20000000):
    f.rpc('anvil_setBalance',[who,hex(val+10**20)]); h=f.rpc('eth_sendTransaction',[{'from':who,'to':to,'data':d,'value':hex(val),'gas':hex(gas),'gasPrice':'0x0'}]); f.rpc('evm_mine',[]); r=f.rpc('eth_getTransactionReceipt',[h]); assert r,h; r['ok']=r['status']=='0x1'
    if not r['ok']: r['why']=f.rpc('eth_call',[{'from':who,'to':to,'data':d,'value':hex(val)},'latest'])
    return r
E18=10**18
try:
    print('block',BL,W,flush=True)
    if W=='ever':
        P='0xd523794c879d9ec028960a231f866758e405be34'; go=lambda:user(P,cd('stake(uint64)',(0,)),32*E18); print('   keys in line:',gi(P,'getPendingValidatorCount()')); pk=fresh(P,go,None,mark=31); hit(go(),pk,'a user stakes 32 ETH'); K.append((W,pk))
    if W=='frax':
        P='0xbafa44efe7901e04e39dad13167d089c559c1138'; print('   keys in line:',gi(P,'numValidators()'),'share kept back',gi(P,'withholdRatio()')/1e4,'%, free',(int(f.rpc('eth_getBalance',[P,'latest']),16)-gi(P,'currentWithheldETH()'))/1e18); x=user(P,cd('submit()'),1600*E18); print('   a user pays in 1,600 ETH:',x['ok'] or why(x)); go=lambda:f.tx(ST,P,cd('depositEther(uint256)',(1,)),gas=3000000); pk=fresh(P,go,None,mark=32); hit(go(),pk,'a stranger calls depositEther'); K.append((W,pk))
    if W=='kiln1':
        P='0xdc71affc862fceb6ad32be58e098423a7727bebd'; print('   keys in line:',gi(P,'getAvailableValidatorCount()'),'stopped',gi(P,'getDepositsStopped()')); go=lambda:user(P,cd('deposit()'),32*E18)
        sn=f.rpc('evm_snapshot',[]); x=go(); note(x); e=EV.pop(); f.rpc('evm_revert',[sn]); print('   the withdrawal address belongs to the key, so it changes with it'); pk=fresh(P,go,None,mark=33); hit(go(),pk,'a user stakes 32 ETH'); K.append((W,pk))
    if W in('kiln2','kiln3'):
        t=json.load(open('/tmp/tx_%s.json'%('0feeb4' if W=='kiln2' else '5054b5')))['result']; P='0xc63d9f0040d35f328274312fc8771a986fc4ba86' if W=='kiln2' else '0x2d5e65ff87d986d18ac224e725dc654bec3a04cd'; go=lambda:user(t['to'],t['input'],int(t['value'],16),t['from']); pk=fresh(P,go,None,mark=34,own=P); go2=lambda:user(t['to'],t['input'],int(t['value'],16),ST); print('   sent by',t['from'],'to',t['to']); hit(go2(),pk,'the transaction of the next block, sent by a stranger'); K.append((W,pk))
    if W=='lc':
        P='0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549'; kp=ad(P,'getKeeper()'); print('   keeper',kp,'a plain account' if len(f.rpc('eth_getCode',[kp,'latest']))<4 else 'a contract','committed',gi(P,'getCommittedBalance()')/1e18); go=lambda who=kp,rt=None:f.tx(who,P,cd('depositToConsensusLayerWithDepositRoot((uint256,uint256)[],bytes32)',([(3,1)],rt or root())),gas=5000000); r0=root()
        pk=fresh(P,go,None,mark=36,own=ad(P,'getOperatorsRegistry()')); x=go(ST); print('   a stranger:',x['ok'] or why(x)); x=go(kp,r0); print('   the keeper, with the deposit root from before:',x['ok'] or why(x)); hit(go(),pk,'the keeper stakes on the next key'); K.append((W,pk))
    if W=='etherfi':
        SM='0x25e821b7197b146f7713c3b89b6a4d83516b912d'; LP='0x308861a430be4cce5502d0a12724771fc6daf216'; AM=ad(SM,'auctionManager()'); op='0x62a44d2493afc2b25b51b01706ed7ea10cf80e34'; sp='0xa8304775e435146650a7ae65aa39b2a38f0152ae'; node='0x393387063500ae94da411af46febf5c379b096d8'; NM=ad(SM,'etherFiNodesManager()')
        bid=next(b for b in range(120675,1,-1) if gi(AM,'isBidActive(uint256)',b)); cr=b'\2'+bytes(11)+b32(ad(NM,'withdrawalCredentialTarget(address)',node)); print('   approver',op,'a plain account; active bid',bid); x=user(LP,cd('deposit()'),100*E18); print('   a user deposits 100 ETH:',x['ok'] or why(x))
        pk=pre(37); sg=bytes(96); T='(bytes,bytes,bytes32,string)[]'; dd=lambda a:[(bytes(pk),sg,droot(pk,cr,a,sg),'x')]
        x=f.tx(sp,LP,cd(f'batchRegister({T},uint256[],address)',(dd(G),[bid],node))); print('   a key is registered by the validator spawner (stands for a registered key whose secret the attacker has):',x['ok'] or why(x))
        c1=cd(f'batchCreateBeaconValidators({T},uint256[],address)',(dd(G),[bid],node)); c2=cd(f'confirmAndFundBeaconValidators({T},uint256)',(dd(31*G),32*E18)); x=f.tx(ST,LP,c1); print('   a stranger creates it:',x['ok'] or why(x)); hit(f.tx(op,LP,c1),pk,'the approver creates it'); x=f.tx(ST,LP,c2); print('   a stranger confirms and funds it:',x['ok'] or why(x)); hit(f.tx(op,LP,c2),pk,'the approver confirms and funds it'); K.append((W,pk))
    if W=='stader':
        C='0x4abef2263d5a5ed582fc9a9789a41d85b68d69db'; g_=lambda n:ad(C,n+'()'); R=g_('getPermissionlessNodeRegistry'); O=g_('getStaderOracle'); MG=g_('getStakePoolManager'); SD=g_('getStaderToken'); SC=g_('getSDCollateral'); PP=g_('getPermissionlessPool'); UW=g_('getUserWithdrawManager')
        print('   pool holds',int(f.rpc('eth_getBalance',[MG,'latest']),16)/1e18,'asked back',gi(UW,'ethRequestedForWithdraw()')/1e18)
        R=g_('getPermissionedNodeRegistry'); PP=g_('getPermissionedPool'); print('   the open registry takes no keys: paused =',gi(g_('getPermissionlessNodeRegistry'),'paused()'),'; the registry of approved operators paused =',gi(R,'paused()'))
        opr='0xb851788fa34b0d9215f54531061d4e2e06a74aee'; print('   operator Stakin',opr,'a plain account' if len(f.rpc('eth_getCode',[opr,'latest']))<4 else 'a contract','keys in line',gi(PP,'getTotalQueuedValidatorCount()'))
        pk=pre(38); sg=b'\1'*96; c=cd('addValidatorKeys(bytes[],bytes[],bytes[])',([bytes(pk)],[sg],[sg])); x=f.tx(ST,R,c,gas=5000000); print('   a stranger lists a key:',x['ok'] or why(x)); need=gi(SC,'getRemainingSDToBond(address,uint8,uint256)',opr,2,gi(R,'getOperatorTotalKeys(uint256)',2)+1)
        if need: x=f.tx(SC,SD,cd('transfer(address,uint256)',(opr,need))); f.tx(opr,SD,cd('approve(address,uint256)',(SC,need))); x=f.tx(opr,SC,cd('depositSDAsCollateral(uint256)',(need,))); print('   it first adds',need/1e18,'SD as security:',x['ok'] or why(x))
        x=f.tx(opr,R,c,gas=5000000); print('   the operator lists a key the attacker registered first:',x['ok'] or why(x)); fr=lambda:(int(f.rpc('eth_getBalance',[MG,'latest']),16)-gi(UW,'ethRequestedForWithdraw()'))/1e18; print('   free for validators',fr())
        x=f.tx(ST,MG,cd('validatorBatchDeposit(uint8)',(2,)),gas=9000000); print('   poolwise call:',x['ok'] or why(x),'logs',len(x.get('logs',[])))
        if not x['ok'] or not x['logs']: x=f.tx(ST,MG,cd('depositETHOverTargetWeight()'),gas=9000000)
        hit(x,pk,'a stranger has the pool stake, first 1 ETH')
        q=gi(O,'updateFrequencyMap(bytes32)',keccak(text='VALIDATOR_VERIFICATION_DETAIL_UF')); rb=(int(f.rpc('eth_blockNumber',[]),16)//q+1)*q; print('   next block a report can name:',rb,flush=True)
        while int(f.rpc('eth_blockNumber',[]),16)<=rb: f.rpc('anvil_mine',[hex(50)])
        nodes=['0x57ade103aa32756eedcd231353a6236b5ff1ee34','0x621c413260b7945cf9bc9d20b4d4050f5610b22d']; c=cd('submitValidatorVerificationDetail((uint8,uint256,bytes[],bytes[],bytes[]))',((2,rb,[bytes(pk)],[],[]),))
        x=f.tx(ST,O,c); print('   a stranger reports the key as fine:',x['ok'] or why(x))
        for n in nodes: hit(f.tx(n,O,c,gas=5000000),pk,'trusted node '+n[:10]+' reports it as fine')
        K.append((W,pk))
    beacon(K)
finally: print('END'); f.close()
