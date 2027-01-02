import glob,yaml,re,json
L=yaml.CSafeLoader;o=[]
for f in glob.glob('/tmp/hcx/findings/*.md')+glob.glob('/tmp/hcx/triage/*.md'):
  n=f.split('/')[-1]
  if not re.search(r'owner.*keys\.md$|owner-keys',n): continue
  t=open(f).read();h=yaml.load(t[4:t.index('\n---\n')],Loader=L);v=h.get('value') or {}
  if h.get('pattern')!='PQ-12' or v.get('basis') not in('held',None): continue
  o.append((n[:-3],f.split('/')[3],h['contract']['address'],h['block'],v.get('usd'),'on deposit, net of debt' in t or 'deposits in Aave and large vaults, net of debt' in t,h['status'],v.get('whose'),h['contract'].get('copies')))
json.dump(o,open('/tmp/cnt.json','w'))
import collections
print(len(o),collections.Counter(x[5] for x in o),collections.Counter(x[3] for x in o).most_common(8))
