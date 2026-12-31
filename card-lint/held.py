# Writes held.json for lint.py --held: which cards an open pull request changes or another participant's claimed task names.
# Reads /tmp/issues.json (gh issue list --json number,title,labels,body,assignees), /tmp/prs.json (gh pr list --json number)
# and prfiles.tsv beside it (pull request number, file, previous file). Run it in a checkout.
import json,re,subprocess,collections,sys,os
D=os.path.dirname(os.path.abspath(__file__)) if '__file__' in globals() else '.'
iss=json.load(open('/tmp/issues.json')); held=collections.defaultdict(set)
prs={p['number']:p for p in json.load(open('/tmp/prs.json'))}
for l in open(D+'/prfiles.tsv'):
    n,f,p=(l.rstrip('\n').split('\t')+[''])[:3]
    for x in (f,p):
        m=re.fullmatch(r'(?:findings|triage|fixed)/(.*)\.md',x)
        if m: held[m[1]].add('open #'+n)
names={f.split('/')[1][:-3] for f in subprocess.run(['git','ls-tree','-r','--name-only','origin/main','findings','triage'],capture_output=True,text=True).stdout.split() if f.endswith('.md')}
def files(n):
    c=f'/tmp/prf/{n}'; os.makedirs('/tmp/prf',exist_ok=True)
    if not os.path.exists(c):
        r=subprocess.run(['gh','api','--paginate',f'repos/ethereum/pq-chain-analysis/pulls/{n}/files?per_page=100','--jq','.[].filename'],capture_output=True,text=True)
        open(c,'w').write(r.stdout if r.returncode==0 else '')
    return re.findall(r'(?:findings|triage)/(.*)\.md',open(c).read())
for i in iss:
    L=[x['name'] for x in i['labels']]; A=[a['login'] for a in i['assignees']]
    if 'swarm:claimed' not in L or 'parithosh' in A or not A: continue
    if not re.match(r'(Confirm|Stamp|Correct|Review|Read|Settle|Sweep)',i['title']): continue
    ids=set(re.findall(r'[a-z0-9_]+-[0-9a-f]{8}-[a-z0-9-]+[a-z0-9]',i['body'] or ''))&names
    if not ids or re.match(r'(Confirm|Stamp)',i['title']):
        for n in re.findall(r'#(\d{4})',i['title'].split('(')[0]): ids|=set(files(int(n)))&names
    for x in ids: held[x].add(f"task #{i['number']} {A[0]}")
json.dump({k:sorted(v) for k,v in held.items()},open(D+'/held.json','w'))
print(len(held), collections.Counter(v.split()[0]+' '+v.split()[1] for s in held.values() for v in s if v.startswith('task')).most_common(40))
