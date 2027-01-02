import json,subprocess
S=json.load(open('searchT.json'));V=json.load(open('n15out.json'));T=set(subprocess.run("git -C /home/user/workspace/rhf grep -hoE '0x[0-9a-f]{40}' origin/main -- findings triage | sort -u",shell=True,capture_output=True,text=True).stdout.split());F=set(json.load(open('flall.json')))
C=set(subprocess.run("git -C /home/user/workspace/rhf grep -hoE '^  address: .?0x[0-9a-f]{40}' origin/main -- findings triage | grep -oE '0x[0-9a-f]{40}'",shell=True,capture_output=True,text=True).stdout.split())
A=[];P=[]
for a,v in V.items():
    if a in C or a in F: continue
    c=v['eth']+sum(y for t,y in v['tok'].items() if S[t]['cash'] or S[t]['sym'] in('UNI','AAVE','LINK'));t=v['eth']+sum(v['tok'].values())
    top=', '.join(f"{S[k]['sym']} ${y/1e6:.2f}M" for k,y in sorted(v['tok'].items(),key=lambda x:-x[1])[:4] if y>5e4)+(f", ETH ${v['eth']/1e6:.2f}M" if v['eth']>5e4 else '')
    if c>=1e6: A.append((c,a,top,'named on a card' if a in T else ''))
    elif t>=1e6: P.append((t,a,top,'named on a card' if a in T else ''))
for nm,L in (('SELLABLE',A),('OWN TOKEN',P)):
    L.sort(reverse=True);print(nm,len(L),round(sum(x[0] for x in L)/1e6,1));[print(f'{x[0]/1e6:.2f}',*x[1:]) for x in L]
json.dump(dict(A=A,P=P),open('n15list.json','w'))
