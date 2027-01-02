# gp.py WORKTREE POOL...: one card per CCIP pool its own team runs, from reads and simulations at block 26,700,000
import time,sys,os,glob,re,json; WT=sys.argv[1]; AR=sys.argv[2:]; sys.argv=[sys.argv[0]]
sys.path.insert(0,'.')
from box4 import *; import gs
import urllib.request as _ur; _uo=_ur.urlopen
def _u2(q,*a,**k):
    if isinstance(q,_ur.Request) and ':8546/' in q.full_url: q=_ur.Request(q.full_url.replace(':8546/',':8547/'),q.data,dict(q.header_items()))
    return _uo(q,*a,**k)
_ur.urlopen=_u2
def warm(p,t): json.loads(_uo(_ur.Request('http://127.0.0.1:8547/lz',json.dumps({'jsonrpc':'2.0','id':1,'method':'warm','params':[p,t]}).encode(),{'content-type':'application/json'}),timeout=300).read())
D={d['p']:d for d in json.load(open('/tmp/t10/pools4.json'))}; BX={}; [BX.setdefault(x['p'],[]).append(x) for x in BR]
SM={}; IDX={d['p']:i for i,d in enumerate(json.load(open('/tmp/t10/pools.json')))}
for i,s,of,a,ok,x in json.load(open('/tmp/t10/sim.json')):
    if ok: SM.setdefault(i,{}).setdefault(int(s),set()).add(of)
SM={}
for l_ in open('/tmp/rt/p171.json'):
    r_=json.loads(l_)
    if not r_.get('err'):
        for e_ in r_['L']:
            for o_ in e_['ofs']: SM.setdefault(IDX[r_['pool']],{}).setdefault(e_['s'],set()).add(o_)
ME_='0x00000000000000000000000000000000c0ffee01'; DX='0x40fa6991cdbd66e91a25a2875d4d6fb1af88cd91'
CV='0x7bce1a3297604cafa601f05799b6ed98e8c01b7f'; TR_='0xb22764f98dd05c789929716d677382df22c05cb6'; ES=lambda a,h='#code':'https://etherscan.io/address/'+a+h
def yq(v): return q(v)
def find(src,pats,near=None):
    """first (file, line, text) whose line matches, searched over the pool's own files"""
    for pat in pats:
        for f,v in src.items():
            if re.search(r'openzeppelin|solady|/interfaces/|IRouter',f): continue
            for i,l in enumerate(v['content'].split('\n'),1):
                if re.search(pat,l) and not l.strip().startswith(('//','*','function _valid','function _only')): return f,i,l.strip()
def manyc(i,qs,says,fr):
    d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(t_,True,bytes.fromhex(x_)) for t_,x_ in qs]]).hex(); r=ec(MC_,d); assert r[0]=='ok'
    return c(i,{'call':MC_,'data':d,'is':r[1]},says,fr)
def owner_kind(o):
    r=ec(o,sl('getThreshold()')); code=rpc('eth_getCode',[o,B])['result']
    if code=='0x': return 'a plain account',('eoa',{'code':o,'is':'empty'},'the owner is a plain account')
    if code.startswith('0xef0100'): return 'an account that runs delegated code',('eoa',{'code':o,'is':'delegation'},'the owner is an account with delegated code')
    if r[0]=='ok' and len(r[1])==66:
        t=int(r[1],16); n=len(decode(['address[]'],bytes.fromhex(ec(o,sl('getOwners()'))[1][2:]))[0]); return f'a Safe that acts on {t} of {n} signatures',('safe',{'call':o,'fn':'getThreshold()(uint256)','is':t},f'the owner is a Safe that acts on {t} signature'+('s' if t>1 else ''))
    r=ec(o,sl('getMinDelay()'))
    if r[0]=='ok' and len(r[1])==66: t=int(r[1],16); return ('a timelock with no delay' if t==0 else f'a timelock with a delay of {t/3600:g} hours'),('delay',{'call':o,'fn':'getMinDelay()(uint256)','is':t},f'the owner is a timelock that waits at least {t/3600:g} hours')
    try: cn=gs.get(o)['compilation'].get('name') or ''
    except Exception: cn=''
    return ('a contract' if not cn or 'Proxy' in cn else f'the contract {cn}'),('contract',{'code':o,'is':'contract'},'the owner is a contract')
