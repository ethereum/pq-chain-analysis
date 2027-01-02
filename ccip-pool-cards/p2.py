import sys,json; O='/home/user/workspace/repo/.amp/in/orb-backup'; sys.path[:0]=[O+'/t4654',O+'/t4582']
from mc import mc,W,A,k,decode,encode,rpc
from collections import defaultdict
N=26700000; D=json.load(open('/tmp/t10/pools.json')); MC='0xca11bde05977b3631167028862be2a173976ca11'; CODE=rpc('eth_getCode',MC,hex(N)); DEAD='0x'+'0'*36+'dead'
SG=k('releaseOrMint((bytes,uint64,address,uint256,address,bytes,bytes,bytes))')[:8]
bm=mc([(d['t'],k('getBonusMultiplier()')[:8]) for d in D],n=N)
def data(i,l,a):
    d=D[i]; pd=bm[i] if 'FUSD' in d['tv'] and bm[i] else b''
    return bytes.fromhex(SG)+encode(['(bytes,uint64,address,uint256,address,bytes,bytes,bytes)'],[(b'\x11'*32,l['s'],DEAD,a,d['t'],bytes.fromhex(l['rp'] or ''),pd,b'')])
def batch(of,Q):
    if not Q: return []
    r=rpc('eth_call',{'to':of,'data':'0xbce38bd7'+encode(['bool','(address,bytes)[]'],[False,Q]).hex(),'gas':hex(500000000)},hex(n) if False else hex(N),{of:{'code':CODE}})
    if r.startswith('ERR'):
        if len(Q)==1: return [(False,b'ERR')]
        h=len(Q)//2; return batch(of,Q[:h])+batch(of,Q[h:])
    return decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]
def run(jobs):
    """jobs: (i, lane, of, amount) -> ok/err; one pool at most once per call"""
    res={}; by=defaultdict(list)
    for j in jobs: by[j[2]].append(j)
    for of,J in by.items():
        while J:
            seen=set(); now=[]; rest=[]
            for j in J: (rest if j[0] in seen or len(now)>=80 else now).append(j); seen.add(j[0]) if j in now[-1:] else None
            for j,(ok,x) in zip(now,batch(of,[(D[j[0]]['p'],data(j[0],j[1],j[3])) for j in now])): res[(j[0],j[1]['s'],of,j[3])]=(ok,x.hex()[:136])
            J=rest
    return res
if __name__=='__main__':
    U=[i for i,d in enumerate(D) if not d['card'] or '-all' in sys.argv]; jobs=[]
    for i in U:
        d=D[i]; lock='Lock' in d['tv'] or 'lock' in d['tv']
        for l in d.get('L',[]):
            lim=l['lim'][0] if l['lim'] and l['lim'][2] else None
            a=min(x for x in (lim,d['bal'] if lock else None,None if lock else (max(d['sup'],10**d['dec'])) ) if x is not None)
            for of in l['of']:
                if a: jobs.append((i,l,of,a))
                jobs.append((i,l,of,1))
    print('uncarded',len(U),'jobs',len(jobs),flush=True); R=run(jobs); json.dump([[*k_,*v] for k_,v in R.items()],open('/tmp/t10/sim.json','w'))
    print('ok',sum(v[0] for v in R.values()),'of',len(R))
