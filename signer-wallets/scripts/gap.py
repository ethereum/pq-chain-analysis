import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from node import *
import collections,subprocess
B=26732540
EXP={'PQ-1','PQ-2','PQ-3','PQ-4','PQ-5','PQ-6','PQ-7','PQ-8','PQ-9','PQ-10','PQ-11','PQ-12','PQ-13','PQ-24','PQ-25','PQ-22'}
O=collections.defaultdict(list)
for o in json.load(open('/tmp/w9/tc.json')):O[o['a']].append(o)
done=set()
import glob
for b in('209-trusted-by','209-native-pool','209-wallets-1','209-wallets-2'):
    for f in subprocess.run(['git','-C','/home/user/w6115','diff','--name-only',f'origin/main...work/{b}'],capture_output=True,text=True).stdout.split():
        t=subprocess.run(['git','-C','/home/user/w6115','show',f'work/{b}:{f}'],capture_output=True,text=True).stdout;done.add(re.search(r'  address: "?\'?(0x\w+)',t).group(1).lower())
L=[a for a,v in O.items() if 'PQ-17' in {o['pt'] for o in v} and not {o['pt'] for o in v}&EXP and a not in done]
print('only PQ-17 of signature exposure',len(L),'done in PRs',len(done),flush=True)
# code: hash of code with 20-byte pushes blanked (immutables), through a helper that returns the code hash
T={'USDC':('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',6,1),'USDT':('0xdac17f958d2ee523a2206206994597c13d831ec7',6,1),'WETH':('0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2',18,1573.87),'DAI':('0x6b175474e89094c44da98b954eedeac495271d0f',18,1),'WBTC':('0x2260fac5e5542a773aa44fbcfedf7c193bc2c599',8,49007),'stETH':('0xae7ab96520de3a18e5e111b5eaab095312d7fe84',18,1573.87),'wstETH':('0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0',18,1950),'USDS':('0xdc035d45d973e3ec169d2276ddab16f1e407384f',18,1),'LINK':('0x514910771af9ca656af840dff83e8264ecf986ca',18,9)}
P=lambda a:'0'*24+a[2:]
c=[];k=[]
for a in L:
    c.append((M,sel('getEthBalance(address)')+P(a)));k.append((a,'ETH',18,1573.87))
    for n,(t,d,p) in T.items():c.append((t,sel('balanceOf(address)')+P(a)));k.append((a,n,d,p))
V=collections.defaultdict(dict);r=multi(c,B,1000);print('balances',flush=True)
for (a,n,d,p),x in zip(k,r):
    v=int.from_bytes(x[1][:32],'big')/10**d if x[0] and x[1] else 0
    if v*p>1:V[a][n]=v*p
json.dump({a:V.get(a,{}) for a in L},open('/tmp/w9/gapv.json','w'))
print('over 100k',sum(sum(V[a].values())>=1e5 for a in V))
