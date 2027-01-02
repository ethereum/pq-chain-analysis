import time
src=open('/tmp/syn.py').read().split("C={'avax'")[0].replace('range(n)','range(14)').replace('time.sleep(1)','time.sleep(15)');exec(src)
u='https://ronin-mainnet.gateway.tatum.io';w='0xd7d870220a28d01f2fe914f06f0418c8bbe7b261';C={}
def N(b):
    if b not in C: C[b]=int(r(u,'eth_getTransactionCount',[w,hex(b)]),16);time.sleep(3)
    return C[b]
def blk(a,b):
    if N(a)==N(b): return
    if b-a==1:
        B=r(u,'eth_getBlockByNumber',[hex(b),True]);time.sleep(3)
        for t in B['transactions']:
            if t['from']==w: print(b,int(B['timestamp'],16),t['to'],t['input'][:266],t['hash'],flush=True)
        return
    m=(a+b)//2;blk(a,m);blk(m,b)
p=9179150 # 1639120400
for t in (1639120400,1642529576,1643457200):
    e=p+(t-1639120400)//3+3000;s=e-3000-58000;print('window',t,s,e,N(s),N(e),flush=True);blk(s,e)
