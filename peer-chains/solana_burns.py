# What Pangea's Solana bridge does with a coin: every LayerZero message of its address that carries an amount (338 hex characters of payload),
# the sends' own transactions and the arrivals' transactions, with each SPL mint, burn, and transfer of the coin.
import json,time,urllib.request,urllib.parse
A='73FxfL4gYMYnWXPvmdi9ARL95qxDq8pdR3Yv8kNiShP2'
def rpc(h):
    for t in range(8):
        try: return json.load(urllib.request.urlopen(urllib.request.Request('https://api.mainnet-beta.solana.com',json.dumps({'jsonrpc':'2.0','id':1,'method':'getTransaction','params':[h,{'encoding':'jsonParsed','maxSupportedTransactionVersion':1}]}).encode(),{'Content-Type':'application/json','User-Agent':'x'}),timeout=30))['result']
        except Exception: time.sleep(5)
M=[];tok=''
while 1:
    try: d=json.load(urllib.request.urlopen(urllib.request.Request(f'https://scan.layerzero-api.com/v1/messages/oapp/30168/{A}?limit=100'+(f'&nextToken={urllib.parse.quote(tok)}' if tok else ''),headers={'User-Agent':'curl/8'}),timeout=40))
    except Exception: break
    M+=d['data'];tok=d.get('nextToken')
    if not tok: break
M=[m for m in M if len(m['source']['tx'].get('payload') or '')==338];n={'burn':0,'mint':0,'other':0}
for m in M:
    out=m['pathway']['srcEid']==30168;h=(m['source'] if out else m['destination'])['tx'].get('txHash') if out or m['status']['name']=='DELIVERED' else None
    if not h: print('in' if not out else 'out',m['pathway']['srcEid'],m['pathway']['dstEid'],m['source']['tx']['txHash'],m['status']['name'],flush=True);continue
    r=rpc(h);time.sleep(.9)
    if not r: n['unread']=n.get('unread',0)+1;print('unread',h,flush=True);continue
    k=[(i['parsed']['type'],i['parsed']['info'].get('mint'),i['parsed']['info'].get('amount') or i['parsed']['info'].get('tokenAmount',{}).get('amount'),i['parsed']['info'].get('destination')) for i in r['transaction']['message']['instructions']+[i for g in r['meta']['innerInstructions'] for i in g['instructions']] if isinstance(i.get('parsed'),dict) and i.get('program','').startswith('spl-token')]
    b=[x for x in k if x[0].startswith(('burn','mintTo'))];n['burn' if any(x[0].startswith('burn') for x in b) else 'mint' if b else 'other']+=1
    print('out' if out else 'in',m['pathway']['srcEid'],m['pathway']['dstEid'],h,r['slot'],'; '.join(f'{x[0]} {x[2]} of {x[1]}' for x in b) or k,flush=True)
print(n,'DONE')
