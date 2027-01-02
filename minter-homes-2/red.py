import json,urllib.request,os,re,time
from home import rpc
def es(chain,q):
    for i in range(4):
        r=json.load(urllib.request.urlopen(urllib.request.Request(f'https://api.etherscan.io/v2/api?chainid={chain}&apikey='+os.environ['ETHERSCAN_API_KEY']+'&'+q,headers={'User-Agent':'x'}),timeout=40));time.sleep(.5)
        if isinstance(r.get('result'),list): return r['result']
        time.sleep(1)
    return r
def src(chain,a,d=0):
    r=es(chain,f'module=contract&action=getsourcecode&address={a}')
    if not isinstance(r,list): print('   no source',chain,a,str(r)[:100]);return
    r=r[0];s=r['SourceCode'];print('  '*d,chain,a,r['ContractName'],r.get('Implementation'))
    s=s[1:-1] if s.startswith('{{') else s
    try: j=json.loads(s)['sources']
    except Exception: j={'x':{'content':s}}
    for k,v in j.items():
        if re.search('openzeppelin|layerzero|devtools|solady|solmate',k): continue
        for m in re.finditer(r'function (\w*(redeem|withdraw|mint|burn|exchange|claim|convert)\w*)\s*\([^)]*\)[^{;]*\{',v['content'],re.I): print('  '*d,'    ',k.split('/')[-1],' '.join(m[0].split())[:170])
    if r.get('Implementation') and d<1: src(chain,r['Implementation'],d+1)
T=[(1,'0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39'),(1,'0x012eade4c69d81e7064fc5766c5b86dd954c96ea'),(1,'0xec2af1c8b110a61fd9c3fa6a554a031ca9943926'),(4326,'0xfafddbb3fc7688494971a79cc65dca3ef82079e7'),(8453,'0xd88611a629265c9af294ffdd2e7fa4546612273e'),(8453,'0x50ce4129ca261ccde4eb100c170843c2936bc11b'),(1,'0xd88611a629265c9af294ffdd2e7fa4546612273e')]
for c,a in T: src(c,a)
for c,a in ((1,'0xfc87753df5ef5c368b5fba8d4c5043b77e8c5b39'),(1,'0xec2af1c8b110a61fd9c3fa6a554a031ca9943926'),(4326,'0xfafddbb3fc7688494971a79cc65dca3ef82079e7')):
    R=es(c,f'module=account&action=tokentx&contractaddress={a}&page=1&offset=999&sort=desc')
    if not isinstance(R,list): print(c,a,str(R)[:120]);continue
    import collections;F=collections.Counter()
    for x in R:
        if x['to']=='0x'+'0'*40: F[('burn by',x['from'],x['functionName'][:40] if x.get('functionName') else x.get('methodId'))]+=1
    print(c,a,len(R),F.most_common(8))
