# univ.py: every token on Ethereum that a public list names: CoinGecko's list, Aave, Spark, Compound, Morpho vaults, Pendle, yield pools. Writes univ.json {address: {src, sym}}
import json,urllib.request,time
def get(u,data=None,h={}):
    for t in range(4):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u,data=json.dumps(data).encode() if data else None,headers={'User-Agent':'Mozilla/5.0','Content-Type':'application/json',**h}),timeout=90))
        except Exception as x: e=x;time.sleep(3)
    print('ERR',u[:90],e);return None
U={}
def add(a,s,y=''):
    a=(a or '').lower()
    if len(a)==42 and a.startswith('0x'): U.setdefault(a,{'src':[],'sym':y});s in U[a]['src'] or U[a]['src'].append(s)
for c in json.load(open('cglist.json')): add((c.get('platforms') or {}).get('ethereum'),'cg',c['symbol'])
print('cg',len(U))
# Morpho vaults v1 and v2
for name,q in(('vaults','query($s:Int!){vaults(first:1000,skip:$s,where:{chainId_in:[1]}){items{address symbol state{totalAssetsUsd}}}}'),('vaultV2s','query($s:Int!){vaultV2s(first:1000,skip:$s,where:{chainId_in:[1]}){items{address symbol totalAssetsUsd}}}')):
    s=0
    while 1:
        r=get('https://api.morpho.org/graphql',{'query':q,'variables':{'s':s}});I=((r or {}).get('data') or {}).get(name,{}).get('items') or []
        for x in I: add(x['address'],'morpho',x['symbol'])
        s+=1000;print(name,s,len(I),(r or {}).get('errors'))
        if len(I)<1000: break
# Pendle
for p in range(0,40):
    r=get(f'https://api-v2.pendle.finance/core/v1/1/assets/all' if p==0 else 'x') if p==0 else None
    if p==0 and r:
        for x in (r if isinstance(r,list) else r.get('assets',[])): add(x.get('address'),'pendle',x.get('symbol') or x.get('name',''))
    break
r=get('https://tokens.coingecko.com/ethereum/all.json')
for x in (r or {}).get('tokens',[]): add(x['address'],'cg',x['symbol'])
r=get('https://raw.githubusercontent.com/bgd-labs/aave-address-book/main/tokenlist.json')
for x in (r or {}).get('tokens',[]):
    if x['chainId']==1: add(x['address'],'aave',x['symbol'])
r=get('https://yields.llama.fi/pools');n=0
for x in (r or {}).get('data',[]):
    if x['chain']=='Ethereum':
        n+=1
        for a in [x.get('pool','').split('-')[0]]+(x.get('underlyingTokens') or []): add(a,'llama',x['symbol'])
print('llama pools',n);json.dump(U,open('univ.json','w'));print(len(U))
import collections;print(collections.Counter(s for v in U.values() for s in v['src']))
