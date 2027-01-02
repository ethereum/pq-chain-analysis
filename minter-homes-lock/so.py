from lib7 import *
from home10 import H,cd as CD
import home10
P=json.load(open('peers.json'));X='0x9999999999999999999999999999999999999999'
L=dict((r[0],(r[3])) for r in json.load(open('locks.json')))
W={w:v[2][2:] for w,v in H.items()};W['pudgypenguinsoft-6418c0dd-dvn-mint']=None
def call(to,data,ov,fr=X,val=0):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':to,'from':fr,'data':data,'value':hex(val)},B,ov]}).encode(),{'content-type':'application/json'}),timeout=60));return r.get('result'),r.get('error')
for w,h in list(W.items())[2:]:
    e=[int(k) for k,v in P[w].items() if h and v[-40:].lower()==h] or ([30168] if '30168' in P[w] else [])
    if not e: print(w,'no end',list(P[w])[:9]);continue
    e=e[0];a=A[w];t='0x'+call(a,CD('token()'),{})[0][-40:];d=int(call(t,CD('decimals()'),{})[0],16);sd=int(call(a,CD('sharedDecimals()'),{})[0],16);sup=int(call(t,CD('totalSupply()'),{})[0],16)
    am=int(L.get(w,665.7e6))*10**d
    if 'fxrp' in w: am=19_990_000*10**d
    slot=None;big=max(sup,am)
    for base in list(range(12))+[0x52c63247e1f47db19d5ce0460030c497f067ca4cebf71ba98eeadabe20bace00]+list(range(12,420)):
        k='0x'+keccak(encode(['address','uint256'],[X,base])).hex();r,_=call(t,CD('balanceOf(address)',X),{t:{'stateDiff':{k:'0x'+f'{am:064x}'}}})
        if r and r!='0x' and int(r,16)==am: slot=k;break
    ov={t:{'stateDiff':{slot:'0x'+f'{am:064x}'}} if slot else {},X:{'balance':hex(10**21)}}
    out=[]
    # supply below the amount would underflow: test with supply too
    for amt in (am,min(am,sup*9//10//10**(d-sd)*10**(d-sd) if d>sd else am)):
        opt=bytes.fromhex('0003010011010000000000000000000000000003d090');sp=(e,bytes.fromhex(X[2:].rjust(64,'0')),amt,0,opt,b'',b'')
        q,er=call(a,CD('quoteSend((uint32,bytes32,uint256,uint256,bytes,bytes,bytes),bool)',sp,False),ov)
        if not q: out.append((amt/10**d,'quote',str(er)[:120]));continue
        fee=int(q[2:66],16);r,er=call(a,CD('send((uint32,bytes32,uint256,uint256,bytes,bytes,bytes),(uint256,uint256),address)',sp,(fee,0),X),ov,val=fee)
        out.append((amt/10**d,fee/1e18,'SENT' if r else str(er)[:120]))
    print(w,e,'self-token',t==a,'slot',bool(slot),'supply',sup/10**d,out,flush=True)
