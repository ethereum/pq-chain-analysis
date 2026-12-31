import json,re,collections
C=json.load(open('/tmp/w14/fl/codes.json'));O=json.load(open('/tmp/w14/owners.json'));PX=json.load(open('/tmp/w14/px.json'));PX={a[2:10]:(p if p else 11.4,d) for a,(p,d) in PX.items()};Q=json.load(open('/tmp/w14/px2.json'));PX.update({a[2:10]:tuple(v) for a,v in Q.items()});PX['a0d3707c']=(1533.72*1.25,18);PX['d001f0a1']=(1.0,18);PX['eth']=(1533.7177,18)
R={r[0]:r for r in json.load(open('/tmp/w14/rlist.json'))};SP={}
for l in open('/home/user/workspace/repo/.amp/in/orb-backup/trust/spec.txt'):
    p=l.split()
    if p: SP[p[1]]=(p[0],int(p[2]),int(p[3]),[x.split(':')[0] for x in p[4].split(',')] if len(p)>4 and p[4]!='-' else [],int(p[5]) if len(p)>5 else 0,p[6] if len(p)>6 else '')
F=collections.defaultdict(lambda:collections.defaultdict(lambda:[0,0,0,0,collections.Counter()]))
def add(s,c,d,t,n,v): x=F[s][c];x[d]+=v;x[2+d]+=n;x[4][t]+=v*(1 if d==0 else -1)
for f in('tok','eth','tok2'):
    for l in open(f'/tmp/w14/fl/{f}.txt'):
        if not l.strip(): continue
        d,s,c,t,n,v=l.split();s='0x'+s;c='0x'+c
        if s not in R: continue
        p,dc=PX[t];add(s,c,0 if d=='I' else 1,t,int(n),float(v)/10**dc*p)
PO=collections.defaultdict(float)
for l in open('/tmp/w14/fl/pay.txt'):
    if not l.strip(): continue
    _,s,c,t,n,v=l.split();s='0x'+s;c='0x'+c
    if s in R and c in O[s] and t in PX: p,dc=PX[t];PO[s]+=float(v)/10**dc*p
POCKET={'0x37305b1cd40574e4c5ce33f8e8306be057fd7341'}
SW={(l.split()[1],l.split()[2]):0 for l in open('/tmp/w14/fl/sw.txt')}
for l in open('/tmp/w14/fl/sw.txt'): _,x,y,n_=l.split();SW[(x,y)]+=int(n_)
def kind(a):
    s,h=C.get(a,(0,''));return 'eoa' if s in(0,23) else 'safe' if 'a619486e' in h or h.startswith('608060405273ffffffffffffffffffffffffffffffffffffffff600054') else 'c'
N={}
for s in R:
    fl=F[s];ow=set(O[s]);fu=[a for a in fl if a[2:10] in (SP.get(s[2:10],('',0,0,[],0,''))[3]) and a not in ow]
    i=sum(fl[a][0] for a in ow if a in fl);o=sum(fl[a][1] for a in ow if a in fl)+PO[s]
    fuL=[(a,fl[a][0]-fl[a][1]) for a in fu];ot=sorted(((fl[a][0]-fl[a][1],a) for a in fl if a not in ow and a not in fu and a not in POCKET and not (kind(a)=='eoa' and SW.get((s[2:],a[2:]),0)>=max(1,fl[a][2])) and int(a,16) and kind(a)!='c' and fl[a][0]-fl[a][1]>1),reverse=True)
    N[s]=dict(i=i,o=o,fu=fuL,ot=sum(x for x,_ in ot),top=ot[:3],pay=PO[s],n=sum(x[2]+x[3] for x in fl.values()))
json.dump(N,open('/tmp/w14/fl/new.json','w'))
if __name__=='__main__':
    k=lambda x:round(x/1e3)
    for s in sorted(R,key=lambda s:(R[s][2],R[s][1],s)):
        m=N[s];sp=SP.get(s[2:10])
        if R[s][2]=='read' or sp: print(s[2:10],R[s][1] or '-',R[s][4][:4],'| i',k(m['i']),'o',k(m['o']),f"(pay {k(m['pay'])})",'fu',[(a[2:10],k(x)) for a,x in m['fu']],'ot',k(m['ot']),[(a[2:10],k(x)) for x,a in m['top'][:2]],'| was',sp and sp[1:3],sp and sp[4],sp and sp[5])
