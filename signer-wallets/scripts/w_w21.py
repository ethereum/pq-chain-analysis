import sys,glob,os;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/trust')
from cards import *
q=json.dumps;WT='/home/user/w6115/';E='https://etherscan.io/address/'
RES={}
for f in ['w21-0,1,2,3,4,5','w21-6,7,8,9,10,11','w21-c0,1,3']:RES.update(yaml.safe_load(open(f'/tmp/w9/{f}.yaml')))
U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';UT='0xdac17f958d2ee523a2206206994597c13d831ec7';RL='0x8292bb45bf1ee4d140127049757c2e0ff06317ed'
SY={U:('USDC',6),UT:('USDT',6),RL:('RLUSD',18),None:('ETH',18)}
Y='0x00000000000000000000000000000000000a77ad'
def ovr(o):
    out='  override:\n'
    for a,v in o.items():
        out+='    '+q(a)+':\n'
        for k,w in v.items(): out+='      code: '+q(w)+'\n' if k=='code' else '      stateDiff:\n'+''.join('        '+q(x)+': '+q(y)+'\n' for x,y in w.items())
    return out
call=lambda i,a,b,says,fo:f'- id: {i}\n  call: "{a}"\n{b}  says: {q(says)}\n  for: [{fo}]\n'
src=lambda i,a,file,line,has,says,fo:f'- id: {i}\n  source: "{a}"\n  file: {file}\n  line: {line}\n  has: {q(has)}\n  says: {q(says)}\n  for: [{fo}]\n'
def old(addr8,ids):
    f=[x for x in glob.glob(WT+f'fixed/*{addr8}*')+glob.glob(WT+f'findings/*{addr8}*') if 'gas-limits' not in x][0];s=open(f).read();h=s[4:s.index('\n---',4)];d=yaml.safe_load(h);out=''
    for c in d['checks']:
        if c['id'] in ids:
            c=dict(c);c['for']=ids[c['id']];c.pop('at',None);out+=yaml.safe_dump([c],sort_keys=False,width=1000,allow_unicode=True)
    got=[c['id'] for c in d['checks']];assert all(i in got for i in ids),(addr8,[i for i in ids if i not in got]);return out
def setf(s,k,v,ind=''):
    s,n=re.subn(rf'^{ind}{k}:.*$',lambda m:f'{ind}{k}: {v}',s,1,re.M);assert n,k;return s
def fmt(v,d): x=v/10**d;return f'{x:,.0f}' if x>=1000 else f'{x:,.2f}'
NUM={1:'one',2:'two',3:'three'}
def make(a,file,title,just,act,what,ev1,ev3,mech,extra,thr,whose=None,whose_for='',question=None,notes='',pat='PQ-12'):
    r=RES[a];t=r['t'];sy,dec=SY[t];n=r['n'];X=[k for k,v in r['take'].items() if 'code' in v][0]
    s=open('/tmp/w9/sc/'+file).read()
    G=extra+thr
    tgt=(t or M);bfn='balanceOf(address)(uint256)' if t else 'getEthBalance(address)(uint256)'
    G+=call('held',tgt,f'  fn: {bfn}\n  args: ["{a}"]\n  is: {r["amt"]}\n',f"the wallet's {sy}, {dec} decimals",'evidence-2'+whose_for)
    G+=call('taken',X,'  data: "0x00000000"\n'+ovr(r['take'])+f'  is: "{r["r_take"]}"\n',f"with {NUM[n]} test keys listed as signers, their signatures send the wallet's whole {sy} to the attacker",'what, evidence-2, justification')
    G+=call('one-short',X,'  data: "0x00000000"\n'+ovr(r['short'])+'  reverts: true\n','with one signature fewer the payment is refused','evidence-2')
    G+=call('same-twice',X,'  data: "0x00000000"\n'+ovr(r['dup'])+'  reverts: true\n','one signature given twice does not count as two','notes')
    G+=call('not-listed',X,'  data: "0x00000000"\n'+ovr(r['real'])+'  reverts: true\n','without the test keys on the list, the same call is refused','notes')
    for k,v in dict(title=q(title),severity='MEDIUM',category='quantum-exposure',impact='funds-loss',evidence_level='executed',justification=q(just),action=q(act)).items(): s=setf(s,k,v)
    if whose:s=setf(s,'whose',whose,'  ')
    rel=[os.path.basename(x)[:-3] for x in glob.glob(WT+f'fixed/*{a[2:10]}*')]
    s=s.replace('sources:\n','checks:\n'+G+'sources:\n',1).replace('related: []','related: ['+', '.join(sorted(rel))+']')
    sc=re.search(r'### Checks\n\n(.*?)(?=\n### |\Z)',s,re.S).group(1).strip()
    ev2=f"- In a simulation, {NUM[n]} test keys send all {fmt(r['amt'],dec)} {sy} of [the wallet]({E}{a}) to the attacker; with one signature fewer it fails."
    Q=f'\n### Questions\n\n{question}\n' if question else ''
    s=s[:s.index('## What happens')]+f'## What happens\n\n{what}\n\n## Evidence\n\n{ev1}\n{ev2}\n{ev3}\n\n## Reviewer notes\n\n### Mechanism\n\n{mech}\n\n### Checks\n\n{sc}\n{notes}- The rating follows the split proposed to the census on #209 on 2026-12-29.\n{Q}\n### History\n\n- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.\n- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.\n'
    open(WT+'triage/'+file,'w').write(s);print(file,len(what),[len(x) for x in(ev1,ev2,ev3)],len(just),len(act),len(title))
WQ="Is the money the signers' own, or deposits of other people? The chain does not show it. If it is other people's, nobody can change the check, and the proposed rating is CRITICAL."
thr=lambda a,fn,n,say='signatures a payment needs':call('threshold',a,f'  fn: {fn}\n  is: {n}\n',say,'what, evidence-1, justification')
ACT="Have the signers move the money to a wallet that checks post-quantum signatures, before a quantum computer can forge theirs."
JF=lambda n:f"{NUM[n].capitalize()} forged keys take everything; the signers can't be changed, so they must move the money to a new wallet."
