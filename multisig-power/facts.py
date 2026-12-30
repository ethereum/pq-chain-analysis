# threshold, owners, delays, Safe modules/guards, proxies for each multisig and path contract
from reach import *
import urllib.request,time
RPC='http://127.0.0.1:8546/s4338'; B=hex(26740000)
def batch(q):
    out=[]
    for i in range(0,len(q),20):
        body=[{'jsonrpc':'2.0','id':j,'method':'eth_call','params':[{'to':t,'data':d},B]} for j,(t,d) in enumerate(q[i:i+20])]
        for k in range(5):
            try:
                r=json.load(urllib.request.urlopen(urllib.request.Request(RPC,json.dumps(body).encode(),{'Content-Type':'application/json'}),timeout=60)); break
            except Exception as e: time.sleep(3); r=[]
        m={x['id']:x.get('result') for x in r}; out+=[m.get(j) for j in range(len(body))]
    return out
if __name__!="__main__": ms=[]
S0={'thr':'0xe75235b8','own':'0xa0e67e2b','req':'0xdc8452cd'}
D0={'getMinDelay':'0xf27a0c92','delay':'0x6a42b8f8','defaultAdminDelay':'0xcc8463c8','MIN_DELAY':'0x3e47d6f3','minDelay':'0xc63c4e9b'}
ms=list(R); q=[(m,s) for m in ms for s in S0.values()]; r=batch(q); F={}
for i,m in enumerate(ms):
    t,o,rq=r[3*i:3*i+3]; n=lambda x:int(x,16) if x and len(x)==66 else None
    F[m]={'thr':n(t) or n(rq),'n':int(o[66:130],16) if o and len(o)>=130 else None,'owners':['0x'+o[130+64*k+24:130+64*k+64] for k in range(int(o[66:130],16))] if o and len(o)>=130 else []}
pc=sorted({x for t in R.values() for a,(p,k) in t.items() for x in (a,)+tuple(p)}); q=[(c,s) for c in pc for s in D0.values()]; r=batch(q); DL={}
for i,c in enumerate(pc):
    v={k:int(x,16) for k,x in zip(D0,r[5*i:5*i+5]) if x and len(x)==66 and int(x,16)<1e9}
    if v: DL[c]=v
json.dump({'ms':F,'delay':DL},open(O+'facts.json','w'))
S=sorted(R,key=lambda m:-sum(V[a] for a in R[m]))
for m in S:
    print(m[:10],F[m]['thr'],'/',F[m]['n'],round(sum(V[a] for a in R[m])/1e6),end=' ')
    for a in sorted(R[m],key=lambda a:-V[a])[:4]:
        p,k=R[m][a]; print('|',a[:10],round(V[a]/1e6),'>'.join(k),*(f'{x[:10]}:{max(DL[x].values())/3600:g}h' for x in (a,)+tuple(p) if x in DL),end=' ')
    print()
