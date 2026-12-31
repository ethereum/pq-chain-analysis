from an import *
import glob
k=lambda x:f'{x/1e3:,.0f}'
FULL={}
for a in list(json.load(open('/tmp/w14/px.json')))+list(json.load(open('/tmp/w14/px2.json'))): FULL[a]=a[2:10]
for f in sorted(glob.glob('es/*.json')):
    d=json.load(open(f));s=d['s'];E=collections.defaultdict(lambda:[0,0,0,0]);miss=collections.Counter()
    for t in d['tokentx']:
        c=t['contractAddress'];p=c[2:10]
        if p not in PX or (c not in FULL and p not in('a0d3707c','d001f0a1','96f6ef95')):
            if p in PX: miss[c]+=1
            continue
        pr,dc=PX[p];v=int(t['value'])/10**dc*pr
        if t['to']==s: E[t['from']][0]+=v;E[t['from']][2]+=1
        if t['from']==s: E[t['to']][1]+=v;E[t['to']][3]+=1
    for L in('txlist','txlistinternal'):
        for t in d[L]:
            if t['isError']!='0' or t['value']=='0': continue
            v=int(t['value'])/1e18*PX['eth'][0]
            if t['to']==s: E[t['from']][0]+=v;E[t['from']][2]+=1
            if t['from']==s: E[t['to']][1]+=v;E[t['to']][3]+=1
    X=F[s];ow=[o for o in O[s]]
    D=sorted(((abs(E[a][0]-X[a][0])+abs(E[a][1]-X[a][1]),a) for a in set(E)|set(X)),reverse=True)[:3]
    si=[sum(E[a][0] for a in ow),sum(X[a][0] for a in ow),sum(E[a][1] for a in ow),sum(X[a][1] for a in ow)]
    print(s[2:10],'owners in ES/idx',*map(k,si[:2]),'out',*map(k,si[2:]),'| all in',k(sum(v[0] for v in E.values())),k(sum(v[0] for v in X.values())),'out',k(sum(v[1] for v in E.values())),k(sum(v[1] for v in X.values())),'| n',sum(v[2]+v[3] for v in E.values()),sum(x[2]+x[3] for x in X.values()),'| diff',[(a[2:10],k(d_),k(E[a][0]),k(X[a][0]),k(E[a][1]),k(X[a][1])) for d_,a in D if d_>2000],dict(miss))
