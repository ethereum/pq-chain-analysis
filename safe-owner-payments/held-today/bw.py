# validators' withdrawals to each tested wallet: no transfer list shows them
import sys,json,os;sys.path[:0]=['/tmp/w14/fl']
import es
F3=json.load(open('/tmp/w14/pay/fin3.json'));CS=json.load(open('/tmp/w14/cset.json'));F='/tmp/w14/pay/c_bw.json';R=json.load(open(F)) if os.path.exists(F) else {}
for n,o in F3.items():
    if o['w'] not in('mixed','operator'): continue
    a=CS[n]['a']
    if a in R: continue
    L=[];sb=0
    for _ in range(60):
        r=es.q(module='account',action='txsBeaconWithdrawal',address=a,startblock=sb,endblock=26738500,page=1,offset=1000,sort='asc')
        L+=[(int(z['blockNumber']),int(z['amount'])/1e9,z['withdrawalIndex']) for z in r]
        if len(r)<1000: break
        sb=int(r[-1]['blockNumber'])
    L=sorted({x[2]:x for x in L}.values());R[a]=[[b,q] for b,q,_ in L]
    if L: print(n[:30],len(L),round(sum(x[1] for x in L),2),'ETH',L[0][0],L[-1][0],flush=True)
    json.dump(R,open(F,'w'))
print('END')
