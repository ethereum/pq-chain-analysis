import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from graph import *
import collections,time,os
while not os.path.exists('/tmp/w9/relv.json'):time.sleep(5)
B=26733100;P=lambda a:'0'*24+a[2:]
T={'USDC':('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',6,1),'EURC':('0x1abaea1f7c830bd89acc67ec4af516284b1bc33c',6,1.1),'cbBTC':('0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf',8,49007),'USDS':('0xdc035d45d973e3ec169d2276ddab16f1e407384f',18,1),'sUSDS':('0xa3931d71877c0e7a3148cb7eb4463524fec27fbd',18,1.08),'stETH':('0xae7ab96520de3a18e5e111b5eaab095312d7fe84',18,1573.87),'crvUSD':('0xf939e0a03fb07f59a73314e73794be0e57ac1b4e',18,1),'frxUSD':('0xcacd6fd266af91b8aed52accc382b4e165586e29',18,1),'AUSD':('0x00000000efe302beaa2b3e6e1b18d08d69a9012a',6,1)}
A=sorted({o['a'] for o in json.load(open('/tmp/w9/tc.json'))});print(len(A),flush=True)
# 1. which addresses answer isValidSignature(bytes32,bytes) at all: the selector in the code or in the code a proxy runs is read later; here ask them
c=[];k=[]
for a in A:
    for n,(t,d,p) in T.items():c.append((t,sel('balanceOf(address)')+P(a)));k.append((a,n,d,p))
V=collections.defaultdict(dict)
for i in range(0,len(c),40000):
    for (a,n,d,p),x in zip(k[i:i+40000],multi(c[i:i+40000],B,1000)):
        v=int.from_bytes(x[1][:32],'big')/10**d if x[0] and x[1] else 0
        if v*p>=1000:V[a][n]=v*p
    print(i,len(V),flush=True)
json.dump(V,open('/tmp/w9/ivv.json','w'));print('done',len(V))