OHM_='0x2cea7b722dbd6b03f0e857d11e53ecb698cc2b4e'; OTL='0x953ea3223d2dd3c1a91e9d6cca1bf7af162c9c39'; ZA='0x2527ec458c863073a303cf0a362bf78add5dfef8'; OR_='0x6cafd730dc199df73c16420c4fcab18e3afbfa59'
F3=['evidence-3','action','justification','notes']
QF=[k for k in gs.get('0x1ba26788dfde592fec8bcb0eaff472a42be341b2')['sources'] if k.endswith('Equity.sol')][0]
OW={OHM_:{'ev':f"- The pool's [owner]({ES(OHM_)}), Olympus's config contract, lets the project's [governance timelock]({ES(OTL,'')}) point it at another router.",
 'why':"Olympus's governance timelock (a one-day delay) runs the pool through the owner contract and can point it at another router, so the fix is in its own administration's hands",
 'just':"Olympus's governance can change its router, once a safe one exists.",
 'checks':[('ownerfn',{'source':OHM_,'file':'src/policies/bridge/CCIPTokenPoolConfig.sol','line':334,'has':'function setRouter(address router_) external override givenEnabled onlyAdminRole {'},'the owner contract changes the router when the admin role asks',F3),
  ('adminrole',{'call':OR_,'fn':'hasRole(address,bytes32)(bool)','args':[OTL,'0x'+b'admin'.hex()+'0'*54],'is':True},"0x953ea322 holds Olympus's admin role",F3),
  ('viatimelock',{'call':OHM_,'data':sl('setRouter(address)')+A(TR_),'from':OTL,'is':'0x'},'called by that timelock, a change of router succeeds',F3),
  ('ratefn',{'source':OHM_,'file':'src/policies/bridge/CCIPTokenPoolConfig.sol','lines':[583,587],'has':') external override givenEnabled onlyRateLimiterOrConfigOperatorOrAdmin {'},'the owner contract changes the limits for a rate limiter, its config operator or the admin role',['notes']),
  ('configop',{'call':OHM_,'fn':'configOperator()(address)','is':'0xf489f38bf8d98a5c10a030f8c16624f6764cd27a'},'the config operator is 0xf489f38b',['notes']),
  ('tldelay',{'call':OTL,'fn':'delay()(uint256)','is':86400},'the timelock waits a day',F3)]},
 ZA:{'ev':f"- The pool's [owner]({ES(ZA)}), CCIPAdmin, cannot change the router. A proposal nobody vetoes for 21 days hands the pool to a new admin who can.",
 'why':"Frankencoin's voters can hand the pool and its registry entry to a new admin who changes the router, 21 days after a proposal nobody vetoed; the owner contract itself has no such function. The fix is a governance decision",
 'just':"a proposal can bring an admin who changes its router, once a safe one exists.",
 'act':'Propose a new pool admin early: only after 21 days can it point the pool at a router that checks post-quantum signatures.',
 'checks':[('propose',{'source':ZA,'file':'contracts/bridge/CCIPAdmin.sol','line':190,'has':'propose(hash, 21, helpers);'},'a new admin is proposed with a 21-day delay',F3),
  ('handover',{'source':ZA,'file':'contracts/bridge/CCIPAdmin.sol','lines':[199,200],'has':'if (address(tokenPool) != address(0)) tokenPool.transferOwnership(newAdmin);'},'after the delay the new admin gets the pool and the registry role',F3),
  ('veto',{'source':ZA,'file':'contracts/bridge/CCIPAdmin.sol','lines':[208,210],'has':'delete proposals[hash];'},'a qualified voter can delete a proposal before that',F3),
  ('norouter',{'bytecode':ZA,'has':sl('setRouter(address)')[2:],'absent':True},'the owner contract never calls setRouter',F3),
  ('ratefn',{'source':ZA,'file':'contracts/bridge/CCIPAdmin.sol','lines':[136,137],'has':'tokenPool.setChainRateLimiterConfig(chain, inbound, outbound);'},'a qualified voter changes the limits at once',['notes']),
  ('qualified',{'source':'0x1ba26788dfde592fec8bcb0eaff472a42be341b2','file':QF,'line':245,'has':'if (_votes * 10000 < QUORUM * totalVotes()) revert NotQualified();'},'a qualified voter needs QUORUM / 10,000 of the votes, helpers included',['notes']),
  ('quorum2',{'source':'0x1ba26788dfde592fec8bcb0eaff472a42be341b2','file':QF,'line':44,'has':'uint32 private constant QUORUM = 200;'},'QUORUM is 200, so 2%',['notes']),
  ('ownerpool',{'call':ZA,'fn':'tokenPool()(address)','is':'0x9359cd75549dae00cdd8d22297bc9b13fbbe4b79'},'the owner contract administers this pool',F3)]}}
OW['0x69ddea332723cf5407151aaf68b9b076557fca93']={'lim':" That Safe also proposes, runs and cancels the owner timelock's actions.",'checks':[('proposer',{'call':'0x69ddea332723cf5407151aaf68b9b076557fca93','fn':'hasRole(bytes32,address)(bool)','args':['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1','0x8eec10616802ef639ca55c98ac856553fadefbad'],'is':True},"0x8eec1061 proposes the timelock's actions",['notes'])]}
MW='0x63ce2d2045d978b5c6498db4abace6adbd44787b'; DL='0x926df14a23be491164dcf93f4c468a50ef659d5b'; AF='0xfeca461e385c8fd2db5407d711519b033b3553b5'
VF='0x730682cb2678beff5aea9e5d13404bb5cd6e6ad7'; VI='0x0f431a9155a180a649a79c2888a5784fe06d000e'; V1='0x6b79b50b415d5a7bf9754b2d6fc623382a3d30e7'; V2_='0x5486cc5251459b0aad010dd016d1f6c5c3c3e4e6'; TF='0x17d8a409fe2cef2d3808bcb61f14abeffc28876e'; BA='0xd27472a11307bf832a2bb3eafe81be08140b69f2'; BO='0x8ebd04b2fba00418be00329146837dce51f02c00'
def own_dyn(ow,p):
    if ow==VF:
        d_=sl('setPoolRouter(address,address)')+A(p)+A(TR_)
        return {'ev':f"- The pool's [owner]({ES(VF,'')}) is a pool factory. Either of two plain accounts, such as [this one]({ES(V1,'')}), can have it point the pool at another router.",
         'why':"two plain accounts hold the pool admin role of the owner, a pool factory, and either can have it point the pool at another router, so the fix is in its own administration's hands",'lim':' The same two accounts set them, through the factory.',
         'checks':[('ownimpl',{'storage':VF,'slot':'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc','is':'0x'+'0'*24+VI[2:]},'the owner runs the pool factory code at 0x0f431a91',F3),('viaadmin1',{'call':VF,'data':d_,'from':V1,'is':'0x'},'called by 0x6b79b50b, the factory changes the router of the pool',F3),('viaadmin2',{'call':VF,'data':d_,'from':V2_,'is':'0x'},'called by 0x5486cc52 it does too',F3),('viaother',{'call':VF,'data':d_,'from':DEAD,'reverts':True},'called by anyone else it refuses',F3),('admin1',{'code':V1,'is':'empty'},'0x6b79b50b is a plain account',F3),('admin2',{'code':V2_,'is':'empty'},'0x5486cc52 is a plain account',F3)]}
    if ow==MW: return {'ev':f"- The pool's [owner]({ES(MW,'')}), a multisig wallet contract with one signer, can point it at another router.",'checks':[('signers',{'call':MW,'fn':'signerCount()(uint16)','is':1},'the owner wallet has one signer',['evidence-3','notes'])]}
    if ow==DL: return {'ev':f"- The pool's [owner]({ES(DL,'')}), a timelock that waits two days, can point it at another router.",'checks':[('tldelay',{'call':DL,'fn':'delay()(uint256)','is':172800},'the owner timelock waits two days',['evidence-3','notes']),('tladmin',{'call':DL,'fn':'admin()(address)','is':'0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6'},'its admin is the governance contract 0xbeccb6bb',['notes'])]}
    if ow in(TF,AF):
        pe=None
        for i_ in range(3):
            a_='0x'+rpc('eth_getStorageAt',[p,hex(i_),B])['result'][-40:]
            if int(a_,16)>2**100 and a_!=ow and ec(p,sl('acceptOwnership()'),a_)==('ok','0x'): pe=a_
        assert pe,'no pending owner'; k_,kc=owner_kind(pe)
        FN='Chainlink\'s pool factory' if ow==TF else 'the Aktionariat factory that made it'; return {'ev':f"- The pool's [owner]({ES(ow,'')}) is still {FN}. [Its creator]({ES(pe,'')}), {k_}, can accept the ownership and then change the router.",
         'why':f"the pool's creator never accepted its ownership from {FN}, but can still accept it and then point the pool at another router, so the fix is in its own administration's hands",'just':'its creator can take it over and change the router, once a safe one exists.',
         'act':'Accept the ownership of the pool now, then point it at a router whose off-ramps check post-quantum signatures, once one exists.','lim':' The factory cannot change them, so nobody can until the creator accepts.',
         'checks':[('accept',{'call':p,'data':sl('acceptOwnership()'),'from':pe,'is':'0x'},f'{pe[:10]} can accept the ownership of the pool',F3),('creator',kc[1],kc[2].replace('the owner','the creator'),F3)]}
    if ow==BA:
        return {'ev':f"- The pool's [owner]({ES(BA,'')}) is an upgradeable contract. [Its owner]({ES(BO,'')}), a plain account, can upgrade it to change the pool's router.",
         'why':"a plain account owns the pool's owner contract and can upgrade it to point the pool at another router, so the fix is in its own administration's hands",
         'checks':[('ownup',{'call':BA,'fn':'owner()(address)','is':BO},'the owner contract is owned by 0x8ebd04b2',F3),('upg',{'call':BA,'data':sl('upgradeTo(address)')+A('0x19bcc0c7565bceb0227b8e5de1463354c2ca64bd'),'from':BO,'is':'0x'},'that account can upgrade the owner contract',F3),('upgeoa',{'code':BO,'is':'empty'},'it is a plain account',F3)]}
    return OW.get(ow,{})
