from reach import *
import urllib.request,time
from eth_abi import encode
RPC='http://127.0.0.1:8546/s4338'; B=hex(26740000); ST='0x00000000000000000000000000000000deadbeef'
def calls(q):
    out=[]
    for i in range(0,len(q),15):
        body=[{'jsonrpc':'2.0','id':j,'method':'eth_call','params':[{'from':f,'to':t,'data':d},B]} for j,(f,t,d) in enumerate(q[i:i+15])]
        r=[]
        for k in range(6):
            try:
                r=json.load(urllib.request.urlopen(urllib.request.Request(RPC,json.dumps(body).encode(),{'Content-Type':'application/json'}),timeout=90)); break
            except Exception as e: time.sleep(3)
        m={x['id']:x for x in r}
        for j in range(len(body)):
            x=m.get(j,{}); out.append('OK' if 'result' in x else (str(x.get('error',{}).get('message'))[:60] if x else 'NO ANSWER'))
    return out
ad=lambda *a,s='':'0x'+s+encode(['address']*len(a),list(a)).hex()
def impl(a):
    x=IM.get(a)
    return x if isinstance(x,str) and len(x)==42 else None
if __name__=='__main__':
    todo=[]
    for m,t in R.items():
        for a,(p,k) in t.items():
            c=list(p)+[m]; i=impl(a) or impl(p[0] if p else a)
            i=i or a
            e=encode(['address','bytes'],[i,b'']).hex(); e3=encode(['address','address','bytes'],[a,i,b'']).hex()
            for f in c+[ST]:
                if f in(m,ST) or f in c:
                    todo+=[(m,a,f,'upgradeTo',a,'0x3659cfe6'+encode(['address'],[i]).hex()),(m,a,f,'upgradeToAndCall',a,'0x4f1ef286'+e)]
                    for pa in p:
                        if pa!=f and code(pa) and '99a88ec4' in code(pa): todo.append((m,a,f,'PA.upgrade',pa,ad(a,i,s='99a88ec4')))
                        if pa!=f and '9623609d' in code(pa): todo.append((m,a,f,'PA.upgradeAndCall',pa,'0x9623609d'+e3))
    print(len(todo),flush=True); r=calls([(f,t,d) for _,_,f,_,t,d in todo]); out=[x[:5]+(y,) for x,y in zip(todo,r)]
    json.dump(out,open(O+'run.json','w')); st={(m,a,n) for m,a,f,n,t,y in out if f==ST and y=='OK'}
    for m,t in sorted(R.items(),key=lambda x:-sum(V[a] for a in x[1])):
        for a in t:
            g=[(f[:10] if f!=m else 'MULTISIG',n) for mm,aa,f,n,_,y in out if (mm,aa)==(m,a) and y=='OK' and f!=ST and (m,a,n) not in st]
            print(m[:10],a[:10],round(V[a]/1e6),g or 'none', 'stranger too' if any((m,a,n) in st for n in('upgradeTo','upgradeToAndCall')) else '','noans' if any(y=='NO ANSWER' for mm,aa,_,_,_,y in out if (mm,aa)==(m,a)) else '')
