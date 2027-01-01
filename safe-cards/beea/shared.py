# shared.py LISTFILE: other Safes that the same forged keys open, into the cards of $SW/triage (checks, front, notes, related)
import sys,json,re,glob,os;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/sg/pos')
from lib import *
W=os.environ['SW'];J=json.load(open('sf/in.json'))['S'];C=json.load(open('sf/carded.json'));U=json.load(open('sf/own1061.json'));US={l.split('\t')[1]:int(float(l.split('\t')[0])) for l in open('/home/user/workspace/rmat/multisig-power/uncarded-safes-1m.tsv').read().split('\n')[1:] if l}
WD='none one two three four five six seven eight nine ten eleven twelve'.split()
M=lambda v:f'${v/1e6:,.1f}M' if v>=999500 else f'${v/1e3:,.0f}k'
def q(i,b,says,fo): assert len(says)<=140; return f'- id: {i}\n'+''.join(f'  {x}\n' for x in b)+f'  says: "{says}"\n  for: [{fo}]\n'
NEW={}
for f in glob.glob(W+'/triage/*-owner-ecdsa-keys.md'):
    m=re.search(r'  address: "(0x[0-9a-f]{40})"',open(f).read())
    if m: NEW[m[1]]=f.split('/')[-1][:-3]
for a in open(sys.argv[1]).read().split():
    x=J[a];t=x['t'];own=set(x['o']);L=[]
    cand={b:(n,o) for b,(n,o) in C.items()};cand.update({b:(NEW.get(b,''),o) for b,(n,o) in U.items() if b not in cand})
    for b,(n,_) in cand.items():
        if b==a or not own&{y.lower() for y in _}: continue
        r=mc([(b,sel('getThreshold()')),(b,sel('getOwners()'))]);o=[y.lower() for y in decode(['address[]'],r[1])[0]] if r[1] else [];tb=I(r[0]);k=len(own&set(o))
        if o and tb and k>=max(t,tb): L.append((b,n,tb,o,k))
    if not L: print(a[:10],'none');continue
    f=glob.glob(f'{W}/triage/*{a[2:10]}-owner-ecdsa-keys.md')[0];s=open(f).read()
    if 'id: shared-1\n' in s: print(a[:10],'done before');continue
    c='';need=max([t]+[z[2] for z in L]);N=[]
    for i,(b,n,tb,o,k) in enumerate(L,1):
        c+=q(f'shared-{i}',[f'call: "{b}"','fn: "getOwners()(address[])"','is: ['+', '.join(f'"{y}"' for y in o)+']'],f'Safe {b[:10]} has {WD[k]} of the same owners','what, notes')+q(f'shared-{i}-need',[f'call: "{b}"','fn: "getThreshold()(uint256)"',f'is: {tb}'],f'and needs {WD[tb]} signatures','what, notes')
        v=US.get(b);N.append(b[:10]+(f' ({n})' if n else '')+(f', {M(v)}' if v else ''))
    add=f" {WD[need].capitalize()} of the same keys also open{'' if need>1 else 's'} {WD[len(L)] if len(L)<13 else len(L)} more Safe{'s' if len(L)>1 else ''}."
    if need==1 and len(own)==1: add=add.replace(' One of the same keys',' The same key')
    w=re.search(r'## What happens\n\n(.*?)\n\n## Ev',s,re.S)[1];w2=w+add
    if len(w2)>300: w2=w.replace(' runs any transaction that',' obeys').replace(' sign.','.').replace('A quantum attacker who derives','Whoever derives')+add
    assert len(w2)<=300,(a,len(w2));s=s.replace(w,w2,1).replace('\nsources:\n','\n'+c+'sources:\n',1)
    s=s.replace('- The simulation writes test keys','- Shared keys: one forgery of '+WD[need]+' keys reaches these Safes too, with holdings from our list of 1 January where they are on it: '+'; '.join(N)+'.\n- The simulation writes test keys',1)
    ids=[n for _,n,*_ in L if n];s=re.sub(r'(?m)^related: \[\]$','related: ['+', '.join(ids)+']',s)
    open(f,'w').write(s);print(a[:10],'shared',[(z[1] or z[0][:10],z[2],z[4]) for z in L])
