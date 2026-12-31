import sys,json,urllib.request,collections
sys.path.insert(0,'/tmp/w14/fl');sys.path.insert(0,'/tmp/w14/sf')
from fin3 import F,O,R,SO
from whose import money,code,nonce
def call(a,sel,b):
    d=json.dumps({"jsonrpc":"2.0","id":1,"method":"eth_call","params":[{"to":a,"data":sel},hex(b)]}).encode()
    r=json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v',d,{'content-type':'application/json'}),timeout=60)).get('result') or '0x'; return r[2:]
def owners(a,b):
    r=call(a,'0xa0e67e2b',b); return [ '0x'+r[128+64*i+24:192+64*i] for i in range(int(r[64:128],16))] if len(r)>128 else []
C='01c83632 1676d237 2c2f7642 44ac1031 616de58c 6995dee9 6cd3e2ac 84101448 86f4d92b 8b43b285 9325cc41 9eeb2a29 aa12bad4 b3897eb4 c707bd8a'.split()
C=sys.argv[1:] or C
for p in C:
    s=next(x for x in R if x[2:10]==p);ow=set(O[s])
    print('=====',p,'H',round(R[s][2]) if isinstance(R[s][2],(int,float)) else '',flush=True)
    for a in F[s]:
        if not SO.get(a) or set(SO[a])!=ow or F[s][a][0]<=1000 or a==s: continue
        E=money(a);i=collections.defaultdict(float);u=collections.defaultdict(float);pay=[]
        for f,t,v,h,b,ts in E:
            if t==a: i[f]+=v
            elif f==a:
                u[t]+=v
                if t==s and v>1000: pay.append((b,v,h))
        for b,v,h in sorted(pay,key=lambda x:-x[1])[:4]:
            b=int(b);x=owners(a,b);y=owners(s,b);print(f'  PAY {b} {v/1e3:,.0f}k {h} payer {int(call(a,"0xe75235b8",b) or "0",16)}/{len(x)} safe {int(call(s,"0xe75235b8",b) or "0",16)}/{len(y)} same-now {set(x)==ow} same-then {set(x)==set(y)}')
        T=sum(i.values()) or 1
        lab=lambda x:'OWNER' if x in ow else 'THIS' if x==s else 'EQSAFE' if SO.get(x) and set(SO[x])==ow else 'c%d'%code(x) if code(x) else 'k%d'%nonce(x)
        print('  payer',a,f'in {T/1e3:,.0f}k owner share {sum(v for x,v in i.items() if x in ow)/T:.1%}',[(x[:10],round(v/1e3),lab(x)) for x,v in sorted(i.items(),key=lambda y:-y[1])[:7] if v>1000],'OUT',[(x[:10],round(v/1e3),lab(x)) for x,v in sorted(u.items(),key=lambda y:-y[1])[:5] if v>1000],flush=True)
print('DONE')
