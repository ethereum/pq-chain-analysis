# owners of every carded Safe on main -> sf/carded.json {address: [card id, owners]}
import re,json,glob
O={}
for d in('findings','triage','fixed'):
    for f in glob.glob(f'/home/user/workspace/rhf/{d}/*.md'):
        s=open(f).read(); m=re.search(r"(?m)^  address: ['\"]?(0x[0-9a-fA-F]{40})",s)
        if not m or 'getOwners()' not in s: continue
        a=m[1].lower()
        for c in re.split(r'\n(?=- id: )',s):
            if 'getOwners()' in c and re.search(r"(?im)^  call: ['\"]?"+a,c):
                O[a]=[f.split('/')[-1][:-3],sorted({x.lower() for x in re.findall(r'0x[0-9a-fA-F]{40}',c[c.index('getOwners()'):])})]
json.dump(O,open('sf/carded.json','w')); print(len(O))
U=json.load(open('sf/own1061.json')); print(type(U),list(U.items())[0] if isinstance(U,dict) else U[0])
import sys;G0=[l.strip() for l in open(sys.argv[1])]; J=json.load(open('sf/in.json'))['S']
for a in G0:
    o=set(J[a]['o'])
    for b,(n,p) in O.items():
        if b!=a and o&set(p): print(a[:10],'shares',len(o&set(p)),n)
    for b,v in U.items():
        p=v.get('o') if isinstance(v,dict) else v[1]
        if b!=a and o&{x.lower() for x in p}: print(a[:10],'uncarded shares',len(o&{x.lower() for x in p}),b,v if isinstance(v,dict) else v[0])
