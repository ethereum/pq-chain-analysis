import json,subprocess
from price import mc,sel,u,MC
S=json.load(open('searchT.json'));pre={}
for t in S: pre.setdefault(t[2:10],[]).append(t)
H={};un=set()
for x in open('n15.txt').read().strip().split('|'):
    a,t=x.split(':');H['0x'+a]=[z for i in range(0,len(t),8) for z in pre.get(t[i:i+8],[])]
L=[(a,t) for a in H for t in H[a]];print(len(H),'wallets',len(L),'pairs',flush=True)
R=mc([(t,sel('balanceOf(address)')+bytes(12)+bytes.fromhex(a[2:])) for a,t in L],300);E=mc([(MC,sel('getEthBalance(address)')+bytes(12)+bytes.fromhex(a[2:])) for a in H],300)
V={a:dict(eth=(u(e) or 0)/1e18*1539,tok={}) for a,e in zip(H,E)}
for (a,t),r in zip(L,R):
    v=u(r)
    if v: V[a]['tok'][t]=v/10**S[t]['dec']*S[t]['px']
json.dump(V,open('n15out.json','w'))
T=subprocess.run("git -C /home/user/workspace/rhf grep -hoE '^  address: .?0x[0-9a-f]{40}' origin/main -- findings triage | grep -oE '0x[0-9a-f]{40}'",shell=True,capture_output=True,text=True).stdout.split();C=set(T);F=set(json.load(open('flall.json')))
o=sorted(((v['eth']+sum(v['tok'].values()),a) for a,v in V.items()),reverse=True);print('>=1M',sum(x>=1e6 for x,_ in o))
for x,a in o:
    if x>=1e6: print(f'{x:,.0f}',a,'CARD' if a in C else 'first list' if a in F else 'NEW',sorted([(round(y),S[t]['sym'],'cash' if S[t]['cash'] else '') for t,y in V[a]['tok'].items() if y>1e5],reverse=True)[:4],round(V[a]['eth']))
