# named.py LIST OUT.tsv: where public code names an address (GitHub code search): address books, treasury lists, deployment files. A hit is a lead: open the file, and use it only when the project's own repository names the address as its own.
import sys,json,subprocess,time,os
L=[l.split()[0].lower() for l in open(sys.argv[1]) if l.startswith('0x')];F=sys.argv[2];D={}
if os.path.exists(F):
    for l in open(F):
        a,*r=l.rstrip('\n').split('\t');D.setdefault(a,[]).append(r)
SKIP=('ethereum/pq-chain-analysis','parithosh/','skylenet/')
for a in L:
    if a in D: continue
    for t in range(6):
        r=subprocess.run(['gh','api','-X','GET','search/code','-f',f'q={a}','-f','per_page=30'],capture_output=True,text=True)
        if r.returncode==0: break
        time.sleep(30)
    else: print(a,'ERR',r.stderr[:100],flush=True);continue
    I=[(x['repository']['full_name'],x['path']) for x in json.loads(r.stdout)['items'] if not x['repository']['full_name'].startswith(SKIP)]
    with open(F,'a') as o:
        for x in I or [('-','-')]: o.write('\t'.join((a,)+x)+'\n')
    if I: print(a,len(I),I[:6],flush=True)
    time.sleep(7)
print('NDONE')
