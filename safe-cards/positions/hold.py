# everything a Safe holds: every token it ever received, balances at the block, priced on chain, by DefiLlama, or through its vault
import sys,json,os,time,urllib.request;sys.path.insert(0,'/tmp/w14/fl')
from es import q
from lib import *
S=json.load(open('S.json'));F='tok.json';T=json.load(open(F)) if os.path.exists(F) else {}
for a in S:
    if a in T: continue
    t={};sb=0
    for _ in range(12):
        r=q(module='account',action='tokentx',address=a,startblock=sb,endblock=26738500,page=1,offset=1000,sort='asc')
        for x in r: t[x['contractAddress'].lower()]=[x['tokenSymbol'],int(x['tokenDecimal'] or 0)]
        if len(r)<1000: break
        sb=max(int(r[-1]['blockNumber']),sb+1)
    T[a]=t;json.dump(T,open(F,'w'));print(a[:10],len(t),flush=True)
PJ=json.load(open('/tmp/w14/sf/prices.json'));PR={v[0].lower():v[2] for v in PJ.values()};ETH=PJ['WETH'][2];AK=json.load(open('/tmp/w10/atok.json'));PR.update({x['a']:x['p'] for x in AK})
BASE={v[0].lower() for v in PJ.values()}|{x['a'] for x in AK};BASE.discard('0x000000000000000000000000000000000000dead')
al={a:[x for x in dict.fromkeys(list(T[a])+list(BASE))] for a in S};Q=[(a,t) for a in S for t in al[a]];b=mc([(t,cd('balanceOf(address)',['address'],[a])) for a,t in Q],400);H={}
for (a,t),x in zip(Q,b):
    if I(x): H.setdefault(a,{})[t]=I(x)
eb=mc([(MC,cd('getEthBalance(address)',['address'],[s])) for s in S])
U=sorted({t for h in H.values() for t in h});dec=dict(zip(U,mc([(t,sel('decimals()')) for t in U])));sy=dict(zip(U,mc([(t,sel('symbol()')) for t in U])));ass=dict(zip(U,mc([(t,sel('asset()')) for t in U])));cv=dict(zip(U,mc([(t,cd('convertToAssets(uint256)',['uint256'],[10**(I(dec[t]) if I(dec[t])<40 else 18)])) for t in U])))
need=[t for t in set(U)|{AD(x) for x in ass.values() if x and AD(x)} if t not in PR];LL={}
for i in range(0,len(need),60):
    for k in range(4):
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request('https://coins.llama.fi/prices/historical/1798577879/'+','.join('ethereum:'+t for t in need[i:i+60])+'?searchWidth=12h',headers={'User-Agent':'curl/8'}),timeout=60))['coins'];break
        except Exception as e: r={};time.sleep(3)
    LL.update({k[9:]:v['price'] for k,v in r.items() if v.get('confidence',1)>=.8})
def pr(t,d=0):
    if t in PR: return PR[t]
    x=ass.get(t)
    if x and AD(x) and I(cv.get(t)) and d<3:
        u=AD(x);p=pr(u,d+1);ud=I(mc([(u,sel('decimals()'))])[0])
        if p: return p*I(cv[t])/10**ud
    return LL.get(t)
O={}
for a,e in zip(S,eb):
    r=[(round(I(e)/1e18*ETH),'ETH','ETH',I(e),18)] if I(e) else []
    un=[]
    for t,v in H.get(a,{}).items():
        d=I(dec[t]);p=pr(t)
        if p: r.append((round(v/10**d*p),ST(sy[t]) if sy[t] else t[:10],t,v,d))
        else: un.append((ST(sy[t]) if sy[t] else '?',t,v/10**d if d<40 else v))
    O[a]=dict(h=sorted(r,key=lambda x:-x[0]),un=un)
json.dump(O,open('hold.json','w'))
for a in S: print(a[:10],[(x[1],x[0]) for x in O[a]['h'][:8] if x[0]>5000],'UN',[(x[0][:12],f'{x[2]:,.0f}') for x in O[a]['un'][:0]])
print('HDONE')
