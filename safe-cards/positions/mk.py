import subprocess,re,json
sh=lambda c:subprocess.run(c,shell=True,cwd='/home/user/workspace/repo',capture_output=True,text=True).stdout
g=json.load(open('/tmp/w14/pos/gap.json'));A={}
pr=json.loads(sh('gh pr list --state open --limit 200 --json number,headRefName,headRepositoryOwner'))
refs=['origin/main']
for p in pr:
    if p['headRepositoryOwner']['login']=='ethereum': refs.append('origin/'+p['headRefName'])
sh('git fetch -q origin '+' '.join('+refs/heads/'+r[7:]+':refs/remotes/'+r for r in refs))
seen=set()
for ref in refs:
    F=sh(f'git ls-tree -r --name-only {ref} findings triage').split() if ref=='origin/main' else sh(f'git diff --name-only --diff-filter=d origin/main...{ref} -- findings triage').split()
    for f in F:
        if not re.search(r'keys?\.md$|owner|signer|timelock',f): continue
        s=sh(f'git show {ref}:{f}')
        if 'getThreshold' not in s or '\nsources:' not in s: continue
        m=re.search(r"(?m)^  address: ['\"]?(0x[0-9a-fA-F]{40})",s)
        if not m: continue
        a=m[1].lower();src=s[s.index('\nsources:'):][:500];who='me' if '01a257b2-46d3' in src else 'beea' if '01a25a43-beea' in src else 'x'
        b=re.search(r'(?m)^  basis: (.*)',s);b=b[1] if b else ''
        if b=='held' and '-admin-' not in f and '-vault-' not in f: continue
        A[a]=dict(id=f.split('/')[-1][:-3],who=who,st=re.search(r'(?m)^status: (.*)',s)[1],usd=re.search(r'(?m)^  usd: ?(.*)',s)[1],basis=b,ref=ref,block=re.search(r'(?m)^block: (.*)',s)[1],what=s[s.index('## What happens')+17:s.index('## Evidence')].strip())
json.dump(A,open('A.json','w'));json.dump(list(A),open('S.json','w'));import collections;print(len(A),collections.Counter(x['who'] for x in A.values()),sum(a in g for a in A))
