import sys,yaml;sys.path.insert(0,'/tmp/w8')
import act;from act import *
from eth_abi import encode
W=[c for c in open('/tmp/w8/g115').read().split() if 'wallets-fixed' in c]; n=0;z=0
import collections;C=collections.Counter()
for c in W:
    h=yaml.safe_load(open(f'/tmp/w8/g2/{c}.md').read().split('---',2)[1]); A=h['contract']['address']; B=hex(h['block'])
    b=int(rpc('eth_getBalance',[A,B])['result'],16); code=rpc('eth_getCode',[A,B])['result']; C[code]+=1
    if b: print(c,b/1e18)
    if int(next(x for x in h['checks'] if x['id']=='heir-key')['is'],16)==0: z+=1
print(len(C),C.most_common(2),'heir zero',z)
