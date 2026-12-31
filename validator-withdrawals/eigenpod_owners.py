from eigenpod_owners_lib import *
P=list(csv.DictReader(open('eigenpods.tsv'),delimiter='\t'))
r=multi([(p['address'],'0x0b18ff66') for p in P])
for p,x in zip(P,r): p['owner']='0x'+x[-40:]
C=codes([p['owner'] for p in P]); g=collections.defaultdict(lambda:[0,0,[]])
for p in P:
    n,c=C[p['owner']]; p['size']=n
    k='EOA' if n==0 else '7702:'+c[6:46] if c.startswith('ef0100') else 'clone:'+c[20:60] if c.startswith('363d3d373d3d3d363d73') else f'{n}:{c[:40]}'
    p['kind']=k; g[k][0]+=1; g[k][1]+=int(p['balance_gwei'])/1e9; g[k][2].append(p['owner'])
T=sum(int(p['balance_gwei']) for p in P)/1e9; print(len(P),len({p['owner'] for p in P}),T)
for k,(n,b,o) in sorted(g.items(),key=lambda x:-x[1][1]): print(n,round(b),f'{b/T:.2%}',k,o[:2])
json.dump(P,open('pods.json','w'))
P=json.load(open('pods.json')); BE='3c55986cfee455e2533f4d29006634ecf9b7c03f'
BS='a3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'; IS='360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
O=[p for p in P if p['size']>23]
def slots(S):
    code='0x7f'+S+'545f5260205ff3'; ov={p['owner']:{'code':code} for p in O}; res=[]
    M='0xca11bde05977b3631167028862be2a173976ca11'
    for i in range(0,len(O),150):
        cs=O[i:i+150]; el=[];off=[];o=len(cs)*32
        for p in cs: e=p['owner'][2:].rjust(64,'0')+pad(1)+pad(96)+pad(0); off.append(o); el.append(e); o+=len(e)//2
        r=rpc('eth_call',{'to':M,'data':'0x82ad56cb'+pad(32)+pad(len(cs))+''.join(map(pad,off))+''.join(el)},B,{p['owner']:{'code':code} for p in cs})[2:]
        w=lambda k:int(r[k*2:k*2+64],16)
        for k in range(len(cs)): p=64+w(64+32*k); q=p+w(p+32); res.append(r[(q+32)*2:(q+64)*2][-40:])
    return res
b=slots(BS); i=slots(IS); g=collections.defaultdict(lambda:[0,0])
for p,x,y in zip(O,b,i): p['beacon']=x; p['impl']=y; k=x if int(x,16) else 'impl:'+y; g[k][0]+=1; g[k][1]+=int(p['balance_gwei'])/1e9
for k,v in sorted(g.items(),key=lambda x:-x[1][1]): print(v[0],round(v[1],2),f'{v[1]/2030417.181:.2%}',k)
json.dump(P,open('pods.json','w'))
