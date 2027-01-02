import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/sgb')
from acc import *
S='0x5f4cfc9da95909d976b502de496bc3bacdfcb0a0';P='0x37305b1cd40574e4c5ce33f8e8306be057fd7341';T=L(1,S,'tokentx',26738500);NT=L(1,S,'txlist',26738500)
H={};[H.setdefault(x['hash'],[]).append(x) for x in T]
tot=0;un=0
for h,l in H.items():
    i=[x for x in l if x['from']==P and x['to']==S]
    if not i: continue
    v=sum(int(x['value'])/10**int(x['tokenDecimal']) for x in i);tot+=v
    out=[(x['tokenSymbol'],round(int(x['value'])/10**int(x['tokenDecimal'])),x['to'][:8]) for x in l if x['from']==S];oi=[(x['tokenSymbol'],round(int(x['value'])/10**int(x['tokenDecimal'])),x['from'][:8]) for x in l if x['to']==S and x['from']!=P]
    if not out: un+=v
    print(time.strftime('%y-%m-%d',time.gmtime(int(l[0]['timeStamp']))),h[:14],round(v),'out',out,'in',oi)
print('total',round(tot),'without an own outflow',round(un)); json.dump(T,open('/tmp/5f.json','w'))
