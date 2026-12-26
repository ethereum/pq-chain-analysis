from fk import *
import urllib.request
def node(m,p):
    r=json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/s4338',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=100)); return r.get('result',r.get('error'))
B=hex(26700000); D='0xd6ebd21c3df90c9175ebdc8d6b377a9361604892'; U='0xdac17f958d2ee523a2206206994597c13d831ec7'
if __name__=='__main__':
    g='0xfb3ac7a1'+w(1).hex(); r=node('eth_call',[{'to':D,'data':g},B]); print(r[-600:])
    for nm,d,fr in (('gset',g,D),('unpause','0x3f4ba83a','0xe49bd2571a549e8797be649229f62891fe300d0e'),('paused',cd('paused()'),D)):
        x=node('eth_createAccessList',[{'from':fr,'to':D,'data':d},B]); print(nm,json.dumps(x)[:1500])
    for s in range(0,12): print(s,node('eth_getStorageAt',[D,hex(s),B]))
    c=node('eth_getCode',[D,B]); 
    import re; sels=sorted(set(re.findall('63([0-9a-f]{8})(?:14|81|11)',c[:3000]))); print(sels)
