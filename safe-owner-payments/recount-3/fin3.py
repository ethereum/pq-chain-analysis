# final reading of every Safe: all sources merged
from an import *
import os
L2=json.load(open('l2.json'));L3=json.load(open('l3.json'));PFH=json.load(open('pf.json'));OA=json.load(open('ownacc.json'));HE=json.load(open('heldall.json'));NC=json.load(open('nonce.json'));Q3=json.load(open('px3.json'));C2=json.load(open('codes2.json'));ZT=json.load(open('zs.json'));MT=json.load(open('mints.json'));SO=json.load(open('safeown.json'));PT=json.load(open('pt2.json'))
for a,v in C2.items(): C.setdefault(a,v)
UN=collections.defaultdict(lambda:collections.defaultdict(float));MIN=collections.defaultdict(list);seen=set()
# contracts' payments outside the Safe's own transactions, first token list
for f in('un.txt','un2.txt'):
    for l in open(f):
        p=l.split()
        if len(p)!=5 or p[1][0]=='Z' or p[2] not in PX or not int(p[1],16): continue
        pr,d=PX[p[2]];UN['0x'+p[0]]['0x'+p[1]]+=float(p[4])/10**d*pr
for s,h,v,t in MT: MIN[s].append((h,v,t))
for l in open('more.txt'):
    p=l.split()
    if len(p)!=7 or '0x'+p[4] not in Q3 or '0x'+p[1] not in R: continue
    pr,d=Q3['0x'+p[4]][:2];v=float(p[6])/10**d*pr;s='0x'+p[1];n=int(p[5])
    if p[2][0]=='Z':
        if p[0]=='I' and v>=10000: MIN[s].append(('0x'+p[2][1:],v,p[4][:8]))
        continue
    c='0x'+p[2]
    if not int(c,16): continue
    x=F[s][c];k_=0 if p[0]=='I' else 1;x[k_]+=v;x[2+k_]+=n;x[4][p[4][:8]]+=v*(1 if k_==0 else -1)
    if p[0]=='I' and p[3]=='n': UN[s][c]+=v
REW={'0xdef1fa4cefe67365ba046a7c630d6b885298e210','0x3ef3d8ba38ebe18db133cec108f4d14ce00dd9ae'}
NE=('0x0c0d01ab','0x32a6268f','0xc02aaa39','0x356b8d89','0xde76a096','0x6c96de32','0x9008d19f','0x96f6ef95','0x88ad0951','0x4aa42145','0x03b8e0ab','0x02912516','0x65661941','0x4095f064','0xa195608c','0xa0d3707c','0x889edc2e','0x35fa1647','0xcf5540ff','0x62de59c0','0x1231deb6','0xdef171fe','0x11111112','0xa88800cd')
FEE={'0x38afc3aa','0xd4c84860'}
HUB=('0xc98b5ef1','0x20811867')
def lim2(s):
    fb={}
    for src in((L2.get(s)or{}).get('fund',[]),(L3.get(s)or{}).get('fund',[]),PFH.get(s) or []):
        for x in src:
            if NC.get(x[0],0)<5000: fb.setdefault(x[0],x)
    return fb
