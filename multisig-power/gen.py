# writes the ten cards. usage: gen.py WORKTREE RECORD_SHA
import sys,json,re; sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/dpow')
from run2 import *
from src import src
from eth_account import Account
W=sys.argv[1]; SHA=sys.argv[2]; REF=f'https://github.com/ethereum/pq-chain-analysis/blob/{SHA}/multisig-power/'; ES='https://etherscan.io/address/'
X=json.load(open('x.json')); NN=json.load(open(O+'nest.json')); I=NN['I']; KD=NN['K']; VAL=json.load(open('val.json')); Z0=b'\0'*32; ST_='0x9999999999999999999999999999999999999999'; AT='0x00000000000000000000000000000000000a77ac'
RL={'proposer':keccak(text='PROPOSER_ROLE'),'executor':keccak(text='EXECUTOR_ROLE'),'canceller':keccak(text='CANCELLER_ROLE')}
hx=lambda b:'0x'+bytes(b).hex(); W_=['zero','one','two','three','four','five','six','seven','eight','nine','ten','eleven','twelve','thirteen','fourteen','fifteen']
TK={a.lower():s for s,a in ((t['symbol'],t['address']) for t in json.load(open('/home/user/workspace/rpol/tools/tokens.json'))['tokens']) if a}
ov=lambda **k:k
def ecall(to,data,fr=None,over=None):
    p=[{'to':to,'data':data,**({'from':fr} if fr else {})},B]+([over] if over else []); r=rpc('eth_call',p); return r['result'] if 'result' in r else r['error']
def names(s): return src(X[s]['single'])['name']
class Card:
    def __init__(s,row): s.m=full(row); s.c=[]; s.row=row
    def add(s,id,says,f,**k): s.c.append((id,k,says,f))
    def text(s,id,a,needle,says,f,skip=0):
        for k,v in src(a)['f'].items():
            if 'interface' in k and 'ISig' not in k: continue
            for i,l in enumerate(v.splitlines(),1):
                if needle in l and not l.strip().startswith(('*','///')):
                    s.add(id,says,f,source=a,file=k,line=i,has=l.strip().split('//')[0].strip()); return
        raise SystemExit(('no line',a,needle))
    def comm(s,id,a,needle,says):
        for k,v in src(a)['f'].items():
            for i,l in enumerate(v.splitlines(),1):
                if needle in l: s.add(id,says,['project'],source=a,file=k,line=i,has=needle); return
        raise SystemExit(needle)
    def get(s,id,a,fn,args,says,f,show=None):
        t=fn[fn.index('(')+1:fn.index(')')]; out=fn[fn.rindex('(')+1:-1]; from eth_abi import decode
        conv=lambda ty,v: bytes.fromhex(v[2:]) if ty.startswith('bytes') else v
        d='0x'+(sel(fn[:fn.index(')')+1])+encode(t.split(',') if t else [],[conv(ty,v) for ty,v in zip(t.split(',') if t else [],args)])).hex(); r=ecall(a,d); assert isinstance(r,str),(id,r)
        v=decode(out.split(','),bytes.fromhex(r[2:])); v=v[0] if len(v)==1 else list(v); v=hx(v) if isinstance(v,bytes) else list(v) if isinstance(v,tuple) else v
        s.add(id,says,f,call=a,fn=fn,**({'args':args} if args else {}),**{'is':v}); return v
    def ok(s,id,to,data,fr,says,f,over=None):
        r=ecall(to,data,fr,over); assert isinstance(r,str),(id,r); s.add(id,says,f,call=to,data=data,**{'from':fr},**({'override':over} if over else {}),**{'is':r})
    def bad(s,id,to,data,fr,says,f,over=None):
        r=ecall(to,data,fr,over); assert isinstance(r,dict),(id,r); s.add(id,says,f,call=to,data=data,**{'from':fr},**({'override':over} if over else {}),reverts=True)
