# releases: each priced pool pays on the word of each off-ramp, for the most the lane's limit allows now
import sys; sys.path.insert(0,'.')
from fix19 import ec,sl,DEAD
from hold import *
J=json.load(open('/tmp/dv/ccip.json')); rows=[y for y in json.load(open('/tmp/dv/ccip_pools.json')) if y['usd']>1000]
def lim(p,s):
    r=ec(p,sl('getCurrentInboundRateLimiterState(uint64)')+'%064x'%s); return decode(['(uint128,uint32,bool,uint128,uint128)'],bytes.fromhex(r[1][2:]))[0] if r[0]=='ok' and len(r[1])>=322 else None
def rp(p,s):
    for f in ('getRemotePools(uint64)','getRemotePool(uint64)'):
        r=ec(p,sl(f)+'%064x'%s)
        if r[0]=='ok':
            try: x=decode(['bytes[]' if 'Pools' in f else 'bytes'],bytes.fromhex(r[1][2:]))[0]; return x[0] if isinstance(x,(tuple,list)) else x
            except Exception: pass
def rel(p,t,s,of,amt):
    d=sl('releaseOrMint((bytes,uint64,address,uint256,address,bytes,bytes,bytes))')+encode(['(bytes,uint64,address,uint256,address,bytes,bytes,bytes)'],[(b'\x11'*32,s,DEAD,amt,t,rp(p,s),b'',b'')]).hex(); return d,ec(p,d,of)
if __name__=='__main__':
    O={}
    for s,a in J['of']: O.setdefault(a,[]).append(s)
    out=[]
    for of in ('0x408428bca0e24a25ac8baac1b70f64af257717c3','0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5','0xfc92c3b8a374f70cb46cf884d4f02bb120f0f0a3','0x6b4b6359dd5b47cdb030e5921456d2a0625a9ebd','0x66d84feded0e51aeb47ced1bb2fc0221ae8d7c12'):
        for y in sorted(rows,key=lambda y:-y['usd']):
            best=None
            for s in O[of]:
                if int(ec(y['p'],sl('isSupportedChain(uint64)')+'%064x'%s)[1] or '0x0',16)!=1: continue
                l=lim(y['p'],s); b=int(ec(y['t'],sl('balanceOf(address)')+A(y['p']))[1],16); a=b if l and not l[2] else min(b,l[0]) if l else 0
                if a and (best is None or a>best[1]): best=(s,a)
                if best and best[1]==b: break
            if not best: print(of[:10],y['sym'],'no lane'); continue
            d,r=rel(y['p'],y['t'],best[0],of,best[1]); print(of[:10],y['sym'],'lane',best[0],'amount %.6g'%best[1],r[0],r[1][:90],flush=True); out.append((of,y['p'],y['t'],best,d,r))
    json.dump(out,open('/tmp/dv/ccip_rel.json','w')); print('END')
