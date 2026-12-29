import json,collections,glob,re
V=json.load(open('/tmp/w9/gapv.json'));G=json.load(open('/tmp/w9/gapf.json'));F,T=G['F'],G['tgt']
S=json.load(open('/tmp/w9/small.json'));D=set();import re as _r
for a,c in S.items():
    if c.startswith('ef0100'):D.add(a)
    else:
        m=_r.search(r'73([0-9a-f]{40})',c)
        if m:F[a]='pushes '+m.group(1)[:10]
print('EIP-7702 accounts',len(D),'other small',len(S)-len(D))
C=collections.defaultdict(list)
for o in json.load(open('/tmp/w9/tc.json')):C[o['a']].append(o)
W=lambda a:sum(V[a].values())
B=[('1m',1e6,9e99),('100k-1m',1e5,1e6),('10k-100k',1e4,1e5),('<10k',1,1e4),('nothing',-1,1)]
for n,lo,hi in B:
    A=[a for a in V if lo<=W(a)<hi];c=collections.Counter(F[a] for a in A);print(n,len(A),'families',len(c),'sum',round(sum(map(W,A))),'families of 2+',sum(v>1 for v in c.values()),'contracts in them',sum(v for v in c.values() if v>1))
c=collections.Counter(F.values());cop=collections.defaultdict(int)
for a in V:
    for o in C[a]:
        if o['pt']=='PQ-17':cop[F[a]]=max(cop[F[a]],int(o['copies'] or 1))
print('empty',c['empty'])
for f,n in c.most_common(30):
    A=[a for a in V if F[a]==f];A.sort(key=W,reverse=True)
    print(n,f,'held',round(sum(map(W,A))),'copies',cop[f],[o['f'].split('/')[-1][:60] for o in C[A[0]]][:1],T.get(A[0],'')[:10])
tot=sum(cop.values());print('sum of largest copies per family',tot,'families with copies>1',sum(v>1 for v in cop.values()))
print('top copies',[(v,k,C[[a for a in V if F[a]==k][0]][0]['f'].split('/')[-1][:50]) for k,v in sorted(cop.items(),key=lambda x:-x[1])[:25]])

print('delegated value',round(sum(map(W,D))),[(a[:10],round(W(a))) for a in sorted(D,key=W,reverse=True)[:8]])
j=lambda t:sorted(t)
name=lambda a:C[a][0]['f'].split('/')[-1]
for n,lo,hi in B[:3]:
    A=[a for a in V if lo<=W(a)<hi];print(n,len({F[a] for a in A}))
