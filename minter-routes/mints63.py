# can each of the 63 mint today? one delivery of a small amount from the endpoint, at the card's block
import json,re,glob
from lib7 import *
from home10 import cd as CD
O=[x for x in json.load(open('/tmp/out106.json')) if x['keys_to_switch']!='1'];t=open('routes-all.out').read();bad=[]
def ec(p,b): return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[p,hex(b)]}).encode(),{'content-type':'application/json'}),timeout=60))
n=0
for x in O:
    w=x['card'];m=re.search(r'(?m)^== '+re.escape(w)+r' (\d+).*\n((?:   .*\n)+)',t);b=int(m[1]);e=sorted((int(k),int(z)) for k,z in re.findall(r'(?m)^\s+(\d+) (3\d{4}) ',m[2]));a=re.search(r'address: ["\']?(0x[0-9a-f]{40})',open(glob.glob(f'/home/user/wcap/findings/{w}.md')[0]).read())[1]
    res=[]
    for k,z in e:
        p=ec({'to':a,'data':CD('peers(uint32)',z)},b)['result'];ok=None
        for msg in (bytes.fromhex('99'*20).rjust(32,b'\0')+(10**6).to_bytes(8,'big'),((10**6<<160)+int('99'*20,16)).to_bytes(32,'big'),(10**6).to_bytes(32,'big')+bytes.fromhex('99'*20).rjust(32,b'\0')):
            q=ec({'from':EP,'to':a,'data':CD('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(z,bytes.fromhex(p[2:]),10**9),b'\1'*32,msg,'0x'+'99'*20,b'')},b)
            if 'result' in q: ok=True;break
            er=str(q['error'].get('data') or q['error'])[:200]
        res.append((z,ok,None if ok else er))
        if ok: break
    if any(r[1] for r in res): n+=1
    else: bad.append(w);print('REFUSES',w,res[0][2] if res else 'no route',flush=True)
print('mint today',n,'of',len(O),'refuse',len(bad))
