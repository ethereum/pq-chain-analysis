import json,urllib.request
def rr(m,p): return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v4',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'Content-Type':'application/json'}))).get('result')
J=json.load(open('/tmp/w14/sf/in.json'));P=json.load(open('/tmp/w14/sf/prices.json'))
X={'WLD':('0x163f8c2467924be0ae7b5347228cabf260318753','0x59a0f98345f54bab245a043488ece7fcecd7b596',246421056),'MORPHO':('0x58d97b57bb95320f9a05dc918aef65434969c2b2','0x6abfd6139c7c3cc270ee2ce132e309f59caaf6a2',107599485),'PEPE':('0x6982508145454ce325ddbe47a25d4ec3d2311933','0x593f9a120cd21ef38d4b0e761fa5385fc7d66c96',10958390)}
for sy,(t,s,u) in X.items():
    bal=lambda a:int(rr('eth_call',[{'to':t,'data':'0x70a08231'+a[2:].rjust(64,'0')},hex(26738500)]),16)
    b=bal(s);d=18;pr=u/(b/10**d);P[sy]=[t,d,pr];print(sy,b/10**d,pr)
    if s in J['S'] and not any(x[2]==sy for x in J['PL'][s]): J['PL'][s].append([t,u,sy]);J['S'][s]['usd']+=u
json.dump(J,open('/tmp/w14/sf/in.json','w'));json.dump(P,open('/tmp/w14/sf/prices.json','w'))
