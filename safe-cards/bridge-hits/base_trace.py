import json,urllib.request,time
U='https://base.gateway.tenderly.co'
def r(m,p):
    for k in range(6):
        try:
            q=urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json','user-agent':'curl/8'});j=json.load(urllib.request.urlopen(q,timeout=30))
            if 'error' in j: raise Exception(j['error'])
            return j['result']
        except Exception as e: err=e;time.sleep(2)
    raise err
def at(ts):
    a,b=50000000,int(r('eth_blockNumber',[]),16)
    while b-a>1:
        m=(a+b)//2
        if int(r('eth_getBlockByNumber',[hex(m),False])['timestamp'],16)<=ts:a=m
        else:b=m
    return a
b=at(1796558255);print(b)
S='0x0c8c1cbdc5190613ebd485511d4e2812cfa45eecb79d845893331fedad5130a5'
for s in range(0,0,5000):
    for l in r('eth_getLogs',[{'fromBlock':hex(b-s-5000),'toBlock':hex(b-s),'address':'0x28b5a0e9c621a5badaa536219b3a228c8168cf5d','topics':[S,None,'0x'+'0'*24+'b3fa262d0fb521cc93be83d87b322b8a23daf3f0']}]):
        if '728ac133' in l['data']:
            t=r('eth_getTransactionByHash',[l['transactionHash']]);print(l['transactionHash'],int(l['blockNumber'],16),t['from'],t['to'],l['data'][:66])
            for x in r('eth_getTransactionReceipt',[l['transactionHash']])['logs']:
                if x['topics'][0].startswith('0xddf252ad'):print('  ',x['address'],x['topics'][1][26:],x['topics'][2][26:],int(x['data'],16))
b0=at(1796558255-7*86400)
for who in ['728ac133a5c9250a61f7b27abbe7a823e786ff66']:
    for s in range(b0,b,9999):
        for l in r('eth_getLogs',[{'fromBlock':hex(s),'toBlock':hex(min(s+9998,b)),'topics':['0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef',None,'0x'+'0'*24+who]}]):
            if len(l['topics'])==3:print('in',int(l['blockNumber'],16),l['address'],l['topics'][1][26:],int(l['data'],16),l['transactionHash'])