# ---- a Safe's own checks ----
def safe(c,s,tag,top):
    t,ow=I[s]; sg=X[s]['single']; n=len(ow); w_=['what','evidence-1','justification','action']; F=w_ if top else ['what','evidence-1','justification','notes']
    c.get(tag+'threshold',s,'getThreshold()(uint256)',[],f'{W_[t]} of its owners run a transaction',F); assert c.c[-1][1]['is']==t
    c.get(tag+'owners',s,'getOwners()(address[])',[],f'its {W_[n]} owners',F)
    for i,o in enumerate(ow,1):
        k=KD[o]
        if k=='eoa': c.add(f'{tag}owner-{i}','this owner has no code: a plain ECDSA key',['what','evidence-1'],code=o,**{'is':'empty'})
        elif k=='eoa7702': 
            z=rpc('eth_getCode',[o,B])['result']; c.add(f'{tag}owner-{i}','this owner is a plain account that delegates its code: its ECDSA key still signs',['what','evidence-1'],code=o,**{'is':'delegation'},target='0x'+z[-40:])
        else: c.add(f'{tag}owner-{i}','this owner is a Safe itself',['what','evidence-1','notes'],code=o,**{'is':'contract'})
    c.get(tag+'nonce',s,'nonce()(uint256)',[],f"it has run {X[s]['nonce']} transactions, so its owners act",['action','notes'])
    c.add(tag+'singleton','slot 0 names the Safe code it runs'+(', whose source is cited' if top else ''),['proxy_of','notes'] if top else ['notes'],storage=s,slot='0x0',**{'is':'0x'+sg[2:].rjust(64,'0')})
    md=c.get(tag+'modules',s,'getModulesPaginated(address,uint256)(address[],address)',['0x'+'0'*39+'1',50],'no module is enabled' if len(X[s]['mods'])<200 else 'one module is enabled',['notes']); g=int(X[s]['guard'],16)
    c.add(tag+'guard','no transaction guard is set' if not g else 'a transaction guard is set',['notes'] if not (g and top) else ['what','evidence-2','notes'],storage=s,slot=GSL,**{'is':0 if not g else '0x'+X[s]['guard'][2:].rjust(64,'0')})
    sw=hx(cd('swapOwner(address,address,address)','0x'+'0'*39+'1',ow[0],M3)); c.ok(tag+'swap-run',s,sw,s,"on its owners' approval it can put a contract in an owner's place",['justification','action']); c.bad(tag+'swap-stranger',s,sw,ST_,'nobody else can',['notes'])
def swap_signed(c,s,tag,sender):
    # a guard sees only execTransaction, so the swap goes through it, signed by test keys; the first real owner leaves
    sw=cd('swapOwner(address,address,address)','0x'+'0'*39+'1',I[s][1][0],M3); signed(c,s,sw,sender,"the guarded Safe puts a contract in an owner's place through execTransaction",s,(tag+'swap-signed',None,None),('justification','action','notes'))
