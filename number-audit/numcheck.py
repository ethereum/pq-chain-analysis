"""Compare the numbers a card states with what its checks return. usage: numcheck.py FILE...
Prints, per card: PAIR (n-of-m with no check pair n, m on one contract), SAYS (a number in a check's `says` that the check does not hold), TEXT (a number no check holds)."""
import sys,re,yaml,datetime as dt
W={w:i for i,w in enumerate('zero one two three four five six seven eight nine ten eleven twelve thirteen fourteen fifteen sixteen seventeen eighteen nineteen twenty'.split())}
W.update({'both':2,'single':1,'half':None,'thirty':30,'forty':40,'fifty':50,'hundred':100,'first':None}); W={k:v for k,v in W.items() if v is not None}
wd='|'.join(sorted(W,key=len,reverse=True))
NOISE=[r'https?://\S+',r'0x[0-9a-fA-F…\.]+',r'\bPQ-\d+',r'#\d+',r'\b(?:EIP|ERC|eip|erc|FIPS|SHA|sha|keccak|KECCAK|P|BN|bn|bls|BLS|BLS12|uint|int|bytes|secp|Base|v|V)-?\d+(?:-\d+)?\w*',r'\b\w*[A-Za-z_]\d\w*\b',r'`[^`]*`',r'\b[\w/]+\.sol\b']
def nums(s):
    s=re.sub(r'\]\([^)]*\)',']',s)
    for p in NOISE: s=re.sub(p,' ~ ',s)
    out=[]
    for m in re.finditer(r'(?i)\b(\d+|'+wd+r')(?:-of-(?:its |the )?|/| of (?:its |the |a |these |those )?)(\d+|'+wd+r')\b',s):
        f=lambda x:int(x) if x.isdigit() else W[x.lower()]
        out.append(('pair',(f(m[1]),f(m[2])),s[max(0,m.start()-50):m.end()+50],m.start()))
    for m in re.finditer(r'(?i)\ball ('+wd+r'|\d+)\b',s):
        x=int(m[1]) if m[1].isdigit() else W[m[1].lower()]; out.append(('all',x,s[max(0,m.start()-50):m.end()+50],m.start()))
    for m in re.finditer(r'\b(20\d\d-\d\d-\d\d)\b',s): out.append(('date',m[1],s[max(0,m.start()-50):m.end()+40],m.start()))
    MO='January February March April May June July August September October November December'.split()
    for m in re.finditer(r'\b(?:(\d{1,2}) )?('+'|'.join(MO)+r')(?: (\d{1,2}),?)? (20\d\d)\b',s): dd=m[1] or m[3]; out.append(('date',f'{m[4]}-{MO.index(m[2])+1:02d}'+(f'-{int(dd):02d}' if dd else ''),s[max(0,m.start()-50):m.end()+40],m.start()))
    s=re.sub(r'\b(?:\d{1,2} )?(?:'+'|'.join(MO)+r')(?: \d{1,2},?)? 20\d\d\b',lambda m:' '*len(m[0]),s)
    t=re.sub(r'\b20\d\d-\d\d-\d\d\b',lambda m:' '*len(m[0]),s)
    for m in re.finditer(r'(?<![\w.,-])\$?(\d[\d,]*(?:\.\d+)?)( ?(?:million|billion|thousand|[MKk]))?\b(?!-\d)',t):
        try: v=float(m[1].rstrip(',').replace(',',''))
        except ValueError: continue
        k={'million':1e6,'M':1e6,'billion':1e9,'thousand':1e3,'K':1e3,'k':1e3}.get((m[2] or '').strip(),1)
        dec=len(m[1].split('.')[1]) if '.' in m[1] else 0
        out.append(('num',(v,k,dec,m[1]),t[max(0,m.start()-60):m.end()+50],m.start()))
    for m in re.finditer(r'(?i)\b('+wd+r')\b',t): out.append(('word',W[m[1].lower()],t[max(0,m.start()-50):m.end()+50],m.start()))
    return out
def flat(x):
    if isinstance(x,dict):
        for v in x.values(): yield from flat(v)
    elif isinstance(x,(list,tuple)):
        for v in x: yield from flat(v)
    else: yield x
def vals(c,deep=True):
    """every number a check's result or its own fields hold"""
    V=set()
    for k,v in c.items():
        if k in('id','says','for','from') and not(c.get('logs') and k=='from'): continue
        if isinstance(v,list) and k in('is','lines','topics'): V.add(len(v))
        for x in flat(v):
            if isinstance(x,bool): continue
            if isinstance(x,int): V.add(x); continue
            x=str(x)
            if re.fullmatch(r'\d+',x): V.add(int(x))
            elif re.fullmatch(r'0x[0-9a-fA-F]*',x):
                h=x[2:]; b=h[8:] if k=='data' and len(h)%64==8 else h
                if len(b)%64==0 and b: V|={int(b[i:i+64],16) for i in range(0,len(b),64)}
                elif len(b)<=64 and b: V.add(int(b,16))
                if k=='is' and len(b)==64: # packed small fields
                    V|={int(b[i:i+2],16) for i in range(0,64,2)}
            else:
                V|={int(y.replace(',','').replace('_','')) for y in re.findall(r'(?<![\w.])\d[\d_,]*\d|(?<![\w.])\d',x)}
                V|={W[y.lower()] for y in re.findall(r'(?i)\b('+wd+r')\b',x)}
                for a,e in re.findall(r"\b(\d{1,9})e(\d{1,2})\b",x): V.add(int(a)*10**int(e))
                if k=='has' and re.fullmatch(r'[0-9a-fA-F]+',x) and len(x)%64==0: V|={int(x[i:i+64],16) for i in range(0,len(x),64)}
    ls=c.get('lines')
    if ls and len(ls)==2: V|=set(range(ls[0],ls[1]+1))
    return V
