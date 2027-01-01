import json,collections,subprocess,re
D=json.load(open('names.json'));O=json.load(open('get.json'))
def nm(k):
    n=[D[i][0] for i in D.get(k,[0,0,[]])[2] if D.get(i) and D[i][0]];return (n or [D.get(k,[None])[0]])[0]
V={}
t=subprocess.run(['git','-C','/home/user/w7059','grep','-h','-E',r'^(  address|  usd):','origin/main','--','triage','findings'],capture_output=True,text=True).stdout.split('\n')
a=None
for l in t:
    l=l.strip()
    if l.startswith('address'):a=l.split(':')[1].strip(' "\'').lower()
    elif l.startswith('usd') and a:
        m=re.search(r'\d+',l);V[a]=max(V.get(a,0),int(m[0]) if m else 0)
for l in open('/tmp/u1m.tsv'):
    f=l.split('\t')
    if f[0].isdigit(): V.setdefault(f[1].lower(),int(f[0]))
json.dump(V,open('val.json','w'))
if __name__=='__main__':
    skip={'owner','getOwner','pendingOwner','guardian','RECOVERY_GUARDIAN','morphoReader','curator','proxyOwner','admin'}
    R=collections.defaultdict(lambda:collections.Counter())
    for k,g,a in O:
        if g not in skip: R[a][f'{nm(k)}.{g}']+=1
    for a in sorted(R,key=lambda a:-V.get(a,0)): print(a[:10],f'{V.get(a,0)/1e6:.1f}',' '.join(f'{x}*{n}' if n>1 else x for x,n in R[a].most_common(9))[:330])
