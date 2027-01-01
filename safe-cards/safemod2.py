# safemod.py: cards of Safes with known modules (Zodiac Delay and Roles, Allowance Module, Reality, CoboSafe). SW=worktree python3 safemod.py ADDR...
import sys
AR=sys.argv[1:];sys.argv=sys.argv[:1]
from safegen2t import *
import safegen2t as G
def g(a,f,ty,aty=(),av=()):
    r,e=call(a,cd(f,aty,av));assert r is not None,(a,f,e);return decode(ty,bytes.fromhex(r[2:]))
SRC={}
def impl(m):
    c=rpc('eth_getCode',[m,B])['result'];i=c.find('363d3d373d3d3d363d73');return '0x'+c[i+20:i+60] if i>0 else m
def line(m,fn,txt,nth=0):
    i=impl(m)
    if i not in SRC: SRC[i]=json.load(urllib.request.urlopen(urllib.request.Request(f'https://sourcify.dev/server/v2/contract/1/{i}?fields=sources,compilation',headers={'user-agent':'curl/8'}),timeout=60))
    for k,v in SRC[i]['sources'].items():
        if k.split('/')[-1]==fn:
            h=[j for j,l in enumerate(v['content'].split('\n'),1) if txt in l]
            assert h,(fn,txt);return h[nth]
    raise AssertionError((fn,list(SRC[i]['sources'])[:9]))
def name(m): line_=impl(m);line.__wrapped__ if 0 else None;return SRC[line_]['compilation']['name']
def srcq(i,m,fn,txt,says,fo,nth=0): return q(i,[f'source: "{m}"',f'file: {fn}',f'line: {line(m,fn,txt,nth)}','has: "'+txt.replace('"','\\"')+'"'],says,fo)
sf=lambda y:y[:10]
def acct(i,y,role):
    """checks on one account; returns (text, kind)"""
    c=rpc('eth_getCode',[y,B])['result']
    if c=='0x' or c.startswith('0xef0100'): return plain(i,y,f'{role} has no code' if c=='0x' else f'{role} has only a delegation'),('key',y)
    try: t=g(y,'getThreshold()',['uint256'])[0];o=g(y,'getOwners()',['address[]'])[0]
    except AssertionError: return q(i,[f'code: "{y}"','is: contract'],f'{role} is a contract','what, action, notes'),('contract',y)
    return q(i,[f'call: "{y}"','fn: "getThreshold()(uint256)"',f'is: {t}'],f'{role} is a Safe that acts on {WD[t]} owner approval{"" if t==1 else "s"}','what, action, notes')+q(i+'-owners',[f'call: "{y}"','fn: "getOwners()(address[])"','is: ['+', '.join(f'"{z}"' for z in o)+']'],f"{'the owner' if len(o)==1 else 'the '+WD[len(o)]+' owners'} of that Safe",'what, notes'),('safe',y,t,len(o))
def who(ks,each=False):
    K=[k for k in ks if k[0]=='key'];F=[k for k in ks if k[0]=='safe'];C_=[k for k in ks if k[0]=='contract'];p=[]
    if K: p.append('one more key' if len(K)==1 else f'{WD[len(K)]} more keys')
    if len(F)==1: p.append(f'another Safe ({F[0][2]} of {F[0][3]})')
    elif F: p.append(f'{WD[len(F)]} other Safes')
    if C_: p.append('a contract' if len(C_)==1 else f'{WD[len(C_)]} contracts')
    s=p[0] if len(p)==1 else ', '.join(p[:-1])+' and '+p[-1];return s
def mem(m,pre,says):
    L=list(g(m,'getModulesPaginated(address,uint256)',['address[]','address'],['address','uint256'],[F1,50])[0])
    c=q(f'{pre}-members',[f'call: "{m}"','fn: "getModulesPaginated(address,uint256)(address[],address)"',f'args: ["{F1}", 50]','is: [['+', '.join(f'"{y}"' for y in L)+f'], "{F1}"]'],says(len(L)),'what, action, notes');ks=[]
    for i,y in enumerate(L):
        d,k=acct(f'{pre}-member-{i+1}' if len(L)>1 else f'{pre}-member-is',y,sf(y));c+=d;ks.append(k)
    return c,L,ks
