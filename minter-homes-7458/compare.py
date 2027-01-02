# ETH_RPC_URL=<archive node> python3 compare.py : WCT's NttManager code against the verified one
import json,os,urllib.request
def code(a): return bytes.fromhex(json.load(urllib.request.urlopen(urllib.request.Request(os.environ['ETH_RPC_URL'],json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_getCode','params':[a,hex(26740000)]}).encode(),{'content-type':'application/json'})))['result'][2:])
v=code('0x2bbacb406d043d93997344f28a74a25069f3e9e3');x=code('0xaf6775d329b6fb20cb6df29ffe9e21ffbd34a7fd');r=[];print(len(v),len(x),'bytes')
for i in [i for i in range(min(len(v),len(x))) if v[i]!=x[i]]:
    if r and i-r[-1][1]<14: r[-1][1]=i
    else: r.append([i,i])
for p,q in r: print('from byte',p,':',v[p:q+1].hex(),'->',x[p:q+1].hex())
