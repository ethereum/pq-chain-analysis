import json,urllib.request,time
def g(u):
    for i in range(3):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u,headers={'user-agent':'Mozilla/5.0'}),timeout=20))
        except Exception as e: er=e;time.sleep(3)
    return {'err':str(er)}
for q in ('peaq','WPEAQ','gensyn','WSEI'):
    r=g('https://api.dexscreener.com/latest/dex/search?q='+q).get('pairs') or []
    d={}
    for p in r:
        for s in ('baseToken','quoteToken'):
            t=p[s]
            if q.lower().strip('w') in (t['symbol']+t['name']).lower(): d.setdefault((p['chainId'],t['symbol'],t['address']),[0,0,p.get('priceUsd')]);x=d[(p['chainId'],t['symbol'],t['address'])];x[0]+=(p.get('liquidity') or {}).get('usd',0) or 0;x[1]+=(p.get('volume')or{}).get('h24',0) or 0
    print(q,sorted(d.items(),key=lambda z:-z[1][0])[:7])
for n in ('peaq','gensyn','sei-evm','sei-network'):
    r=g(f'https://api.geckoterminal.com/api/v2/networks/{n}/pools?page=1');print(n,r.get('err') or [(p['attributes']['name'],round(float(p['attributes']['reserve_in_usd'])),round(float(p['attributes']['volume_usd']['h24']))) for p in r['data'][:10]])
for q in ('gensyn','peaq'):
    r=g(f'https://api.geckoterminal.com/api/v2/search/pools?query={q}');print('search',q,r.get('err') or [(p['id'][:20],p['attributes']['name'],round(float(p['attributes']['reserve_in_usd']))) for p in r['data'][:10]])
