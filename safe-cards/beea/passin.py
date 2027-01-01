# passin.py ADDRESS…: what reached a tied payer from outside in the week before it paid the Safe
import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); import who as WW; from who import *
def go(a):
    R=J(f'{G}R/{a[2:10]}.json');d=lst(a);T=set(R['tied']);own=set(R['owners'])|set(R['former']);P=collections.defaultdict(list)
    for k in d:
        for z in d[k]:
            if z['to']==a and z['from'] in T and val(z)>1000 and z.get('isError')!='1': P[z['from']].append([int(z['blockNumber']),z.get('tokenSymbol','ETH')[:10],val(z),z['hash']])
    tot=sum(R['V'][p][0] for p in R['V']); print('==',a); R['pass']={}
    for p,L in P.items():
        if nonce(p)>20000: print(' busy',p);continue
        L.sort()
        try: D=lst(p)
        except SystemExit as e: print('  payer',p,'not read:',e);R['pass'][p]=dict(paid=sum(q[2] for q in L),passed=None);continue
        price({z['contractAddress'] for z in D['tok']});I_=[]
        for k in D:
            for z in D[k]:
                if z['to']==p and z['from'] not in T|{a,p} and z.get('isError','0')=='0' and val(z)>500: I_.append([int(z['blockNumber']),z['from'],val(z),z.get('tokenSymbol','ETH')[:10],z['hash']])
        got=collections.defaultdict(float);ps=0
        for b,s,v,h in L:
            o=0
            for i in sorted(I_,key=lambda q:-q[0]):
                if b-50400<=i[0]<=b and i[2]>0 and o<v:
                    c=code(i[1])
                    if i[1]!=H.Z and (c in(0,23) and nonce(i[1])<15000 or 40<c<300): t=min(i[2],v-o);i[2]-=t;o+=t;got[i[1]]+=t
            ps+=o
        S=sum(q[2] for q in L);R['pass'][p]=dict(paid=S,passed=ps,frm=got);print('  payer',p,'paid',round(S),'n',len(L),'passed',round(ps),[(q[:10],round(x),nonce(q)) for q,x in sorted(got.items(),key=lambda y:-y[1])[:5]],flush=True)
    W(f'{G}R/{a[2:10]}.json',R);W(CF,CODE);W(NF,NN);W(PF,PX)
for a in sys.argv[1:]: go(a.lower())
print('END')
