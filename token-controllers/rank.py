# multisigs that control a large token and have no card, by the supply value of their tokens
import json,re,subprocess,sys
W=json.load(open('tc/wide.json'));G,K,V,S=W['G'],W['K'],W['V'],W['S'];K.update(json.load(open('tc/kinds.json')));P=json.load(open('tc/power.json'));RO=json.load(open('tc/roles.json'))
R='/home/user/workspace/repo'
t=subprocess.run(['git','-C',R,'grep','-h','-o','-i','-E',"^  address: .*0x[0-9a-f]{40}",'origin/main','--','findings','triage'],capture_output=True,text=True).stdout.lower();CARD=set(re.findall('0x[0-9a-f]{40}',t))
for b in sys.argv[1:]: CARD|=set(re.findall('0x[0-9a-f]{40}',subprocess.run(['git','-C',R,'grep','-h','-o','-i','-E',"^  address: .*0x[0-9a-f]{40}",b,'--','triage'],capture_output=True,text=True).stdout.lower()))
KEEP={'c6cde7c3','972eed35','1b24eea1','89ab9241','cba28b38','677fd4ed','aada2435','fa771871','81698f87','892bb7ee','369e6f59'};OUT={'ADI','SENT','WLD','USDF','WLFI','USD0','STRETH'}
def ends(x,wait,seen):
    k=K.get(x,['?'])
    if k[0]=='multisig': return [(x,wait,len(seen))]
    if k[0]=='timelock': wait+=(k[1] or 0)
    if len(seen)>4 or k[0] not in('contract','timelock'): return []
    o=[]
    for y in set(G.get(x,{}).values()):
        if y not in seen: o+=ends(y,wait,seen+(x,))
    return o
out={}
for a,r in P.items():
    for w,fs in r.items():
        up='upgrade' in ' '.join(fs) or G[a].get('PROXY')==w
        for e,wait,h in ends(w,0,(a,)):
            d=out.setdefault(e,{}).setdefault(a,dict(f=set(),wait=wait,via=w,h=h));d['f']|=set(f.split('(')[0] for f in fs);d['wait']=min(d['wait'],wait)
            if up: d['f'].add('CODE')
    w=G[a].get('PROXY')
    if w:
        for e,wait,h in ends(w,0,(a,)): d=out.setdefault(e,{}).setdefault(a,dict(f=set(),wait=wait,via=w,h=h));d['f'].add('CODE');d['wait']=min(d['wait'],wait)
rows=[]
for e,ts in out.items():
    if e in CARD or e[2:10] in KEEP: continue
    ts={a:d for a,d in ts.items() if S[a].upper() not in OUT}
    if ts: rows.append((sum(V[a] for a in ts),e,ts))
rows.sort(key=lambda r:-r[0]);json.dump([(v,e,K[e],{a:dict(d,f=sorted(d['f']),s=S[a],v=V[a]) for a,d in ts.items()}) for v,e,ts in rows],open('rank.json','w'))
print(len(P),'tokens read;',len(rows),'wallets without a card;',round(sum(r[0] for r in rows)/1e9,1),'B')
for v,e,ts in rows[:45]: print(f'{v/1e6:>9,.1f}M',e,K[e][1:],'; '.join(f"{S[a]} {V[a]/1e6:,.0f}M [{','.join(sorted(d['f']))[:70]}]{' wait '+str(round(d['wait']/3600))+'h' if d['wait'] else ''}{' hops '+str(d['h']) if d['h']>2 else ''}" for a,d in sorted(ts.items(),key=lambda z:-V[z[0]])[:5]))
