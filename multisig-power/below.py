import sys; exec(open('reach.py').read().split("tg=[a for a in V")[0])
rows=[x[1] for x in json.load(open('/home/user/workspace/rmat/multisig-power/rows.json'))]
R=collections.defaultdict(dict); cat=collections.Counter(); val=collections.Counter()
def band(v): return '>=10M' if v>=1e7 else '5-10M' if v>=5e6 else '1-5M' if v>=1e6 else '<1M'
for a in V:
    if is_ms(a): cat[band(V[a]),'is a multisig itself']+=1; val[band(V[a]),'is a multisig itself']+=V[a]; continue
    P=list(paths(a)); u=up(a)
    if P: k='multisig'
    elif not u: k='no controller found'
    elif any(len(code(b))<=4 for b in u): k='a plain key or unread account'
    else: k='other contract'
    cat[band(V[a]),k]+=1; val[band(V[a]),k]+=V[a]
    for m,p,l in P: R[m][a]=p
for b in('>=10M','5-10M','1-5M','<1M'):
    for k in sorted({x[1] for x in cat}): print(b,k,cat[b,k],round(val[b,k]/1e6))
big={m for m in R if any(V[a]>=1e7 for a in R[m])}; low={m:t for m,t in R.items() if m not in big}; print('multisigs with a target >=10M',len(big),'| only below',len(low))
S=sorted(low,key=lambda m:-sum(V[a] for a in low[m])); vals=[sum(V[a] for a in low[m]) for m in S]; T={a for t in low.values() for a in t}; print('targets',len(T),'value',round(sum(V[a] for a in T)/1e6))
for x,y in((5e6,1e7),(1e6,5e6),(0,1e6),(1e7,1e12)): print(x,y,sum(x<=v<y for v in vals))
T2={a for m in big for a in R[m] if V[a]<1e7}; print('smaller targets of the big ones',len(T2),round(sum(V[a] for a in T2)/1e6))
json.dump({m:{a:p[1:] for a,p in low[m].items()} for m in S},open('low.json','w'))
print([(m[:10],round(v/1e6,1),len(low[m])) for m,v in list(zip(S,vals))[:30]])
