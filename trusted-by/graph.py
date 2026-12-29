from node import *
import re,os,pickle
from unpng import read
B=26732540
EX='5f3560601c803b805f5f843c5ff3';CD='0x'+'0'*36+'c0de'

# loop: i=0; while i!=calldatasize: mstore(i,sload(calldataload(i))); i+=32
SL='5f5b80361460'+'13'+'57'+'803554815260200160'+'01'+'56'+'5b'+'365ff3'
def getcodes(L,n=40):
    out={};i=0
    q=[L[i:i+n] for i in range(0,len(L),n)]
    while q:
        c=q.pop(0);d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(CD,True,bytes.fromhex(a[2:])) for a in c]]).hex()
        try: r=decode(['(bool,bytes)[]'],bytes.fromhex(rpc('eth_call',[{'to':M,'data':d,'gas':'0x1dcd6500'},hex(B),{CD:{'code':'0x'+EX}}])[2:]))[0]
        except RuntimeError:
            if len(c)==1: out[c[0]]=b'';continue
            q[:0]=[c[:len(c)//2],c[len(c)//2:]];continue
        for a,x in zip(c,r): out[a]=x[1]
    return out
def slots(req,n=12000):
    """req {addr:[slot ints]} -> {addr:{slot:int}}"""
    out={};q=[];cur=[];k=0
    for a,s in req.items():
        for j in range(0,len(s),1500):
            p=s[j:j+1500];cur.append((a,p));k+=len(p)
            if k>=n or len(cur)>=60: q.append(cur);cur=[];k=0
    if cur:q.append(cur)
    while q:
        c=q.pop(0);d='0x82ad56cb'+encode(['(address,bool,bytes)[]'],[[(a,True,b''.join(x.to_bytes(32,'big') for x in s)) for a,s in c]]).hex()
        try: r=decode(['(bool,bytes)[]'],bytes.fromhex(rpc('eth_call',[{'to':M,'data':d,'gas':'0x1dcd6500'},hex(B),{a:{'code':'0x'+SL} for a,_ in c if a!=M}])[2:]))[0]
        except RuntimeError as e:
            if len(c)==1: print('slot fail',c[0][0],e);continue
            q[:0]=[c[:len(c)//2],c[len(c)//2:]];continue
        for (a,s),x in zip(c,r):
            o=out.setdefault(a,{})
            for i,t in enumerate(s):
                v=int.from_bytes(x[1][32*i:32*i+32],'big')
                if v:o[t]=v
    return out
def pushes(code):
    i=0;n=len(code);p20=set();p32=set()
    while i<n:
        o=code[i]
        if 0x60<=o<=0x7f:
            w=o-0x5f;v=code[i+1:i+1+w]
            if w==20:p20.add(v.hex())
            elif w==32:
                if not any(v[:12]) and any(v[12:18]):p20.add(v[12:].hex())
                else:p32.add(int.from_bytes(v,'big'))
            i+=w
        i+=1
    if n<700:  # clones with appended arguments
        for m in re.finditer(rb'(?=(.{20}))',code[-200:],re.S): p20.add(m.group(1).hex())
    return p20,p32
def words(v):
    h=v.to_bytes(32,'big');return {h[i:i+20].hex() for i in range(13) if any(h[i:i+6])}
class G:
    def __init__(s): s.code={};s.st={};s.ref={}
    def load(s,L):
        L=[a for a in L if a not in s.ref]
        c=getcodes([a for a in L if a not in s.code]);s.code.update(c)
        L=[a for a in L if s.code[a]]
        IMP=0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
        BCN=0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50
        base=list(range(0,140))+[IMP,BCN]
        # first pass
        st=slots({a:base for a in L});imp={}
        for a in L:
            o=st.get(a,{});t=[f'0x{o[IMP]&(2**160-1):040x}'] if IMP in o else []
            if len(s.code[a])<700:
                t+=['0x'+x for x in pushes(s.code[a][:200])[0]]
                if 0 in o: t.append(f'0x{o[0]&(2**160-1):040x}')
            imp[a]=t
        need={x for t in imp.values() for x in t if x not in s.code}
        s.code.update(getcodes(sorted(need)))
        req={}
        for a in L:
            sl=set()
            for x in [a]+imp[a]:
                for v in pushes(s.code.get(x,b''))[1]:
                    if v>2**64 and v<2**256-2**64: sl.update(range(v,min(v+12,2**256)))
            for k,v in st.get(a,{}).items():
                if k<300 and 0<v<=60:
                    h=int.from_bytes(keccak(k.to_bytes(32,'big')),'big');sl.update(range(h,h+min(v,30)))
            sl=sorted(sl)[:1500]
            if sl:req[a]=sl
        s2=slots(req)
        for a in L:
            o=st.get(a,{});o.update(s2.get(a,{}));s.st[a]=o
            r=set(pushes(s.code[a])[0])
            for x in imp[a]: r|=pushes(s.code.get(x,b''))[0]
            for v in o.values(): r|=words(v)
            s.ref[a]={'0x'+x for x in r}
if __name__=='__main__':
    R=set(json.load(open('/tmp/w9/rich_eth.json')))
    for i in range(1,15):
        s=read(f'/tmp/w9/k{i}.png').decode();h=re.search(r'\\n\d+\\t([0-9a-f]+)',s).group(1)
        for j in range(0,len(h)-39,40): R.add('0x'+h[j:j+40])
    json.dump(sorted(R),open('/tmp/w9/rich.json','w'))
    S={l.strip() for l in open('/tmp/w9/tcset.txt') if l.strip()}
    print('rich',len(R),'cards',len(S),'rich cards in set',len(R&S),flush=True)
    g=G();L=sorted(R)
    import time,collections;t0=time.time();g.code=getcodes(L);print('codes',time.time()-t0,flush=True);n=collections.Counter();K=[]
    for a in L:
        c=g.code[a];n[c]+=1
        if c and n[c]<=6:K.append(a)
    L=K;print('distinct',len(n),'kept',len(L),flush=True)
    for i in range(0,len(L),400): g.load(L[i:i+400]);print(i,int(time.time()-t0),flush=True)
    pickle.dump((g.code,g.st,g.ref),open('/tmp/w9/g0.pkl','wb'))
    h1={}
    for a in L:
        for x in g.ref.get(a,()):
            if x in S and x!=a: h1.setdefault(x,[]).append(a)
    json.dump(h1,open('/tmp/w9/h1.json','w'))
    print('cards hit',len(h1))
    for k,v in sorted(h1.items(),key=lambda t:-len(t[1]))[:40]: print(k,len(v))
