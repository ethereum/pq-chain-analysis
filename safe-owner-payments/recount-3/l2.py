from es import *
from an import *
import glob
D=json.load(open('l2.json')) if os.path.exists('l2.json') else {}
TX={}
if os.path.exists('fund.json'): TX=json.load(open('fund.json'))
sc=[]
for s in R:
    ot=sum(max(x[0]-x[1],0) for a,x in F[s].items() if a not in O[s] and kind(a)!='c' and int(a,16) and SW.get((s[2:],a[2:]),0)<max(1,x[2]))
    if ot>0.005*(N[s]['i']+ot): sc.append(s)
ids=set(open('an_ids.txt').read().split());sc.sort(key=lambda s:(s not in ids,s))
for n,s in enumerate(sc):
    if s in D: continue
    f=f'es/{s[2:10]}.json'
    try:
        T=json.load(open(f))['txlist'] if os.path.exists(f) else q(module='account',action='txlist',address=s,startblock=0,endblock=26738500,page=1,offset=1000,sort='asc')
        last={}
        for t in T:
            if t['to']==s and t['input'][:10]=='0x6a761202' and t['isError']=='0' and t['from'] in O[s]: last[t['from']]=(int(t['blockNumber']),t['hash'])
        pay={a for a,x in F[s].items() if a not in O[s] and kind(a)!='c' and int(a,16) and x[0]-x[1]>1}
        out=[]
        for o,(b,h) in last.items():
            if o not in TX: TX[o]=[[int(t['blockNumber']),t['hash'],t['from'],int(t['value'])] for t in q(module='account',action='txlist',address=o,startblock=0,endblock=26738500,page=1,offset=1000,sort='asc') if t['to']==o and t['value']!='0' and t['isError']=='0'];json.dump(TX,open('fund.json','w'))
            for bb,hh,fr,v in TX[o]:
                if fr in pay and bb<b: out.append([fr,o,bb,hh,v/1e18,b,h])
        D[s]=dict(runners=list(last),fund=out);json.dump(D,open('l2.json','w'))
        print(n,len(sc),s[2:10],len(last),sorted({(x[0][2:10],round(N[s] and F[s][x[0]][0]/1e3)) for x in out}),flush=True)
    except SystemExit as e: print(s,e,flush=True)
print('LDONE')
