from reach import *
import urllib.request,time
RPC='http://127.0.0.1:8546/s4338'; B=hex(26740000)
def rpc(q):
    out=[]
    for i in range(0,len(q),20):
        body=[{'jsonrpc':'2.0','id':j,'method':m,'params':p+[B]} for j,(m,p) in enumerate(q[i:i+20])]
        for k in range(5):
            try: r=json.load(urllib.request.urlopen(urllib.request.Request(RPC,json.dumps(body).encode(),{'Content-Type':'application/json'}),timeout=90)); break
            except Exception: time.sleep(3); r=[]
        m={x['id']:x.get('result') for x in r}; out+=[m.get(j) for j in range(len(body))]
    return out
F=json.load(open(O+'facts.json'))['ms']; I={m:(F[m]['thr'],F[m]['owners']) for m in F}; KIND={}
todo={o for t,ow in I.values() for o in ow}
while todo:
    l=sorted(todo); c=rpc([('eth_getCode',[a]) for a in l]); nx=[]
    for a,x in zip(l,c):
        KIND[a]='eoa' if x=='0x' else 'eoa7702' if x and x.startswith('0xef0100') else 'none' if x is None else 'code'
        if KIND[a]=='code': nx.append(a)
    r=rpc([('eth_call',[{'to':a,'data':s}]) for a in nx for s in('0xe75235b8','0xa0e67e2b')]); todo=set()
    for i,a in enumerate(nx):
        t,o=r[2*i],r[2*i+1]
        if t and len(t)==66 and o and len(o)>=130: I[a]=(int(t,16),['0x'+o[130+64*k+24:130+64*k+64] for k in range(int(o[66:130],16))]); todo|={x for x in I[a][1] if x not in KIND}
def need(m,seen=()):
    # smallest set of plain keys, greedy over distinct keys; contracts that aren't multisigs are listed apart
    if m in seen: return None
    if m not in I: return {m} if KIND.get(m,'').startswith('eoa') else None
    t,ow=I[m]; c=[s for s in (need(o,seen+(m,)) for o in ow) if s is not None]
    if len(c)<t: return None
    best=None
    import itertools
    for comb in (itertools.combinations(c,t) if len(c)<=15 else [sorted(c,key=len)[:t]]):
        u=set().union(*comb)
        if best is None or len(u)<len(best): best=u
        if best and len(best)<=1: break
    return best
N={}
for m in F:
    s=need(m); N[m]=len(s) if s else None; ow=F[m]['owners']; print(m[:10],F[m]['thr'],'/',F[m]['n'],'smallest number of keys',N[m],[(o[:10],f'{I[o][0]}/{len(I[o][1])}' if o in I else 'contract') for o in ow if KIND[o]=='code'])
json.dump({'n':N,'I':I,'K':KIND},open(O+'nest.json','w'))
