# kind.py U.json OUT: which of these are Safes (getOwners and getThreshold answer and VERSION or 170-173 byte proxy), with owners, threshold, guard, modules
import json,sys
from eth_abi import decode
from price import mc,sel,u,rpc,B
U=json.load(open(sys.argv[1]));A=[o['a'] for o in U]
g=mc([(a,sel('getOwners()')) for a in A],100);t=mc([(a,sel('getThreshold()')) for a in A],200);v=mc([(a,sel('VERSION()')) for a in A],200)
m=mc([(a,sel('getModulesPaginated(address,uint256)')+(1).to_bytes(32,'big')+(20).to_bytes(32,'big')) for a in A],100)
G=mc([(a,sel('getStorageAt(uint256,uint256)')+bytes.fromhex('4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8')+(1).to_bytes(32,'big')) for a in A],200)
n=0
def D(ty,r):
    try: return decode(ty,r[1]) if r[0] else None
    except Exception: return None
for o,a,b,c,d,e in zip(U,g,t,v,m,G):
    w=D(['address[]'],a);o['safe']=bool(w and u(b) and D(['string'],c))
    if o['safe']:
        n+=1;o['own']=list(w[0]);o['k']=u(b);o['ver']=D(['string'],c)[0];q=D(['address[]','address'],d);o['mod']=list(q[0]) if q else None
        z=D(['bytes'],e);o['guard']='0x'+z[0][-20:].hex() if z and int.from_bytes(z[0],'big') else ''
json.dump(U,open(sys.argv[2],'w'));print(len(U),'safes',n)