T=[1,60,3600,86400,604800]
def match(v,k,dec,V):
    x=v*k; tol=0.5*10**-dec*k
    for r in V:
        if abs(r-x)<=max(1e-9*x,0) : return True
        if k>1 or dec or x>=1000:
            for s in(1,1e2,1e4,1e6,1e8,1e18):
                if r and abs(r/s-x)<=tol*1.0001: return True
        else:
            for s in(1e6,1e8,1e18):
                if r and r>=s/100 and abs(r/s-x)<=.5: return True
        if any(r==x*u for u in T[1:]) : return True
        if r and 1e18<=r and abs(r/1e18-x)<=tol: return True
    return False
TH=re.compile(r'(?i)threshold|required|quorum|minsig|numconf|minim|f\(\)|REQUIRED')
def run(path):
    t=open(path).read(); h,b=t.split('\n---\n',1); H=yaml.safe_load(h.strip().removeprefix('---')); C=H.get('checks') or []
    out=[]; by={c['id']:vals(c) for c in C if 'ref' not in c}; ALL=set().union(*by.values()) if by else set()
    base={H.get('block'),(H.get('value') or {}).get('usd'),(H.get('contract') or {}).get('copies'),(H.get('activity') or {}).get('txs_90d')}
    dates={str(H.get('as_of'))}|{dt.datetime.fromtimestamp(x,dt.timezone.utc).strftime('%Y-%m-%d') for x in ALL if 1.4e9<x<2.2e9}
    # threshold and member count, per contract
    g={}; strict=set()
    for c in C:
        a=str(c.get('call') or c.get('storage') or '').lower()
        if not a: continue
        e=g.setdefault(a,(set(),set())); i=c.get('is'); f=str(c.get('fn') or '')
        if isinstance(i,list): e[1].add(len(i)); e[1].update(len(x) for x in i if isinstance(x,list))
        else:
            for x in vals({'is':i}):
                if x<1000:
                    if TH.search(f): e[0].add(x); strict.add(a)
                    else: e[1].add(x)
    body={}; cur='what'
    for l in b.split('\n'):
        if l.startswith('## What'): cur='what'
        elif l.startswith('## Evid'): cur='evidence'
        elif l.startswith('### '): cur=l[4:].strip().lower()
        else: body[cur]=body.get(cur,'')+l+'\n'
    parts=[('title',H.get('title')),('justification',H.get('justification')),('action',H.get('action'))]+[(k,v) for k,v in body.items() if k!='history']
    def pairok(p):
        n,m=p
        return any((n in A and m in B2) for a,(A,B2) in g.items() if a in strict)
    for k,s in parts:
        for kind,v,ctx,_ in nums(str(s or '')):
            ctx=' '.join(ctx.split())
            if kind=='pair':
                if not pairok(v): out.append(('PAIR',k,f'{v[0]}-of-{v[1]}',ctx,'pairs held: '+str({a[:8]:(sorted(x for x in A if x<100),sorted(x for x in B2 if x<100)) for a,(A,B2) in g.items() if any(x<100 for x in A|B2)})[:300]))
            elif kind=='all': out.append(('ALL',k,v,ctx,'')) if v<30 else None
            elif kind=='date':
                if not any(d.startswith(v) for d in dates): out.append(('TEXT',k,v,ctx,''))
            elif kind=='num':
                if not match(*v[:3],ALL|{x for x in base if x}): out.append(('TEXT',k,v[3],ctx,''))
            elif kind=='word' and v not in ALL: out.append(('TEXT',k,v,ctx,''))
    for c in C:
        V=vals(c); D={dt.datetime.fromtimestamp(x,dt.timezone.utc).strftime('%Y-%m-%d') for x in V if 1.4e9<x<2.2e9}|{str(H.get('as_of'))}; V|={H.get('block') or 0}
        for kind,v,ctx,_ in nums(str(c.get('says') or '')):
            ctx=' '.join(ctx.split()); bad=False; sh=v
            if kind=='pair': bad=not(v[0] in V and v[1] in V); sh=f'{v[0]}-of-{v[1]}'
            elif kind=='all': bad=v not in V
            elif kind=='date': bad=not any(d.startswith(v) for d in D)
            elif kind=='num': bad=not match(*v[:3],V); sh=v[3]
            elif v!=1 and v not in V: bad=True
            if bad: out.append(('REF' if 'ref' in c else 'SAYS',c['id'],sh,ctx,'holds '+str(sorted(x for x in V if x<10**24))[:160]))
    # dedupe
    s=set(); r=[]
    for x in out:
        if (x[0],x[1],str(x[2]),x[3]) not in s: s.add((x[0],x[1],str(x[2]),x[3])); r.append(x)
    return r,len(C)
if __name__=='__main__':
    for p in sys.argv[1:]:
        r,n=run(p); print(f'### {p.split("/")[-1][:-3]} checks={n} hits={len(r)}')
        for x in r: print('  ',x[0],x[1],'|',x[2],'|',x[3],('| '+x[4]) if x[4] else '')
