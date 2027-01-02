import json,sys,csv
sys.path[:0]=['../hold2'];from price import mc,sel,u,MC
S=json.load(open('safes.json'));O=json.load(open('own.json'));T=json.load(open('../hold2/searchT.json'));P={t:(x['px'],x['dec'],x['sym']) for t,x in T.items()}
for k,v in json.load(open('../sg/sf/prices.json')).items(): P.setdefault(v[0].lower(),(v[2],v[1],k))
pair={}
for a,d in O.items():
    for k in d:
        for c in d[k] or []: pair.setdefault((a,c.lower()),set()).add({'o':'owner event','r':'role event'}[k])
for r in csv.DictReader(open('/home/user/workspace/rmat/money-owners/named-by-contracts/hits.tsv'),delimiter='\t'):
    if r['getters']: pair.setdefault((r['safe'],r['contract']),set()).add('getter '+r['getters'])
C=sorted({c for _,c in pair}-set(P) | {c for _,c in pair});print(len(pair),'pairs',len(C),'contracts',flush=True)
q=[(c,sel(f)) for c in C for f in('owner()','totalAssets()','asset()')];R=mc(q,300);I={}
for i,c in enumerate(C):
    o,ta,as_=R[3*i:3*i+3];g=lambda x:'0x'+x[1][12:32].hex() if x[0] and len(x[1])==32 else None;I[c]=dict(owner=g(o),ta=u(ta),asset=g(as_))
eth=mc([(MC,sel('getEthBalance(address)')+bytes(12)+bytes.fromhex(c[2:])) for c in C],300)
TT=sorted(P,key=lambda t:-T.get(t,{}).get('v',1e7))[:260]
H={c:{} for c in C}
for n,t in enumerate(TT):
    for c,x in zip(C,mc([(t,sel('balanceOf(address)')+bytes(12)+bytes.fromhex(c[2:])) for c in C],800)):
        v=u(x)
        if v and v/10**P[t][1]*P[t][0]>1e4 and c!=t: H[c][P[t][2]]=round(v/10**P[t][1]*P[t][0])
    if n%40==0: print(n,flush=True)
out=[]
for c,e in zip(C,eth):
    i=I[c];ta=0
    if i['ta'] and i['asset'] in P: ta=i['ta']/10**P[i['asset']][1]*P[i['asset']][0]
    h=sum(H[c].values())+(u(e) or 0)/1e18*1539;out.append((max(ta,h),c,round(ta),round(h),i['owner'],i['asset'],sorted(H[c].items(),key=lambda z:-z[1])[:4]))
out.sort(reverse=True);json.dump(dict(out=out,pair=[[a,c,sorted(v)] for (a,c),v in pair.items()]),open('val.json','w'))
by={}
for (a,c),v in pair.items(): by.setdefault(c,[]).append((a,sorted(v)))
for x in out:
    if x[0]<1e6: break
    print(f'{x[0]:,.0f}',x[1],'ta',x[2],'held',x[3],'owner',x[4] and x[4][:10],x[6][:3],[(a[:10],v[0][:60]) for a,v in by[x[1]]][:3],flush=True)
print('DONE',flush=True)
