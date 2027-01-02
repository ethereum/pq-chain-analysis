import json,collections; D=json.load(open('/tmp/t10/pools.json')); S=json.load(open('/tmp/t10/sim.json'))
ok=collections.defaultdict(list); full=collections.defaultdict(list); err=collections.Counter()
for i,s,of,a,o,x in S:
    if o: ok[i].append((s,of,a))
    else: err[(D[i]['tv'],x[:8])]+=1
U=[i for i,d in enumerate(D) if not d['card']]
print('uncarded',len(U),'with a live lane',sum(any(l['of'] for l in D[i].get('L',[])) for i in U))
pay=[]; z=[]
for i in U:
    d=D[i]; lock='Lock' in d['tv'] or 'lock' in d['tv']; d['lock']=lock
    best=max([a for s,of,a in ok[i]],default=0); d['best']=best; d['uncl']=[l['s'] for l in d.get('L',[]) if any(q[0]==l['s'] for q in ok[i])]
    if best: pay.append(i)
    else: z.append(i)
print('pays something',len(pay),'mint',sum(not D[i]['lock'] for i in pay),'lock',sum(D[i]['lock'] for i in pay))
print('lock & balance 0',sum(D[i]['lock'] and D[i]['bal']==0 for i in U))
print('zero:',collections.Counter((D[i]['tv'],'lock' if D[i]['lock'] else 'mint', 'nolane' if not any(l['of'] for l in D[i].get('L',[])) else 'bal0' if D[i]['lock'] and not D[i]['bal'] else 'refused') for i in z).most_common(40))
print(err.most_common(25))
json.dump(D,open('/tmp/t10/pools2.json','w'))
