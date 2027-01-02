import json,urllib.request
from eth_abi import encode,decode
from eth_utils import keccak
U='http://127.0.0.1:8546/c7379';B=hex(26740000);A=json.load(open('addr.json'));EP='0x1a44076050125825900e736c501f859c50fe728c';MC='0xca11bde05977b3631167028862be2a173976ca11'
def rpc(m,p): return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=120)).get('result')
def cd(s,*v):
    t=s[s.index('(')+1:-1];return keccak(text=s)[:4]+encode(t.split(',') if t else [],list(v))
def mc(L):
    r=rpc('eth_call',[{'to':MC,'data':'0x'+(keccak(text='aggregate3((address,bool,bytes)[])')[:4]+encode(['(address,bool,bytes)[]'],[[(t,True,d) for t,d in L]])).hex()},B]);return decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]
ad=lambda x:'0x'+x[1][-20:].hex() if x[0] and len(x[1])==32 else None
nu=lambda x:int.from_bytes(x[1],'big') if x[0] and len(x[1])==32 else None
