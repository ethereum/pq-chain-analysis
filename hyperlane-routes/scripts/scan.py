# every Hyperlane client not among the 699 read before: module per client, resolved over the domains it has routers for
import sys,json,collections; sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/d209b'); import os; os.chdir('/home/user/workspace/repo/.amp/in/orb-backup/d209b')
from hx import *
from eth_abi import encode,decode
O='/home/user/workspace/repo/.amp/in/orb-backup/'; AT=hex(26700000); MC='0xca11bde05977b3631167028862be2a173976ca11'
def multi(calls):
    out=[]
    for i in range(0,len(calls),60):
        ch=calls[i:i+60]; d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(t,True,bytes.fromhex(x[2:])) for t,x in ch]]).hex()
        for _ in range(4):
            r=rpc('eth_call',{'to':MC,'data':d},AT)
            if isinstance(r,str): break
        if not isinstance(r,str): out+=[(False,b'')]*len(ch); print('ERR',i,str(r)[:100]); continue
        out+=decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]
    return out
known=set(json.load(open(O+'d5187h/R.json'))['R']); C=[l.split() for l in open(O+'d6071/clients.txt')]; new=[(a,m) for a,m,_ in C if a not in known]
print('clients',len(C),'known',len(known),'new',len(new),flush=True)
S=lambda b:'0x'+b[1][-20:].hex() if b[0] and len(b[1])==32 else None
ism=multi([(a,'0xde523cf3') for a,_ in new]); mt=multi([(a,'0x6465e69f') for a,_ in new]); mb=multi([(a,'0xd5438eae') for a,_ in new]); ow=multi([(a,'0x8da5cb5b') for a,_ in new]); do=multi([(a,'0x440df4f4') for a,_ in new])
D=[]
for (a,m),i,t,b,o,d in zip(new,ism,mt,mb,ow,do):
    dom=None
    try: dom=list(decode(['uint32[]'],d[1])[0]) if d[0] else None
    except Exception: pass
    D.append(dict(a=a,m='0x'+m,ism=S(i),mt=(t[1].hex() if t[0] and t[1] else None),mb=S(b),own=S(o),dom=dom))
json.dump(D,open(O+'d6071/scan.json','w'))
print(collections.Counter(('ism' if x['ism'] and int(x['ism'],16) else 'zero' if x['ism'] else 'none','dom' if x['dom'] else 'nodom' if x['dom'] is not None else 'x','module' if x['mt'] else '') for x in D)); print('SDONE',flush=True)
