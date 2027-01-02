import re,json,subprocess
from lib7 import *
from home10 import cd as CD
src=open('cmpr.py').read().replace("print(","(lambda *a,**k:None)(");exec(src)
t=open('routes-all.out').read();N2={}
for b in re.split(r'(?m)^== ',t)[1:]:
    h,*r=b.strip().split('\n');N2[h.split()[0]]=(int(h.split()[1]),r)
def ec(p,b):
    return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[p,hex(b)]}).encode(),{'content-type':'application/json'}),timeout=60))
import glob
for l in low:
    w,_,k,_,(mn,ch),_,nr=l;b,r=N2[w];s=open(f'./findings/{w}.md').read();a=re.search(r'address: ["\']?(0x[0-9a-f]{40})',s)[1]
    al=[x for x in r if re.match(r'\s+\d+ 3\d{4} ',x) and int(x.split()[0])<k];o=[]
    for x in al:
        e=int(x.split()[1]);p=ec({'to':a,'data':CD('peers(uint32)',e)},b)['result']
        for amt in (10**6,):
            m=bytes.fromhex('99'*20).rjust(32,b'\0')+amt.to_bytes(8,'big')
            q=ec({'from':EP,'to':a,'data':CD('lzReceive((uint32,bytes32,uint64),bytes32,bytes,address,bytes)',(e,bytes.fromhex(p[2:]),10**9),b'\1'*32,m,'0x'+'99'*20,b'')},b)
        sw=ec({'to':a,'data':CD('selectorToChains(uint32)',e)},b).get('result') or ec({'to':a,'data':CD('idToChains(uint32)',e)},b).get('result')
        o.append((x.split()[0]+' keys',x.split()[2],'ACCEPTS' if 'result' in q else 'refuses '+str(q['error'].get('data') or q['error'])[:70],('allow '+sw[2:][:64][-1]) if sw and len(sw)>66 else ''))
    print(w[:-9],b,'card',k,'of',nr,*o,flush=True)
print('---- no number on the front')
for w,(b,r) in N2.items():
    s=open(f'./findings/{w}.md').read();f=re.search(r'## What happens\n\n(.*)',s)[1]
    if re.findall(r'(?:recovers?|derives?|forges?) (?:any |only )?(two|three|four|five|six|seven|eight|nine)',f): continue
    R=[int(x.split()[0]) for x in r if re.match(r'\s+\d+ 3\d{4} ',x)]
    if R and len(set(R))>1: print(w,sorted(R)[:8],'|',f[-170:])
