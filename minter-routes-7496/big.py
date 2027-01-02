from lib7 import *
from home import cd as CD,X
P=json.load(open('peers.json'));EP='0x1a44076050125825900e736c501f859c50fe728c';RUN={'f0187b76':30109,'5e5d64ea':30110,'52c66b5e':30390,'901a0209':30243,'058e7b30':30102,'34a4fe53':30184,'aa26754d':30102,'94482429':30102,'bb1e1399':30106,'13a95a22':30102,'b714e20a':30110,'968be3f7':30102,'6fba5157':30102,'71b3eb45':30184,'4c4d8fc4':30102,'c338d75f':30102,'8a60e489':30106,'fd3ed5b7':30184,'821128f0':30102}
def call(to,d,fr):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':to,'from':fr,'data':d},B]}).encode(),{'content-type':'application/json'}),timeout=60));return r
for w,e in RUN.items():
    a=A[w];t=ad(mc([(a,cd('token()'))])[0]);sd=nu(mc([(a,cd('sharedDecimals()'))])[0]);out=[]
    dec=nu(mc([(t,cd('decimals()'))])[0]);sup=nu(mc([(t,cd('totalSupply()'))])[0])/10**dec
    for m in(1,10,1000,10**6):
        x=int(sup*m*10**sd)
        if x>=2**64: x=2**64-1
        r=call(a,CD('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(e,bytes.fromhex(P[w][str(e)]),10**6),b'\1'*32,bytes.fromhex(X[2:].rjust(64,'0'))+x.to_bytes(8,'big'),X,b''),EP);out.append((m,'ok' if 'result' in r else str(r['error'].get('message'))[:50]+str(r['error'].get('data'))[:12]))
    print(w,'supply',round(sup,2),out,flush=True)
