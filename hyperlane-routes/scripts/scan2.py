exec(open('/home/user/workspace/repo/.amp/in/orb-backup/d6071/scan.py').read().split("known=set(")[0])
known=set(json.load(open(O+'d5187h/R.json'))['R']); DE=json.load(open(O+'d5187h/R.json'))['default']
X8={x['a'] for x in json.load(open(O+'d6071/c2.json'))}
D={x['a']:x for x in json.load(open(O+'d6071/scan.json'))}
P=[a for a in open(O+'d6071/proxies.txt').read().split() if a not in known and a not in D]
S=lambda b:'0x'+b[1][-20:].hex() if b[0] and len(b[1])==32 else None
q=lambda sel,A:multi([(a,sel) for a in A])
for a,i,b,o,d in zip(P,q('0xde523cf3',P),q('0xd5438eae',P),q('0x8da5cb5b',P),q('0x440df4f4',P)):
    dom=None
    try: dom=list(decode(['uint32[]'],d[1])[0]) if d[0] else None
    except Exception: pass
    D[a]=dict(a=a,ism=S(i),mt=None,mb=S(b),own=S(o),dom=dom,proxy=True)
Z='0x'+'0'*40
cand=[x for x in D.values() if (x['dom'] or (x['dom'] is None and x['ism'] and x['ism']!=Z and not x['mt'])) and x['mb'] and x['mb'] in DE]
print('proxies',len(P),'cand',len(cand),'with routers',sum(bool(x['dom']) for x in cand),'mailbox unknown',sum(1 for x in D.values() if x['dom'] and x['mb'] not in DE),flush=True)
MT={}; C={}
def one(to,d):
    k=(to,d)
    if k not in C:
        for _ in range(4):
            r=rpc('eth_call',{'to':to,'data':d},AT)
            if isinstance(r,str) or 'revert' in str(r): break
        C[k]=r if isinstance(r,str) else None
    return C[k]
def sel(s): return subprocess_sel[s]
from Crypto.Hash import keccak
sg=lambda s:'0x'+keccak.new(digest_bits=256,data=s.encode()).hexdigest()[:8]
R_,A_=sg('route(bytes)'),sg('modulesAndThreshold(bytes)')

MTY={}; ND={}
def msg(d,f,rec): return encode(['bytes'],[b'\3'+(1).to_bytes(4,'big')+d.to_bytes(4,'big')+b'\1'*32+(1).to_bytes(4,'big')+bytes(12)+bytes.fromhex(rec[2:])+b'\1'.rjust(32,b'\0')+(10**27 if f else 1).to_bytes(32,'big')]).hex()
fr={}
for x in cand:
    root=x['ism'] if x['ism'] and x['ism']!=Z else DE.get(x['mb'])
    for d in (x['dom'] or [8453,42161,10,56,1399811149]):
        for f in (0,1): fr.setdefault((root,d,f),x['a'])
for lv in range(9):
    fr={k:v for k,v in fr.items() if k not in ND and k[0] and k[0]!=Z}
    if not fr: break
    I=sorted({k[0] for k in fr}-set(MTY))
    for i,(ok,r) in zip(I,multi([(i,'0x6465e69f') for i in I])): MTY[i]=int(r.hex(),16) if ok and len(r)==32 else -1
    ks=[k for k in fr if MTY[k[0]] in(1,2)]
    for k in fr:
        if k not in ks: ND[k]=('M',k[0]) if MTY[k[0]] in(3,4,5) else ('O',k[0],MTY[k[0]])
    res=multi([(k[0],(R_ if MTY[k[0]]==1 else A_)+msg(k[1],k[2],fr[k])) for k in ks]); nx={}
    for k,(ok,r) in zip(ks,res):
        if not ok or len(r)<32: ND[k]=('?',k[0]); continue
        if MTY[k[0]]==1: L=['0x'+r[-20:].hex()]; ND[k]=('R',k[0],L)
        else: L,th=decode(['address[]','uint8'],r); L=[z.lower() for z in L]; ND[k]=('A',k[0],L,th)
        for z in L: nx.setdefault((z,k[1],k[2]),fr[k])
    print('level',lv,len(fr),flush=True); fr=nx
def leaves(i,d,f,rec): return (i,d,f)
def flat(k,dep=0):
    t=ND.get(k)
    if not t or dep>9: return set()
    if t[0]=='M': return {t[1]}
    if t[0] in 'RA': return set().union(*[flat((z,k[1],k[2]),dep+1) for z in t[2]])
    return set()
OUT=[]
for n,x in enumerate(cand):
    root=x['ism'] if x['ism'] and x['ism']!=Z else DE.get(x['mb']); hit=collections.defaultdict(list)
    for d in (x['dom'] or [8453,42161,10,56,1399811149]):
        for f in (0,1):
            for z in flat(leaves(root,d,f,x['a'])) & X8: hit[z].append([d,f])
    if hit: OUT.append({**x,'root':root,'hit':hit}); 
    if n%25==0: print(n,len(OUT),len(C),flush=True); json.dump(OUT,open(O+'d6071/newroutes.json','w'))
json.dump([OUT,[[list(k),list(v)] for k,v in ND.items()]],open(O+'d6071/newroutes.json','w')); print('found',len(OUT),'S2DONE')
