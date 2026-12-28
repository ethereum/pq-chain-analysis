import json
O='/home/user/workspace/repo/.amp/in/orb-backup/'
CS=json.load(open(O+'d6071/c3.json')); B=json.load(open(O+'d6071/b3.json'))['B']; R={k.lower():v for k,v in json.load(open(O+'d6071/r3.json')).items()}
SW={'set':'setting','up':'upgrade','other':'other lever','none':'nobody'}
rows=[]
for c in sorted(CS,key=lambda c:-(c.get('blk') or 0)):
    m=c['a']; rr={x['route'].lower():x for x in R.get(m,{'routes':[]})['routes']}
    for a,x in sorted(rr.items()):
        b=B.get(m,{}).get(a); ds=sorted({d for d,_,s in b if not s}) if b else []; al=sorted({d for d,_,s in b if s}) if b else []
        rows.append([m,a,x['name'] or '',','.join(map(str,ds)),','.join(map(str,al)),str(x['releases_usd'] if x['releases_usd'] is not None else ''),';'.join(map(str,x['unpriced'])),SW[x['how']],x['owner'] or ''])
open('/tmp/routes.tsv','w').write('\t'.join(['module','contract','name','chains it is stuck for','chains with another way','releases_usd','unpriced','who can switch','account'])+'\n'+'\n'.join('\t'.join(r) for r in rows)+'\n')
print(len(rows),len({r[0] for r in rows}),len({r[1] for r in rows}))
