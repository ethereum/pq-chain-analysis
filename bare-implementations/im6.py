import json,collections
R=json.load(open('/tmp/w9/im3.json'));C=json.load(open('/tmp/w9/cards.json'));by=collections.defaultdict(list)
for c in C: by[c['address']].append(c)
done=set(l.split()[0] for l in open('/tmp/w9/ptr1.txt'))
A=[];B=[]
for a,(sz,u,i4,i5,s) in R.items():
    if not sz or a[2:10] in done or s[12]!='0' or s[13]!='0': continue
    if (by[a][0]['run'] or {}).get('p'): continue
    if u or i4 or i5: A.append(a)
    elif all(x=='0' for x in s[:11]) and sz>1500: B.append(a)
print(len(R),len(A),len(B),collections.Counter(by[a][0]['pattern'] for a in A),collections.Counter(by[a][0]['pattern'] for a in B))
json.dump([A,B],open('/tmp/w9/im6.json','w'))
