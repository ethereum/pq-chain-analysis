import sys,json;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/trust')
from cards import *
B=26738500;V=['0x'+l.strip() for l in open('/tmp/w10/v1.txt')]
f=[sel(s).replace('0x','') for s in('asset()','totalAssets()','totalSupply()','decimals()')]
r=multi([(v,x) for v in V for x in f],B);out=[]
g=lambda x:int(x[1].hex()[:64],16) if x[0] and len(x[1])>=32 else None
for i,v in enumerate(V):
    a,t,s,d=[g(r[4*i+k]) for k in range(4)]
    if a and t and s and a<2**160:out.append([v,'0x%040x'%a,t,s,d])
json.dump(out,open('/tmp/w10/vaults.json','w'));A=sorted({o[1] for o in out});dc=multi([(a,sel('decimals()').replace('0x','')) for a in A],B);sy=multi([(a,'95d89b41') for a in A],B)
import collections
json.dump({a:[g(x),y[1].hex()] for a,x,y in zip(A,dc,sy)},open('/tmp/w10/assets.json','w'));print(len(out),len(A))
