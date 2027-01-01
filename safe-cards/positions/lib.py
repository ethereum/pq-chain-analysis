import json,urllib.request,time
from eth_abi import encode,decode
from eth_utils import keccak
MC='0xca11bde05977b3631167028862be2a173976ca11';B=hex(26738500)
def rr(m,p):
    for i in range(6):
        try:
            r=json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/pos',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'Content-Type':'application/json'}),timeout=180))
            if 'result' in r: return r['result']
            e=str(r['error'])
            if 'gas' in e or 'revert' in e or 'timeout' in e or 'limit' in e: return None
        except Exception as x: e=type(x).__name__
        time.sleep(2)
    return None
sel=lambda f:keccak(text=f)[:4]
def cd(f,ty=(),v=()): return sel(f)+encode(list(ty),list(v))
def mc(L,n=250):
    out=[]
    for i in range(0,len(L),n):
        c=L[i:i+n];r=rr('eth_call',[{'to':MC,'data':'0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(t,True,d) for t,d in c]]).hex(),'gas':hex(500000000)},B])
        if r is None:
            if len(c)==1: out.append(None);continue
            h=len(c)//2;out+=mc(c[:h],h)+mc(c[h:],len(c)-h);continue
        out+=[x[1] if x[0] else None for x in decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]]
    return out
I=lambda b,i=0:int.from_bytes(b[32*i:32*i+32],'big') if b and len(b)>=32*i+32 else 0
AD=lambda b,i=0:'0x'+b[32*i+12:32*i+32].hex() if b and len(b)>=32*i+32 else None
def ST(b):
    try: return decode(['string'],b)[0]
    except Exception: return b.rstrip(b'\0').decode('utf8','ignore') if b and len(b)==32 else ''