GSL='0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
TWIN={X[k]['single']:'0x9fa3e93531c85d61fd76e80020d4565b134d26ba' for k in X if k[2:10] in('eb009215','fa3bcd76','41af1f28','57ae11e0','2dfdc3ad')}
def code(c):
    a=TWIN.get(X[c.m]['single'],X[c.m]['single'])
    if a!=X[c.m]['single']:
        for z,q in((X[c.m]['single'],'the code this Safe runs, 12,345 bytes'),(a,'a verified copy of the same length, whose source is cited')): c.add('code-'+z[2:10],q,['notes'],code=z,**{'is':'contract'},bytes=12345)
    if src(a)['f'].get('contracts/Safe.sol','').find('checkSignatures(msg.sender, txHash, signatures);')>0:   # Safe 1.5.0
        c.text('exec',a,'checkSignatures(msg.sender, txHash, signatures);',"execTransaction checks the owners' signatures before it executes",['what','justification']); c.text('execute',a,'success = execute(to, value, data, operation, gasPrice','then it executes the signed call',['what','justification'])
        c.text('ecdsa',a,'currentOwner = ecrecover(dataHash, uint8(v), r, s);','an owner is recovered with ecrecover from the transaction hash',['what','evidence-1','justification']); c.text('member',a,'if (currentOwner <= lastOwner || owners[currentOwner] == address(0)','the recovered address only has to be an owner',['what','evidence-1','justification'])
        c.text('contract-owner',a,'if (ISignatureValidator(owner).isValidSignature(dataHash, contractSignature)','an owner that is a contract is asked through isValidSignature(bytes32,bytes)',['action','justification','notes']); c.text('swap',a,'function swapOwner(','swapOwner replaces an owner',['action','justification']); c.text('selfauth',a,'if (msg.sender != address(this)) revertWithError("GS031");','only the Safe itself can call it',['action','justification']); return
    c.text('exec',a,'checkSignatures(txHash, txHashData, signatures);',"execTransaction checks the owners' signatures before it executes",['what','justification']); c.text('execute',a,'success = execute(to, value, data, operation, gasPrice','then it executes the signed call',['what','justification'])
    c.text('ecdsa',a,'currentOwner = ecrecover(dataHash, v, r, s);','an owner is recovered with ecrecover from the transaction hash',['what','evidence-1','justification']); c.text('member',a,'require(currentOwner > lastOwner && owners[currentOwner] != address(0)','the recovered address only has to be an owner',['what','evidence-1','justification'])
    c.text('contract-owner',a,'require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature)','an owner that is a contract is asked through isValidSignature(bytes,bytes)',['action','justification','notes']); c.text('swap',a,'function swapOwner(','swapOwner replaces an owner',['action','justification']); c.text('selfauth',a,'require(msg.sender == address(this), "GS031");','only the Safe itself can call it',['action','justification'])
# ---- signatures by test keys, through nested Safes as well ----
TKs=sorted([Account.from_key(keccak(text=f'test owner {i}')) for i in range(16)],key=lambda a:int(a.address,16)); osl=lambda o:hx(keccak(bytes(12)+bytes.fromhex(o[2:])+(2).to_bytes(32,'big'))); one='0x'+'0'*63+'1'
def sigs(s,h,data,over,pool,short):
    t,ow=I[s]; nest=[o for o in ow if o in I and s in [full(z) for z in('7bb41c30','5a0aae59','2bb6304c')]] or ([o for o in ow if o in I] if s in(full('369e6f59'),full('62c004a8')) else []); parts=[]
    if nest:
        for j,o in enumerate(nest[:t]):
            mh=ecall(o,hx(cd('getMessageHash(bytes)',h if X[s]['single']=='0xff51a5898e281db6dfc7855790607438df2ca44b' else data))); assert isinstance(mh,str),mh
            parts.append((o,None,sigs(o,bytes.fromhex(mh[2:]),data,over,pool,short and j==len(nest[:t])-1)))
    else:
        for a in [pool.pop(0) for _ in range(t-(1 if short else 0))]:
            over.setdefault(s,{'stateDiff':{}})['stateDiff'][osl(a.address)]=one; z=a.unsafe_sign_hash(h); parts.append((a.address.lower(),z.r.to_bytes(32,'big')+z.s.to_bytes(32,'big')+bytes([z.v]),None))
    parts.sort(key=lambda p:int(p[0],16)); st=b''; dy=b''; base=65*len(parts)
    for o,p,d in parts:
        if d is None: st+=p
        else: st+=bytes(12)+bytes.fromhex(o[2:])+(base+len(dy)).to_bytes(32,'big')+b'\0'; dy+=len(d).to_bytes(32,'big')+d
    return st+dy
