# post2.py REF LISTFILE: whose money, from R/*.json, into the cards of $SW/triage. REF is the commit of the records branch that holds safe-cards/whose/
import sys,json,re,glob,os
SHA=sys.argv[1];W=os.environ['SW'];DIR=sys.argv[3] if len(sys.argv)>3 else 'group-0'
OUT={'0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43','0x4aa42145aa6ebf72e164c9bbc74fbd3788045016','0x25f2226b597e8f9514b3f68f00f494cf4f286491','0xa1116930326d21fb917d5a27f1e9943a9595fb47','0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c'}
WD='No One Two Three Four Five Six Seven Eight Nine Ten Eleven Twelve Thirteen Fourteen Fifteen'.split()
RG=lambda lo,hi:f'{lo*100:.0f}%' if round(lo*100)==round(hi*100) else f'{lo*100:.0f} to {hi*100:.0f}%'
M=lambda v:'nothing' if v<500 else f'${v/1e6:,.1f}M' if v>=999500 else f'${v/1e3:,.0f}k'
for a in open(sys.argv[2]).read().split():
    R=json.load(open(f'R/{a[2:10]}.json'));f=[x for x in glob.glob(f'{W}/triage/*{a[2:10]}-owner-ecdsa-keys.md')][0];s=open(f).read()
    s=re.sub(r'\n- Whose money: [^\n]*','',s);s=re.sub(r'\n- id: who-paid\n(?:  .*\n)*(?=sources:|- id)','\n',s)
    own=set(R['owners']);V=R['V'];T=set(R['tied']);sh=R['strict'] if 'sot' in R else [R[m]['sh'] for m in('prop','lifo','own')];lo,hi=min(sh),max(sh)
    ot0=R['sot'] if 'sot' in R else R['prop']['ot'];SM={p for _,p in R.get('same',[])}
    I=sum(V[p][0] for p in own if p in V);U=sum(V[p][1] for p in own if p in V);fu=[(V[p][0],p) for p in T-own-SM if p in V and V[p][0]>1000 and p in R['fund']];ot=[x for x in ot0 if x[0] in V and (V[x[0]][2] in(0,23,100) or x[0] in OUT)]
    pay=sorted(((V[p][0],p) for p in own if p in V and V[p][0]>1000),reverse=True)
    L=f"- Whose money: read from Etherscan's full lists up to block 26,740,000, by full address, not re-run here (table: check who-paid). "
    L+=(f"{WD[len(pay)]} owners paid in {M(I)} and took out {M(U)}, {pay[0][1][:10]} the most. " if len(pay)>1 else f"The owner {pay[0][1][:10]} paid in {M(I)}; the owners took out {M(U)}. ") if pay else 'No owner paid in. '
    for v,p in sorted(fu,reverse=True)[:2]: L+=f"{p[:10]} paid in {M(v)}, and gave an owner most of its ETH before that owner ran the Safe. "
    if R['former']: L+=f"{WD[len(R['former'])]} former owner{'s' if len(R['former'])>1 else ''} count{'s' if len(R['former'])==1 else ''} as owner{'s' if len(R['former'])>1 else ''}. "
    else: L+='No owner was ever removed. '
    for v,q in R.get('same',[])[:2]: L+=f"{q[:10]}, a Safe under the same owners, paid in {M(v)}; where that came from isn't read, so it doesn't count as theirs. "
    if R.get('passed',0)>1000: L+=f"{M(R['passed'])} of the {M(R['paid'])} that the owners' side paid in had reached the payer from other accounts in the week before, the most from {R['frm'][0][0][:10]}, so it doesn't count as the owners'. "
    if lo>.99: who='operator';L+=("No other account left money here. " if sum(v for _,v in ot0)<1000 else 'What others left is under 1%. ')+"So the money is read as the owners' own."
    elif lo>.01 and hi<.99: who='mixed';L+=f"Of what it holds today, {RG(lo,hi)} is the owners' by three ways of counting. The rest came from other accounts, the most from {', '.join(f'{p[:10]} ({M(v)})' for p,v in ot[:3])}; nothing shows whose it is. So part is the owners' own and part isn't shown to be."
    else: who='';L+=f"Of what it holds today, {RG(lo,hi)} is the owners' by three ways of counting. The rest came from other accounts, the most from {', '.join(f'{p[:10]} ({M(v)})' for p,v in ot[:3])}. Nothing shows whose that is."
    L=re.sub(r'Of what it holds today, 0% is the owners. by three ways of counting\. The rest came',"None of what it holds today is the owners' by three ways of counting. It came",L);L=L.replace(', the most from . Nothing','. Nothing').replace('. The rest came from other accounts, the most from .','. The rest came from other accounts.')
    k='### Questions' if '### Questions' in s else '### History';s=s.replace('\n\n'+k,'\n'+L+'\n\n'+k,1);s=re.sub(r'(?m)^  whose:.*$','  whose: '+who if who else '  whose:',s,count=1)
    ck=f'- id: who-paid\n  ref: "https://github.com/ethereum/pq-chain-analysis/blob/{SHA}/safe-cards/whose/{DIR}.md"\n  says: "who paid in and took out, and the owners\' share of what it holds today"\n  for: [{"whose, " if who else ""}notes]\n'
    s=s.replace('\nsources:\n','\n'+ck+'sources:\n',1)
    if who: s=re.sub(r'### Questions\n\n.*?\n\n### History','### History',s,flags=re.S)
    q_="- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.\n"
    s=s.replace(q_+q_,q_)
    n=len(s.split('## Reviewer notes')[1].strip());open(f,'w').write(s);print(f.split('/')[-1],who or 'open',[round(x,3) for x in sh],n,'TOO LONG' if n>3000 else '')
