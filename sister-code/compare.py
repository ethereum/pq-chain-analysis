# ETH_RPC_URL=<archive node> python3 compare.py : runtime code of two unverified tellers against the verified LayerZeroTeller
import json,os,urllib.request
def code(a): return bytes.fromhex(json.load(urllib.request.urlopen(urllib.request.Request(os.environ['ETH_RPC_URL'],json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_getCode','params':[a,hex(26740000)]}).encode(),{'content-type':'application/json'})))['result'][2:])
V='0x3db2085378549c627ba5856db6f0c0d7bfdd8f23';v=code(V);print(V,'verified on Etherscan as LayerZeroTeller',len(v),'bytes; its constructor was given vault 0x15f3ee2f and accountant 0xf4a5555c')
for a in ('0xb8cbcb5082e38f78f32439818bfd8bb7770cad2e','0x1d43214f63ecdf8c3c0f9c22540cb158adab3ce8'):
    x=code(a);r=[]
    for i in [i for i in range(len(v)) if v[i]!=x[i]]:
        if r and i-r[-1][1]<12: r[-1][1]=i
        else: r.append([i,i])
    print(a,len(x),'bytes');[print('  from byte',p,':',v[p:q+1].hex(),'->',x[p:q+1].hex()) for p,q in r]
