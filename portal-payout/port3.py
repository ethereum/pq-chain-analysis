from d1 import *
ad=lambda x:'0x'+x[-40:] if isinstance(x,str) and len(x)==66 else str(x)[:40]
def c(a,s,ar=(),h=B): 
    r=node('eth_call',[{'to':a,'data':cd(s,ar)},h]); return r if isinstance(r,str) else 'ERR'
es=json.load(open('port/escrow.json')); cons=json.load(open('port/consumers-at-block.json'))
for o in ('0x1e1d73536a081ef2f355d29794547a9770aeb1e0','0x70a3e3112467e177585ef070b63521c9368f9aa1'):
  for x in sorted(es[o]['chains'],key=lambda q:-(q['usd'] or 0)):
    r=[]
    for h in (26438999,26700000):
        h=hex(h); f=x['factory']; t=x['respected'] or 1; g=None
        gc=c(f,'gameCount()',(),h); 
        if gc=='ERR': r.append('nofactory'); continue
        n=int(gc,16)
        for i in range(n-1,max(n-6,-1),-1):
            y=c(f,'gameAtIndex(uint256)',(i,),h)
            if y!='ERR': g=ad('0x'+y[130:194]); ty=int(y[2:66],16); ts=int(y[66:130],16); break
        r.append((ty,c(g,'absolutePrestate()',(),h)[:14],n,ts))
    print(x['chain_id'],x['usd'],f[:10],r,flush=True)
