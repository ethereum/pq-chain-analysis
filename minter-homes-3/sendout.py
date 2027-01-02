from lib7 import *
from home import cd as CD
import sys
X='0x9999999999999999999999999999999999999999'
DE_={'fartokenoft-f9fa60ef':30109,'flowmintburnoftadapter-c1b45896':30336,'katoftupgradeable-8f051ca7':30375,'myoft-911eb8e7':30359,'myoft-0a9e3dde':30168,'usduc-ecedb6f8':30168,'xavier-69b1ac63':30168}
def call(to,data,ov,fr=X,val=0):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':to,'from':fr,'data':data,'value':hex(val)},B,ov]}).encode(),{'content-type':'application/json'}),timeout=60));return r.get('result'),r.get('error')
DE={k:v for k,v in DE_.items() if not sys.argv[1:] or any(q in k for q in sys.argv[1:])}
for w,e in DE.items():
    a=A[w];t='0x'+call(a,CD('token()'),{})[0][-40:];d=int(call(t,CD('decimals()'),{})[0],16);sup=int(call(t,CD('totalSupply()'),{})[0],16);slot=None
    for base in list(range(12))+list(range(12,420))+[int('52c63247e1f47db19d5ce0460030c497f067ca4cebf71ba98eeadabe20bace00',16)]:
        k='0x'+keccak(encode(['address','uint256'],[X,base])).hex();r,_=call(t,CD('balanceOf(address)',X),{t:{'stateDiff':{k:'0x'+f'{sup:064x}'}}})
        if r and int(r,16)==sup: slot=k;break
    sh=10**(d-6) if d>6 else 1;am=sup//sh*sh
    ov={t:{'stateDiff':{slot:'0x'+f'{sup:064x}'}},X:{'balance':hex(10**20)}}
    opt=bytes.fromhex('0003010011010000000000000000000000000003d090')
    sp=(e,bytes.fromhex(X[2:].rjust(64,'0')),am,0,opt,b'',b'')
    q,er=call(a,CD('quoteSend((uint32,bytes32,uint256,uint256,bytes,bytes,bytes),bool)',sp,False),ov)
    if not q: print(w,e,'quote',er);continue
    fee=int(q[2:66],16);r,er=call(a,CD('send((uint32,bytes32,uint256,uint256,bytes,bytes,bytes),(uint256,uint256),address)',sp,(fee,0),X),ov,val=fee)
    print(w,e,'amount',am/10**d,'fee ETH',fee/1e18,'SENT' if r else ('refused',er),flush=True)
