# wide.py: who controls the large tokens, asked by many getter names, up to four hops: keys, multisigs, timelocks
import json,sys,os,re,subprocess
sys.path[:0]=['../hold2'];from price import mc,sel,rpc,B,u
NAMES='''owner getOwner owner_address ownerAddress contractOwner _owner admin getAdmin admin_address administrator adminAddress proxyAdmin proxyOwner governor governor_address governance governanceAddress gov govAddress getGovernor dao DAO daoAddress timelock timelock_address timelockAddress timeLock timelockController authority authorityAddress wards minter minter_address minterAddress minters_address masterMinter mintMaster minterAdmin controller controller_address controllerAddress supplyController supplyManager issuer issuerAddress manager managerAddress operator operatorAddress treasury treasuryAddress multisig multiSig multisigAddress team comptroller executor curator guardian council securityCouncil pauser bridge bridgeAddress l1Bridge gateway vault vaultAddress staking masterChef masterchef farm creator deployer defaultAdmin roleManager accessManager accessControl accessRegistry roleRegistry permissionManager registry upgrader admin_role upgradeAdmin implementationAdmin keeper assetProtectionRole masterAdmin rescuer blacklister beacon factory tokenManager mintController minterController ownerMultisig founder foundation beneficiary'''.split()
STOP={'registry','factory','vault','vaultAddress','staking','beacon','treasury','treasuryAddress','beneficiary','pauser','guardian','blacklister','rescuer','keeper','team','founder','foundation','deployer','creator','executor','assetProtectionRole','gateway','bridge','l1Bridge'}
T=json.load(open('../hold2/tok.json'));V={a:x['sup']/10**x['dec']*x['px'][0] for a,x in T.items() if x.get('px')}
for a,x in T.items():
    if not x.get('px'): V[a]=0
MIN=float(sys.argv[1]);C=sorted([a for a in V if V[a]>=MIN],key=lambda a:-V[a]);print(len(C),'tokens',flush=True)
ad=lambda r:'0x'+r[1][12:32].hex() if r[0] and len(r[1])==32 and int.from_bytes(r[1][:12],'big')==0 and int.from_bytes(r[1],'big')>2**80 else None
G={};K={} # contract -> {getter: addr}; address -> kind
CODE={}
SL={'impl':'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc','PROXY':'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103','zos':'0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'}
def codes(L):
    L=[a for a in dict.fromkeys(L) if a not in CODE]
    for i in range(0,len(L),25):
        l=L[i:i+25]
        h='6000'+''.join('73'+a[2:]+'3b'+'80'+'82'+'52'+'80'+'6000'+'83'+'602001'+'73'+a[2:]+'3c'+'01'+'602001' for a in l)+'6000f3'
        r=rpc('eth_call',[{'to':'0x'+'7'*40,'data':'0x','gas':hex(500_000_000)},B,{'0x'+'7'*40:{'code':'0x'+h}}]).get('result')
        if not r: print('codes failed',i,flush=True);continue
        x=bytes.fromhex(r[2:]);p=0
        for a in l: n=int.from_bytes(x[p:p+32],'big');CODE[a]='0x'+x[p+32:p+32+n].hex();p+=32+n
def code(a):
    if a not in CODE: CODE[a]=rpc('eth_getCode',[a,B]).get('result') or '0x'
    return CODE[a]
def full(a):
    # the code a call runs: its own, a clone's target, or the one an EIP-1967 or older proxy names; else None (ask everything)
    c=code(a);g={}
    m=re.search('363d3d373d3d3d363d73([0-9a-f]{40})',c)
    if m: return code('0x'+m[1]),g
    if len(c)<12000 and 'f4' in c:
        for k,s_ in SL.items():
            if k=='zos' and 'impl' in g: continue
            r=(rpc('eth_getStorageAt',[a,s_,B]).get('result') or '0x0')
            if int(r,16)>2**80: g[k]='0x'+r[-40:]
        i=g.pop('impl',None) or g.pop('zos',None);g.pop('zos',None)
        if i: return c+code(i),g
        return (None if len(c)<4000 else c),g
    return c,g
def ask(L,names):
    L=[a for a in L if a not in G];codes(L);print('codes',len(CODE),flush=True);Q=[];sl={n:sel(n+'()').hex() for n in names}
    for z,a in enumerate(L):
        c,g=full(a);G[a]=g
        for n in names:
            if c is None or sl[n] in c: Q.append((a,n))
        if z%200==0: print(' ',z,len(Q),flush=True)
    R=mc([(a,sel(n+'()')) for a,n in Q],100)
    for (a,n),r in zip(Q,R):
        x=ad(r)
        if x and x!=a: G[a][n]=x
def kind(L):
    L=[a for a in L if a not in K]
    if not L: return
    R=mc([(a,sel(f)) for a in L for f in('getThreshold()','getOwners()','required()','delay()','getMinDelay()')],400)
    codes(L);S=[]
    for i in range(0,len(L),300):
        l=L[i:i+300]
        for a in l: S.append(len(code(a))//2-1)
    from eth_abi import decode
    for i,a in enumerate(L):
        t,o,q,d,m=R[5*i:5*i+5];k=u(t) if u(t) is not None else u(q)
        try: n=len(decode(['address[]'],o[1])[0]) if o[0] else 0
        except Exception: n=0
        K[a]=('key',) if S[i]==0 or S[i]==23 else ('multisig',k,n) if k and n and k<=n else ('timelock',u(d) if u(d) is not None else u(m)) if (u(d) is not None or u(m) is not None) else ('contract',S[i])
ask(C,NAMES);print('first hop',flush=True)
F={x for a in C for x in G[a].values()}
for hop in range(3):
    kind(F);N=[a for a in F if K[a][0] in('timelock','contract') and a not in G];print('hop',hop+2,len(F),len(N),flush=True)
    ask(N,['owner','admin','getOwner','governor','governance','timelock','authority','owner_address','timelock_address','multisig','controller','masterMinter','proxyAdmin','defaultAdmin','minterAdmin']);F={x for a in N for x in G[a].values()}
kind(F);json.dump(dict(C=C,G=G,K=K,V={a:V[a] for a in C},S={a:T[a]['sym'] for a in C}),open('wide.json','w'));print('DONE',flush=True)
