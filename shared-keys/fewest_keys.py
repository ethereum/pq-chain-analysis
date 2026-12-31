# wallets that fall to fewer keys than they ask for: an owner that is a contract which another owner's key controls
import sys,re,glob,json,itertools,os
from eth_abi import encode,decode
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/dten/stake.py').read().split("WR='0x0000")[0])
B=hex(26740000); M='0xca11bde05977b3631167028862be2a173976ca11'; HX='0x5f5b80361460135780353b8152602001600156'+'5b365ff3'
def mc(cs,n=120):
    if not cs: return []
    if len(cs)>n: return [x for j in range(0,len(cs),n) for x in mc(cs[j:j+n],n)]
    d=s4('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[[(a,True,c) for a,c in cs]]); r=(rp('eth_call',[{'to':M,'data':'0x'+d.hex()},B]) or {}).get('result')
    if r: return list(decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0])
    return [(False,b'')] if len(cs)==1 else mc(cs[:len(cs)//2],n)+mc(cs[len(cs)//2:],n)
def sizes(A):
    R={}
    for j in range(0,len(A),400):
        a=A[j:j+400]; r=bytes.fromhex(rp('eth_call',[{'to':'0x'+'fe'*20,'data':'0x'+''.join(x[2:].rjust(64,'0') for x in a)},B,{'0x'+'fe'*20:{'code':HX}}])['result'][2:]); R.update({x:int.from_bytes(r[32*i:32*i+32],'big') for i,x in enumerate(a)})
    return R
SAFE={}; SZ={}; CTL={}
def safes(A):
    A=[a for a in A if a not in SAFE]; r=mc([(a,s4(f)) for a in A for f in('getOwners()','getThreshold()','required()')])
    for i,a in enumerate(A):
        o,t,q=r[3*i:3*i+3]; SAFE[a]=None
        try:
            ow=list(decode(['address[]'],o[1])[0]); th=int.from_bytes((t[1] if t[0] and t[1] else q[1])[:32],'big')
            if ow and 0<th<=len(ow): SAFE[a]=(th,ow)
        except Exception: pass
PR=k(b'PROPOSER_ROLE'); 
def ctl(A):
    # contracts that aren't multisigs: who orders for them (timelock proposers and executors, admin, owner)
    A=[a for a in A if a not in CTL]
    fs=[s4('getRoleMemberCount(bytes32)')+PR,s4('admin()'),s4('owner()'),s4('getMinDelay()'),s4('delay()')]
    r=mc([(a,f) for a in A for f in fs]) if A else []
    for i,a in enumerate(A):
        x=[int.from_bytes(z[1][:32],'big') if z[0] and len(z[1])>=32 else None for z in r[5*i:5*i+5]]; w=[]
        if x[0]: w=['0x'+z[1][12:32].hex() for z in mc([(a,s4('getRoleMember(bytes32,uint256)')+PR+n.to_bytes(32,'big')) for n in range(min(x[0],20))])]
        elif x[1] and x[1]<2**160: w=[f'0x{x[1]:040x}']
        elif x[2] and x[2]<2**160: w=[f'0x{x[2]:040x}']
        CTL[a]=(w,x[3] if x[3] is not None else x[4])
def sets(a,seen=()):
    if a in seen: return []
    if SZ.get(a,0) in(0,23): return [frozenset([a])]
    if SAFE.get(a):
        t,ow=SAFE[a]; opts=[o for o in (sets(x,seen+(a,)) for x in ow) if o]
        if all(len(o)==1 and len(o[0])==1 for o in opts): 
            u=[next(iter(o[0])) for o in opts]
            if len(u)<=9: return [frozenset(c) for c in itertools.combinations(u,t)]
            return [frozenset(u[i:i+t]) for i in range(len(u)-t+1)]
        best=set()
        for c in itertools.combinations(opts,t):
            for p in itertools.islice(itertools.product(*[sorted(x,key=len)[:60] for x in c]),4000): best.add(frozenset().union(*p))
            if len(best)>60000: break
        return sorted(best,key=len)[:300]
    return [s for w in CTL.get(a,([],0))[0] for s in sets(w,seen+(a,))]
if __name__=='__main__':
    W={}
    for f in glob.glob('triage/*.md')+glob.glob('findings/*.md'):
        s=open(f).read()
        if re.search(r'getOwners\(\)|getThreshold\(\)|required\(\)',s): W.setdefault(re.search(r"^  address: \W?(0x[0-9a-f]{40})",s,re.M)[1],f)
    for x in json.load(open('/home/user/workspace/repo/.amp/in/orb-backup/dval/todo.json')): 
        if x[2]: W.setdefault(x[0],'uncarded '+str(x[1])+' ETH')
    L=list(W); print(len(L),'wallets',flush=True); todo=L
    for d in range(4):
        safes(todo); ow=[o for a in todo if SAFE.get(a) for o in SAFE[a][1]]+[w for a in todo for w in CTL.get(a,([],))[0]]
        n=[o for o in dict.fromkeys(ow) if o not in SZ]; SZ.update(sizes(n)); todo=[o for o in n if SZ[o] not in(0,23)]; safes(todo); ctl([o for o in todo if not SAFE.get(o)]); print(d,len(n),len(todo),flush=True)
        SZ.update({a:1 for a in L if a not in SZ})
        if not todo: break
    m=0
    for a in L:
        if not SAFE.get(a): continue
        t,ow=SAFE[a]; c=[o for o in ow if SZ.get(o,0) not in(0,23)]
        if not c: continue
        m+=1; S=sets(a)
        if not S: print('??',a,W[a],t,'of',len(ow),[(o[:10],SAFE.get(o) and SAFE[o][0],CTL.get(o)) for o in c]); continue
        z=min(S,key=len); un=[o[:10] for o in c if not SAFE.get(o) and not CTL.get(o,([],))[0]]
        if len(z)<t or un or any(not SAFE.get(o) for o in c): print('**' if len(z)<t else '  ',a,W[a],'|',t,'of',len(ow),'| fewest keys',len(z),'| contract owners',[(o[:10],f'{SAFE[o][0]}/{len(SAFE[o][1])}' if SAFE.get(o) else CTL.get(o)) for o in c])
    print(m,'wallets with a contract among the owners; END')
