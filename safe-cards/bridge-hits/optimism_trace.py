src=open('/tmp/brt.py').read().split("b=at(")[0].replace('https://base.gateway.tenderly.co','https://optimism.gateway.tenderly.co').replace('50000000,','100000000,');exec(src)
import subprocess
S='0x0c8c1cbdc5190613ebd485511d4e2812cfa45eecb79d845893331fedad5130a5';Z='0x'+'0'*24;T0='0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef';w='5c8c76f2e990f194462dc5f8a8c76ba16966ed42'
print(int(r('eth_blockNumber',[]),16))
for eb,am in((25854375,2000100000000),(25843967,169852269143),(26250173,496044680369)):
    ts=int(subprocess.run(['cast','block',str(eb),'-f','timestamp','--rpc-url','http://127.0.0.1:8546/s4338'],capture_output=True,text=True).stdout);b=at(ts);print('==',eb,ts,b,flush=True);hit=None
    for s in range(0,30000,5000):
        for l in r('eth_getLogs',[{'fromBlock':hex(b-s-4999),'toBlock':hex(b-s),'address':'0x28b5a0e9c621a5badaa536219b3a228c8168cf5d','topics':[S,None,Z+'b3fa262d0fb521cc93be83d87b322b8a23daf3f0']}]):
            if w in l['data'] and int(l['data'][2:66],16)==am: hit=l
        if hit: break
    if not hit: print('no burn');continue
    t=r('eth_getTransactionByHash',[hit['transactionHash']]);hb=int(hit['blockNumber'],16);print('burn',hb,t['hash'],'from',t['from'],'to',t['to'])
    for x in r('eth_getTransactionReceipt',[t['hash']])['logs']:
        if x['topics'][0]==T0 and len(x['topics'])==3: print('   ',x['address'],x['topics'][1][26:],x['topics'][2][26:],int(x['data'],16)/1e6)
    f=t['from']
    for s in range(hb-302400,hb,8999):
        for l in r('eth_getLogs',[{'fromBlock':hex(s),'toBlock':hex(min(s+8998,hb)),'topics':[T0,None,Z+f[2:]]}]):
            if len(l['topics'])==3 and int(l['data'],16)>5e9: print('  in',int(l['blockNumber'],16),l['address'],l['topics'][1][26:],int(l['data'],16),l['transactionHash'],flush=True)
