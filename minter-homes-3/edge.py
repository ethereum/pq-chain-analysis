from lib7 import *
from home import cd as CD,X
P=json.load(open('peers.json'));EP='0x1a44076050125825900e736c501f859c50fe728c'
def call(to,d,fr,ov=None): return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':to,'from':fr,'data':d},B]+([ov] if ov else [])}).encode(),{'content-type':'application/json'}),timeout=60))
def dl(w,e,msg,fr=EP): return call(A[w],CD('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(e,bytes.fromhex(P[w][str(e)]),10**6),b'\1'*32,msg,X,b''),fr)
o=lambda x:bytes.fromhex(X[2:].rjust(64,'0'))+x.to_bytes(8,'big')
if __name__=='__main__':
    s=lambda r:'ok' if 'result' in r else r['error'].get('message','')+str(r['error'].get('data'))[:10]
    for w,e,x in(('d0c3a7d0',30168,10**12),('d0c3a7d0',30322,10**12),('e0f9483d',30109,19999998900000),('e0f9483d',30110,19999998900000),('e0f9483d',30184,19999998900000),('e0f9483d',30168,19999998900000)):
        print(w,e,x/1e6,s(dl(w,e,o(x))),'| one unit more',s(dl(w,e,o(x+1))),'| other caller',s(dl(w,e,o(x),X)))
    for e in(30318,30370):
        for x in(15195573933,10**12,10**15,10**30): print('16424edf',e,x,s(dl('16424edf',e,encode(['uint256','address'],[x,X]))))