def DELAY(a,m,p):
    c,L,ks=mem(m,p,lambda n:f'{WD[n]} account{"" if n==1 else "s"} may queue transactions there');cool=g(m,'txCooldown()',['uint256'])[0];dy=cool//86400;assert cool==dy*86400
    c+=q(f'{p}-wait',[f'call: "{m}"','fn: "txCooldown()(uint256)"',f'is: {cool}'],f'a queued transaction waits {cool:,} seconds, {dy} days','what, action, notes')
    c+=srcq(f'{p}-rule',m,'Delay.sol','block.timestamp - txCreationTimestamp >= txCooldown,','after the wait anyone can have it run by the Safe','what, action, notes')+srcq(f'{p}-stop',m,'Delay.sol','function setTxNonce(uint256 _nonce) public onlyOwner {',"the module's owner can skip a queued transaction meanwhile",'action, notes')
    assert g(m,'owner()',['address'])[0]==a and g(m,'avatar()',['address'])[0]==a and g(m,'target()',['address'])[0]==a
    c+=q(f'{p}-owner',[f'call: "{m}"','fn: "owner()(address)"',f'is: "{a}"'],'the owner of the module is this Safe','action, notes')+q(f'{p}-target',[f'call: "{m}"','fn: "target()(address)"',f'is: "{a}"'],'its transactions run through this Safe','what, notes')
    tk=big(a)[0][1];tr=bytes.fromhex(cd('transfer(address,uint256)',['address','uint256'],[ZZ,1])[2:]);dd=cd('execTransactionFromModule(address,uint256,bytes,uint8)',['address','uint256','bytes','uint8'],[tk,0,tr,0]);assert call(m,dd,None,L[0])[0]
    c+=q(f'{p}-queue',[f'call: "{m}"',f'data: "{dd}"',f'from: "{L[0]}"',f'is: "0x{1:064x}"'],f"{sf(L[0])} can queue a transfer of the Safe's tokens",'what, notes')+q(f'{p}-queue-other',[f'call: "{m}"',f'data: "{dd}"','from: "0x9999999999999999999999999999999999999999"','reverts: true'],'another account cannot','notes')
    return c,ks,f"{cap(who(ks))} can queue any transaction in its delay module; it runs after {dy} days unless the owners stop it.",f"Delay module {sf(m)}: {who(ks)} can queue any transaction. It waits {dy} days, in which the Safe can skip it.",dy
def ROLES(a,m,p):
    c,L,ks=mem(m,p,lambda n:f'{WD[n]} account{"" if n==1 else "s"} may act through it');assert g(m,'owner()',['address'])[0]==a and g(m,'target()',['address'])[0]==a
    fn,tx=('Roles.sol','_authorize(') if m and 'x' and has(m,'Roles.sol','_authorize(') else ('Roles.sol','check(')
    c+=srcq(f'{p}-limits',m,fn,gl(m,fn,tx),'the module checks each call against the limits of the role','what, action, notes')+q(f'{p}-owner',[f'call: "{m}"','fn: "owner()(address)"',f'is: "{a}"'],'the owner of the module, who sets the limits, is this Safe','action, notes')
    alone=' alone' if len(ks)==1 and ks[0][0]=='key' else ' each' if len(ks)>1 else ''
    return c,ks,f"{cap(who(ks))} can{alone} act for it through a roles module, within limits its owners set.",f"Roles module {sf(m)}: {who(ks)} can{alone} make the calls its roles allow. What they allow was not read, so nothing here says how much can be taken that way.",None
def has(m,fn,tx):
    try: line(m,fn,tx);return True
    except AssertionError: return False
def gl(m,fn,tx):
    n=line(m,fn,tx);i=impl(m)
    for k,v in SRC[i]['sources'].items():
        if k.split('/')[-1]==fn: return v['content'].split('\n')[n-1].strip()
