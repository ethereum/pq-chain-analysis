from lib7 import *
from home10 import cd as CD
def call(a,s,*v):
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':a,'data':CD(s,*v)},B]}).encode(),{'content-type':'application/json'}),timeout=60));return r.get('result') or str(r.get('error'))[:90]
for w,e in {'fxrpoft-ce6170ea-dvn-mint':30295,'oadapter-ffc10029-dvn-mint':30110,'bitwayoft-3a63de35-dvn-mint':30102,'wolf-044fe338-dvn-mint':30110}.items():
    for s in ('getAmountCanBeReceived(uint32)','getAmountCanBeSent(uint32)','inboundRateLimits(uint32)','outboundRateLimits(uint32)','rateLimits(uint32)','owner()','name()'):
        r=call(A[w],s,*([e] if 'uint' in s else []));print(w[:16],s,[int(r[2+i:66+i],16) for i in range(0,len(r)-2,64)] if r.startswith('0x') and len(r)<400 else r)
