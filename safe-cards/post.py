# after safegen2: whose, shared keys, related
import json,re,glob,subprocess,sys,os
W=os.environ['SW'];J=json.load(open('/tmp/w14/sf/in.json'));CARD=json.load(open('/tmp/w14/sf/carded.json'));R=json.load(open('/tmp/w14/sf/whose.json'));B='0x%x'%26738500
import urllib.request
SB=json.load(open('/tmp/w14/sf/sib.json')) if os.path.exists('/tmp/w14/sf/sib.json') else {'S':{},'PL':{}}
PL={**SB['PL'],**J['PL']};UH={**{a:x['usd'] for a,x in SB['S'].items()},**{a:x['usd'] for a,x in J['S'].items()}}
def rr0(m,p): return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v4',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'Content-Type':'application/json'}),timeout=120)).get('result')
import time
def rr(m,p):
    for i in range(4):
        r=rr0(m,p)
        if r is not None: return r
        time.sleep(2)
WD='none one two three four five six seven eight nine ten eleven twelve'.split()+[str(i) for i in range(13,60)]
name={}
for f in glob.glob(W+'/triage/*-owner-ecdsa-keys.md'):
    m=re.search(r'  address: "(0x[0-9a-f]{40})"',open(f).read());name[m[1]]=f
ALL={a:(v[0],v[1]) for a,v in CARD.items()}
for a,x in J['S'].items():
    ALL.setdefault(a,('',sorted(x['o'])))
    if a in name: ALL[a]=(name[a].split('/')[-1][:-3],sorted(x['o']))
TH={}
def st(a):
    if a not in TH and rr("eth_getCode",[a,B]) in (None,"0x"): TH[a]=(99,[])
    if a not in TH:
        d=rr('eth_call',[{'to':a,'data':'0xa0e67e2b'},B]);n=int(d[66:130],16);TH[a]=(int(rr0('eth_call',[{'to':a,'data':'0xe75235b8'},B]) or '0x63',16),['0x'+d[130+64*i+24:194+64*i] for i in range(n)])
    return TH[a]
