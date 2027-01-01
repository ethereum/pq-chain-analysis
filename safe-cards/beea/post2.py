# post2.py REF LISTFILE: whose money, from R/*.json, into the cards of $SW/triage. REF is the commit of the records branch that holds safe-cards/whose/
import sys,json,re,glob,os
SHA=sys.argv[1];W=os.environ['SW'];DIR=sys.argv[3] if len(sys.argv)>3 else 'group-0'
WD='No One Two Three Four Five Six Seven Eight Nine Ten Eleven Twelve Thirteen Fourteen Fifteen Sixteen Seventeen Eighteen Nineteen Twenty'.split()+[str(i) for i in range(21,200)]
M=lambda v:'nothing' if v<500 else f'${v/1e6:,.1f}M' if v>=999500 else f'${v/1e3:,.0f}k'
for a in open(sys.argv[2]).read().split():
    R=json.load(open(f'R/{a[2:10]}.json'));f=[x for x in glob.glob(f'{W}/triage/*{a[2:10]}-owner-ecdsa-keys.md')][0];s=open(f).read()
    s=re.sub(r'\n- Whose money: [^\n]*','',s);s=re.sub(r'\n- id: who-paid\n(?:  .*\n)*(?=sources:|- id)','\n',s)
    own=set(R['owners']);V=R['V'];T=set(R['tied']);sh=[R[m]['sh'] for m in('prop','lifo','own')];lo,hi=min(sh),max(sh)
    I=sum(V[p][0] for p in own if p in V);U=sum(V[p][1] for p in own if p in V);fu=[(V[p][0],p) for p in T-own if p in V and V[p][0]>1000 and p in R['fund']];ot=[x for x in R['prop']['ot'] if x[0] in V and V[x[0]][2] in(0,23,100)]
    pay=sorted(((V[p][0],p) for p in own if p in V and V[p][0]>1000),reverse=True)
    L=f"- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). "
    L+=(f"{WD[len(pay)]} owners paid in {M(I)} and took out {M(U)}, {pay[0][1][:10]} the most. " if len(pay)>1 else f"The owner {pay[0][1][:10]} paid in {M(I)}; the owners took out {M(U)}. ") if pay else 'No owner paid in. '
    for v,p in sorted(fu,reverse=True)[:2]: L+=f"{p[:10]} paid in {M(v)}, and gave an owner most of its ETH before that owner ran the Safe. "
    hf=sorted(((V[p][0],p) for p in R.get('half',[]) if p in V and V[p][0]>1000),reverse=True)
    if hf: L+=f"{hf[0][1][:10]}, a wallet contract tied to the owners, paid in {M(hf[0][0])}; where that came from isn't read, so it doesn't count as theirs. "
    if R['former']: L+=f"{WD[len(R['former'])]} former owner{'s' if len(R['former'])>1 else ''} count{'s' if len(R['former'])==1 else ''} as owner{'s' if len(R['former'])>1 else ''}. "
    else: L+='No owner was ever removed. '
    if hi>.01 and R.get('pass') is None: sys.exit(f'{a}: owners have a share, but passin.py has not run on it')
    ov=json.load(open('sf/override.json')).get(a) if os.path.exists('sf/override.json') else None
    if ov: who,ov=ov.split('|',1) if '|' in ov else ('',ov);L+=ov
    elif lo>.99: who='operator';L+=(f"Other accounts left {M(sum(v for _,v in R['prop']['ot']))}, under 1%. " if sum(v for _,v in R['prop']['ot'])>1000 else "No other account left money here. ")+"So the money is read as the owners' own."
    elif lo>.01 and hi<.99: who='mixed';L+=f"Of what it holds today, {lo*100:.0f} to {hi*100:.0f}% is the owners' by three ways of counting. The rest came from other accounts, the most from {', '.join(f'{p[:10]} ({M(v)})' for p,v in ot[:3])}; nothing shows whose it is. So part is the owners' own and part isn't shown to be."
    else: who='';L+=f"Of what it holds today, {'none' if hi<.001 else 'under 1%' if hi<.01 else f'{lo*100:.0f} to {hi*100:.0f}%'} is shown to be the owners'. The rest came from other accounts"+(f", the most from {', '.join(f'{p[:10]} ({M(v)})' for p,v in ot[:3])}" if ot else '')+". Nothing shows whose that is."
    L=re.sub(r'\b(\d+) to \1%',r'about \1%',L)
    if not who and '### Questions' not in s: s=s.replace('### History',"### Questions\n\n- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.\n\n### History",1)
    k='### Questions' if '### Questions' in s else '### History';s=s.replace('\n\n'+k,'\n'+L+'\n\n'+k,1);s=re.sub(r'(?m)^  whose:.*$','  whose: '+who if who else '  whose:',s,count=1)
    ck=f'- id: who-paid\n  ref: "https://github.com/ethereum/pq-chain-analysis/blob/{SHA}/safe-cards/whose/{DIR}.md"\n  says: "who paid in and took out, and the owners\' share of what it holds today"\n  for: [{"whose, " if who else ""}notes]\n'
    s=s.replace('\nsources:\n','\n'+ck+'sources:\n',1)
    if who: s=re.sub(r'### Questions\n\n.*?\n\n### History','### History',s,flags=re.S)
    n=len(s.split('## Reviewer notes')[1].strip());open(f,'w').write(s);print(f.split('/')[-1],who or 'open',[round(x,3) for x in sh],n,'TOO LONG' if n>3000 else '')