MORE={'0xa5588e518ce5ee0e4628c005e4edabd5e87de3ad':(' Through that contract, the admin role, its config operator 0xf489f38b or a rate limiter role changes them.',),
 '0x9359cd75549dae00cdd8d22297bc9b13fbbe4b79':(' The owner contract lets any qualified voter (2% of the votes, helpers included) do so at once.',),
 '0x36179b3478a74bab95af394a43092c8819008d2b':(' The token is minted through 0x694586b6, whose own cap had room for 0.90 USDx at the block; the room can change.','the cap of its minter had no more room at the block.'),
 '0x40fa6991cdbd66e91a25a2875d4d6fb1af88cd91':(" The pool takes the amount from the source pool's data, which a forged message sets.",),
 '0x58e53cad56180743ace00349ef3e1bfe4eff5732':(' The token has a maximum supply of 50,000,000,000; the mint above fills it.',"that fills the token's maximum supply.")}
def go2(p,s,t,pd,of,n=0):
    D_=sl('releaseOrMint((bytes,uint64,address,uint256,address,bytes,bytes,bytes))')+encode(['(bytes,uint64,address,uint256,address,bytes,bytes,bytes)'],[(b'\x11'*32,s,ME_,n,t,x9.rp(p,s),pd,b'')]).hex(); r=ec(p,D_,of); return (D_,r) if r[0]=='ok' or n else go2(p,s,t,pd,of,1)
