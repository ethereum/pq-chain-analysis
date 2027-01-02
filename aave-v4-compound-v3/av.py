# Aave v4 and Compound v3 positions of owner-keys cards at each card's block, net of loans
import json,sys,urllib.request,time
from eth_abi import encode,decode
from eth_utils import keccak
U='http://127.0.0.1:8546/v';MC='0xca11bde05977b3631167028862be2a173976ca11'
def rpc(m,p):
  for i in range(6):
    try: return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=120))['result']
    except Exception as e: er=e;time.sleep(3)
  raise er
def mc(L,b):
  o=[]
  for i in range(0,len(L),2000):
    r=rpc('eth_call',[{'to':MC,'data':'0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(t,True,d) for t,d in L[i:i+2000]]]).hex()},hex(b)]);o+=[x[1] if x[0] else None for x in decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]]
  return o
cd=lambda f,ty=(),v=():keccak(text=f)[:4]+encode(ty,v)
I=lambda b,k=0:int.from_bytes(b[32*k:32*k+32],'big') if b and len(b)>=32*k+32 else 0
A=lambda b,k=0:'0x'+b[32*k+12:32*k+32].hex()
SP={a:v for a,v in json.load(open('spokes.json')).items() if v}
CM={'cUSDCv3':'0xc3d688b66703497daa19211eedff47f25384cdc3','cWETHv3':'0xa17581a9e3356d9a858b789d68b4d866e593ae94','cUSDTv3':'0x3afdc9bca9213a35503b077a6072f3d0d5ab0840','cwstETHv3':'0x3d0bb1ccab520a66e607822fc55bc921738fafe3','cUSDSv3':'0x5d409e56d886231adaf00c8775665ad0f9897b56','cWBTCv3':'0xe85dc543813b8c2cfeaac371517b925a166a9293'}
CA={};
for n,c in CM.items():
  z=mc([(c,cd('baseToken()')),(c,cd('numAssets()'))],26740000);CA[c]=(n,A(z[0]),[A(x,1) for x in mc([(c,cd('getAssetInfo(uint8)',['uint8'],[i])) for i in range(I(z[1]))],26740000)])
NO=[a for a,v in json.load(open('spokes.json')).items() if not v];TS={}
for a,z,t in zip(NO,mc([(a,cd('asset()')) for a in NO],26740000),mc([(a,cd('totalAssets()')) for a in NO],26740000)):
  if z and len(z)==32: TS[a]=A(z);print('share vault',a,A(z),I(t),flush=True)
C=json.load(open(sys.argv[1]));G={}
for x in C: G.setdefault(x[3],[]).append(x)
out=open(sys.argv[2],'w');seen=fail=0
for b,X in [(b,X[i:i+60]) for b,X in sorted(G.items(),key=lambda z:-len(z[1])) for i in range(0,len(X),60)]:
  Q=[];K=[]
  for x in X:
    a=x[2]
    for s,rs in SP.items():
      for i,t in enumerate(rs):
        for f,sg in(('getUserSuppliedAssets(uint256,address)',1),('getUserTotalDebt(uint256,address)',-1)): Q.append((s,cd(f,['uint256','address'],[i,a])));K.append((x,'aave4',s,i,t,sg))
    for v,t in TS.items(): Q.append((v,cd('maxWithdraw(address)',['address'],[a])));K.append((x,'aave4',v,'share',t,1))
    for c,(n,bt,cs) in CA.items():
      Q+=[(c,cd('balanceOf(address)',['address'],[a])),(c,cd('borrowBalanceOf(address)',['address'],[a]))];K+=[(x,'comp3',c,0,bt,1),(x,'comp3',c,0,bt,-1)]
      for t in cs: Q.append((c,cd('userCollateral(address,address)',['address','address'],[a,t])));K.append((x,'comp3',c,'coll',t,1))
  R=mc(Q,b);H=[(k,I(r)) for k,r in zip(K,R) if r and I(r)];nf=sum(r is None for r in R)
  seen+=len(X);print(b,len(X),'hits',len(H),'failed reads',nf,'done',seen,flush=True)
  if not H: continue
  tk=sorted({k[4] for k,_ in H});D=[I(z) for z in mc([(t,cd('decimals()')) for t in tk],b)];N=mc([(t,cd('symbol()')) for t in tk],b);ts=int(rpc('eth_getBlockByNumber',[hex(b),False])['timestamp'],16);PX={}
  for j in range(5):
    try: z=json.load(urllib.request.urlopen(urllib.request.Request(f'https://coins.llama.fi/prices/historical/{ts}/'+','.join('ethereum:'+t for t in tk)+'?searchWidth=12h',headers={'user-agent':'x'}),timeout=40));PX={k.split(':')[1].lower():v['price'] for k,v in z['coins'].items()};break
    except Exception: time.sleep(4)
  def sy(z):
    try: return decode(['string'],z)[0]
    except Exception: return (z or b'').rstrip(b'\0').decode('latin1')[:12]
  IX={t:(d,sy(n)) for t,d,n in zip(tk,D,N)}
  for (x,p,c,i,t,sg),v in H:
    d,n=IX[t];q=v/10**d;pr=PX.get(t);print(x[0],x[1],x[6],b,x[4],p,c,i,n,round(sg*q,4),round(sg*q*pr) if pr else 'NOPRICE',x[5] if p=='aave4' else x[8],sep='\t',file=out,flush=True)
print('ADONE')