def ev(s):
    fl=F[s];ow=set(O[s]);acc={k_.split()[1] for k_ in OA if k_.startswith(s)};mine=ow|acc
    if any(o.startswith(HUB) for o in ow): mine|={a for a in fl if a.startswith(HUB)}
    sib={a for a in fl if SO.get(a) and set(SO[a])<=mine and a not in mine};fb=lim2(s);fm=set((L3.get(s)or{}).get('former',{}))-mine
    z=collections.defaultdict(float)
    for h,v,t in MIN[s]:
        if t=='96f6ef95': continue
        f,to,sl=ZT[h]
        if sl=='0x6a761202': f=to
        if f==s: continue
        z[f]+=v
    I=sum(fl[a][0] for a in mine if a in fl)+sum(v for a,v in z.items() if a in mine)
    U=sum(fl[a][1] for a in mine if a in fl)+PO[s];net={}
    for a,x in fl.items():
        if a in mine or a in REW or a in POCKET or not int(a,16): continue
        if kind(a)!='c':
            if kind(a)=='eoa' and SW.get((s[2:],a[2:]),0)>=max(1,x[2]): continue
            n_=x[0]-x[1]
        else:
            u=UN[s].get(a,0)
            if a.startswith(NE) or not u or x[1]>.2*x[0]: continue
            n_=u
        if n_>1: net[a]=n_
    for a,v in z.items():
        if a in mine: continue
        k_=a if (a in fb or a in fm or a in sib) else 'mint:'+a
        net[k_]=net.get(k_,0)+v
    g=lambda f:{a:v for a,v in net.items() if f(a)}
    sb=g(lambda a:a in sib);fo=g(lambda a:a in fm);fu=g(lambda a:a in fb and a not in fm and a not in sib)
    ot=g(lambda a:a not in fm and (a in sib or a not in fb))
    T=I+sum(net.values());ps=[(x[0],x[1]) for x in (PT.get(s)or{}).get('bad',[]) if NC.get(x[1],x[3])<15000 and not(set(SO.get(x[1],[1]))<=mine) and x[1] not in HU]
    fo={a:v for a,v in fo.items() if a not in sib};sb={}
    return dict(sibs=sib,i=I,o=U,sib=sb,form=fo,fund=fu,ot=sum(ot.values()),top=sorted(((v,a) for a,v in ot.items()),reverse=True)[:4],T=T,H=HE[s][0] or 0,acc=acc,ps=sorted(ps,reverse=True))
# payers that funded the shared owner of the c98b5ef1/20811867 Safes with ETH before its last runs (f2.py), and those two keys' own Safes
HU={a for v in PT.values() for x in v.get('bad',[]) for a in[x[1]] if a[2:10] in('eeaee01c','713ab45c','044808e4','4c09dd7c','c2f76b25','7902bc5b','c98b5ef1','20811867','1b579989','429a56a3','47f6604c','4b2877a9','99a8af20','af6e0473','afbf278e','bc9d1be2','bd76f0a3','e83f5962','f8f59620','fcc83b33')}
def verdict(e):
    fu=sum(sum(e[k].values()) for k in('sib','form','fund'));T=e['T'];pas=sum(x for x,_ in e['ps']) if sum(x for x,_ in e['ps'])>.01*T else 0
    sh=(e['ot']+pas)/T if T else 1
    if e['i']<500 and fu<500: return 'open','no owner part',sh
    if sh<.01:
        return ('operator','',sh) if T>=.8*e['H'] else ('open','covers %d%%'%(100*T/e['H']),sh)
    if e['i']-e['o']+fu<=1000 and not (T>=.8*e['H'] and e['ot']+pas<.8*e['H']): return 'open','owners took all back',sh
    return 'mixed','',sh
HELP='1cebd137 13134b8d 32013a1c a711a3a6 c367f7e8 daf585a5 8b6b3846'.split()
if __name__=='__main__':
    k=lambda x:round(x/1e3);ds=lambda d:[(a[2:10],k(x)) for a,x in sorted(d.items(),key=lambda y:-y[1])[:3] if x>500]
    for s in sorted(R,key=lambda s:(R[s][1],s)):
        e=ev(s);v,w,sh=verdict(e)
        if v=='open' and not R[s][1] and 'no owner' in w: continue
        print(s[2:10],R[s][1] or '-',R[s][4][:4],'=>',v,w,f'{sh:.1%}','H',k(e['H']),'T',k(e['T']),'i',k(e['i']),'o',k(e['o']),'sib',ds(e['sib']),'form',ds(e['form']),'fund',ds(e['fund']),'ot',k(e['ot']),[(a[:10] if a[0]=='0' else 'm:'+a[7:15],k(x)) for x,a in e['top'][:3]],'pass',[(a[2:10],k(x)) for x,a in e['ps'][:3]],'HELPER' if s[2:10] in HELP else '','' if (R[s][1] or 'open')==v else '<<<<')
