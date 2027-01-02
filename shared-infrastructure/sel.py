import json,re,collections
R=json.load(open('/tmp/m79.json'))
K={'ccip':r'\bCCIP\b','lz':r'LayerZero|\bDVN','hyp':r'Hyperlane|\bISM\b','worm':r'Wormhole|\bNTT\b','axl':r'Axelar','circle':r'CCTP|Circle','oth':r'Across|deBridge|Stargate|Celer|Synapse|Chainlink|Connext|Everclear|Multichain|Router Protocol|zkBridge|Polyhedra|Succinct|OP Stack|AMB|Arbitr'}
out=collections.defaultdict(list)
for r in R:
    if r['y']['pattern'] in('PQ-12','PQ-8','PQ-9'): continue
    y=r['y'];t=' '.join(str(x) for x in (y['title'],y['justification'],y['action'],r['b'],r['n']))
    r['k']=[k for k,p in K.items() if re.search(p,t)]
    for k in r['k']: out[k].append(r)
for k in out:
    c=collections.Counter(re.sub(r'^.*?-[0-9a-f]{8}-','',r['y']['id']) for r in out[k])
    print(k,len(out[k]),c.most_common(14))
json.dump({k:[r['f'] for r in v] for k,v in out.items()},open('/tmp/sel.json','w'))
