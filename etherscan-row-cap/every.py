# for a "withdraw-needs-no-code" card: every account in the full lists, asked the card's own per-account read; count, sum, coded
import sys,re,subprocess,yaml,collections;sys.path.insert(0,'/tmp/w14/fl');sys.path.insert(0,'/tmp/w14/apos')
import es,lib
from lib import *
def full(act,a,e):
    out=[];sb=0;seen=set()
    while 1:
        r=es.q(module='account',action=act,address=a,startblock=sb,endblock=e,page=1,offset=1000,sort='asc');new=[t for t in r if str(t) not in seen];out+=new;seen|={str(t) for t in new}
        if not r: return out
        nb=int(r[-1]['blockNumber'])
        if nb==sb and len(r)>=1000: raise SystemExit('one block over 1000')
        sb=nb if len(r)>=900 and nb>sb else nb+1
for f in sys.argv[1:]:
    s=subprocess.run(['git','-C','/home/user/workspace/repo','show','origin/main:'+f],capture_output=True,text=True).stdout
    y=yaml.safe_load(s.split('\n---\n')[0].strip('-\n'));a=y['contract']['address'];e=int(y['block']);lib.B=hex(e)
    print('==',f,'block',e);print('  card:',[m for m in re.findall(r'[^.;]*\b\d[\d,]* (?:accounts?|buyers|stakers|users|depositors|holders|players|investors)[^.;]*',s.split('## What happens')[1])][:5])
    U=set();cut=set();n={}
    for act in('txlist','tokentx','txlistinternal'):
        L=full(act,a,e);n[act]=len(L)
        for i,t in enumerate(L):
            for x in(t['from'],t['to']):
                if x: U.add(x);(cut.add(x) if i<1000 else 0)
    U-={a,'0x'+'0'*40};cut-={a,'0x'+'0'*40};U=sorted(U);print('  rows',n,'accounts',len(U),'in first 1000 rows',len(cut))
    code=[lib.rr('eth_getCode',[u,hex(e)]) for u in []]
    reads={};TP={}
    for c in y['checks']:
        if c.get('call','').lower()!=a: continue
        if c.get('data') and len(c['data'])==74 and c['data'][10:34]=='0'*24 and int(c['data'][34:],16)>2**80: reads[c['data'][:10]]=c['says']
        elif c.get('data') and len(c['data']) in(138,202):
            W=[c['data'][10+64*i:74+64*i] for i in range((len(c['data'])-10)//64)];ix=[i for i,w in enumerate(W) if w[:24]=='0'*24 and int(w,16)>2**80]
            if len(ix)==1: TP[c['data'][:10]+':'+str(ix[0])+':'+''.join(W)]=c['says']
        elif c.get('fn') and c['fn'].split('(')[1].startswith('address)'): reads['0x'+sel(c['fn'].split(')')[0]+')').hex()]=c['says']
    if 'farmprorata' in f: reads.setdefault('0xc326bf4f','stake (fallback)')
    seen={};
    for k,v in TP.items(): seen.setdefault(k.split(':')[0],(k,v))
    for sg,says in list(reads.items())+[v for v in seen.values()]:
        if ':' in sg:
            g0,ix,W=sg.split(':');ix=int(ix);R=mc([(a,bytes.fromhex(g0[2:]+W[:64*ix]+u[2:].rjust(64,'0')+W[64*ix+64:])) for u in U])
        else: R=mc([(a,bytes.fromhex(sg[2:])+bytes.fromhex(u[2:].rjust(64,'0'))) for u in U])
        w=max([len(r)//32 for r in R if r] or [0]);print('  read',sg,says[:70])
        for i in range(min(w,8)):
            P=[(u,I(r,i)) for u,r in zip(U,R) if r and I(r,i)]
            print('    word',i,'nonzero',len(P),'sum',sum(v for _,v in P)/1e18,'| beyond the cut:',len([1 for u,_ in P if u not in cut]),sum(v for u,v in P if u not in cut)/1e18)
        if w:
            Z=[u for u,r in zip(U,R) if r and any(I(r,i) for i in range(min(w,8)))]
            if len(Z)<700:
                C=[u for u in Z if len(rr('eth_getCode',[u,hex(e)]) or '')>2];print('    with code',len(C),[(u[:10],u in cut) for u in C][:8])
