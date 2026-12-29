"""Batched reads at a block, through Multicall3; one request at a time."""
import json,urllib.request,time,re
from eth_abi import encode,decode
from eth_utils import keccak
M='0xca11bde05977b3631167028862be2a173976ca11'
sel=lambda s:keccak(text=s)[:4].hex()
def post(body):
    for k in range(6):
        try:
            r=urllib.request.Request('http://127.0.0.1:8546/v',json.dumps(body).encode(),{'content-type':'application/json'}); return json.load(urllib.request.urlopen(r,timeout=120))
        except Exception: time.sleep(3*(k+1))
    raise SystemExit('node down')
def rpc(m,p):
    j=post({'jsonrpc':'2.0','id':1,'method':m,'params':p})
    if 'error' in j: raise RuntimeError(str(j['error'].get('code'))+' '+str(j['error'].get('message'))[:80])
    return j['result']
def multi(calls,b,n=250):
    """calls: (address, calldata hex); returns [(ok,bytes)]"""
    out=[];pend=[calls[i:i+n] for i in range(0,len(calls),n)]
    while pend:
        c=pend.pop(0)
        d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(a,True,bytes.fromhex(s)) for a,s in c]]).hex()
        try: out+=decode(['(bool,bytes)[]'],bytes.fromhex(rpc('eth_call',[{'to':M,'data':d,'gas':'0x1dcd6500'},hex(b)])[2:]))[0]
        except RuntimeError:
            if len(c)==1: out.append((False,b''));continue
            h=len(c)//2;pend[:0]=[c[:h],c[h:]]
    return out
EXT='5f3560601c803b5f5260205f6020833c60405ff3'  # returns code size and first 32 bytes of the address given
QA='0x'+'70'*19+'02'
def codes(L,b):
    """{address: (size, first 32 bytes)}"""
    out={}
    for i in range(0,len(L),250):
        c=L[i:i+250];d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(QA,True,bytes.fromhex(a[2:])) for a in c]]).hex()
        r=decode(['(bool,bytes)[]'],bytes.fromhex(rpc('eth_call',[{'to':M,'data':d,'gas':'0x1dcd6500'},hex(b),{QA:{'code':'0x'+EXT}}])[2:]))[0]
        for a,x in zip(c,r): out[a]=(int.from_bytes(x[1][:32],'big'),x[1][32:64])
    return out
def adr(r): return '0x'+r[1][12:32].hex() if r[0] and len(r[1])==32 and not any(r[1][:12]) else None
