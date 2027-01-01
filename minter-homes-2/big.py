from lib7 import *
from home import cd as CD,X
P=json.load(open('peers.json'));EP='0x1a44076050125825900e736c501f859c50fe728c';RUN={'d459eced':30293,'d88611a6':30184,'ffa10065':30110,'3aca44e0':30168,'a6734a73':30168,'c9b53ab2':30102,'6330a14f':30168,'012eade4':30102,'06903ae1':30168,'c20d9413':30102,'9b74d3bd':30110,'ec2af1c8':30398,'288741b4':30184,'2da17faf':30102}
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
