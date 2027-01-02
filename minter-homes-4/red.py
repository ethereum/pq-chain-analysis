from lib7 import *
from home import cd as CD
from edge import call,X
EP='0x1a44076050125825900e736c501f859c50fe728c';P=json.load(open('peers.json'))
s=lambda r:('ok '+r['result'][:70]) if 'result' in r else r['error'].get('message','')+' '+str(r['error'].get('data'))[:200]
NS=int('52c63247e1f47db19d5ce0460030c497f067ca4cebf71ba98eeadabe20bace00',16)
def ov(t,x): return {t:{'stateDiff':{'0x'+keccak(encode(['address','uint256'],[X,NS])).hex():'0x'+f'{x:064x}'}}}
for w,amts in(('ea9a89b0',(1782874550,1900*10**6,1937*10**6,10**12)),('dbecd077',(1026059365100082471,2*10**18,10**21))):
    for x in amts:
        o=ov(A[w],x);b=call(A[w],CD('balanceOf(address)',X),X,o);assert int(b['result'],16)==x
        print(w,'requestRedeem',x,s(call(A[w],CD('requestRedeem(uint256)',x),X,o)))
# any amount
for w,e,sd,msg in(('dbecd077',30106,6,0),('5d7909f9',30361,6,0),('ea9a89b0',30106,6,0)):
    for v in(10**6,10**12,2**64-1):
        m=bytes.fromhex(X[2:].rjust(64,'0'))+v.to_bytes(8,'big')
        print(w,'deliver',v,s(call(A[w],CD('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(e,bytes.fromhex(P[w][str(e)]),10**6),b'\1'*32,m,X,b''),EP)))
