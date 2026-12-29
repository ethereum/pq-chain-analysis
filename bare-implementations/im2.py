import json,collections
C=json.load(open('/tmp/w9/cards.json'))
a=collections.Counter();b=collections.Counter()
for c in C:
    px=bool(c.get('proxy_of'));a[c['dir'],c['pattern'],'proxy' if px else 'plain','row' if c['run'] else 'norow']+=1
for k,v in sorted(a.items(),key=lambda x:-x[1])[:60]: print(v,*k)
H=[c for c in C if c['run'] and c['run']['p']>0 and not c.get('proxy_of')]
print(len(H))
for c in sorted(H,key=lambda c:(c['pattern'],c['id'])): print(c['dir'],c['id'],c.get('severity'),c['status'],'proxies',c['run'],'usd',c.get('usd'))
