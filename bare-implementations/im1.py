import subprocess,re,json,gzip,csv,collections
g=lambda *a:subprocess.run(['git','-C','/home/user/wmain',*a],capture_output=True,text=True).stdout
C=[]
for d in('findings','fixed','triage'):
    cur=None
    for l in g('grep','-E',"^(pattern|severity|status|unfixed|evidence_level|block):|^  (address|proxy_of|copies|usd):",'HEAD','--',d).splitlines():
        m=re.match(r"HEAD:(\w+)/([^:]+)\.md:\s*(\w+): *['\"]?([^'\"]*)",l)
        if not m: continue
        if cur is None or cur['id']!=m[2] or cur['dir']!=m[1]: cur=dict(id=m[2],dir=m[1]);C.append(cur)
        cur.setdefault(m[3],m[4].strip())
C=[c for c in C if re.fullmatch('0x[0-9a-f]{40}',c.get('address',''))]
print(len(C),collections.Counter(c['dir'] for c in C),len({c['address'] for c in C}))
R={}
with gzip.open('/home/user/wmain/review/data/runs.tsv.gz','rt') as f:
    for r in csv.DictReader(f,delimiter='\t'): R[r['address']]=r
n=collections.Counter();H=[]
for c in C:
    r=R.get(c['address']);c['run']=r and dict(p=int(r['proxies_here']),d=int(r['run_by_delegate']),c=int(r['copies_direct']),s=int(r['run_by_7702']))
    if not r: n[c['dir'],'no row']+=1;continue
    if c['run']['p']>0: n[c['dir'],'proxies',c['pattern']]+=1;H.append(c)
for k,v in sorted(n.items()): print(k,v)
json.dump(C,open('/tmp/w9/cards.json','w'))
V=json.load(open('/tmp/w8/verdict.json'));print(type(V),len(V));k='fiatminter-b3eddde1-rotate-signer-before-migrating'
print(V.get(k) if isinstance(V,dict) else [x for x in V if 'b3eddde1' in json.dumps(x)][:2])
