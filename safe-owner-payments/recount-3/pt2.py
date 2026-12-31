# for each operator Safe: private money that reached an owner in the week before the owner paid the Safe, from accounts that meet no limb
from es import *
from fin2 import *
P=json.load(open('pt.json'));KC=json.load(open('kc.json'));TX=json.load(open('fund.json'));PX.setdefault('ae7ab965',(1533,18))
EV=collections.defaultdict(list)
for l in open('oin.txt'):
    p=l.split()
    if len(p)==5 and p[2] in PX: pr,d=PX[p[2]];EV['0x'+p[0],'0x'+p[1]].append((int(p[3]),float(p[4])/10**d*pr,p[2]))
OUT=json.load(open('pt2.json')) if os.path.exists('pt2.json') else {}
WK=50400
for s,L in P.items():
    if s in OUT: continue
    e=ev(s);ow=set(O[s])|e['acc']
    if not L: OUT[s]=dict(bad=[]);print(s[2:10],'clean');continue
    try:
        f=f'es/{s[2:10]}.json'
        if os.path.exists(f): d=json.load(open(f))
        else: d=dict(s=s,**{k_:allp(k_,s) for k_ in('tokentx','txlist','txlistinternal')});json.dump(d,open(f,'w'))
        pay=collections.defaultdict(list);back=collections.defaultdict(list)
        for t in d['tokentx']:
            c=t['contractAddress'][2:10]
            if c in PX:
                v=int(t['value'])/10**PX[c][1]*PX[c][0]
                if t['to']==s and t['from'] in ow: pay[t['from']].append((int(t['blockNumber']),v))
        for k_ in('txlist','txlistinternal'):
            for t in d[k_]:
                if t['to']==s and t['isError']=='0' and t['from'] in ow and t['value']!='0': pay[t['from']].append((int(t['blockNumber']),int(t['value'])/1e18*PX['eth'][0]))
        ran={}
        for t in d['txlist']:
            if t['to']==s and t['input'][:10]=='0x6a761202' and t['isError']=='0': ran[t['from']]=max(ran.get(t['from'],0),int(t['blockNumber']))
        bad=[];ok=[]
        for o in {x[2] for x in L}:
            if kind(o)!='c' and o not in TX: TX[o]=[[int(t['blockNumber']),t['hash'],t['from'],int(t['value'])] for t in q(module='account',action='txlist',address=o,startblock=0,endblock=26738500,page=1,offset=1000,sort='asc') if t['to']==o and t['value']!='0' and t['isError']=='0'];json.dump(TX,open('fund.json','w'))
        for x,p,o,n in L:
            r=max([ran.get(a,0) for a in ow] or [0]);fd=[t for t in TX.get(o,[]) if t[2]==p and t[0]<(ran.get(o) or 0)]
            # money that arrived within a week before a payment into the Safe, no more than that payment
            ins=sorted(EV[o,p]);pas=0;used=[0]*len(ins)
            for b,v in sorted(pay[o]):
                left=v
                for i,(bb,vv,t) in enumerate(ins):
                    if b-WK<=bb<=b and used[i]<vv and left>0: u=min(vv-used[i],left);used[i]+=u;left-=u;pas+=u
            if pas<1000: continue
            (ok if fd else bad).append((round(pas),p,o,n,KC[p][0],fd[0][0] if fd else 0))
        bad.sort(reverse=True);OUT[s]=dict(bad=bad,ok=ok,T=e['T'],paid=sum(v for y in pay.values() for _,v in y),ran={a:b for a,b in ran.items()})
        json.dump(OUT,open('pt2.json','w'))
        print(s[2:10],'T',round(e['T']/1e3),'BAD' if sum(b[0] for b in bad)>.01*e['T'] else 'fine',f"{sum(b[0] for b in bad)/e['T']:.1%}",[(p[2:10],round(x/1e3),'n%d'%n,'code%d'%z,o[2:8]) for x,p,o,n,z,_ in bad[:6]],'limb2',[(p[2:10],round(x/1e3)) for x,p,*_ in ok[:5]],'owner ran',[a[2:8] for a in ran if a in ow][:4],flush=True)
    except SystemExit as x: print(s,x,flush=True)
print('P2DONE')
