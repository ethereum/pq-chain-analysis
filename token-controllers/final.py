# final.py: multisigs that control a large token, by what their keys do to it, with their cards
import json,sys,os,re,subprocess,tarfile,io
sys.argv=['x','0'];src=open('report.py').read();exec(src[:src.index("rows=[]")])
sys.path[:0]=['../hold2'];from price import mc,sel,rpc,B,u
from eth_abi import decode
PW=json.load(open('power.json')) if os.path.exists('power.json') else {}
KX=json.load(open('kinds.json')) if os.path.exists('kinds.json') else {};K.update(KX)
extra={w for v in RO.values() if v for k,w in v['m']}|{x for g in G.values() for x in g.values()};L=[a for a in extra if a not in K]
_w=open('wide.py').read();exec(_w[_w.index('CODE={}'):_w.index('def full(a)')])
def kinds(L):
    codes(L);print('codes',len(CODE),'of',len(L),flush=True)
    R=mc([(a,sel(f)) for a in L for f in('getThreshold()','getOwners()','required()','delay()','getMinDelay()')],100)
    for i,a in enumerate(L):
        t,o,q,d,m=R[5*i:5*i+5];k=u(t) if u(t) is not None else u(q)
        try: n=len(decode(['address[]'],o[1])[0]) if o[0] else 0
        except Exception: n=0
        c=len(code(a))//2-1
        K[a]=('key',) if c in(0,23) else ('multisig',k,n) if k and n and k<=n else ('timelock',u(d) if u(d) is not None else u(m)) if (u(d) is not None or u(m) is not None) else ('contract',c)
if L: kinds(L);json.dump({a:K[a] for a in L},open('kinds.json','w'))
if len(sys.argv)>2: pass
MINT=re.compile('mint|issue|Minter|addPool|Supply|generateTokens|Controller|Vault|rely|setPeer|setBridge|grantRole|Governor|setLimits')
out={}
for a in C:
    st={}
    for g,x in G[a].items(): st.setdefault(x,set()).add(g)
    for k,w in ((RO.get(a) or {}).get('m') or []): st.setdefault(w,set()).add('role '+k[:10])
    for x,gs in st.items():
        pw=PW.get(a,{}).get(x,[]);p=[]
        if 'PROXY' in gs: p.append('replace its code')
        m=[f for f in pw if MINT.search(f)]
        if m: p.append('mint' if any(re.match(r'(mint|issue|minter_mint|pool_mint|crosschainMint|increaseSupply|generateTokens)',f) for f in m) else 'name a minter' if any('inter' in f or 'addPool' in f for f in m) else 'grant mint role' if any('grantRole' in f for f in m) else m[0].split('(')[0])
        if any('upgradeTo' in f for f in pw): p.append('replace its code')
        o=[]
        if K.get(x,['?'])[0]=='multisig': o=[[]]; E_=[(x,[])]
        else: z=[];ends(x,[],{a,x},z);E_=[(q[-1][1],q) for q in z if q[-1][2][0]=='multisig']
        for e,q in E_:
            wait=sum(h[2][1] or 0 for h in q if h[2][0]=='timelock')+(K[x][1] or 0 if K.get(x,['?'])[0]=='timelock' else 0)
            d=out.setdefault(e,{}).setdefault(a,dict(p=set(),by=set(),wait=wait));d['p']|=set(p);d['by']|=gs;d['wait']=min(d['wait'],wait)
rows=[]
for e,ts in out.items():
    good={a:d for a,d in ts.items() if d['p']};cards=CARD.get(e,[])
    for a,d in good.items(): rows.append(dict(e=e,k=K[e][1:],t=a,s=S[a],v=V[a],p=sorted(d['p']),by=sorted(d['by']),wait=d['wait'],card=cards,named=bool(BY.get(a,set())&set(cards)),other=sorted(BY.get(a,set()))[:3]))
json.dump(rows,open('final.json','w'));print(len(rows),'token-wallet pairs',len({r['e'] for r in rows}),'wallets;',len({r['e'] for r in rows if not r['card']}),'without a card;',len({r['e'] for r in rows if r['card'] and not r['named']}),'with a card that misses a token')
