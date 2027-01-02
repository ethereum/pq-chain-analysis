from m2lib import *
import sys
for a in sys.argv[1:]:
    print("##",a[:10],"ETH",int(rpc("eth_getBalance",a,hex(N)),16)/1e18)
    T={}
    for t in es(module="account",action="tokentx",address=a,startblock=0,endblock=N,page=1,offset=1000,sort="desc"): T[t["contractAddress"]]=(t["tokenSymbol"],int(t["tokenDecimal"]))
    for t,(s,d) in T.items():
        b=iv(one(t,"balanceOf(address)",a))
        if isinstance(b,int) and b: print("  ",t[:10],s,b/10**d)
