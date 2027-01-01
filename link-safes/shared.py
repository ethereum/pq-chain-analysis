import json,collections
B='/home/user/workspace/repo/.amp/in/orb-backup/';O=json.load(open(B+'sg/sf/own1061.json'));R=json.load(open(B+'dlink/tr.json'));C=json.load(open(B+'sg/sf/carded.json'))
ix=collections.defaultdict(list)
for a in R:
    for x in O[a][1]: ix[x].append(a)
E=collections.Counter()
for x,s in ix.items():
    for i in range(len(s)):
        for j in range(i): E[tuple(sorted((s[i],s[j])))]+=1
print('pairs',len(E),'shared per pair',collections.Counter(E.values())); cb=lambda a:R[a]['c'][1]
print('blocks apart',sorted(abs(cb(a)-cb(b)) for a,b in E)); pos={a:sorted(R,key=cb).index(a) for a in R}; print('positions apart',sorted(abs(pos[a]-pos[b]) for a,b in E))
p={a:a for a in R}
def f(a):
    while p[a]!=a:a=p[a]
    return a
for a,b in E:p[f(a)]=f(b)
G=collections.Counter(f(a) for a in R);print('components',collections.Counter(G.values())); 
oth=collections.Counter()
for a,(n,o) in O.items():
    if a not in R and set(o)&set(ix): print('other Safe with one of these owners',a,len(set(o)&set(ix)),len(o))
print('carded',[n for n,o in C.values() if set(o)&set(ix)])
# same index of owner?
k=collections.Counter()
for x,s in ix.items():
    if len(s)>1: k[tuple(O[a][1].index(x) for a in s)]+=1
print('slots',k.most_common(12))
print('=====')
N=sorted(R,key=cb); 
for (a,b),n in sorted(E.items(),key=lambda e:min(pos[e[0][0]],pos[e[0][1]])):
    if pos[a]>pos[b]:a,b=b,a
    print(pos[a],pos[b],a[:10],b[:10],'shared',n,cb(a),cb(b),[ (O[a][1].index(x),O[b][1].index(x)) for x in set(O[a][1])&set(O[b][1])],round(sum(t[3] for t in R[a]['t'] if t[2]==a)),round(sum(t[3] for t in R[b]['t'] if t[2]==b)))
i0,i1=min(min(pos[a],pos[b]) for a,b in E),max(max(pos[a],pos[b]) for a,b in E)
print('range',i0,i1,cb(N[i0]),cb(N[i1])); print('gaps in the run',[cb(y)-cb(x) for x,y in zip(N[i0:i1],N[i0+1:i1+1])][:130])
