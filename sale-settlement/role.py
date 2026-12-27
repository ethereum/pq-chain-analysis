import json,urllib.request,sys
from eth_utils import keccak
U='http://127.0.0.1:8546/s4338';B=26588000
def rpc(m,p): 
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=60)); return r.get('result') or r.get('error')
def c(to,sig,args='',frm=None,b=None):
    q={'to':to,'data':'0x'+keccak(text=sig)[:4].hex()+args}
    if frm:q['from']=frm
    return rpc('eth_call',[q,hex(b or B)])
if __name__=='__main__':
    for a in sys.argv[1:]:
        code=rpc('eth_getCode',[a,hex(B)]); print(a,len(code)//2-1,code[:100])
        for s in 'getMinDelay() delay() owner() admin() getThreshold() getOwners() name() VERSION() masterCopy() pendingOwner() minDelay()'.split():
            r=c(a,s)
            if isinstance(r,str) and r!='0x': print('  ',s,r[:400])
