"""Which holder does each card name? The one that passed the replacing call in skylenet's run (#6053), else every owner-like address."""
import csv,glob,os,re,json,yaml,collections
from node import *
F='/home/user/wmain/fixed/'
T={r['card']:r for r in csv.DictReader(open('../t6132/r.tsv'),delimiter='\t')}
names=[f[:-3] for f in sorted(os.listdir(F)) if re.search(r'-(rotate-signer-before-migrating|signer-upgrade-only|oracle-signers)\.md$',f)]
GET=['owner()','admin()','getOwner()','governance()','governor()','operator()','manager()','controller()','authority()','gov()','timelock()','multisig()','dao()','getAdmin()','contractOwner()','_owner()']
SL=['b53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103']
C={}
L=getattr(yaml,'CSafeLoader',yaml.SafeLoader)
for n in names:
    h=yaml.load(open(F+n+'.md').read().split('\n---\n')[0][4:],Loader=L);c=h['contract'];t=T.get(n,{})
    ck={}
    for x in h.get('checks') or []:
        if x.get('from'): ck[str(x['from']).lower()]='from:'+x['id']
        fn=str(x.get('fn') or '')
        if x.get('call') and re.search('own|admin|gov|main|manager|operator|author|role|timelock|multisig|control|dao|deployer',fn,re.I):
            for a in re.findall(r'0x[0-9a-fA-F]{40}\b',json.dumps([x.get('is'),x.get('args')])): ck.setdefault(a.lower(),fn.split('(')[0]+':'+str(x['id']))
    C[n]=dict(a=c['address'].lower(),block=h['block'],admin=str(c.get('admin') or '').lower(),holder=t.get('holder','').lower(),how=t.get('how',''),result=t.get('result','not in run'),fn=t.get('replacing call',''),checks=ck,who=[(s.get('study'),s.get('who')) for s in h.get('sources') or []],sev=h.get('severity'),usd=(h.get('value') or {}).get('usd'),action=h.get('action'))
by=collections.defaultdict(list)
for n,c in C.items(): by[c['block']].append(n)
for c in C.values(): c['get']={}
for b,N in by.items():
    N=[n for n in N if not(C[n]['holder'] and C[n]['how'].startswith('ok'))]; print(b,len(N),flush=True)
    for j in range(0,len(N),12):
        P=N[j:j+12];r=multi([(C[n]['a'],sel(g)) for n in P for g in GET],b)
        for i,n in enumerate(P): C[n]['get']={g:adr(x) for g,x in zip(GET,r[i*len(GET):]) if adr(x)}
        if j%120==0: print(j,flush=True)
json.dump(C,open('/tmp/w8/holders.json','w'));print(len(C))
