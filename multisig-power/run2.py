# the powers run.py could not show: several calls in one eth_call, with Multicall3's code put at the controller
from run import *
from eth_utils import keccak
M3='0xca11bde05977b3631167028862be2a173976ca11'
def rpc(m,p):
    for k in range(6):
        try:
            x=json.load(urllib.request.urlopen(urllib.request.Request(RPC,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'Content-Type':'application/json'}),timeout=90)); return x
        except Exception as e: time.sleep(3)
MC=rpc('eth_getCode',[M3,B])['result']
sel=lambda s:keccak(text=s)[:4]
def cd(s,*a): 
    t=s[s.index('(')+1:-1]; t=t.split(',') if t else []
    return sel(s)+encode(t,list(a))
def multi(frm,cs,over=None):
    # cs: list of (to, bytes); returns per call (ok, hex)
    from eth_abi import decode
    d=sel('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[[(t,True,c) for t,c in cs]])
    o={frm:{'code':MC}}; o.update(over or {})
    x=rpc('eth_call',[{'from':ST,'to':frm,'data':'0x'+d.hex()},B,o])
    if 'result' not in x: return x.get('error')
    return [(ok,r.hex()[:150]) for ok,r in decode(['(bool,bytes)[]'],bytes.fromhex(x['result'][2:]))[0]]
def full(p):
    g=[a for t in R.values() for a,(q,k) in t.items() for a in (a,)+tuple(q)]+list(R)
    return next(x for x in g if x[2:].startswith(p))
