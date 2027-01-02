import json,urllib.request
from eth_abi import encode,decode
from eth_utils import keccak
U='http://127.0.0.1:8546/v4'
def call(t,f,ty=(),v=(),b=26740000):
  r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':t,'data':'0x'+(keccak(text=f)[:4]+encode(ty,v)).hex()},hex(b)]}).encode(),{'content-type':'application/json'}),timeout=60));x=r.get('result');return bytes.fromhex(x[2:]) if x else b''
I=lambda b,k=0:int.from_bytes(b[32*k:32*k+32],'big')
A=lambda b,k=0:'0x'+b[32*k+12:32*k+32].hex()
H=['0xcca852bc40e560adc3b1cc58ca5b55638ce826c9'];S={'0x94e7a5dcbe816e498b89ab752661904e2f56c485':None}|{a:None for a in '0x115af1c2db26cd8eca3f29055e4e424af4edf616 0x973a023a77420ba610f06b3858ad991df6d85a08 0x9ebf0c19bf7dfe859820cc09e846114b53814e52 0xad75ce6354f87f3135ce10621d385d8d1e2562c2 0xbf10bdfe177de0336afd7fccf80a904e15386219 0xd8b93635b8c6d0ff98cbe90b5988e3f2d1cd9da1 0xe1900480ac69f0b296841cd01cc37546d92f35cd'.split()}
dh=set()
while True:
  for h in H:
    if h in dh: continue
    dh.add(h);n=I(call(h,'getAssetCount()'));print('hub',h,n)
    for i in range(n):
      for k in range(I(call(h,'getSpokeCount(uint256)',['uint256'],[i]))):
        a=A(call(h,'getSpokeAddress(uint256,uint256)',['uint256','uint256'],[i,k]));S.setdefault(a,None)
  for a in list(S):
    if S[a] is None:
      c=call(a,'getReserveCount()');S[a]=[]
      if len(c)!=32: print('no reserves',a);continue
      for i in range(I(c)):
        r=call(a,'getReserve(uint256)',['uint256'],[i]);u,h=A(r),A(r,1);S[a].append(u)
        if h not in H: H.append(h)
      print('spoke',a,len(S[a]))
  if set(H)<=dh: break
json.dump(S,open('spokes.json','w'))
