# every source chain with a peer at the card's block: verifiers, quorum, keys each needs
import json,sys
from lib7 import *
import lib7
from home10 import cd as CD
ALL=sys.argv[1:]==['ALL'];D=json.load(open('pre.json')) if not ALL else None;M=json.load(open('lzm.json'));E={}
for k,v in M.items():
    for d in v.get('deployments',[]) or []:
        if str(d.get('version'))=='2' and d.get('eid') and 30000<int(d['eid'])<40000: E[int(d['eid'])]=k
import re,glob
BL={}
if ALL:
    D={}
    for f in sorted(glob.glob('./findings/*-mint.md')+glob.glob('./findings/*-forged-mint.md')):
        t=open(f).read()
        if 'getReceiveLibrary' not in t and 'EndpointV2' not in t and 'LayerZero' not in t: continue
        D[f.split('/')[-1][:-3]]=dict(a=re.search(r'address: ["\']?(0x[0-9a-f]{40})',t)[1])
for w in D:
    s=open(f'./findings/{w if ALL else w+"-dvn-mint"}.md').read();BL[w]=int(re.search(r'(?m)^block: (\d+)',s)[1])
def mcb(L,b):
    lib7.B=hex(b);o=[]
    for i in range(0,len(L),150): o+=mc(L[i:i+150])
    return o
QC={}
def keys(a,b):
    if (a,b) in QC: return QC[a,b]
    r=mcb([(a,CD2('quorum()')),(a,CD2('threshold()')),(a,CD2('signerSize()')),(a,CD2('getThreshold()'))],b);q=nu(r[0]) or nu(r[1]) or nu(r[3]);QC[a,b]=q;return q
CD2=lambda s,*v:bytes.fromhex(CD(s,*v)[2:])
ids=sorted(E);print('endpoint ids',len(ids))
for w,d in [(w,d) for w,d in D.items() if ALL or not sys.argv[1:] or sys.argv[1] in w]:
    a=d['a'];b=BL[w];r=mcb([(a,CD2('peers(uint32)',e)) for e in ids],b);pe=[e for e,x in zip(ids,r) if x[0] and len(x[1])==32 and int.from_bytes(x[1],'big')]
    wt=re.search(r'## What happens\n\n(.*)',open(f'./findings/{w if ALL else w+"-dvn-mint"}.md').read())[1];print('==',w,b,'CARD:',re.findall(r'(?:recovers?|derives?|forges?) [\w ]*?(?:keys?|signatures)',wt),'peers',len(pe))
    res=[]
    for e in pe:
        lib=mcb([(EP,CD2('getReceiveLibrary(address,uint32)',a,e))],b)[0]
        if not lib[0]: print('  ',e,E[e],'no receive library');continue
        L='0x'+lib[1][12:32].hex();u=mcb([(L,CD2('getUlnConfig(address,uint32)',a,e))],b)[0]
        if not u[0]: print('  ',e,E[e],'lib',L[:10],'no uln config');continue
        c=decode(['(uint64,uint8,uint8,uint8,address[],address[])'],u[1])[0]
        rq=[(x[:10],keys(x,b)) for x in c[4]];op=[(x[:10],keys(x,b)) for x in c[5]]
        o=sorted([q if q is not None else 99 for _,q in op])[:c[3]];tot=sum(q if q is not None else 99 for _,q in rq)+sum(o)
        res.append((tot,e,E[e],'conf',c[0],'req',rq,'opt',c[3],op))
    for x in sorted(res,key=lambda x:x[0]): print('  ',*x)
    sys.stdout.flush()
