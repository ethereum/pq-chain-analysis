# open Morpho positions of the candidates at each card's block, in dollars net of the loans
import sys,json,os,urllib.request,time;
from eth_abi import encode,decode
U='http://127.0.0.1:8546/v';MO='0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb';MC='0xca11bde05977b3631167028862be2a173976ca11'
def rpc(m,p):
  for i in range(5):
    try: return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=90))['result']
    except Exception as e: er=e;time.sleep(3)
  raise er
def mc(L,b):
  o=[]
  for i in range(0,len(L),300):
    r=rpc('eth_call',[{'to':MC,'data':'0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(t,True,bytes.fromhex(d)) for t,d in L[i:i+300]]]).hex()},hex(b)]);o+=[x[1] if x[0] else b'' for x in decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]]
  return o
I=lambda b,k=0:int.from_bytes(b[32*k:32*k+32],'big') if len(b)>=32*k+32 else 0
C=json.load(open('cnt.json'));K=json.load(open('cand.json'));G={}
for x in C:
  if K.get(x[2].lower()): G.setdefault(x[3],[]).append(x)
out=open('pos.tsv','w');PX={}
for b,X in G.items():
  ts=int(rpc('eth_getBlockByNumber',[hex(b),False])['timestamp'],16);Q=[(x,m) for x in X for m in K[x[2].lower()]]
  R=mc([(MO,'93c52062'+m[2:]+x[2][2:].lower().rjust(64,'0')) for x,m in Q],b);S=[(x,m,I(r),I(r,1),I(r,2)) for (x,m),r in zip(Q,R) if I(r) or I(r,1) or I(r,2)]
  M=sorted({s[1] for s in S})
  if not M: continue
  P=dict(zip(M,mc([(MO,'2c3c9157'+m[2:]) for m in M],b)));T=dict(zip(M,mc([(MO,'5c60e39a'+m[2:]) for m in M],b)))
  tk=sorted({'0x'+P[m][32*k+12:32*k+32].hex() for m in M for k in(0,1)}-{'0x'+'0'*40});D=dict(zip(tk,[I(z) for z in mc([(t,'313ce567') for t in tk],b)]));N=dict(zip(tk,mc([(t,'95d89b41') for t in tk],b)))
  def sy(t):
    z=N.get(t,b'')
    try: return decode(['string'],z)[0]
    except Exception: return z.rstrip(b'\0').decode('latin1')[:12]
  for i in range(0,len(tk),40):
    for j in range(4):
      try: z=json.load(urllib.request.urlopen(urllib.request.Request(f'https://coins.llama.fi/prices/historical/{ts}/'+','.join('ethereum:'+t for t in tk[i:i+40])+'?searchWidth=12h',headers={'user-agent':'x'}),timeout=40));break
      except Exception: time.sleep(3)
    for k,v in z['coins'].items(): PX[(b,k.split(':')[1].lower())]=v['price']
  for x,m,ss,bs,co in S:
    L='0x'+P[m][12:32].hex();Cn='0x'+P[m][44:64].hex();t=T[m];sa=ss*(I(t)+1)//(I(t,1)+10**6);ba=-(-bs*(I(t,2)+1)//(I(t,3)+10**6));pl,pc=PX.get((b,L)),PX.get((b,Cn))
    lv,cv=(sa-ba)/10**D.get(L,18),co/10**D.get(Cn,18)
    print(x[0],x[1],x[2],b,m,sy(L),round(sa/10**D.get(L,18),2),round(ba/10**D.get(L,18),2),sy(Cn) if co else '',round(cv,4),pl,pc,round(lv*(pl or 0)+cv*(pc or 0)),'NOPRICE' if (lv and not pl) or (co and not pc) else '',x[6],x[7],sep='\t',file=out,flush=True)
print('PDONE')
