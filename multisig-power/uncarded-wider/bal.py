# bal.py PAIRS OUT: what each (wallet, token) pair of PAIRS holds at block 26,740,000, with its ETH; also code check by eth_getCode is done later for those kept
import json,sys
from price import mc,sel,u,MC
H=json.load(open(sys.argv[1]));S=json.load(open('searchT.json'));L=[(a,t) for a in H for t in H[a]]
R=mc([(t,sel('balanceOf(address)')+bytes(12)+bytes.fromhex(a[2:])) for a,t in L],600)
E=mc([(MC,sel('getEthBalance(address)')+bytes(12)+bytes.fromhex(a[2:])) for a in H],1000)
O={a:dict(eth=(u(e) or 0)/1e18,tok={}) for a,e in zip(H,E)};bad=0
for (a,t),r in zip(L,R):
    v=u(r)
    if v is None: bad+=1;continue
    if v: O[a]['tok'][t]=v/10**S[t]['dec']
json.dump(O,open(sys.argv[2],'w'));print(len(L),'pairs, no answer',bad)
