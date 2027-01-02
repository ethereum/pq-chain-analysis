# selfs.py: for every bridge payout of the fifteen, is the sender on the other chain the same address?
from snd import *
import trace as TR
from eth_abi import decode
D=json.load(open('inflow.json'));S=json.load(open('selfs.json')) if os.path.exists('selfs.json') else {}
may={}
def mayan(p,h):
  if p not in may:
    may[p]=[]
    for off in range(0,300,50):
      d=web(f'https://explorer-api.mayan.finance/v3/swaps?limit=50&offset={off}&trader={p}').get('data') or [];may[p]+=d
      if len(d)<50: break
  for x in may[p]:
    if h[2:].lower() in json.dumps(x).lower(): return x['trader'].lower()
for k in D:
  if not any(i in k for i in sys.argv[1:]): continue
  c=0
  for p,b,v,f,h,s in D[k]:
    if h+p in S: continue
    o=p[2:].lower();w=None;t=words(h)
    if re.search('20'+'0'*24+o+'14'+o,t): w=('CCIP','SELF')
    elif '994e5454' in t:
      q=sender(h,p);w=('NTT','SELF' if q[2] else q[1])
    if not w:
      m=mayan(p,h)
      if m: w=('Mayan','SELF' if m==p else m)
    if not w:
      try:
        for y in TR.src(h,p)[2]:
          if len(y)==4: w=(y[0]+' '+str(y[1]),'SELF' if y[2]==p else y[2])
      except Exception as e: pass
    S[h+p]=[k,b,v,f,s,w];json.dump(S,open('selfs.json','w'))
import collections
C=collections.Counter()
for z,(k,b,v,f,s,w) in S.items(): C[(k,w and w[0],w and w[1][:10],f[:10] if not w else '')]+=v
for k,v in sorted(C.items(),key=lambda q:(q[0][0],-q[1])): print(*k,round(v))
