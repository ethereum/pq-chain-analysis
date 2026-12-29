import json,urllib.request,sys
from eth_abi import decode,encode
from Crypto.Hash import keccak
def R(m,*p):
    return json.loads(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/s4338',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=list(p))).encode(),{'content-type':'application/json'}),timeout=90).read())
k=lambda s:keccak.new(digest_bits=256,data=s.encode()).hexdigest()
BL=26734000; B=hex(BL)
def call(to,sig,args=(),frm=None,ov=None,b=B):
    n,rest=sig.split('(',1); a,o=rest.split(')(') if ')(' in rest else (rest.rstrip(')'),''); a=a.split(')')[0]
    T=[x for x in a.split(',') if x]; d='0x'+k(f'{n}({a})')[:8]+encode(T,list(args)).hex()
    t={'to':to,'data':d}; 
    if frm: t['from']=frm
    r=R('eth_call',t,b,*([ov] if ov else []))
    if 'result' not in r: return 'REV '+str(r['error'])[:160]
    x=bytes.fromhex(r['result'][2:]); O=[y for y in o.rstrip(')').split(',') if y]
    try: v=decode(O,x); return v[0] if len(v)==1 else v
    except Exception as e: return r['result'][:300]