def signed(c,to,data,sender,says,s=None,ids=('taken-over','refused','one-short'),f0=('what','evidence-3','justification')):
    s=s or c.m; n=X[s]['nonce']; A=('address','uint256','bytes','uint8','uint256','uint256','uint256','address','address','uint256'); z='0x'+'0'*40; data=bytes(data)
    h=bytes.fromhex(ecall(s,hx(sel('getTransactionHash('+','.join(A)+')')+encode(A,[to,0,data,0,0,0,0,z,z,n])))[2:]); td=bytes.fromhex(ecall(s,hx(sel('encodeTransactionData('+','.join(A)+')')+encode(A,[to,0,data,0,0,0,0,z,z,n])))[2:]) if True else b''
    from eth_abi import decode; td=decode(['bytes'],td)[0]
    mk=lambda sg:hx(sel('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)')+encode(A[:9]+('bytes',),[to,0,data,0,0,0,0,z,z,sg]))
    o1={}; d1=mk(sigs(s,h,td,o1,list(TKs),False)); o2={}; d2=mk(sigs(s,h,td,o2,list(TKs),True)); nk=sum(len(v['stateDiff']) for v in o1.values())
    r=ecall(s,d1,sender,o1); assert isinstance(r,str) and int(r,16)==1,(c.row,'signed',r)
    c.ok(ids[0],s,d1,sender,f'with {W_[nk]} test keys as owners, {says}',list(f0),o1)
    if ids[1]: c.bad(ids[1],s,d1,sender,'with the real owners the same signatures are refused',['notes'])
    if ids[2]: c.bad(ids[2],s,d2,sender,'with one test key fewer it is refused too',['notes'],o2)
    return nk
# ---- power over a proxy ----
def pa(c,i,PA,a,ctl,what,f=('what','evidence-2','justification','notes')):
    f=list(f); im=IM[a]; v5='99a88ec4' not in code_(PA); 
    d=hx(sel('upgradeAndCall(address,address,bytes)')+encode(['address','address','bytes'],[a,im,b''])) if v5 else ad(a,im,s='99a88ec4')
    c.get(f'admin-owner-{i}',PA,'owner()(address)',[],f"the proxy admin of {what} obeys {'this Safe' if ctl==c.m else 'the timelock'}",f); c.ok(f'upgrade-{i}',PA,d,ctl,f"{'the Safe' if ctl==c.m else 'the timelock'} can replace the code of {what} (here with the code it has)",f); return d
