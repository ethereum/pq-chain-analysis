import sys;sys.path.insert(0,'/tmp/w14/apos')
from lib import *
import json,bisect
C=json.load(open('/tmp/w14/cset.json'));K={c['a']:k for k,c in C.items()}
for x in sys.argv[1:]:
    a=[a for a in K if a.startswith('0x'+x)][0];d=json.load(open(f'/tmp/w14/pay/{a}.json'))
    T=sorted([(int(t['blockNumber']),int(t['value'])*((t['to']==a)-(t['from']==a)),t) for t in d['tx']+d['int'] if t.get('isError')!='1'],key=lambda z:z[0]);B_=sorted({z[0] for z in T}|{int(t['blockNumber']) for t in d['tok']}|{int(t['blockNumber']) for t in d['tx']});P=[];s=0
    pts=[B_[0]-1]+B_+[26738500];bl=[z[0] for z in T];cs=[0]
    for z in T: cs.append(cs[-1]+z[1])
    c={}
    def G(b):
        if b not in c: c[b]=cs[bisect.bisect_right(bl,b)]-int(rr('eth_getBalance',[a,hex(b)]),16)
        return c[b]
    F=[]
    def rec(i,j):
        if abs(G(pts[j])-G(pts[i]))<2*10**18 or len(F)>7: return
        if j-i==1: F.append((pts[i],pts[j],(G(pts[j])-G(pts[i]))/1e18));return
        m=(i+j)//2;rec(i,m);rec(m,j)
    rec(0,len(pts)-1);print('##',K[a],'steps',len(F))
    for b0,b1,g in F: print('  ',b0,b1,round(g,2),[(t['hash'],t.get('functionName','')[:14],t['from'][:10]) for t in d['tx'] if int(t['blockNumber'])==b1][:2],[(t['tokenSymbol'][:8],'in' if t['to']==a else 'out',round(int(t['value'])/10**int(t['tokenDecimal'] or 0),1)) for t in d['tok'] if int(t['blockNumber'])==b1][:4])
