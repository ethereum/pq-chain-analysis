import json,urllib.request,os,sys,time
import re
def web(u,d=None):
  for i in range(3):
    try: return json.load(urllib.request.urlopen(urllib.request.Request(u,d and json.dumps(d).encode(),{'user-agent':'Mozilla/5.0','content-type':'application/json'}),timeout=30))
    except Exception as e: er=str(e)[:90];time.sleep(1)
  return {'err':er}
def dln(h):
  r=web(f'https://stats-api.dln.trade/api/Transaction/{h}/orderIds');o=[]
  for i in (r.get('orderIds') or []):
    i=i.get('stringValue',i) if isinstance(i,dict) else i
    x=web(f'https://stats-api.dln.trade/api/Orders/{i}');
    o.append({k:(x.get(k) or {}).get('stringValue') if isinstance(x.get(k),dict) else x.get(k) for k in('makerSrc','receiverDst')}|{'chain':(x.get('giveOfferWithMetadata') or {}).get('chainId'),'amt':((x.get('giveOfferWithMetadata') or {}).get('metadata') or {}).get('symbol'),'src':((x.get('createdSrcEventMetadata') or {}).get('transactionHash') or {}).get('stringValue'),'ini':((x.get('createdSrcEventMetadata') or {}).get('initiator') or {}).get('stringValue')})
  return o or str(r)[:200]
def relay(h):
  r=web('https://api.relay.link/requests/v2?hash='+h);o=[]
  for x in r.get('requests',[]): o.append((x.get('user'),x.get('recipient'),[(t.get('chainId'),t.get('hash'),(t.get('data') or {}).get('from')) for t in x['data'].get('inTxs',[])]))
  return o or str(r)[:200]
def es(c,**k):
  from urllib.parse import urlencode
  K=next((v for n,v in os.environ.items() if 'ETHERSCAN' in n.upper() and v and not v.startswith('http')),'');time.sleep(.4)
  c=int(c);alt={8453:'https://base.blockscout.com/api?',43114:'https://api.routescan.io/v2/network/mainnet/evm/43114/etherscan/api?',56:'https://api.routescan.io/v2/network/mainnet/evm/56/etherscan/api?',10:'https://optimism.blockscout.com/api?'}.get(c)
  if alt:
    r=web(alt+urlencode(k));z=r.get('result',r);return z.get('blockNumber',z) if isinstance(z,dict) else z
  return web('https://api.etherscan.io/v2/api?'+urlencode({'chainid':c,'apikey':K,**k})).get('result')
