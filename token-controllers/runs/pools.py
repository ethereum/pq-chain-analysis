# every Uniswap v2/v3/v4, Sushi, Pancake v3 and Curve pool of seven tokens against a large token, with liquidity at the block
import sys,json,time;sys.path.insert(0,'../sgb');from ext import es
from seven import *
N={'USD1':'0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d','USDY':'0x96f6ef951840721adbf46ac996b59e0235cb985c','rUSDY':'0xaf37c1167910ebc994e266949387d2c7c326b879','XLA':'0xa24c70209c857cb5a5a0ff0758a6f50000233d2f','STRK':'0xca14007eff0db1f8135f4c25b34de49ab0d42766','KITE':'0x118b70df4f06fa5678e7d543e6066e028c8ea0c0','U':'0xce24439f2d9c6a2289f741120fe202248b666666','USAT':'0x07041776f5007aca2a54844f50503a18a72a8b68'}
M={'0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':'USDC','0xdac17f958d2ee523a2206206994597c13d831ec7':'USDT','0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2':'WETH','0x0000000000000000000000000000000000000000':'ETH','0xda5e1988097297dcdc1f90d4dfe7909e847cbef6':'WLFI','0x2260fac5e5542a773aa44fbcfedf7c193bc2c599':'WBTC','0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf':'cbBTC','0xdc035d45d973e3ec169d2276ddab16f1e407384f':'USDS','0x6c3ea9036406852006290770bedfcaba0e23a0e8':'PYUSD','0x6b175474e89094c44da98b954eedeac495271d0f':'DAI','0xcacd6fd266af91b8aed52accc382b4e165586e29':'frxUSD','0x40d16fc0246ad3160ccc09b8d0d3a2cd28ae6c2f':'GHO','0xf939e0a03fb07f59a73314e73794be0e57ac1b4e':'crvUSD','0x4c9edd5852cd905f086c759e8383e09bff1e68b3':'USDe'}
PM='0x000000000004444c5dc75cb358380d2e3de08a90';SV='0x7ffe42c4a5deea5b0fec41c94c136cf115597227';CR='0xf98b45fa17de75fb1ad0e7afd971b0ca00e379fc'
def logs(**k):
  for i in range(8):
    r=es(1,module='logs',action='getLogs',fromBlock=12000000,toBlock=26740000,page=1,offset=1000,**k)
    if isinstance(r,list): return r
    if 'No rec' in str(r): return []
    time.sleep(1.5)
  print('FAIL',k);return []
O=[]
ONLY=sys.argv[1:]
for n,a in N.items():
  if ONLY and n not in ONLY: continue
  w='0x'+a[2:].rjust(64,'0');c=[]
  for t in('topic2','topic3'):
    for z in logs(address=PM,topic0='0xdd466e674ea557f56295e2d0218a125ea4b4f0f6f3307b95f85e6110838d6438',**{t:w}):
      T=z['topics'];d=z['data'][2:];t0,t1='0x'+T[2][26:],'0x'+T[3][26:];o=t1 if t0==a else t0
      if o in M: c.append(['4',T[1],t0,t1,int(d[:64],16),int(d[64:128],16)-(1<<256 if int(d[64:128],16)>>255 else 0),'0x'+d[152:192]])
  for f in('0x5c69bee701ef814a2b6a3edd4b1652cb9cc5aa6f','0xc0aee478e3658e2610c5f7a4a2e1777ce9e4f2ac','0x1f98431c8ad98523631ae4a59f267346ea31f984','0x0bfbcf9fa4f9c56b0f40a671ad40e0805a091865'):
    for t in('topic1','topic2'):
      for z in logs(address=f,**{t:w}):
        T=z['topics'];t0,t1='0x'+T[1][26:],'0x'+T[2][26:];o=t1 if t0==a else t0;v3=len(T)>3
        if o in M: c.append(['3' if v3 else '2','0x'+(z['data'][90:130] if v3 else z['data'][26:66]),t0,t1,int(T[3],16) if v3 else 0,0,''])
  L=mc([(SV,cd('getLiquidity(bytes32)',['bytes32'],[bytes.fromhex(x[1][2:])])) if x[0]=='4' else ((x[3] if x[2]==a else x[2]),cd('balanceOf(address)',['address'],[x[1]])) for x in c]) if c else []
  for x,l in zip(c,L):
    v=int.from_bytes(l[:32],'big') if l else 0
    if v: O.append([n]+x+[v]);print(n,x[0],x[1][:18],M.get(x[2],n),M.get(x[3],n),x[4],x[5],x[6][-8:],'liq' if x[0]=='4' else 'holds',v,flush=True)
  ms=list(M);R=mc([(CR,cd('find_pools_for_coins(address,address)',['address','address'],[a,m])) for m in ms if int(m,16)])
  for m,r in zip([m for m in ms if int(m,16)],R):
    if r:
      for p in decode(['address[]'],r)[0]: b=mc([(m,cd('balanceOf(address)',['address'],[p])),(a,cd('balanceOf(address)',['address'],[p]))]);O.append([n,'c',p,a,m,0,0,'',int.from_bytes(b[0],'big')]);print(n,'curve',p,M[m],int.from_bytes(b[0],'big'),int.from_bytes(b[1],'big'),flush=True)
json.dump(O,open('pools_' + '_'.join(ONLY) + '.json','w'))