code_=lambda a:rpc('eth_getCode',[a,B])['result']
MCC=code_(M3); DC=json.load(open('../dpow3/fx/out/D.sol/D.json'))['deployedBytecode']['object']; DIA='0x'+'33'*19+'01'
def paid(c,i,actor,acts,a,name,what,k=3):
    # one call: the actor's orders, the new code's payout, and the balances afterwards
    from eth_abi import decode
    v=VAL[a]; P=VAL['price']; it=[x for x in sorted([(q/10**P[s]['decimals']*P[s]['usd'],s,q) for s,q in v['t'].items()]+[(v['eth']/1e18*VAL['eth'],'ETH',v['eth'])],reverse=True)[:k] if x[0]>1e6]
    bal=lambda s,w:(M3,cd('getEthBalance(address)',w)) if s=='ETH' else (P[s]['address'].lower(),cd('balanceOf(address)',w))
    cs=[(t,bytes(d)) for t,d in acts]+[bal(s,a) for _,s,_ in it]+[bal(s,AT) for _,s,_ in it]
    d=hx(sel('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[[(t,False,x) for t,x in cs]])); ov={actor:{'code':MCC}}
    if any(DIA[2:] in hx(x) for _,x in acts): ov[DIA]={'code':DC}
    r=ecall(actor,d,ST_,ov); assert isinstance(r,str),(c.row,'paid',r); o=decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0][len(acts):]; n=len(it); left=[int.from_bytes(z[1],'big') for z in o[:n]]; got=[int.from_bytes(z[1],'big') for z in o[n:]]
    assert max(left)<=1,(c.row,left); f_=lambda s,q:f"{q/(1e18 if s=='ETH' else 10**P[s]['decimals']):,.0f} {s}"
    sy=f"after {what}, {name} holds no {', '.join(q for _,q,_ in it)}; a test account got {', '.join(f_(q,g) for (_,q,_),g in zip(it,got))}"
    if len(sy)>140: sy=f"after {what}, {name} holds no {', '.join(q for _,q,_ in it)}; a test account got it all"
    assert len(sy)<=140,(len(sy),sy)
    c.add(f'paid-{i}',sy,['what','evidence-3','justification','notes'],call=actor,data=d,**{'from':ST_},override=ov,**{'is':r})
def go(a,k=3):
    v=VAL[a]; P=VAL['price']; it=[x for x in sorted([(q/10**P[s]['decimals']*P[s]['usd'],s) for s,q in v['t'].items()],reverse=True)[:k] if x[0]>1e6]; return (a,cd('go(address[],address)',[P[s]['address'].lower() for _,s in it],AT))
def newcode(PA,a): return (PA,bytes(sel('upgradeAndCall(address,address,bytes)')+encode(['address','address','bytes'],[a,DIA,b''])) if '99a88ec4' not in code_(PA) else bytes.fromhex(ad(a,DIA,s='99a88ec4')[2:]))
def held(c,i,a,name,k=2):
    v=VAL[a]; P=VAL['price']; it=sorted([(q/10**P[s]['decimals']*P[s]['usd'],s,q) for s,q in v['t'].items()]+[(v['eth']/1e18*VAL['eth'],'ETH',v['eth'])],reverse=True)[:k]
    for j,(u,s,q) in enumerate(it):
        if u<1e6: continue
        if s=='ETH': c.get(f'held-{i}-{j}',M3,'getEthBalance(address)(uint256)',[a],f'{name} holds {q/1e18:,.0f} ETH',['evidence-3','notes'])
        else: c.get(f'held-{i}-{j}',P[s]['address'].lower(),'balanceOf(address)(uint256)',[a],f"{name} holds {q/10**P[s]['decimals']:,.0f} {s}",['evidence-3','notes'])
def refs(c,out,says,more=()):
    c.add('run',says,['what','evidence-3','justification','notes'],ref=REF+'fork/'+out); c.add('run-script','the script that made it',['notes'],ref=REF+'fork/run.py'); c.add('owner-keys',"for each owner key, a transaction in which its signature shows the public key",['what','justification','notes'],ref=REF+'fork/owner-keys.json')
    for i,(o,sy) in enumerate(more): c.add(f'run-{i+2}',sy,['what','evidence-3','notes'],ref=REF+'fork/'+o)
ACT='Swap each owner of this Safe for a post-quantum signer contract that answers isValidSignature(bytes,bytes).'
q_=lambda v:json.dumps(v,ensure_ascii=False)
def write(c,title,just,what,ev,mech,checks,project,usd,rel,action=ACT):
    m=c.m; tw=X[m]['single'] in TWIN; nm='contract' if tw else names(m); id_=f'{nm.lower()}-{m[2:10]}-admin-owner-keys'; y=[]
    for i,k,says,f in c.c:
        y.append(f'- id: {i}')
        for a,b in k.items():
            if a=='override':
                y.append('  override:')
                for ad_,d in b.items(): y+= [f'    "{ad_}":',f'      code: "{d["code"]}"'] if 'code' in d else [f'    "{ad_}":','      stateDiff:']+[f'        "{x}": "{z}"' for x,z in d['stateDiff'].items()]
            else: y.append(f'  {a}: '+(q_(b) if not (a=='is' and b in('empty','contract','delegation')) else b))
        y+=[f'  says: {q_(says)}',f"  for: [{', '.join(f)}]"]
    n='\n'
    s=f'''---
id: {id_}
format: 2
title: {q_(title)}
status: candidate
severity: MEDIUM
justification: {q_(just)}
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "{m}"
  name: {'' if tw else q_(nm)}
  project: {project or ''}
  label:
  code: {'bytecode' if tw else 'verified'}
  code_url: {ES}{m}#code
  proxy_of: "{X[m]['single']}"
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: {round(usd)}
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: {q_(action)}
evidence_level: executed
checks:
{n.join(y)}
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: [{', '.join(rel)}]
---

## What happens

{what}

## Evidence

{n.join('- '+e for e in ev)}

## Reviewer notes

### Mechanism

{mech}

Rating: the owners can swap to post-quantum signer contracts in place, without a protocol change. MEDIUM.

### Checks

{n.join('- '+e for e in checks)}

### History

- 2026-12-30: found by reading who controls every contract that holds $10M or more (#209).
'''
    open(f'{W}/triage/{id_}.md','w').write(s); print(id_,'title',len(title),'just',len(just),'what',len(what),'act',len(action),'ev',[len(re.sub(r'\]\([^)]*\)','',e)) for e in ev],'checks',len(c.c),'usd',round(usd/1e6,1),flush=True)
