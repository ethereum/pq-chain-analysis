import json,sys
D,who,out=sys.argv[1],sys.argv[2],sys.argv[3]
T=json.load(open(D+'/table.json'));A=json.load(open('/tmp/w14/apos/A.json'));L=[]
for s,o in T.items():
    P=[p for p in o['pos'] if not(p[1]=='csUSDL')];t=sum(u for u,_ in P)
    if t<50000 and not o['note']: continue
    if who!='all' and A.get(s,{}).get('who')!=who: continue
    c=A.get(s,{});L.append((t,s,c.get('id',''),c.get('usd',''),o['debt'],P,o['debts'],o['note']))
L.sort(reverse=True);f=open(out,'w');f.write('address\tcard\tcard_value_usd\theld_usd\tdebt_usd\tholdings\tdebts\tread_by_hand\n')
for t,s,i,v,d,P,B,n in L: f.write(f"{s}\t{i}\t{v}\t{t}\t{d}\t{'; '.join(f'{k} {u}' for u,k in P[:12])}\t{'; '.join(f'{k} {u}' for u,k in B[:6])}\t{'; '.join(n)}\n")
print(len(L))
for t,s,i,v,d,P,B,n in L[:60]: print(f"| `{i or s}` | {v and f'${int(v):,}'} | ${t:,} | {', '.join(f'{k} ${u/1e6:,.2f}M' for u,k in P[:3])} |")
