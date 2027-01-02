# every payout that share2 set aside for the flagged cards: payer, block, amount, contract, tx, card
import bridge as BR;from bridge import *;from bridge import lst,inn,wlist,nonce,rr,full
ONLY=sys.argv[1:];B_={l.split('\t')[3].strip()[:-3]:l.rstrip('\n').split('\t') for l in open('bridge.txt')};O=json.load(open('inflow.json')) if os.path.exists('inflow.json') else {}
for n in B_:
    if not any(k in n for k in ONLY) or n in O: continue
    u,a,w,_=B_[n];f=f'{G}R/{a[2:10]}.json'
    if os.path.exists(f): R=J(f)
    else: r=F3[n]['r'];R=dict(tied=sorted(full(a,set(r['tied'])|set(OWN[a])|set(FOR.get(a,{})))))
    d=lst(a);T={x for x in R['tied'] if len(x)==42};T-={p for p in T if nonce(p)>20000};price({z['contractAddress'] for z in d['tok']});P=collections.defaultdict(list)
    for k in d:
        for z in d[k]:
            if z['to']==a and z['from'] in T and z['from']!=a and val(z)>500 and z.get('isError','0')=='0': P[z['from']].append([int(z['blockNumber']),val(z)])
    o=[]
    for p,L in P.items():
        if p=='0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43' or nonce(p)>20000 or code(p)>300: continue
        I_=inn(p,a,T,0,[q[0] for q in L])
        for i in I_:
            if any(b-50400<=i[0]<=b for b,v in L) and i[1]>2000: o.append([p]+i)
    O[n]=sorted(o,key=lambda q:-q[2]);json.dump(O,open('inflow.json','w'));print(n,len(o),round(sum(x[2] for x in o)),flush=True)
