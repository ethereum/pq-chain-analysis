import json,sys,urllib.request
from eth_abi import encode,decode
from eth_utils import keccak
B=hex(26738500);U='http://127.0.0.1:8546/v4';MC='0xca11bde05977b3631167028862be2a173976ca11';M='0x7407974ddbf539e552f1d051e44573090912cc3d'
def mc(C):
    d='0x'+(keccak(text='tryAggregate(bool,(address,bytes)[])')[:4]+encode(['bool','(address,bytes)[]'],[False,C])).hex()
    r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':MC,'data':d},B]}).encode(),{'content-type':'application/json'}),timeout=300))
    return decode(['(bool,bytes)[]'],bytes.fromhex(r['result'][2:]))[0]
P=['0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2','0xc13e21b648a5ee794902342038ff3adab66be987']
s=lambda t:keccak(text=t)[:4]
L=[l.strip() for f in sys.argv[1:] for l in open(f)];L=list(dict.fromkeys(L));out={}
for i in range(0,len(L),40):
    C=[]
    for a in L[i:i+40]: C+=[(a,s('isModuleEnabled(address)')+encode(['address'],[M])),(a,s('getThreshold()')),(a,s('getOwners()'))]+[(p,s('getUserAccountData(address)')+encode(['address'],[a])) for p in P]
    R=mc(C)
    for j,a in enumerate(L[i:i+40]):
        r=R[5*j:5*j+5];en=r[0][0] and len(r[0][1])==32 and int.from_bytes(r[0][1],'big')==1
        out[a]=dict(on=en,t=int.from_bytes(r[1][1],'big'),o=len(decode(['address[]'],r[2][1])[0]) if r[2][0] else 0,p=[list(decode(['uint256']*6,x[1])) if x[0] else None for x in r[3:]])
json.dump(out,open('r.json','w'))
on={a:v for a,v in out.items() if v['on']};c=sum(p[0] for v in on.values() for p in v['p'] if p)/1e8;d=sum(p[1] for v in on.values() for p in v['p'] if p)/1e8
print(len(out),len(on),f'col {c/1e6:.1f}M debt {d/1e6:.1f}M net {(c-d)/1e6:.1f}M')
for a,v in sorted(on.items(),key=lambda x:-sum(p[0]-p[1] for p in x[1]['p'] if p))[:15]: print(a,v['t'],v['o'],[(round(p[0]/1e14,2),round(p[1]/1e14,2)) for p in v['p'] if p])
