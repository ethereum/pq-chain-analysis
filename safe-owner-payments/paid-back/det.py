import json,collections,glob,re
PX=json.load(open('/tmp/w14/pay/c_px.json'));PX.update({k:v for k,v in json.load(open('/tmp/w14/pay/b/c_px.json')).items() if v});E=1533.7177
O={}
for p in('/tmp/w14/pay/b/out.json','/tmp/w14/pay/out.json'): O.update(json.load(open(p)))
C=json.load(open('/tmp/w14/cset.json'))
for x in '67959227 b8981d01 dab45322 e15e8dd9 0621728d abf2a7d9 13134b8d 27f0e8be db34fbb4'.split():
    n=[k for k in O if x in k and '-owner-ecdsa' in k][0];o=O[n];a=C[n]['a'];d=json.load(open(f'/tmp/w14/pay/{a}.json'))
    P={p for p in {t['from'] for t in d['tok']+d['int']+d['tx']}|{t['to'] for t in d['tok']+d['int']+d['tx']} if p[:10] in o['named'] or p in o['named']}
    print('##',n,o['st'],o['w'])
    for p in P:
        I=collections.Counter();U=collections.Counter()
        for t in d['tok']:
            v=int(t['value'])/10**int(t['tokenDecimal'] or 0)*PX.get(t['contractAddress'],0)
            if t['from']==p and t['to']==a: I[t['tokenSymbol'][:10]]+=v
            if t['to']==p and t['from']==a: U[t['tokenSymbol'][:10]]+=v
        for t in d['int']+d['tx']:
            if t.get('isError')=='1': continue
            v=int(t['value'])/1e18*E
            if t['from']==p and t['to']==a: I['ETH']+=v
            if t['to']==p and t['from']==a: U['ETH']+=v
        if sum(I.values())+sum(U.values())>20000: print('  ',p[:10],o['named'][p][2],'IN',round(sum(I.values())/1e3),{k:round(v/1e3) for k,v in I.most_common(7)},'OUT',round(sum(U.values())/1e3),{k:round(v/1e3) for k,v in U.most_common(9)})
