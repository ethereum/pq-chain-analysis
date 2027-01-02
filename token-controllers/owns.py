# owns.py WALLET LISTFILE: which of these contracts name the wallet (or a ProxyAdmin it owns), with supply and what the wallet holds
import sys,os
sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/hold2'];os.chdir('/home/user/workspace/repo/.amp/in/orb-backup/hold2')
from price import mc,sel,rpc,B,u,txt
E=sys.argv[1].lower();C=[x.strip().lower() for x in open(sys.argv[2]) if x.strip().startswith('0x')];C=list(dict.fromkeys(C));F=['owner()','getOwner()','owner_address()','admin()','controller()','tokenContract()']
R=mc([(c,sel(f)) for c in C for f in F],200);H=[]
ad=lambda r:'0x'+r[1][12:32].hex() if r[0] and len(r[1])==32 else None
for i,c in enumerate(C):
    g={f:ad(R[i*len(F)+j]) for j,f in enumerate(F)}
    if E in g.values(): H.append((c,[f for f in g if g[f]==E],g['tokenContract()']))
X=mc([(c,sel(f)+(bytes(12)+bytes.fromhex(E[2:]) if 'balanceOf' in f else b'')) for c,_,_ in H for f in('symbol()','decimals()','totalSupply()','balanceOf(address)')],100)
for i,(c,f,t) in enumerate(H):
    s,d,q,b=X[4*i:4*i+4];dd=10**(u(d) or 0);print(c,txt(s),'supply',(u(q) or 0)/dd,'held',(u(b) or 0)/dd,f,t or '')
# what it holds of everything else
Y=mc([(c,sel(f)+(bytes(12)+bytes.fromhex(E[2:]) if 'balanceOf' in f else b'')) for c in C for f in('symbol()','decimals()','balanceOf(address)')],200);print('HOLDS',[(txt(Y[3*i]),round((u(Y[3*i+2]) or 0)/10**(u(Y[3*i+1]) or 0),2)) for i in range(len(C)) if u(Y[3*i+2])])
