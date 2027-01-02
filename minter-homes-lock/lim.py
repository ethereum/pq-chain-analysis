from home10 import *
for w in ('fxrpoft-ce6170ea-dvn-mint','bridgedfp-d34a99bc-dvn-mint'):
    n,u,h=H[w];b=rpc(u,'eth_blockNumber',[])['result']
    c=lambda to,d,fr=None:rpc(u,'eth_call',[dict(to=to,data=d,**({'from':fr} if fr else {})),b])
    ad=lambda r:'0x'+r['result'][-40:]
    ep=ad(c(h,cd('endpoint()')));t=ad(c(h,cd('token()')));bal=int(c(t,cd('balanceOf(address)',h))['result'],16)
    dec=int(c(t,cd('decimals()'))['result'],16);sd=int(c(h,cd('sharedDecimals()'))['result'],16);cap=bal//10**(dec-sd)
    f=lambda x:c(h,cd('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(30101,bytes.fromhex(A[w][2:].rjust(64,'0')),10**6),b'\1'*32,bytes.fromhex(X[2:].rjust(64,'0'))+x.to_bytes(8,'big'),X,b''),ep)
    lo,hi=0,cap
    r=f(1);print(w,'one unit',str(r)[:200])
    if 'result' not in r: continue
    while hi-lo>max(1,cap//10**5):
        m=(lo+hi)//2
        r=f(m)
        if 'result' in r: lo=m
        else: hi=m
        time.sleep(.3)
    print('block',int(b,16),'pays up to',lo/10**sd,'of',cap/10**sd)
    for s in ('paused()','owner()','rateLimits(uint32)','inboundRateLimits(uint32)','getAmountCanBeReceived(uint32)','getAmountCanBeSent(uint32)'):
        r=c(h,cd(s,30101) if 'uint32' in s else cd(s));print(s,str(r.get('result') or r.get('error'))[:330])
