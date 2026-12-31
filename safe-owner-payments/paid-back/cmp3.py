import json,re
O={}
for p in('/tmp/w14/pay/b/out.json','/tmp/w14/pay/out.json'): O.update(json.load(open(p)))
k=lambda x:f'{x/1e6:.2f}M' if abs(x)>=1e6 else f'{x/1e3:.0f}k'
pr=lambda a,b:float(a.replace(',',''))*(1e6 if b=='M' else 1e3)
for n,o in sorted(O.items(),key=lambda x:(x[1]['st']!='confirmed',x[1]['w'])):
    if 'staked-eth' in n: continue
    s=re.split(r'Other accounts|Others left|No other account',o['note'])[0]
    m=re.search(r"paid in \$([\d.,]+)(M|k)",s);t=re.search(r"took out \$([\d.,]+)(M|k)",s)
    F=[(a,pr(b,c)) for a,b,c in re.findall(r'(0x[0-9a-f]{8})[^.$]{0,120}?left \$([\d.,]+)(M|k)',s)]
    N={a[:10]:v for a,v in o['named'].items()}
    mi={}
    for x in o['mint']:
        if x['sel']!='0x6a761202' : mi[x['s'][:10]]=mi.get(x['s'][:10],0)+x['v']
    onet=o['own_in']-o['own_out'];fn=0;bad=[]
    for a,v in F:
        i,u=(N[a][0],N[a][1]) if a in N else (0,0);g=mi.get(a,0);fn+=v
        if abs(i-u-v)>.25*v and abs(i-u-v)>20000: bad.append((a,'note',k(v),'in',k(i),'out',k(u),'mints',k(g),N.get(a,[0,0,0,{}])[3]))
    nin=pr(*m.groups()) if m else 0;nout=pr(*t.groups()) if t else 0
    side=nin-max(nout,o['own_out'])+sum(max(0,min(v,(N.get(a,[0,0])[0]-N.get(a,[0,0])[1]+mi.get(a,0)) if a in N or a in mi else v)) for a,v in F)
    q=re.search(r"(?:Other accounts|Others)(?: together)? left \$([\d.,]+)(M|k)",o['note']);ot=pr(*q.groups()) if q else None
    own=max(nin,o['own_in'])-max(nout,o['own_out']);side=own+sum((N.get(a,[0,0])[0]-N.get(a,[0,0])[1]+mi.get(a,0)) if a in N or a in mi else v for a,v in F)
    if o['w']!='mixed': continue
    r=side/(side+(ot or 0)) if side>0 and ot else None
    if side<=0 or r is None or r<.05: print(n[:34],o['ref'],o['st'][:4],'side',k(side),'others',ot and k(ot),r and f'{r:.1%}','own',k(own),'F',F,'was',k(nin-nout))
