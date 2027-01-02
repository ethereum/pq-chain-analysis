import json,re,collections,sys
sys.argv=['x'];src=open('.amp/in/orb-backup/m79/read.py').read();exec(src[:src.index("R={r['f']")])
R={r['f']:r for r in json.load(open('/tmp/m79.json'))};D=json.load(open('/tmp/m79r2.json'));S=json.load(open('/tmp/sel.json'))
o=collections.Counter();B={}
for f in S['ccip']+S['lz']:
    for k in ('owner','delegate'):
        a=D[f].get(k)
        if a and int(a,16)>2**20: o[(a,D[f]['sz'].get(k))]+=1;B[a]=D[f]['b']
for (a,z),n in o.most_common(45): print(n,a,z)
A=[a for (a,z) in o if z and z!=23];T={}
b=26740000
for i in range(0,len(A),30):
    q=A[i:i+30];m=multi([(a,s(x)) for a in q for x in('getThreshold()','owner()','getMinDelay()','name()','VERSION()')],b)
    for j,a in enumerate(q):
        g,ow,md,nm,ve=m[j*5:j*5+5];T[a]=('safe%d'%int(g[1].hex(),16) if g[0] and len(g[1])==32 else 'timelock' if md[0] and len(md[1])==32 else 'owned:'+str(ad(ow)) if ad(ow) else 'other')
c=collections.Counter(t.split(':')[0][:4] for t in T.values());print(c)
for a,t in T.items():
    if not t.startswith(('safe','timelock')): print(t,a,[f[9:45] for f in D if a in(D[f].get('owner'),D[f].get('delegate'))][:4])