def ALLOW(a,m,p):
    D=g(m,'getDelegates(address,uint48,uint8)',['address[]','uint48'],['address','uint48','uint8'],[a,0,50])[0];c=q(f'{p}-delegates',[f'call: "{m}"','fn: "getDelegates(address,uint48,uint8)(address[],uint48)"',f'args: ["{a}", 0, 50]','is: [['+', '.join(f'"{y}"' for y in D)+'], 0]'],f'{WD[len(D)]} account{"" if len(D)==1 else "s"} may send from it','what, action, notes');ks=[];LM=[]
    for i,y in enumerate(D):
        d,k=acct(f'{p}-delegate-{i+1}',y,sf(y));c+=d;ks.append(k)
        for tk in g(m,'getTokens(address,address)',['address[]'],['address']*2,[a,y])[0]:
            v=g(m,'getTokenAllowance(address,address,address)',['uint256[5]'],['address']*3,[a,y,tk])[0]
            if v[0]==0: continue
            eth=int(tk,16)==0;sy='ETH' if eth else g(tk,'symbol()',['string'])[0];dec=18 if eth else g(tk,'decimals()',['uint8'])[0];am=f'{v[0]/10**dec:,.10g}' if v[0]<10**dec*1000 else f'{v[0]/10**dec:,.0f}';per={0:'in all, without a reset',1440:'a day',10080:'a week',43200:'every 30 days'}[v[2]]
            c+=q(f'{p}-{i+1}-{re.sub(r"[^a-z0-9]","",sy.lower())}',[f'call: "{m}"','fn: "getTokenAllowance(address,address,address)(uint256[5])"',f'args: ["{a}", "{y}", "{tk}"]',f'is: [{", ".join(map(str,v))}]'],f'{sf(y)} may send {am} {sy} {per}'+(f'; {v[1]/10**dec:,.10g} of it is spent' if v[2]==0 else ''),'what, action, notes');LM.append((k,sy,am,per,v,dec))
    c+=srcq(f'{p}-ecdsa',m,'AlowanceModule.sol' if has(m,'AlowanceModule.sol','ecrecover') else 'AllowanceModule.sol','owner = ecrecover(keccak256(transferHashData), v, r, s);',"a delegate's signature is recovered with ECDSA",'what, notes')
    return c,ks,ALT[a],"Allowance Module: "+'; '.join(f"{sf(k[1])} ({ {'key':'a key','safe':'a Safe','contract':'a contract'}[k[0]]}) may send {am} {sy} {per}" for k,sy,am,per,v,dec in LM)+'.',None
ALT={'0x56e60979d5934a05d22606b0455d52f59f20a6a0':'Two of the owners can also each send set sums alone through its Allowance Module.','0xbe62ca06ba4b03055b4d859ea6fc38fbef28019e':'One more key can send 624,950 USDT every 30 days through its Allowance Module.',
'0xaa12bad4a501d45a5b771e49c2fd415ba8bfc79d':'Another Safe (3 of 5) can send 1,000,000 aEthLidoGHO a week through its Allowance Module.',
'0xab4c505e70b9abed3527911b42d72611a604abb5':'Two more keys can each send 10 stETH a day through its Allowance Module.',
'0x4bd5db10b4188b484696833868b91713a8c5bcb9':'One more key can send 0.4 ETH a day through its Allowance Module.',
'0xd995cf995fbe2bf2304df2b94c9a7325f04f252e':'Two more keys can each send 10,000 USDC and 10,000 USDT a day through its Allowance Module.',
'0x5b9205728b797c0ee826234ac1371f6eaec95b70':'A third Safe can send small sums.'}
def COBO(a,m,p):
    L=g(m,'getAllDelegates()',['address[]'])[0];assert not L
    return q(f'{p}-none',[f'call: "{m}"','fn: "getAllDelegates()(address[])"','is: []'],'nobody is a delegate of the module, so it obeys no other key now','what, action, notes')+q(f'{p}-owner',[f'call: "{m}"','fn: "owner()(address)"',f'is: "{a}"'],'its owner is this Safe','notes'),[],"Its Cobo module has no delegate, so no other key can act for it now.",f"Cobo's module {sf(m)} has no delegate at the block, so it adds no key.",None
