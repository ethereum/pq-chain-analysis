# round.py ADDRESS…: owner payments that only bring back what the Safe had sent a tied account within the week before (a swap or a move by way of the owner)
import sys,os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__))); from who import *
for a in sys.argv[1:]:
    a=a.lower();R=J(f'{G}R/{a[2:10]}.json')
    if max(R[m]['sh'] for m in('prop','lifo','own'))<=.01: continue
    d=lst(a);T=set(R['tied']);E=[]
    price({z['contractAddress'] for z in d['tok']})
    for k in d:
        for z in d[k]:
            if z.get('isError','0')=='0' and val(z)>1000:
                if z['from'] in T and z['to']==a: E.append((int(z['blockNumber']),1,val(z),z['from'],z.get('tokenSymbol','ETH')[:10]))
                elif z['to'] in T and z['from']==a: E.append((int(z['blockNumber']),0,val(z),z['to'],z.get('tokenSymbol','ETH')[:10]))
    E.sort();O=[];tot=back=0;ex=[]
    for b,i,v,p,s in E:
        if not i: O.append([b,v,s]);continue
        tot+=v;r=0
        for o in reversed(O):
            if b-o[0]<=50400 and o[1]>0 and r<v: t=min(o[1],v-r);o[1]-=t;r+=t
        back+=r
        if r>1000: ex.append((b,s,round(v),round(r)))
    print('==',a,'sh',[round(R[m]['sh'],2) for m in('prop','lifo','own')],'paid',round(tot),'brought back',round(back),f'{back/tot if tot else 0:.0%}',ex[-4:],flush=True)
print('END')
