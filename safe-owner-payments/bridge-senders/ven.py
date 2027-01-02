# ven.py: owner's own deposits into the venue that later paid him, and ties of payers
from acc import *
D=json.load(open('inflow.json'))
def own(k): 
  n=next(x for x in D if k in x);return n,{x[0] for x in D[n]}
def bal(c,a,cps,tag):
  import collections;I=collections.Counter();F={}
  for act in('txlist','txlistinternal','tokentx'):
    for x in L(c,a,act):
      if x.get('isError')=='1': continue
      o=x['from'].lower() if x['to'].lower()==a else x['to'].lower()
      if any(o.startswith(p) for p in cps):
        v=int(x['value'])/10**int(x.get('tokenDecimal') or 18);k=(o[:10],'IN' if x['to'].lower()==a else 'OUT',x.get('tokenSymbol','ETH')[:10]);I[k]+=v;F.setdefault(k,[]).append((time.strftime('%y-%m-%d',time.gmtime(int(x['timeStamp']))),round(v,1)))
  print('##',tag,a)
  for k in I:
    if I[k]: print('  ',k,round(I[k],2),F[k][:3],F[k][-2:])
for k,cps in(('adb2e162',('0x3b4d794a',)),('ed795311',('0x3b4d794a',)),('27b06e8d',('0xfa7093cd','0xac9f360a','0x4025ee65')),('75c97a4b',('0xac9f360a','0xfa7093cd','0x4025ee65')),('e1f3f93a',('0x1eb7764b',)),('a6e77a92',('0xe930f0a5','0xb92fe925'))):
  n,o=own(k)
  for a in o: bal(1,a,cps,k)