def gen(p):
    global RT; RT='0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'; RN=''
    z=ec(p,sl('getRouter()')); z=z if z[0]=='ok' and len(z[1])==66 else ec(p,sl('getDynamicConfig()'))
    if '3237c0d7b58bec8dc17f00103b784bd6678f789e' in z[1]: RT='0x3237c0d7b58bec8dc17f00103b784bd6678f789e'
    d=D[p]; i=IDX[p]; t=d['t']; u=10**d['dec']; sy=d['sym']; lock=d['lock']; v2='2.0.0' in d['tv'] or d.get('router') is None; bx=[x for x in BX.get(p,[])] if v2 else []; mc_='Lombard' in d['tv']
    try: nm=call(t,'name()',(),['string'])
    except Exception: nm=sy
    nm=(nm or sy).strip(); nm=nm if re.fullmatch(r'[\x20-\x7e]{1,40}',nm) else sy
    PV=None
    if lock and not v2 and 'AndProxy' in d['tv']:
        z=ec(p,sl('getPreviousPool()'))
        if z[0]=='ok' and int(z[1],16): PV='0x'+z[1][-40:]
    if PV and d['bal']: raise Exception('NEEDHAND tokens in the pool and in the one behind it')
    if PV: d=dict(d); d['bal']=call(t,'balanceOf(address)',(PV,),['uint256'])
    held=sum(x['h'] for x in bx) if bx else d['bal']; best=None; lanes=[]; bm_=ec(t,sl('getBonusMultiplier()')); bm_=bm_ if bm_[0]=='ok' else ec(t,sl('bonusMultiplier()')); pd=bytes.fromhex(bm_[1][2:]) if bm_[0]=='ok' and len(bm_[1])==66 else b''
    for l in d.get('L') or []:
        S_=SM.get(i,{}).get(l['s'],set()); ofs=[o for o in (O6,O2) if o in S_]
        if not ofs: continue
        lim=l['lim']; hb=next((x['h'] for x in bx if l['s'] in x['ls']),0) if bx else d['bal']
        cap=lim[0] if lim and lim[2] else None; a=min(hb,cap) if lock and cap is not None else hb if lock else cap if cap is not None else 10**6*max(d['sup'],u)
        lanes.append((ofs[0]==O6,a,l['s'],ofs[0],lim,next((x for x in bx if l['s'] in x['ls']),None)))
    lanes.sort(key=lambda z:(-z[1],-(z[4][4] if z[4] and z[4][2] else 10**60),not z[0])); 
    import os
    if os.environ.get('CH'): lanes.sort(key=lambda z:z[2]!=int(os.environ['CH']))
    for _,a,s,of,lim,x in lanes:
        def go(a):
            D_=sl('releaseOrMint((bytes,uint64,address,uint256,address,bytes,bytes,bytes))')+encode(['(bytes,uint64,address,uint256,address,bytes,bytes,bytes)'],[(b'\x11'*32,s,ME_,a,t,x9.rp(p,s),(encode(['uint256'],[a]) if p==DX else pd),b'')]).hex(); return D_,ec(p,D_,of)
        if not a: continue
        D_,r=go(a); full=r[0]=='ok'
        if not full:
            if go(1)[1][0]!='ok': continue
            lo,hi=0,a
            for _ in range(60):
                m=(lo+hi)//2 if hi<lo*4+4 else int((max(lo,1)*hi)**.5)
                if m<=lo: break
                (lo:=m) if go(m)[1][0]=='ok' else (hi:=m)
                if hi-lo<max(1,lo//10**6): break
            if not lo: continue
            a=lo; D_,r=go(a)
        best=(s,of,lim,x,a,D_,r[1],full); break
    EM=False
    if not best and lock and not held and lanes:
        for _,a,s,of,lim,x in sorted(lanes,key=lambda z:not z[0]):
            D_,r=go2(p,s,t,pd,of)
            if r[0]=='ok': best=(s,of,lim,x,0,D_,r[1],True); EM=True; break
    RF=''
    if not best:
        if lanes: _,a,s,of,lim,x=sorted(lanes,key=lambda z:not z[0])[0]
        else: s,of,lim,x=15971525489660198786,O6,None,None
        a=0 if lock and not held else held if lock else min(u,lim[0]) if lim and lim[2] else u
        rp_=x9.rp(p,s) if lanes else b''; D_=sl('releaseOrMint((bytes,uint64,address,uint256,address,bytes,bytes,bytes))')+encode(['(bytes,uint64,address,uint256,address,bytes,bytes,bytes)'],[(b'\x11'*32,s,ME_,a,t,rp_,pd,b'')]).hex(); r=ec(p,D_,of); assert r[0]=='err',('pays after all',p)
        h_=r[1][2:10]
        if lock and not held and h_ in('8b1fa9dd','2c5211c6'):
            a=min(u,lim[0]) if lim and lim[2] else u; D_=sl('releaseOrMint((bytes,uint64,address,uint256,address,bytes,bytes,bytes))')+encode(['(bytes,uint64,address,uint256,address,bytes,bytes,bytes)'],[(b'\x11'*32,s,ME_,a,t,rp_,pd,b'')]).hex(); r=ec(p,D_,of); print('EMPTY',p,r[1][:200],flush=True); assert r[0]=='err'; h_='empty'
        RF='nolane' if not lanes else {'cbbf1113':'full','08c379a0':'perm','cce79e79':'perm','fbdad4f4':'perm','abf46181':'white','1a76572a':'closed','empty':'empty','adc3cee5':'full','e2517d3f':'perm','a491421c':'off','4e487b71':'fail'}.get(h_,'?'+h_+' '+r[1][:200]); assert RF[0]!='?',RF
        best=(s,of,lim,x,a,D_,r[1],True); a=a
    s,of,lim,x,a,D_,res,full=best; o6=of==O6; ow=d['owner']; ok_,ock=owner_kind(ow); big=lambda v:num(v/u).removesuffix('.00') if v/u>=0.01 else f'{v/u:.6g}'
    d1=D_.replace(D_,D_); unl=not(lim and lim[2]); day=min(lim[4]*86400,10**60) if lim and lim[2] else None; many=len({(z[4][0],z[4][4]) if z[4] and z[4][2] else -1 for z in lanes})>1
    r2=ec(p,D_); assert r2[0]=='err'
    src={}; ver=False
    f_=glob.glob(f'{WT}/triage/*-{p[2:10]}-ccip-commit-signers.md'); assert f_,p; f=f_[0]; txt=open(f).read(); ver=bool(re.search(r'(?m)^  code: verified',txt)); sa=p
    pi=re.search(r'(?m)^  proxy_of: "?(0x\w{40})',txt)
    if ver: sa=pi[1] if pi else p; src=gs.get(sa)['sources']
    else:
        tw=TW.get(p)
        if tw: sa=tw; src=gs.get(tw)['sources']
    A1=['what','evidence-1','notes']; o=''
    if src:
        pay=find(src,[r'i_lockBox\.withdraw\(|\.withdraw\(address\(i_token'] if v2 and lock else [r'getToken\(\)\.safeTransfer\(releaseOrMintIn',r'i_token\.safeTransfer\(\s*receiver',r'safeTransfer\(releaseOrMintIn\.receiver',r'safeTransfer\($'] if lock else [r'\.mint\(\s*(receiver|releaseOrMintIn\.receiver)',r'\.mint\($',r'\.mint\('])
        val=find(src,[r'^\s*_validateReleaseOrMint\(']); onl=find(src,[r'^\s*_onlyOffRamp\(releaseOrMintIn']); 
        for id_,z,says,fr in (('payout',pay,'a delivered message '+('pays the tokens out' if lock else 'mints the tokens')+' to its receiver',['what','evidence-2','justification','whose','notes']),('validate',val,'releaseOrMint first validates the message and its caller',A1),('onlyramp',onl,'only an off-ramp the router lists for that source chain may call',A1)):
            if z: o+=c(id_,{'source':sa,'file':z[0],'line':z[1],'has':z[2]},says,fr)
    if v2: rd=sl('getDynamicConfig()'); o+=c('router',{'call':p,'data':rd,'is':ec(p,rd)[1]},f'the pool trusts the CCIP router at {RT[:10]}',A1); assert RT[2:] in ec(p,rd)[1]
    else: o+=c('router',{'call':p,'fn':'getRouter()(address)','is':call(p,'getRouter()',(),['address'])},f'the pool trusts the CCIP router at {RT[:10]}',A1); assert call(p,'getRouter()',(),['address'])==RT
    o+=c('ramp',{'call':RT,'fn':'isOffRamp(uint64,address)(bool)','args':[str(s),of],'is':True},(f'the router lists off-ramp {of[:10]} for Base, a chain this pool does not serve' if RF=='nolane' else f'the router lists off-ramp {of[:10]} for one of the source chains of this pool'),A1)
    if o6:
        o+=c('recover',{'source':O6,'file':'src/v0.8/ccip/ocr/MultiOCR3Base.sol','line':318,'has':'address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);'},'that off-ramp recovers each commit signature with ECDSA',A1+['justification'])
        o+=c('quorum',{'source':O6,'file':'src/v0.8/ccip/ocr/MultiOCR3Base.sol','line':288,'has':'if (rs.length != configInfo.F + 1) revert WrongNumberOfSignatures();'},'a report carries exactly F+1 signatures; the next read gives F = 5',A1)
        qc=sl('latestConfigDetails(uint8)')+'%064x'%0; o+=c('config',{'call':O6,'data':qc,'is':CFG(qc)},'the commit plugin: F = 5, 16 signers, 16 accounts that may send reports',A1)
    else:
        gc=sl('getSignatureConfig(uint64)')+'%064x'%s; z=ec(CV,gc)[1]; sg=decode(['address[]','uint8'],bytes.fromhex(z[2:])); lc=sl('getSourceChainConfig(uint64)')+'%064x'%s; z2=ec(O2,lc)[1]; assert '2caafd3b4cf606220580c885bd2b448fb93dc03b' in z2
        o+=c('lane',{'call':O2,'data':lc,'is':z2},'the only verifier this chain needs is the resolver 0x2caafd3b',A1)
        rz=sl('getInboundImplementation(bytes)')+encode(['bytes'],[bytes.fromhex('e9a05a20')]).hex(); o+=c('resolver',{'call':'0x2caafd3b4cf606220580c885bd2b448fb93dc03b','data':rz,'is':ec('0x2caafd3b4cf606220580c885bd2b448fb93dc03b',rz)[1]},'the resolver names the committee verifier 0x7bce1a32',A1)
        o+=c('recover',{'source':CV,'file':'contracts/ccvs/components/SignatureQuorumValidator.sol','line':88,'has':'address signer = ecrecover('},'that verifier recovers each signature with ecrecover',A1+['justification'])
        o+=c('quorum',{'call':CV,'data':gc,'is':z},f'for that chain it holds {len(sg[0])} signers and needs {sg[1]} signatures',A1)
    o+=c('token',{'call':p,'fn':'getToken()(address)','is':t},f'the token of the pool is {t[:10]}',['what','whose','notes'])
    if ec(t,sl('name()'))[0]=='ok' and nm!=sy: o+=c('name',{'call':t,'fn':'name()(string)','is':call(t,'name()',(),['string'])},f'that token calls itself {nm}'[:140],['what','whose','notes'])
    elif ec(t,sl('symbol()'))[0]=='ok' and re.fullmatch(r'[\x20-\x7e]{1,40}',sy): o+=c('symbol',{'call':t,'fn':'symbol()(string)','is':sy},f'its symbol is {sy}',['what','whose','notes'])
    o+=c('registry',{'call':TR_,'fn':'getPool(address)(address)','args':[t],'is':p},'the CCIP token registry names this pool for the token',A1)
    H=['what','evidence-2','whose','justification','notes']
    if lock:
        if x:
            g_=next(y for y in T if y['p']==p); ff,ar,_=bx_(g_,s); o+=c('box',{'call':p,'fn':ff+'(address)',**({'args':[str(z) for z in ar]} if ar else {}),'is':x['b']},f"the pool keeps its tokens in the lock box {x['b'][:10]}",H); o+=c('held',{'call':t,'fn':'balanceOf(address)(uint256)','args':[x['b']],'is':x['h']},f"that box holds {big(x['h'])} {sy}",H); held=x['h']; hold=x['b']
        elif PV: o+=c('older',{'call':p,'fn':'getPreviousPool()(address)','is':PV},f'the pool passes releases to the older pool {PV[:10]}',H); o+=c('held',{'call':t,'fn':'balanceOf(address)(uint256)','args':[PV],'is':d['bal']},f"that older pool holds {big(d['bal'])} {sy}",H); hold=PV
        else: o+=c('held',{'call':t,'fn':'balanceOf(address)(uint256)','args':[p],'is':d['bal']},f"the pool holds {big(d['bal'])} {sy}",H); hold=p
    if v2: lq=sl('getCurrentRateLimiterState(uint64,bool)')+'%064x'%s+'0'*64
    else: lq=sl('getCurrentInboundRateLimiterState(uint64)')+'%064x'%s
    if RF!='nolane': o+=c('limit',{'call':p,'data':lq,'is':ec(p,lq)[1]},'its inbound limit for that chain is off' if unl else f'its limit for that chain lets out {big(lim[0])} {sy} now and refills {big(day)} a day',['what','evidence-2','notes'])
    verb='pays' if lock else 'mints'
    WHY={'white':"the token goes only to accounts on its own whitelist",'closed':"the pool's inbound limit is set to zero",'empty':'the pool holds none of the token','full':"the token's supply is at its maximum",'perm':'the token does not let this pool mint','off':"the token's transfers are not switched on",'fail':"the token's own mint fails",'nolane':'the pool has no source chain it can take messages from'}.get(RF)
    if RF: o+=c('refused',{'call':p,'data':D_,'from':of,**({'reverts_with':res} if len(res)>2 else {'reverts':True})},f'called by the off-ramp, the {"release" if lock else "mint"} is refused: {WHY}',['what','evidence-1','evidence-2','justification','whose','notes'])
    if RF=='nolane': o+=c('chains',{'call':p,'fn':'getSupportedChains()(uint64[])','is':[str(z) for z in (d.get('ch') or [])]},'the source chains the pool lists: '+(str(len((d.get('ch') or []))) if (d.get('ch') or []) else 'none'),['what','evidence-2','notes'])
    if not RF: o+=c('pays',{'call':p,'data':D_,'from':of,'is':res},f'on the word of the off-ramp the pool {verb} {big(a)} {sy} to an account it names'[:140],['what','evidence-1','evidence-2','justification','whose','notes'])
    if len(lanes)>1:
        QS=[(p,(sl('getCurrentRateLimiterState(uint64,bool)')+'%064x'%z[2]+'0'*64 if v2 else sl('getCurrentInboundRateLimiterState(uint64)')+'%064x'%z[2])[2:]) for z in sorted(lanes,key=lambda z:z[2])]
        o+=manyc('limits',QS,f'the inbound limit of each of its {len(lanes)} source chains',['notes'])
    o+=c('stranger',{'call':p,'data':D_,'reverts_with':r2[1]},'the same call from any other account is refused',['notes'])
    o+=c('owner',{'call':p,'fn':'owner()(address)','is':ow},f'the owner of the pool is {ow[:10]}',['evidence-3','action','justification','notes']); o+=c(ock[0],ock[1],ock[2],['evidence-3','notes'])
    if src and find(src,[r'function setDynamicConfig\(' if v2 else r'function setRouter\(']):
        sr=find(src,[r'function setDynamicConfig\(' if v2 else r'function setRouter\(']); L_=src[sr[0]]['content'].split('\n'); e=next(j for j in range(sr[1],sr[1]+9) if '{' in L_[j-1]); assert 'onlyOwner' in ' '.join(L_[sr[1]-1:e]),p
        o+=c('setrouter',{'source':sa,'file':sr[0],**({'line':e} if e==sr[1] else {'lines':[sr[1],e]}),'has':re.search(r'\S*.*onlyOwner.*',L_[next(j for j in range(sr[1],e+1) if 'onlyOwner' in L_[j-1])-1])[0].strip()},''+('only the owner can change the router of the pool' if own_dyn(ow,p) else 'the owner can point the pool at another router')+'',['evidence-3','action','justification','notes'])
    else:
        nr=encode(['address','address','address'],[DEAD]*3).hex() if v2 else A(DEAD); sg_=sl('setDynamicConfig(address,address,address)') if v2 else sl('setRouter(address)'); z=ec(p,sg_+nr,ow); assert z==('ok','0x'),(p,z); o+=c('setrouter',{'call':p,'data':sg_+nr,'from':ow,'is':'0x'},'called by the owner, a change of router succeeds',['evidence-3','action','justification','notes'])
    if v2: la=call(p,'getDynamicConfig()',(),['address','address','address'])[1]
    else:
        z=ec(p,sl('getRateLimitAdmin()')); la='0x'+z[1][-40:] if z[0]=='ok' and len(z[1])==66 else None
        if la: o+=c('limitadmin',{'call':p,'fn':'getRateLimitAdmin()(address)','is':la},'the account that may change the limits besides the owner'+(': none' if int(la,16)==0 else ''),['notes'])
    if la is None or int(la,16)==0: LIM='the owner'
    elif la==ow: LIM='the owner'
    else: lk,lc=owner_kind(la); o+=c('limitkind',lc[1],lc[2].replace('the owner','the limit admin'),['notes']); LIM=f'the owner, and {la[:10]} ({lk})'
    TLN=''
    if ock[0]=='delay' and la and int(la,16) and la!=ow and ow not in OW:
        pr_='0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'; z=ec(ow,sl('hasRole(bytes32,address)')+pr_[2:]+A(la))
        if z[0]=='ok' and int(z[1],16)==1: o+=c('proposer',{'call':ow,'fn':'hasRole(bytes32,address)(bool)','args':[pr_,la],'is':True},f"{la[:10]} proposes the timelock's actions",['notes']); TLN=f" {la[:10]} also proposes the owner timelock's actions."
    if RT[:6]=='0x3237':
        ro='0x062f05cd6c835677b05a8658a351969476861316'; o+=c('routerowner',{'call':RT,'fn':'owner()(address)','is':ro},'that second CCIP router is owned by 0x062f05cd',['notes']); o+=c('routereoa',{'code':ro,'is':'empty'},'which is a plain account',['notes'])
        RN=' Its router is not the main one but a second CCIP router, 0x3237c0d7, which lists the same off-ramps. A plain account, 0x062f05cd, owns it: forging that key too would let an attacker list an off-ramp of its own.'
    H_=own_dyn(ow,p)
    if ock[0]=='contract' and not H_: raise Exception('NEEDHAND owner is a contract')
    o+=''.join(c(*z) for z in H_.get('checks',[]))
    if not ver:
        z=ec(p,sl('typeAndVersion()')); tv=call(p,'typeAndVersion()',(),['string']); o+=c('version',{'call':p,'fn':'typeAndVersion()(string)','is':tv},f'the contract calls itself {tv}',['name','notes'])
    CAP='more is refused.'
    if not lock and not full:
        for fn_ in ('maxSupply','cap','MAX_SUPPLY','MAX_TOTAL_SUPPLY','supplyCap'):
            z=ec(t,sl(fn_+'()'))
            if z[0]=='ok' and len(z[1])==66:
                mx=int(z[1],16)
                if d['sup'] is not None and abs(d['sup']+a-mx)<=max(mx//10**5,1): CAP="that fills the token's maximum supply."; o+=c('maxsupply',{'call':t,'fn':fn_+'()(uint256)','is':mx},f'the maximum supply of the token is {big(mx)}',['what','notes']); break
    keys="With six forged signer keys and one sender key of Chainlink's" if o6 else "With nine forged keys of Chainlink's committee"
    cap="No limit is set for that chain" if unl else (f"The widest of its {len(lanes)} limits" if many else f"Each of its {len(lanes)} limits" if len(lanes)>1 else "The limit")+f" lets out {big(lim[0])} at once and {big(day)} more a day"
    if lock: w=f"This pool holds {big(held)} {nm} that back tokens on other chains and pays them out when a CCIP off-ramp delivers a message. {keys}, a quantum attacker invents such messages. "+("One message takes them all." if a==held else cap+'.')
    else: w=f"This pool mints {nm} on Ethereum when a CCIP off-ramp delivers a message. {keys}, a quantum attacker invents such messages and mints tokens to itself. "+(cap+'.' if full and not unl else 'No limit is set, so one message can mint any amount.' if full else f'One message mints up to {big(a)}; '+(MORE[p][1] if len(MORE.get(p,()))>1 else CAP))
    if EM: w=f"This pool releases {nm} when a CCIP off-ramp delivers a message; it holds none at the block. {keys}, a quantum attacker invents such messages and takes whatever users lock here next."
    CL="With forged keys of Chainlink's committees" if RF=='nolane' else keys
    if RF: w=f"This pool {'releases' if lock else 'mints'} {nm} on Ethereum when a CCIP off-ramp delivers a message"+{'white':f", to accounts on the token's whitelist. {CL}, a quantum attacker invents such messages and mints to any listed account.",'closed':f"; it holds {big(held)}. At the block its inbound limit is zero, so nothing leaves. {CL}, a quantum attacker invents such messages and takes tokens as soon as the limit is raised.",'empty':f"; it holds none at the block. {CL}, a quantum attacker invents such messages and takes whatever users lock here next.",'full':f". At the block the token's supply is at its maximum, so it mints none. {CL}, a quantum attacker invents such messages and mints as soon as tokens leave Ethereum.",'perm':f", but at the block the token does not let it mint. {CL}, a quantum attacker invents such messages and mints as soon as the token allows it.",'fail':f", but at the block the token's own mint fails. {CL}, a quantum attacker invents such messages and mints as soon as the token works.",'off':f". It holds none at the block, and the token's transfers are not switched on. {CL}, a quantum attacker invents such messages and takes whatever users lock here later.",'nolane':(f"; it holds {big(held)}" if held else '')+f". At the block it takes no message: no source chain is open. {CL}, a quantum attacker invents such messages as soon as the owner opens one."}[RF]
    if RF and len(w)>300: w=w.replace('a quantum attacker invents such messages','an attacker invents such messages')
    if RF and len(w)>300: w=w.replace("one sender key of Chainlink's","one sender key")
    if PV: w=w.replace('This pool holds','The older pool behind this one holds').replace('and pays them out when a CCIP off-ramp delivers a message','and pays them out when a CCIP off-ramp delivers a message here')
    if len(w)>300: w=w.replace('that back tokens on other chains','that back tokens elsewhere')
    if len(w)>300: w=w.replace('a quantum attacker invents such messages','an attacker invents such messages')
    if len(w)>300: w=w.replace('pays them out when a CCIP off-ramp delivers a message','pays them out on a CCIP message')
    sgn='6 of 16 signers' if o6 else f'{sg[1]} of {len(sg[0])} signers'; link=ES(sa) if src else ES(p)
    e2=(f"The {'[lock box](%s)'%ES(hold,'') if x else '[older pool](%s) behind this pool'%ES(hold,'') if PV else '[pool](%s)'%ES(p,'')} holds {big(held)} {sy}; one message sends its receiver {'all of them' if a==held else 'up to '+big(a)}." if lock else f"One message mints its receiver {'up to '+big(a) if not(full and unl) else 'any amount of'} [{sy}](https://etherscan.io/token/{t}): the call was simulated from that off-ramp.")
    from collections import Counter
    lt=Counter('none' if not(z[4] and z[4][2]) else f'{big(z[4][0])}, {big(min(z[4][4]*86400,10**60))}' for z in lanes); LT='; '.join(f'{k_}'+(f' (on {n_} chains)' if n_>1 else '') for k_,n_ in lt.most_common(9))+('; and others' if len(lt)>9 else '')
    EV_=H_.get('ev') or f"- The pool's [owner]({ES(ow,'')}), {ok_}, can point it at another router."
    WHY_=H_.get('why') or "the owner runs the pool and can point it at another router, so the fix is in its own administration's hands"; JU_=H_.get('just') or 'its owner can change the router, once a safe one exists.'; MR_=MORE.get(p,('',))[0]+H_.get('lim','')+TLN
    HN_='\n- 2026-12-25: read in full by hand: who can change the router and the limits was traced on chain, and the text corrected.' if HAND else ''
    WH2=(WHY or '').replace('the token does','it does').replace("the token's",'its')
    if RF: e2=(f"The [pool]({ES(p,'')}) refuses a message from that off-ramp: "+('it lists no source chain.' if not (d.get('ch') or []) else 'none of its source chains has an off-ramp on the router.') if RF=='nolane' else f"A forged message {'releases' if lock else 'mints'} nothing at the block: the call was simulated from that off-ramp, and [{sy}](https://etherscan.io/token/{t}) refuses it, because {WH2}.")
    if RF=='empty': e2=f"The [pool]({ES(p,'')}) holds no {sy} at the block. A forged message for {big(a)} {sy}, simulated from that off-ramp, fails for lack of balance."
    if RF=='closed': e2=f"The [pool]({ES(p,'')}) holds {big(held)} {sy}, but its inbound limit is zero: a forged message, simulated from that off-ramp, is refused."
    if RF=='white': e2=f"A forged message to an unlisted account mints nothing: the call was simulated from that off-ramp, and [{sy}](https://etherscan.io/token/{t}) refuses receivers that are not on its whitelist."
    if EM:
        e2=f"The {'[lock box](%s)'%ES(hold,'') if x else '[older pool](%s) behind this pool'%ES(hold,'') if PV else '[pool](%s)'%ES(p,'')} holds no {sy} at the block. A message for zero tokens passes from that off-ramp, so the path is open."
        o=o.replace(f'the pool pays 0 {sy} to an account it names','the pool accepts a release of zero, all it holds')
    body=f"""## What happens

{w}

## Evidence

- [releaseOrMint]({link}) acts only for an off-ramp the router lists, such as [this one]({ES(of)}), which accepts messages on ECDSA signatures from {sgn}.
- {e2}
{EV_}

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then {'pays' if lock else 'mints'} the amount to the receiver. {"Off-ramp 0x26d3681d (CCIP 1.6) takes a root of messages on F+1 = 6 ECDSA signatures from a listed sender; the signatures and the sender's transactions are public, so their public keys are too." if o6 else "Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too."} The {'release' if lock else 'mint'} was simulated from that off-ramp for {'zero tokens, as the pool is empty' if EM else big(a)+' '+sy}; from another account the same call reverts.{RN}@RF@

Rated MEDIUM: {WHY_}, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.{' The owner is one plain account: forging its key also hands over the pool.' if ock[0]=='eoa' and 'plain' in ok_ else ''}

### Checks

@CHECKS@
{'- Inbound limits: none read, as no source chain is open.' if RF=='nolane' else '- Inbound limits by source chain (now, a day): '+LT+'.'}
- Who sets the limits: {LIM}.{MR_}
{'- The source is verified at %s, another pool: the two runtime codes differ only where values are fixed at deployment. The cited lines are read there.'%sa if src and not ver else '- No verified source: the behaviour rests on the reads and simulations above.' if not ver else ''}

### History

@HIST@
- 2026-12-26: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the router, limits and owner were first read by a second script, which also sent a forged message through the off-ramp.{HN_}
"""
    body=body.replace('@RF@','')
    if RF: body=re.sub(r'The (release|mint) was simulated from that off-ramp for .*?; from another account the same call reverts\.',lambda m:f'The {m[1]} was simulated from that off-ramp and refused, because {WHY}; every other account is refused too.',body); body=body.replace('It then mints the amount','It would then mint the amount').replace('It then pays the amount','It would then pay the amount')
    body=re.sub(r'\n\n+### History','\n\n### History',body); titn=nm if len(nm)<=24 and not re.search(r'\bUSD\b',nm) else sy
    if RF and 'take it over' in JU_: JU_='its creator can still change its router.'
    OW1={'white':'mint the token to listed accounts','closed':'release its tokens once a limit opens','empty':'release any tokens it locks','full':'mint the token once its supply has room','perm':'mint once the token allows it','fail':'mint the token once its mint works','off':'release any tokens it locks','nolane':('release' if lock else 'mint')+' tokens once a chain is open'}.get(RF)
    head={'title':(f'Forged CCIP signatures could mint {titn} once '+{'full':'its supply has room','perm':'its token allows it','fail':"its token's mint works"}[RF] if RF in('full','perm','fail') else f'Forged CCIP signatures mint {titn} to accounts on its whitelist' if RF=='white' else f'Forged CCIP signatures release any {titn} this pool locks' if RF=='empty' else f'Forged CCIP signatures could '+('release' if lock else 'mint')+f' {titn} once '+('a chain opens' if RF=='nolane' else 'its limit is raised' if RF=='closed' else 'transfers are on') if RF else f'Forged CCIP signatures release any {titn} this pool locks' if EM else f'Forged CCIP signatures release the {titn} this pool locked' if lock else f'Forged CCIP signatures mint {titn} on Ethereum'),'severity':'MEDIUM','justification':f"Forged CCIP signatures {OW1 if RF else 'release any tokens it locks' if EM else 'release the tokens it locked' if lock else 'mint the token'}; {JU_}",'category':'quantum-exposure','whose':'users','impact':'funds-loss','action':H_.get('act') or 'Point the pool at a router whose off-ramps check post-quantum signatures, once one exists; until then keep its limits low.','evidence_level':'executed'}
    if not ver: head['name']=tv.split(' ')[-2] if ' ' in tv else tv
    px=x['usd'] if lock and x else 0
    put(f,head,o,body,px); return 'OK'
bx_=bx=None
from box3 import bx as bx_
CF={}
def CFG(qc):
    if qc not in CF: CF[qc]=ec(O6,qc)[1]
    return CF[qc]
def put(f,head,checks,body,px):
    s=open(f).read(); h,rest=s[4:].split('\n---\n',1)
    for k_,v in head.items():
        pat=r'(?m)^( *)'+re.escape(k_)+r':.*$'; assert len(re.findall(pat,h))==1,(k_,f); h=re.sub(pat,lambda m:m.group(1)+k_+': '+(v if k_ in('severity','category','whose','impact','evidence_level') else q(v)),h)
    if px: h=re.sub(r'(?m)^  usd: .*$',f'  usd: {round(px)}',h); h=re.sub(r'(?m)^  basis: .*$','  basis: escrow',h)
    h=re.sub(r'(?ms)^checks:.*?(?=^sources:)','',h); i=h.index('\nsources:')+1; h=h[:i]+'checks:\n'+checks+h[i:]; h=h[:h.index('\nrelated:')+1]+'related:\n- offramp-26d3681d-commit-signer-quorum\n- offramp-408428bc-ocr-don-ecdsa-signers'
    ck=re.search(r'(?ms)^### Checks\n\n(.*?)\n+### History\n\n(- .*?)\n',rest); keep='\n'.join(l for l in ck[1].split('\n') if l and not re.search('source chains? can release here|Who sets the limits|Inbound limits by source chain|The source is verified at|No verified source',l))
    b=body.replace('@CHECKS@',keep).replace('@HIST@',ck[2]).strip()+'\n'; w=re.search(r'(?s)## What happens\n\n(.*?)\n\n',b)[1]; assert len(w)<=300,(f,len(w),w)
    for l in re.search(r'(?s)## Evidence\n\n(.*?)\n\n## ',b)[1].split('\n'): tt=re.sub(r'\]\([^)]*\)',']',l[2:]); assert len(tt)<=200,(f,len(tt),tt)
    nn=b.split('## Reviewer notes')[1]; assert len(nn)<=3000,(f,len(nn)); assert len(head['justification'])<=120 and len(head['action'])<=140 and 20<=len(head['title'])<=80,(f,len(head['title']))
    n2=f
    if 'name' in head: n2=os.path.join(os.path.dirname(f),re.sub('^contract-',re.sub('[^a-z0-9]','',head['name'].lower())+'-',os.path.basename(f)))
    h=re.sub(r'(?m)^id: .*$','id: '+os.path.basename(n2)[:-3],h); open(n2,'w').write('---\n'+h+'\n---\n\n'+b)
    if n2!=f: os.remove(f)
TW=json.load(open('/tmp/t10/twins.json')) if os.path.exists('/tmp/t10/twins.json') else {}; HAND='hand' in os.environ.get('GPMODE','')
if __name__=='__main__':
    for p in AR:
        try: warm(p,D[p]['t']); print(time.strftime('%T'),p,D[p]['sym'],gen(p),flush=True)
        except Exception as e:
            import traceback; print(p,D[p]['sym'],'ERR',type(e).__name__,str(e)[:300],traceback.format_exc().split('\n')[-4][:120],flush=True)
    print('END')
