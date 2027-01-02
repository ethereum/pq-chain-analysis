import json,urllib.request,time,sys
def r(u,m,p,n=4):
    e=None
    for k in range(n):
        try:
            q=urllib.request.Request(u,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json','user-agent':'curl/8'});j=json.load(urllib.request.urlopen(q,timeout=20))
            if 'error' in j: raise Exception(str(j['error'])[:160])
            return j['result']
        except Exception as x: e=x;time.sleep(1)
    raise e
C={'avax':'https://avalanche.gateway.tenderly.co','arb':'https://arbitrum.gateway.tenderly.co','poly':'https://polygon.gateway.tenderly.co','ftm':'https://fantom.gateway.tenderly.co','bnb':'https://bnb.gateway.tenderly.co','op':'https://optimism.gateway.tenderly.co','boba':'https://boba-ethereum.gateway.tenderly.co','avax2':'https://api.avax.network/ext/bc/C/rpc'}
w='0x'+'0'*24+'d7d870220a28d01f2fe914f06f0418c8bbe7b261'
T=[1642355827,1643129065,1643545839,1644251978,1674931751]
for n,u in C.items():
    try: L=int(r(u,'eth_blockNumber',[]),16);ts=lambda b:int(r(u,'eth_getBlockByNumber',[hex(b),False])['timestamp'],16);ts(1000)
    except Exception as e: print(n,'no',e,flush=True);continue
    for t in T:
        try:
            a,b=1,L
            while b-a>20:
                m=(a+b)//2
                if ts(m)<=t:a=m
                else:b=m
            z=a+20;step=900;span=max(100,int(3600*2/max(.2,(ts(a)-ts(a-500))/500)));f=0
            for s in range(z-span,z,step):
                for l in r(u,'eth_getLogs',[{'fromBlock':hex(s),'toBlock':hex(min(s+step-1,z)),'topics':[None,w]}]):
                    tx=r(u,'eth_getTransactionByHash',[l['transactionHash']]);f=1;print(n,t,l['address'],l['topics'][0][:10],tx['from'],tx['to'],l['transactionHash'],int(l['data'][66:130] or '0',16)/1e18,int(l['data'][130:194] or '0',16)/1e18,flush=True)
            if not f: print(n,t,'none',span,flush=True)
        except Exception as e: print(n,t,'err',e,flush=True)
