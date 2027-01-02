exec(open('red.py').read().split("T=[(1,")[0])
import collections
SEEN=set()
for a in ('0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39','0xec2af1c8b110a61fd9c3fa6a554a031ca9943926'):
    R=es(1,f'module=account&action=tokentx&contractaddress={a}&page=1&offset=999&sort=desc');D=collections.defaultdict(list)
    for x in R:
        if x['to']=='0x'+'0'*40 and re.search('redeem|withdraw|571d3dc7',(x.get('functionName') or '')+(x.get('methodId') or '')): D[(x.get('functionName') or x['methodId'])[:30]].append(x)
    for k,v in D.items():
        x=v[0];t=rpc('http://127.0.0.1:8546/s4338','eth_getTransactionByHash',[x['hash']])['result'];print(a[:8],k,len(v),'last',x['blockNumber'],x['hash'],'to',t['to'],'amount',int(x['value'])/1e18)
        for l in rpc('http://127.0.0.1:8546/s4338','eth_getTransactionReceipt',[x['hash']])['result']['logs']:
            if l['topics'][0].startswith('0xddf252ad') and len(l['topics'])==3: print('     ',l['address'],l['topics'][1][-40:][:8],'->',l['topics'][2][-40:][:8],int(l['data'],16))
        if t['to'] not in SEEN: SEEN.add(t['to']);src(1,t['to'])
