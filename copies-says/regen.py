# /// script
# dependencies=["pyyaml","eth-abi","pycryptodome"]
# ///
"""regen.py WORKTREE IDS OUT N K : writes the `says` of each copy card as the fixed tools/copies.py's card() writes them.
Each card's own recorded reads stand for the node's answers; nothing else of the file may change. Worker K of N."""
import sys,re,copy,json,yaml
from pathlib import Path
R=Path(sys.argv[1]);sys.path.insert(0,str(R/'tools'));import copies,build
ids=open(sys.argv[2]).read().split()[int(sys.argv[5])::int(sys.argv[4])];out=open(sys.argv[3]+'.'+sys.argv[5],'w')
PH={}
def parent(i):
    if i not in PH: PH[i]=build.split(build.card_file(R,i),build.Problems())
    return PH[i]
KEY=re.compile(r'^0x0{24}([0-9a-f]{40})$')
def lines(t):
    e=t.index('\n---\n',4);return t[:e+1],t[e+1:]
for i in ids:
    f=R/'fixed'/(i+'.md')
    try:
        t=f.read_text();h,b=build.split(f,build.Problems());pid=re.search(r'from the reviewed card of the same code \(([^)]+)\)',t)[1];ph,pb=parent(pid);P=ph['contract']['address'].lower();a=h['contract']['address'].lower()
        by={c['id']:c for c in h['checks']};m={P:a};asked=[]
        for c0 in ph['checks']:  # the values that differ between the parent's checks and the copy's: the tool's map
            c=by.get(c0['id'])
            if c and isinstance(c0.get('slot'),str) and (o:=KEY.match(c0['slot'])) and (n:=KEY.match(str(c.get('slot')))) and o[1]!=n[1]: m['0x'+o[1]]='0x'+n[1]
        for c0 in ph['checks']:
            c=by.get(c0['id'])
            if c is None: asked.append(copies.swap(c0,m));continue
            bal='getEthBalance' in str(c0.get('fn',''))
            if bal and copies.verify.to_int(c0['is'])!=copies.verify.to_int(c['is']): m[('n',copies.verify.to_int(c0['is']))]=copies.verify.to_int(c['is'])
            asked.append(copy.deepcopy(c)|({} if bal else {'says':c0['says']})|{'for':c0.get('for')})
        lost={}
        if ph['value'].get('whose') and not h['value'].get('whose'): lost[('whose',)]='left out'
        if ph.get('action') and not h.get('action'): lost[('action',)]='left out'
        cc=h['contract'];pc=ph['contract'];F=lambda x,y:{k:x.get(k) or '' for k in('name','proxy_of','upgradeable','admin')}|{'verified':x['code']=='verified','value_usd':y['value']['usd'],'code_hash':Path(pc['code_url']).stem if pc['code']=='decompiled' else 'x'}
        fp=F(pc,ph);fc=F(cc,h);cid,g,why=copies.card(ph,pb,a,fc,fp,asked,m,fp['code_hash'],'2026-12-30',lost)
        assert cid==i and not why,('tool refuses',cid,why)
        gh=yaml.load(g[4:g.index('\n---\n',4)],Loader=build.Loader);gs={c['id']:str(c.get('says')) for c in gh['checks']};assert set(gs)==set(by),('checks differ',set(gs)^set(by))
        for k in('title','severity','justification','pattern','impact','action'): assert str(gh.get(k) or '')==str(h.get(k) or ''),('differs',k)
        assert g.split('\n---\n',1)[1].split('\n## Reviewer notes')[0].strip()==t.split('\n---\n',1)[1].split('\n## Reviewer notes')[0].strip(),'public text differs'
        head,rest=lines(t);n=0
        for c in h['checks']:
            if gs[c['id']]!=str(c.get('says')):
                old=re.search(rf"(?m)^- id: {re.escape(c['id'])}\n(?:  .*\n)*?  says: (.*)\n(?=  \S)",head);assert old and old[1].strip("'\"")==str(c['says']),('line',c['id'])
                q=gs[c['id']];assert '\n' not in q and not re.search(r"[:#'\"]",q);head=head[:old.start(1)]+q+head[old.end(1):];n+=1
        new=head+rest;x=yaml.load(head[4:-0 or None],Loader=build.Loader);y=yaml.load(t[4:t.index('\n---\n',4)],Loader=build.Loader)
        for c in x['checks']: c['says']=gs[c['id']]
        for c in y['checks']: c['says']=gs[c['id']]
        assert x==y and len(new.split('\n'))==len(t.split('\n')) and sum(p!=q for p,q in zip(new.split('\n'),t.split('\n')))==n,'something else changed'
        if n: f.write_text(new)
        out.write(f'{i}\t{n}\n')
    except Exception as e: out.write(f'{i}\tERR\t{type(e).__name__}: {str(e)[:200]}\n')
    out.flush()
