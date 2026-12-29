import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from node import *
import collections
sys.path.insert(0,'/home/user/w6115/tools')
B=26732540;T=json.load(open('/home/user/w6115/tools/tokens.json'))['tokens'];ad={t['symbol']:t['address'] for t in T}
D={'USDT':6,'USDC':6,'WBTC':8,'cbBTC':8,'LBTC':8,'syrupUSDC':6,'syrupUSDT':6,'EURC':6,'PYUSD':6,'USDG':6}
F=json.load(open('/home/user/w6115/tools/tokens.json'))['feeds']
def feed(p): return int(rpc('eth_call',[{'to':F[p],'data':'0x'+sel('latestAnswer()')},hex(B)]),16)/1e8
E=feed('ETH / USD');W=feed('BTC / USD');print('ETH',E,'BTC',W)
wst=int(rpc('eth_call',[{'to':ad['wstETH'],'data':'0x'+sel('stEthPerToken()')},hex(B)]),16)/1e18
G=json.load(open('/tmp/w9/ag.json'))
c=[(M,sel('getEthBalance(address)')+'0'*24+s[2:]) if t=='ETH' else (ad[t],sel('balanceOf(address)')+'0'*24+s[2:]) for s,t,v in G]
b=multi(c,B);P=collections.Counter();un=collections.Counter()
for (s,t,v),x in zip(G,b):
    bal=int.from_bytes(x[1][:32],'big')/10**D.get(t,18);amt=min(sum(q[0] for q in v),bal)
    p=E if t in('ETH','WETH','stETH') else E*wst if t=='wstETH' else W if t in('WBTC','cbBTC','LBTC','tBTC') else 1 if t in('USDC','USDT','DAI','USDS','USDe','PYUSD','GHO','USDG','FRAX','LUSD','crvUSD','USDP','TUSD') else None
    if p is None: un[t]+=1;continue
    P[s]+=amt*p
print('safes',len(P),'total',round(sum(P.values())),'left out',dict(un));print(P.most_common(8))
