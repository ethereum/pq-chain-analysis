# safenest.py : cards for Safes whose owners are Safes too: the owner Safes approve the hash, then the plain keys sign
import os,sys;ARGS=sys.argv[1:];sys.argv=sys.argv[:1];import safemod as SM;exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/safegen2.py').read().split("if __name__=='__main__'")[0])
MCA='0xca11bde05977b3631167028862be2a173976ca11';TY=['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address'];ZE='0x'+'0'*40
OWN=lambda x:[y if isinstance(y,str) else '0x'+y.hex() for y in decode(['address[]'],bytes.fromhex(call(x,cd('getOwners()'))[0][2:]))[0]]
num=lambda x,f:int(call(x,cd(f))[0],16);kind=lambda x:rpc('eth_getCode',[x,B])['result']
K2=[Account.from_key(keccak(text=f'pq nested safe test key {i}')) for i in range(24)]
slot=lambda k:'0x'+keccak(encode(['address','uint256'],[k.address,2])).hex();ONE='0x'+f'{1:064x}'
MSO='0x9641d764fc13c8b624c04430c7356c1c7c8102e2';PRE={'0x22740deba78d5a0c24c58c740e3715ec29de1bfa':('0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2',cd('setUserUseReserveAsCollateral(address,bool)',['address','bool'],['0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',False]))}
def batch(l): b=b''.join(b'\0'+bytes.fromhex(t[2:])+b'\0'*32+len(d).to_bytes(32,'big')+d for t,d in l);return bytes.fromhex(cd('multiSend(bytes)',['bytes'],[b])[2:])
def hsh(s,to,inner,n,op=0): return bytes.fromhex(call(s,cd('getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',TY+['uint256'],[to,0,inner,op,0,0,0,ZE,ZE,n]))[0][2:])
def pack(k,h): s=Account.unsafe_sign_hash(h,k.key);return s.r.to_bytes(32,'big')+s.s.to_bytes(32,'big')+bytes([s.v])
def execd(to,inner,sg,op=0): return bytes.fromhex(cd('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)',TY+['bytes'],[to,0,inner,op,0,0,0,ZE,ZE,sg])[2:])
def nest(a):
    x=S[a];t,o=x['t'],x['o'];n=len(o);v=x['v'];sg=x['m0'];assert int(x['guard'] or '0x0',16)==0;mx=SM.GEN(a,x,n,t) if x['mods'] else None
    I={y:(num(y,'getThreshold()'),OWN(y)) for y in o if C[y] not in(0,23)}
    for y,(ti,oi) in I.items():
        for z in oi: assert len(kind(z))<=50,('deeper',z)
    cost=sorted(o,key=lambda y:I[y][0] if y in I else 1)[:t];keys=sum(I[y][0] if y in I else 1 for y in cost);pool=iter(K2);ov={a:{'stateDiff':{}}};plan=[]
    for y in cost:
        if y in I: T=sorted([next(pool) for _ in range(I[y][0])],key=lambda k:int(k.address,16));ov[y]={'stateDiff':{slot(k):ONE for k in T}};plan.append((y,T))
        else: k=next(pool);ov[a]['stateDiff'][slot(k)]=ONE;plan.append((None,k))
    if not ov[a]['stateDiff']: del ov[a]
    def build(short=0):
        h=hsh(a,go,inner,x['n'],op);C_=[];sig=[]
        for y,T in plan:
            if y:
                ap=bytes.fromhex(cd('approveHash(bytes32)',['bytes32'],[h])[2:]);hh=hsh(y,a,ap,num(y,'nonce()'));C_.append((y,False,execd(a,ap,b''.join(pack(k,hh) for k in T))));sig.append((int(y,16),b'\0'*12+bytes.fromhex(y[2:])+b'\0'*32+b'\1'))
            else: sig.append((int(T.address,16),pack(T,h)))
        C_.append((a,False,execd(go,inner,b''.join(s for _,s in sorted(sig)),op)))
        return '0x'+(sel('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[C_])).hex()
    pick=None
    for u,tok,sy in big(a):
        bal=int(call(tok,cd('balanceOf(address)',['address'],[a]))[0],16)
        if not sy: sy=decode(['string'],bytes.fromhex(call(tok,cd('symbol()'))[0][2:]))[0]
        dec=int(call(tok,cd('decimals()'))[0],16)
        for part in (bal,bal*9//10,bal//2,bal//4,bal//10,bal//30,bal//60,bal//500):
            inner=bytes.fromhex(cd('transfer(address,uint256)',['address','uint256'],[ZZ,part])[2:]);go,op=tok,0
            if a in PRE: inner,go,op=batch([(PRE[a][0],bytes.fromhex(PRE[a][1][2:])),(tok,inner)]),MSO,1
            data=build();r,e=call(MCA,data,ov)
            if r and all(z[0] and int.from_bytes(z[1],'big')==1 for z in decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]): pick=1;break
        if pick: break
    if not pick: return a,'no run '+str(e)[:150]
    ok=r;assert not call(MCA,data)[0]
    cut=json.loads(json.dumps(ov));z=list(cut)[-1];del cut[z]['stateDiff'][list(cut[z]['stateDiff'])[-1]];assert not call(MCA,data,cut)[0]
    nm=subprocess.run(['uv','run','-q','tools/new_finding.py',a,'--pattern','PQ-12','--issue','owner-ecdsa-keys','--block',str(BL),'--who','parithosh:01a257b2-46d3, Claude'],cwd=W,env=env,capture_output=True,text=True);p=W+'/'+re.search(r'triage/\S+\.md',nm.stdout+nm.stderr)[0];s=open(p).read();E='https://etherscan.io/address/'
    def put(k,val):
        nonlocal s
        s,c=re.subn(rf'(?m)^({re.escape(k)}:).*$',lambda g:g[1]+' '+val,s,count=1);assert c,k
    w=WD[keys];am=fmt(bal,dec);pl=[y for y in o if y not in I];final=v=='1.5.0'
    put('title',f'"{cap(w)} forged {"key is" if keys==1 else "keys are"} enough to empty this Safe owned by other Safes"' if pl==[] else f'"{cap(w)} forged keys can empty this {t}-of-{n} Safe, partly owned by Safes"');put('severity','MEDIUM');put('category','quantum-exposure')
    put('justification',f'"{cap(w)} forged keys move all it holds; the owners can swap in post-quantum signer contracts."');put('  proxy_of',f'"{sg}"');put('  upgradeable','"yes"');put('impact','funds-loss');put('evidence_level','executed')
    act=("Swap the owners of each owner Safe" if not pl else "Swap this Safe's plain keys and each owner Safe's keys")+" for post-quantum signer contracts"+("." if final else " answering isValidSignature(bytes,bytes).");assert len(act)<=140;put('action',f'"{act}"')
    k=tpl(v).replace({'1.3.0':'0xd9db270c1b5e3bd161e8c8503c55ceabee709552','1.4.1':'0x41675c099f32341bf84bfc5382af534df5c7461a'}.get(v,'-none-'),x['m0']);k+=q('threshold',[f'call: "{a}"','fn: "getThreshold()(uint256)"',f'is: {t}'],f'{WD[t]} owner approval{"" if t==1 else "s"} run{"s" if t==1 else ""} a transaction','what, evidence-2, justification, action, notes')
    k+=q('owners',[f'call: "{a}"','fn: "getOwners()(address[])"','is: ['+', '.join(f'"{y}"' for y in o)+']'],'the one owner' if n==1 else f'the {WD[n]} owners','what, evidence-2, justification, action, notes')
    for i,y in enumerate(o):
        k+=q(f'owner-{i+1}',[f'code: "{y}"','is: '+('contract' if y in I else 'delegation' if C[y]==23 else 'empty')],'this owner is itself a Safe' if y in I else 'this owner has an EIP-7702 delegation; its ECDSA key still signs here' if C[y]==23 else 'this owner has no code: a plain ECDSA key','what, evidence-2, justification, notes')
        if y in I:
            ti,oi=I[y];k+=q(f'owner-{i+1}-need',[f'call: "{y}"','fn: "getThreshold()(uint256)"',f'is: {ti}'],f'that owner Safe acts on {WD[ti]} approval{"" if ti==1 else "s"}','what, evidence-2, justification, action, notes')
            k+=q(f'owner-{i+1}-owners',[f'call: "{y}"','fn: "getOwners()(address[])"','is: ['+', '.join(f'"{z}"' for z in oi)+']'],f'the {WD[len(oi)]} owners of that Safe','what, evidence-2, action, notes')
            for j,z in enumerate(oi): dl=kind(z)!='0x';k+=q(f'owner-{i+1}-{j+1}',[f'code: "{z}"','is: '+('delegation' if dl else 'empty')],'an owner of that Safe with an EIP-7702 delegation; its key still signs' if dl else 'an owner of that Safe without code: a plain ECDSA key','what, evidence-2, action, notes')
    k+=q('version',[f'call: "{a}"','fn: "VERSION()(string)"',f'is: "{v}"'],f'the Safe runs version {v}','notes')
    k+=q('singleton',[f'storage: "{a}"','slot: "0x0"',f'is: "0x{"0"*24}{sg[2:]}"'],'slot 0 names the code the Safe runs, whose source is cited','proxy_of, upgradeable, evidence-1, notes')
    k+=q('nonce',[f'call: "{a}"','fn: "nonce()(uint256)"',f'is: {x["n"]}'],f'the Safe has run {x["n"]:,} transactions, so its owners act','action, notes')
    if mx: k+=mx[0]
    else: k+=q('no-modules',[f'call: "{a}"','fn: "getModulesPaginated(address,uint256)(address[],address)"',f'args: ["{F1}", 50]',f'is: [[], "{F1}"]'],'no module is enabled: nothing runs without the owners','what, action, notes')
    k+=q('no-guard',[f'storage: "{a}"','slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"','is: 0'],'no transaction guard is set','what, notes')
    k+=q('holds',[f'call: "{tok}"','fn: "balanceOf(address)(uint256)"',f'args: ["{a}"]',f'is: {bal}'],f'the Safe holds {am} {sy}','what, evidence-3')
    def ovl(m): return ['override:']+[l for y in m for l in [f'  "{y}":','    stateDiff:']+[f'      "{z}": "{q_}"' for z,q_ in m[y]['stateDiff'].items()] if m[y]['stateDiff']]
    OT='from: "0x9999999999999999999999999999999999999999"'
    k+=q('taken',[f'call: "{MCA}"',f'data: "{data}"',OT]+ovl(ov)+[f'is: "{ok}"'],f'with {w} test keys set as owners, the owner Safes approve and the {sy} goes to a stranger, in one call','what, evidence-3, justification')
    k+=q('refused',[f'call: "{MCA}"',f'data: "{data}"',OT,'reverts: true'],'with the real owners the same call is refused','evidence-3, notes')
    k+=q('one-short',[f'call: "{MCA}"',f'data: "{data}"',OT]+ovl({y:m for y,m in cut.items() if m['stateDiff']})+['reverts: true'],'with one test key fewer it is refused too','evidence-3, notes')
    for i,y in enumerate([a]+list(I) if pl else list(I)):
        oo=o if y==a else I[y][1];tg=next(z for z in oo if z not in I);pr=F1 if oo[0]==tg else oo[oo.index(tg)-1];sw=cd('swapOwner(address,address,address)',['address']*3,[pr,tg,'0xca11bde05977b3631167028862be2a173976ca11']);assert call(y,sw,None,y)[0] is not None
        k+=q(f'swap-run-{i+1}',[f'call: "{y}"',f'data: "{sw}"',f'from: "{y}"','is: "0x"'],("this Safe" if y==a else f"owner Safe {y[:10]}")+", on its owners' approval, can put a contract in a key's place",'justification, action, notes')
        k+=q(f'swap-stranger-{i+1}',[f'call: "{y}"',f'data: "{sw}"',OT,'reverts: true'],'nobody else can','action, notes')
    s=s.replace('\nchecks: []','');s=s.replace('\nsources:\n','\nchecks:\n'+k+'sources:\n',1).replace('verdict: reported','verdict: reported\n  rating: MEDIUM',1)
    ns=len(I);oth=f'{cap(WD[len(pl)])} {"is a plain key" if len(pl)==1 else "are plain keys"} and {WD[ns]} {"is a Safe" if ns==1 else "are Safes"} run by keys.' if pl else ('That owner is another Safe, run by keys.' if n==1 else f'All {WD[n]} are Safes, run by keys.')
    if mx:
        put('action','"'+("Disable the module, or give it post-quantum members; then swap the keys of each owner Safe for post-quantum signer contracts." if not pl else "Disable the module, or give it post-quantum members; then swap every key, also in the owner Safes, for a post-quantum signer.")+'"');put('justification',f'"{cap(w)} forged key{"" if keys==1 else "s"} move{"s" if keys==1 else ""} all it holds; the owners can disable the module and change signers."')
    what=f"This Safe obeys {'its one owner' if n==1 else f'{WD[t]} of its {WD[n]} owners' if t<n else f'all {WD[n]} of its owners'}. {oth} All sign with ECDSA. A quantum attacker who derives {w} of them, chosen well, can take all it holds, above all {am} {sy}."
    if mx: what=what.replace(' All sign with ECDSA.','').replace(', chosen well,','')+' '+mx[1]
    assert len(what)<=300,(len(what),what)
    det='; '.join(f'{y[:10]} acts on {WD[I[y][0]]} of {WD[len(I[y][1])]}' for y in I);cheap=', '.join((f'{I[y][0]} in {y[:10]}' if y in I else y[:10]) for y in cost)
    ev=[f"[checkNSignatures]({E}{sg}#code) recovers each key's signature with ECDSA. An owner Safe approves a transaction on the same kind of signatures.",
        f"[This Safe]({E}{a}#readProxyContract) needs {WD[t]} of its {WD[n]} owner{'' if n==1 else 's'}. Of the owner Safes, the cheapest to forge act on {' and '.join(sorted({WD[I[y][0]] for y in cost if y in I}))} key{'' if {I[y][0] for y in cost if y in I}=={1} else 's'}.",
        f"In a simulation, {w} test keys in the owners' places make the owner Safe{'s' if sum(y in I for y in cost)>1 else ''} approve, and {'all its' if part==bal else fmt(part,dec)} [{sy}]({E}{tok}?a={a}) goes to a stranger; with one key fewer it fails."]
    for y in ev: assert len(re.sub(r'\[([^\]]*)\]\([^)]*\)',r'\1',y))<=200,y
    dep=sum(u for u,_,_ in big(a));ck=s.split('### Checks')[1].split('### History')[0].strip()
    s=s[:s.index('## What happens')]+f'''## What happens

{what}

## Evidence

'''+'\n'.join('- '+y for y in ev)+f'''

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce and has checkNSignatures count {t} valid owner approval{"" if t==1 else "s"}. A key's signature is recovered with ecrecover. An owner that is a Safe can approve the hash with approveHash, in a transaction of its own that its keys sign the same way.

The owner Safes: {det}. The cheapest way in is {keys} keys: {cheap}.

Rating: the owners can fix it in place, by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

{ck}
{mx[4] if mx else '- No module and no guard at the block on this Safe, so no other key set moves the money.'}
- What it holds, by our price list: {', '.join(f'{sy_} worth ${u_:,.0f}' for u_,_,sy_ in big(a)[:6])}.
- The simulation writes test keys into the owner lists and changes nothing else.{" The run first tells Aave not to count 0.34 USDC as collateral: Aave refuses other withdrawals while that is on." if a in PRE else ""}{"" if part==bal else " A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave."}

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- 2026-12-31: filed for #6610, from the search of contracts by what they hold (#209).
'''
    open(p,'w').write(s);return a,p.split('/')[-1]+f' {keys} keys {sy} {am} {"all" if part==bal else "part"}'
for a in ARGS:
    try: print(*nest(a),flush=True)
    except Exception as e:
        import traceback;print(a,'ERR',traceback.format_exc()[-400:],flush=True)
