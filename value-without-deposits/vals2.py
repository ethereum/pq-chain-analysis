# vals2.py: deposits of every owner-keys wallet at its card's block, by the value tool's list and prices, read in batches
import sys,json,os;sys.path.insert(0,'tools')
import new_finding as nf
from eth_abi import encode,decode
MC=nf.MULTICALL
def mc(L,at):
  out=[]
  for i in range(0,len(L),1200):
    for k in range(4):
      raw=nf.call(MC,'82ad56cb'+encode(['(address,bool,bytes)[]'],[[(t,True,d) for t,d in L[i:i+1200]]]).hex(),at)
      if raw: break
    out+=[x[1] if x[0] else b'' for x in decode(['(bool,bytes)[]'],raw)[0]]
  return out
S=nf.TOKENS['deposits']+nf.TOKENS['vaults'];C=json.load(open('/tmp/cnt.json'));G={}
for x in C: G.setdefault(x[3],[]).append(x)
OUT='/tmp/w14/vals2.tsv';done={int(l.split('\t')[3]) for l in open(OUT)} if os.path.exists(OUT) else set();O=open(OUT,'a')
n_=lambda b:int.from_bytes(b[:32],'big') if len(b)>=32 else 0
for b,X in sorted(G.items(),key=lambda q:-len(q[1])):
  if b in done: continue
  at=hex(b);v=nf.Value(at,nf.block_time(b)[1]);P=v.priced();eth=v.feed_price('ETH / USD');print(b,'priced',len(P),eth,flush=True);assert len(P)>=45 and eth,'prices missing'
  R=mc([(s['address'],bytes.fromhex('70a08231'+'0'*24+x[2][2:])) for x in X for s in S],at)
  dr=mc([(s['address'],bytes.fromhex('b16a19de' if s.get('market') else '38d52e0f')) for s in S],at)
  cv=mc([(s['address'],bytes.fromhex('07a2d13a')+(10**24).to_bytes(32,'big')) for s in S],at)
  assert sum(len(z)==32 for z in dr)>180,sum(len(z)==32 for z in dr);print('answered',sum(len(z)==32 for z in R),len(R),flush=True);LD=list(nf.TOKENS['lenders'].items());D=mc([(p['address'],bytes.fromhex('bf92857c'+'0'*24+x[2][2:])) for x in X for _,p in LD],at)
  for i,x in enumerate(X):
    lent={};dep=0;h=[]
    for j,s in enumerate(S):
      q=n_(R[i*len(S)+j]);u=P.get(s['of'])
      if not q or not u or '0x'+dr[j][12:32].hex()!=u['address'].lower(): continue
      if s.get('market'): w=q/10**u['decimals']*u['usd'];lent[s['market']]=lent.get(s['market'],0)+w
      else: w=q*n_(cv[j])/10**24/10**u['decimals']*u['usd'];dep+=w
      if w>1e5: h.append((s['symbol'],round(w)))
    for k,(nm,p) in enumerate(LD):
      if nm in lent:
        r=D[i*len(LD)+k];o=n_(r[32:64]);o=o/1e18*eth if p['unit']=='ETH' else o/1e8;dep+=max(0,lent[nm]-o)
    print(x[0],x[1],x[2],b,x[4],round(dep),x[6],x[7],x[5],json.dumps(sorted(h,key=lambda z:-z[1])[:4]),sep='\t',file=O)
  O.flush();print(b,len(X),flush=True)
print('DONE')
