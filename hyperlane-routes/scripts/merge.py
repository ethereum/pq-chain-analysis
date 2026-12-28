import json,collections
O='/home/user/workspace/repo/.amp/in/orb-backup/'
BJ=json.load(open(O+'d6071/b.json')); B=BJ['B']; K=BJ['K']; K.update(json.load(open('k2.json'))); R={k.lower():v for k,v in json.load(open(O+'d5330m/hyp/routes_by_module.json')).items()}
F=json.load(open('newfund.json')); _,N=json.load(open('newroutes.json')); N={tuple(k):v for k,v in N}
CS=json.load(open('c2.json')); X={c['a'] for c in CS}
miss=set()
def sat(k,gone,d=0):
    t=N.get(k)
    if not t: return True
    if t[0]=='M':
        if t[1] not in K: miss.add(t[1]); return True
        th,vs=K[t[1]]; return len([v for v in vs if v.lower() not in gone])>=th
    if t[0]=='R': return sat((t[2][0],k[1],k[2]),gone)
    if t[0]=='A': return sum(sat((z,k[1],k[2]),gone) for z in t[2])>=t[3]
    return True
SETTABLE={'0xc7e0ace846c312f3608e0e79acab817fc6d82eb4','0x501b17e588e2acd2ea375b70822840c3cb9f0b82','0xb66d56a6af8719f37474d873124222ef20cf43bb'}
add=collections.Counter()
for x in F:
    a=x['a']; money=bool(x['sw'])
    for m,h in x['hit'].items():
        gone={v.lower() for v in K[m][1]}
        L=[[d,f,sat((x['root'],d,f),gone)] for d,f in h]
        if a in B.get(m,{}): continue
        if a in {r['route'].lower() for r in R.get(m,{'routes':[]})['routes']}: continue
        B.setdefault(m,{})[a]=L; R.setdefault(m,{'routes':[]})
        coin=x['sym'] and x['sw']=='noowner'
        how='set' if x['sw']=='set' or a in SETTABLE else 'none'
        R[m]['routes'].append(dict(route=a,name=x['sym'] or None,owner=('0xc9227e195cfa9a474108f37053d3015e3039d68c' if a in SETTABLE else x['own'] if x['sw']=='set' else None),how=how,party=None,releases_usd=0,unpriced=([x['sym']] if money else []),eco=False,old_renzo=False,new=True)); add[m]+=1
json.dump({'B':B,'K':K},open('b3.json','w')); json.dump(R,open('r3.json','w'))
print('missing validators',len(miss),sorted(miss)[:5])
for c in CS:
    m=c['a']; rr={x['route'].lower():x for x in R.get(m,{'routes':[]})['routes']}; b=B.get(m,{})
    fund=lambda x:(x['releases_usd'] or 0)>0 or [u for u in x['unpriced'] if u!='not read']
    blk=[a for a,x in rr.items() if fund(x) and a in b and any(not s for _,_,s in b[a])]
    h=collections.Counter(rr[a]['how'] for a in blk); old=c.get('blk') or 0; c['blk']=len(blk); c['n3']=len(rr); c['bh']=dict(h); c['inR']=c.get('inR') or bool(rr)
    if len(blk)!=old or h['none']: print(m[:10],'blk',old,'->',len(blk),dict(h),'routes',len(rr))
json.dump(CS,open('c3.json','w')); print('with money',sum(1 for c in CS if c['blk']),'with routes',sum(1 for c in CS if c['n3']))
