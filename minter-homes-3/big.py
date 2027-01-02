from lib7 import *
from home import cd as CD,X
P=json.load(open('peers.json'));EP='0x1a44076050125825900e736c501f859c50fe728c';RUN={'16424edf':30318,'d0c3a7d0':30168,'e0f9483d':30109}
def call(to,d,fr):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':to,'from':fr,'data':d},B]}).encode(),{'content-type':'application/json'}),timeout=60));return r
for w,e in RUN.items():
    a=A[w];t=ad(mc([(a,cd('token()'))])[0]) or '0xdddd73f5df1f0dc31373357beac77545dc5a6f3f';sd=nu(mc([(a,cd('sharedDecimals()'))])[0]) or 6;out=[]
    dec=nu(mc([(t,cd('decimals()'))])[0]);sup=nu(mc([(t,cd('totalSupply()'))])[0])/10**dec
    for m in(1,10,1000,10**6):
        x=int(sup*m*10**sd)
        if x>=2**64: x=2**64-1
        r=call(a,CD('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(e,bytes.fromhex(P[w][str(e)]),10**6),b'\1'*32,bytes.fromhex(X[2:].rjust(64,'0'))+x.to_bytes(8,'big'),X,b''),EP);out.append((m,'ok' if 'result' in r else str(r['error'].get('message'))[:50]+str(r['error'].get('data'))[:12]))
    print(w,'supply',round(sup,2),out,flush=True)
