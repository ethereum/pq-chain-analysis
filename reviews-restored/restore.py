# restore.py apply N | prove BASE: put back, word for word, other readers' review records that our commits removed
import json,subprocess,re,sys,os
g=lambda *a:subprocess.run(['git',*a],capture_output=True,text=True).stdout
D=os.path.dirname(os.path.abspath(__file__)); P=D+'/plan.json'; n=lambda s:re.sub(r'''["'\\\s]''','',s)
def block(s):
    m=re.search(r'(?m)^reviews:(?: \[\])?\n((?:(?![a-z_]+:|---).*\n)*)',s); return m
def put(s,R):
    m=block(s)
    if not m:       # no reviews key left: put it before the closing line of the header
        i=s.index('\n---\n',4); return s[:i]+'\nreviews:\n'+'\n'.join(r.rstrip('\n') for r in R)+s[i:]
    old=m[1]; return s[:m.start()]+'reviews:\n'+''.join(r.rstrip('\n')+'\n' for r in R)+old+s[m.end():]
def plan(base='origin/main'):
    B=json.load(open(D+'/rev.json')); T={f.split('/')[-1]:f for f in g('ls-tree','-r','--name-only',base,'findings','triage','fixed').split()}; O={}
    order=list(dict.fromkeys(b['c'] for b in B))[::-1]      # oldest commit first, records in the file's own order
    for b in sorted(B,key=lambda b:order.index(b['c'])):
        if 'parithosh' in b['who'] or b['c'][:9] in ('769c4dc48','f6e2fad1c'): continue      # those two are edits, put back in #7240
        i=b['f'].split('/')[-1]
        if i not in T: continue
        m=n(g('show',f'{base}:{T[i]}'))
        if n(b['old']) in m: continue
        L=O.setdefault(i,[])
        if n(b['old']) not in [n(x['r']) for x in L]: L.append(dict(r=b['old'],c=b['c'],f=b['f']))
    for L in O.values(): L.sort(key=lambda x:re.search(r'date: (\S*)',x['r'])[1])
    json.dump(O,open(P,'w'),indent=1); return O
if sys.argv[1]=='plan':
    O=plan(); print(len(O),sum(map(len,O.values())))
if sys.argv[1]=='apply':
    O=json.load(open(P)); K=sorted(O)[(int(sys.argv[2])-1)*70:int(sys.argv[2])*70]
    T={f.split('/')[-1]:f for f in g('ls-files','findings','triage','fixed').split()}
    for i in K:
        s=open(T[i]).read(); open(T[i],'w').write(put(s,[x['r'] for x in O[i]]))
    print(len(K))
if sys.argv[1]=='prove':
    O=json.load(open(P)); base=sys.argv[2]; F=g('diff','--name-only',base,'--','.').split(); bad=0; k=0
    for f in F:
        new,old=open(f).read(),g('show',f'{base}:{f}'); R=O[f.split('/')[-1]]
        if put(old,[x['r'] for x in R])!=new: bad+=1; print('OTHER CHANGE',f)
        for x in R:
            k+=1; src=g('show',f"{x['c']}^:{x['f']}")
            if not src: 
                l=[y.split('\t') for y in g('show','--format=','--name-status','-M50',x['c']).split('\n') if y.startswith('R') and y.endswith('\t'+x['f'])]; src=g('show',f"{x['c']}^:{l[0][1]}") if l else ''
            if x['r'] not in src: bad+=1; print('NOT IN GIT',f,x['c'][:9])
            if x['r'] not in new: bad+=1; print('NOT IN FILE',f)
    print(len(F),'cards,',k,'records,',bad,'faults')
