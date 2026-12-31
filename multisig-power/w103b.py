import json,collections,re
from run2 import rpc,B
R=json.load(open('w103.json')); A={r['address'] for r in R}; h=collections.defaultdict(set)
for l in open('/tmp/gz/hits.txt'):
    a,f=l.split(); 
    if a in A and f.startswith('review/'): h[a].add(f.split('/')[-1])
print('review data',{k:sorted(v) for k,v in h.items()}); G=[r for r in R if r['kind']!='Safe']; print([(r['address'],r['usd'],r['threshold'],len(r['owners'])) for r in G]); print('sum',sum(r['usd'] for r in R)/1e6,'safe singletons',collections.Counter(r['library'][0][0] if r['library'] else None for r in R))
for r in R:
    r['review_data']=sorted(h[r['address']]); r['named_on_other_cards']=r.pop('named'); [r.pop(k) for k in('copies','review','pr','dead')]; r['library']=[dict(address=x,bytes=n) for x,n in r['library'][:1]]
json.dump(dict(block=26740000,main='see README',wallets=R),open('uncarded-wallets.json','w'),indent=1)
open('uncarded-wallets.tsv','w').write('usd\taddress\tkind\tthreshold\towners\tmain_token\tamount_usd\tlibrary\towner_addresses\n'+'\n'.join('\t'.join(map(str,[r['usd'],r['address'],r['kind'],r['threshold'],len(r['owners']),r['holds'][0][0],r['holds'][0][1],r['library'][0]['address'] if r['library'] else '',','.join(r['owners'])])) for r in R)+'\n')
C=json.load(open('cats.json'))['none']; IM={**json.load(open('../downers/im0.json')),**json.load(open('../downers/im.json'))}; t={IM[a] for a in C if IM.get(a)}; print('targets of the 187',len(t),'without code',[x for x in t if len(rpc('eth_getCode',[x,B])['result'])<=2])
import os,time,urllib.request
for r in G:
    x=json.load(urllib.request.urlopen(urllib.request.Request(f"https://api.etherscan.io/v2/api?chainid=1&module=contract&action=getsourcecode&address={r['address']}&apikey={os.environ['ETHERSCAN_API_KEY']}",headers={'User-Agent':'x'}),timeout=40))['result'][0]; time.sleep(.3); print(r['address'],x['ContractName'],'ecrecover' in x['SourceCode'],'permit' in x['SourceCode'].lower())
