from node import *
import re
U='0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
L=re.findall(r'`(0x[0-9a-f]{40})` \|',open('/tmp/w9/pools.md').read())
bal=lambda a,b:int(rpc('eth_call',[{'to':U,'data':'0x70a08231'+a[2:].zfill(64)},hex(b)]),16)
for a in L[8:10]:
    lo,hi=26296000,26296400
    if bal(a,lo) or not bal(a,hi): lo,hi=25000000,26438999
    if bal(a,lo): print(a,'before',lo);continue
    while hi-lo>1:
        m=(lo+hi)//2
        if bal(a,m): hi=m
        else: lo=m
    r=rpc('eth_getLogs',[{'address':U,'fromBlock':hex(hi),'toBlock':hex(hi),'topics':['0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef',None,'0x'+a[2:].zfill(64)]}])
    s1=rpc('eth_getStorageAt',[a,'0x1',hex(26733000)])
    print(a,hi,[(x['topics'][1][26:],int(x['data'],16)/1e18,x['transactionHash']) for x in r],'raised',int(s1,16),flush=True)