M=lambda v:'nothing' if v<500 else f'${v/1e9:,.2f}B' if v>=1e9 else f'${v/1e6:,.1f}M' if v>=1e6 else f'${v/1e3:,.0f}k'
M2=lambda v:f'${v/1e9:,.2f} billion' if v>=1e9 else f'${v/1e6:,.0f} million'
n_=0
for a,x in J['S'].items():
    if a not in name: continue
    p=name[a];s=open(p).read()
    if os.environ.get('REDO') and a in R and 'Whose money: read from' in s:
        s=re.sub(r"\n- Whose money: read from Etherscan[^\n]*",'',s);s=re.sub(r'(?m)^  whose:.*$','  whose:',s,count=1)
        if '### Questions' not in s: s=s.replace('### History',"### Questions\n\n- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.\n\n### History",1)
    if 'Whose money: read from' in s and a[2:10]!=os.environ.get('SIB'): continue
    t=x['t'];own=set(x['o']);sib=[]
    for b,(nm,o) in ALL.items():
        if b==a or len(own&set(o))<t: continue
        tb,ob=st(b)
        if len(own&set(ob))>=max(t,tb): sib.append((b,nm,tb,ob))
    chk=''
    if sib and 'id: shared-1' not in s:
        for i,(b,nm,tb,ob) in enumerate(sib[:8]):
            chk+=f'- id: shared-{i+1}\n  call: "{b}"\n  fn: "getOwners()(address[])"\n  is: [{", ".join(chr(34)+q+chr(34) for q in ob)}]\n  says: "Safe {b[:10]} has {len(own&set(ob))} of the same owners"\n  for: [what, notes]\n- id: shared-{i+1}-need\n  call: "{b}"\n  fn: "getThreshold()(uint256)"\n  is: {tb}\n  says: "and needs {tb} of them"\n  for: [what, notes]\n'
        import collections
        tk=collections.Counter()
        for g in [a]+[q[0] for q in sib]:
            for t_,u_,sy_ in PL[g]: tk[(t_,sy_)]+=u_
        (mt,msy),mu=tk.most_common(1)[0]
        c='0x'+'70a08231';B_=[]
        from_={g:int(rr('eth_call',[{'to':mt,'data':c+g[2:].rjust(64,'0')},B]),16) for g in [a]+[q[0] for q in sib]} if not mt.endswith('dead') else {g:int(rr('eth_getBalance',[g,B]),16) for g in [a]+[q[0] for q in sib]}
        for i,(b,nm,tb,ob) in enumerate(sib[:8]):
            v=from_[b]
            if v: chk+=(f'- id: shared-{i+1}-holds\n  call: "{mt}"\n  fn: "balanceOf(address)(uint256)"\n  args: ["{b}"]\n  is: {v}\n' if not mt.endswith('dead') else f'- id: shared-{i+1}-holds\n  call: "0xca11bde05977b3631167028862be2a173976ca11"\n  fn: "getEthBalance(address)(uint256)"\n  args: ["{b}"]\n  is: {v}\n')+f'  says: "what {b[:10]} holds in {msy}, the group\'s largest holding"\n  for: [what, notes]\n'
        k=min(len(sib),99);mx=max([t]+[q[2] for q in sib])
        G=[a]+[q[0] for q in sib];assert all(g in UH for g in G),('no holdings',[g for g in G if g not in UH]);tot=sum(UH[g] for g in G)
        add=f' {WD[mx].capitalize()} of the same keys also open {WD[k]} more Safe{"s" if k>1 else ""}; the {WD[k+1]} hold about {M2(tot)}.'
        w=re.search(r'## What happens\n\n(.*?)\n\n## Ev',s,re.S)[1];w2=w+add
        if len(w2)>300: w2=w.replace(' runs any transaction that',' obeys').replace(' sign.','.').replace('A quantum attacker who derives','Whoever derives')+add
        assert len(w2)<=300,(a,len(w2),w2);s=s.replace(w,w2,1)
        SK=', '.join(q[0][:10]+' '+M(UH[q[0]]) for q in sib[:14]);s=s.replace('- The simulation writes test keys',f"- Shared keys: one forgery reaches these Safes too, with their holdings by our price list at the block: {SK}. With this one's {M(UH[a])}, {M(tot)} in all."+chr(10)+'- The simulation writes test keys',1)
        s=s.replace('\nsources:\n','\n'+chk+'sources:\n',1)
        s=re.sub(r'(?m)^related: \[\]$','related: ['+', '.join([q[1] for q in sib if q[1]][:8])+']',s)
    e=R.get(a) if a[2:10]!=os.environ.get('SIB') else None
    if e:
        g=lambda v:v[1][:10]
        L="- Whose money: read from Etherscan's full lists up to block 26,738,500, by full address, every transfer counted once, not re-run here. It covers ETH and the tokens of our price list. "
        if a.startswith('0x3312cc37'): L="- Whose money: read from Etherscan's lists, by full address, not re-run here. USDC transfers were read only up to block 23,700,109, the first 89,891 of them; the list goes on. "
        if e['I']>=500 or e['U']>=500: L+=f"The owners' accounts paid in {M(e['I'])} and took out {M(e['U'])}. "
        else: L+='No owner paid in. '
        fu=[(v,q) for v,q in e['fund'] if v>=500]
        if fu: L+=' and '.join(f'{q[:10]} left {M(v)}' for v,q in fu)+(', and each' if len(fu)>1 else ', and it')+' had sent ETH to an owner who then ran the Safe. '
        if e['ot']>=500: L+=f"Other accounts left {M(e['ot'])}, the largest {e['top'][0][1][:10].replace('0x00000000','newly minted tokens')} with {M(e['top'][0][0])}. "
        elif e['v']: L+='No other account paid in. '
        if e['P']: L+=f"{M(e['P'])} of the owners' money had reached them from other plain accounts within the week before, the most from {e['ps'][0][1][:10]}. "
        if e['I']>=500 or fu: L+='Money that reached an owner from another plain account in the week before it paid in counts as passing through. '
        if e['v']=='operator': L+="So the money is read as the owners' own."
        elif e['v']=='mixed': L+="So part is the owners' own and part isn't shown to be."
        else: L+={'no owner part':'Nothing shows whose that is.' if e['T']>=.8*e['H'] else f"That is less than what the Safe holds, {M(e['H'])}, and where the rest came from isn't shown.",'owners took all back':'The owners took out what they had paid in, so what is left came from others, and nothing shows whose it is.'}.get(e['why'],f"All that is less than what the Safe holds, {M(e['H'])}, and where the rest came from isn't shown.")
        s=s.replace('\n\n### Questions','\n'+L+'\n\n### Questions',1)
        if e['v']:
            s=re.sub(r'(?m)^  whose:.*$','  whose: '+e['v'],s,count=1);s=re.sub(r'### Questions\n\n.*?\n\n### History','### History',s,flags=re.S)
    nl=len(s.split('## Reviewer notes')[1].strip());assert nl<=3000,(a,nl)
    open(p,'w').write(s);n_+=1;print(a[:10],e and (e['v'] or 'open'),'shared',len(sib),nl)
print(n_)