def REAL(a,m,p):
    b=g(m,'minimumBond()',['uint256'])[0];w=g(m,'questionCooldown()',['uint32'])[0]
    c=q(f'{p}-bond',[f'call: "{m}"','fn: "minimumBond()(uint256)"',f'is: {b}'],f'an answer needs a bond of {b/1e18:g} ETH or more','notes')+q(f'{p}-wait',[f'call: "{m}"','fn: "questionCooldown()(uint32)"',f'is: {w}'],f'an approved proposal waits {w//86400} days','notes')
    c+=srcq(f'{p}-answer',m,'RealityModule.sol','oracle.resultFor(questionId) == bytes32(uint256(1)),','the module runs only what a question answered with yes approves','what, notes')
    return c,[],"Its Reality module also runs what an answered question approves; no key of its own is involved.",f"The Reality module {sf(m)} runs proposals that a question on Reality.eth answered with yes. It asks for no signature, so it adds no key. How safe those answers are is not judged here.",None
KF={'Delay':(DELAY,'delay','a Zodiac Delay module'),'Roles':(ROLES,'role','a Zodiac Roles module'),'AllowanceModule':(ALLOW,'allow','the Allowance Module'),'CoboSafeAccount':(COBO,'cobo',"Cobo's CoboSafeAccount"),'RealityModuleETH':(REAL,'reality','a Reality module')}
def GEN(a,x,n,t):
    M=x['mods'];nm=[]
    for m in M:
        i=impl(m)
        if i not in SRC:
            try: line(m,'nofile.sol','')
            except AssertionError: pass
        nm.append(SRC[i]['compilation']['name'])
    c=modl(a,M,('one module is' if len(M)==1 else f'{WD[len(M)]} modules are')+' enabled: '+', '.join(KF[k][2] for k in nm));T=[];N=[];ks=[];ds=[]
    for j,(m,k) in enumerate(zip(M,nm)):
        f,p,_=KF[k];d,kk,s,nt,dy=f(a,m,p+('' if nm.count(k)==1 else str(1+nm[:j].count(k))));c+=d;T.append(s);N.append(nt);ks+=kk;ds.append((k,kk,dy))
    prev=F1
    for j,m in enumerate(M): c+=off(a,m,prev,'module-off'+('' if j==0 else f'-{j+1}'));prev=m
    txt=MT.get(a) or T[0]
    if len(M)>1: assert a in MT,(a,T)
    onlysafe=ks and all(k[0]=='safe' for k in ks);md={'Delay':'delay','Roles':'roles','AllowanceModule':'allowance'}.get(nm[0]);dm=f'the {md} module' if len(M)==1 else 'the modules'
    if not ks: act=(f'Use swapOwner to replace {"the" if n==1 else "each"} ECDSA owner with a post-quantum signer contract that answers isValidSignature({"bytes32" if x["v"]=="1.5.0" else "bytes"},bytes).')
    else: act=f'Disable {dm}, or give {"it" if len(M)==1 else "them"} post-quantum {"members" if md!="allowance" else "delegates"}; then swap {"the" if n==1 else "each"} owner for a post-quantum signer contract.'
    return c,txt,act,('disable the module' if len(M)==1 else 'disable the modules') if ks else None,'\n'.join('- '+y for y in N)+f'\n- {"The module is a separate key set" if len(M)==1 else "The modules are separate key sets"}: changing this Safe\'s owners does not close {"it" if len(M)==1 else "them"}. No guard is set.' if ks else '\n'.join('- '+y for y in N)+'\n- No guard is set.'
MT={'0xd15c1c82b8508b69506347126930d4359103bc3f':'Five more keys can each act within set limits, and two other Safes can queue any transaction, with a wait of 14 days.',
'0x5b9205728b797c0ee826234ac1371f6eaec95b70':'Two other Safes (4 of 10 each) can also act: one queues anything, after 28 days, one sends fixed sums a month.'}
if __name__=='__main__':
    for a in AR:
        G.EXT[a]=GEN
        try: print(*G.one(a),flush=True)
        except Exception as e:
            import traceback;print(a,'ERR',type(e).__name__,str(e)[:300],traceback.format_exc().split('\n')[-4][:120],flush=True)
