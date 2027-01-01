import sys;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/sg/'+x for x in('held','pos','')]
from who import *
import who
a='0x92e4629a4510af5819d7d1601464c233599ff5ec';SP='0x3300f198988e4c9c63f75df86de36421f06af8c4';F0='0xf0e22ba1368f90e54dfd68b1442aa5aecdf6ce6a'
o=who.AL
def run2(T):
    d=lst(a);price({z['contractAddress'] for z in d['tok']});out=[]
    for m in('prop','lifo','own'):
        S=H.replay(a,d,T,m,BL);K=[t for t in S.h if t!='ETH'];r=mc([(t,cd('balanceOf(address)',('address',),(a,))) for t in K]);dec={z['contractAddress']:int(z['tokenDecimal'] or 0) for z in d['tok']};v=ow=0;top=[]
        for t,x in zip(K,r):
            q=I(x)/10**dec.get(t,18)*H.px(t)
            if q<100: continue
            L=S.h.get(t) or [];s=sum(l[0] for l in L);f=sum(l[0]*l[1] for l in L)/s if s>0 else 0;v+=q;ow+=q*f;top.append((t[:8],round(q),round(f,4)))
        out.append((m,round(ow/v,4),sorted(top,key=lambda z:-z[1])[:3]))
    return out
print('Spark proxy',run2({SP}));print('Sky Frontier',run2({F0}))
