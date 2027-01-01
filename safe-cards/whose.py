# whose money: whole-life transfers from Etherscan, by hash; the verdict of recount 3
import sys,json,collections,os;sys.path.insert(0,'/tmp/w14/fl')
from es import *
import urllib.request
J=json.load(open('/tmp/w14/sf/in.json'));P={v[0].lower():(v[2],v[1],k) for k,v in json.load(open('/tmp/w14/sf/prices.json')).items()};EU=P['0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'][0]
def rr(m,p): return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v4',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'Content-Type':'application/json'}),timeout=120)).get('result')
B=hex(26738500);CD={};NC={}
def code(a):
    if a not in CD: c=rr('eth_getCode',[a,B]) or '0x';CD[a]=0 if c=='0x' or c.startswith('0xef0100') else len(c)//2-1
    return CD[a]
def nonce(a):
    if a not in NC: NC[a]=int(rr('eth_getTransactionCount',[a,B]),16)
    return NC[a]
def usd(t): 
    p=P.get(t['contractAddress'].lower());return int(t['value'])/10**p[1]*p[0] if p else 0
PX_={}
def mc(L):
    o=[];S='82ad56cb';w=lambda x:format(x,'064x')
    for i in range(0,len(L),80):
        c=L[i:i+80];off=[];body='';pos=len(c)*32
        for t,d in c:
            off.append(pos);d+='0'*(-len(d)%64);n=w(int(t,16))+w(1)+w(96)+w((len(d.rstrip())//2) if 0 else DL[d])+d;body+=n;pos+=len(n)//2
        r=rr('eth_call',[{'to':'0xca11bde05977b3631167028862be2a173976ca11','data':'0x'+S+w(32)+w(len(c))+''.join(w(x) for x in off)+body},B])
        if r is None:
            if len(c)==1: o.append((0,''));continue
            m=len(c)//2;o+=mc(c[:m])+mc(c[m:]);continue
        h=r[2:];n=int(h[64:128],16);b=h[128:]
        for k in range(n):
            q=int(b[64*k:64*k+64],16)*2;ok=int(b[q:q+64],16);dq=q+int(b[q+64:q+128],16)*2;l=int(b[dq:dq+64],16)*2;o.append((ok,b[dq+64:dq+64+l]))
    return o
DL={}
def dd(x):
    n=len(x)//2;y=x+'0'*(-len(x)%64);DL[y]=n;return y
def learn(L):
    L=[t for t in L if t not in P and t not in PX_]
    if not L: return
    a=mc([(t,dd('b16a19de')) for t in L]);v=mc([(t,dd('38d52e0f')) for t in L]);dc=mc([(t,dd('313ce567')) for t in L])
    cv=mc([(t,dd('07a2d13a'+format(10**(int(dc[i][1][-2:] or '12',16)),'064x'))) for i,t in enumerate(L)])
    for i,t in enumerate(L):
        PX_[t]=1
        try:
            u='0x'+(a[i][1] if a[i][0] and len(a[i][1])==64 else v[i][1] if v[i][0] and len(v[i][1])==64 else '')[-40:]
            if u not in P: continue
            pr,d,sy=P[u];de=int(dc[i][1],16)
            if a[i][0] and len(a[i][1])==64: P[t]=(pr,d,'a'+sy)
            else: P[t]=(pr*int(cv[i][1],16)/10**d,de,'v'+sy)
        except Exception: pass
NE=('0x0c0d01ab','0x32a6268f','0xc02aaa39','0x356b8d89','0xde76a096','0x6c96de32','0x9008d19f','0x96f6ef95','0x88ad0951','0x4aa42145','0x03b8e0ab','0x02912516','0x65661941','0x4095f064','0xa195608c','0xa0d3707c','0x889edc2e','0x35fa1647','0xcf5540ff','0x62de59c0','0x1231deb6','0xdef171fe','0x11111112','0xa88800cd','0xbbbbbbbbbb9cc5e9')
AT_={}
def AT(a):
    if a not in AT_: r=(rr('eth_call',[{'to':a,'data':'0xb16a19de'},B]) or '0x') if code(a) else '0x';AT_[a]=[a] if len(r)==66 else []
    return AT_[a]
MEM={};CUT=set()
def allq(action,addr,mx):
    out=[];sb=0;seen=set()
    for pg in range(mx):
        r=q(module='account',action=action,address=addr,startblock=sb,endblock=26738500,page=1,offset=1000,sort='asc')
        for t in r:
            k=json.dumps(t,sort_keys=True)
            if k not in seen: out.append(t)
        if len(r)<1000: return out
        nb=int(r[-1]['blockNumber'])
        if nb==sb: nb+=1
        seen={json.dumps(t,sort_keys=True) for t in out if int(t['blockNumber'])==nb};sb=nb
    CUT.add((addr,action));print('  cut',addr,action,len(out),flush=True);return out
def tx(act,a,lim=20000):
    k=(act,a)
    if k not in MEM:
        try: MEM[k]=allq(act,a,60 if a in J['S'] else 6)
        except SystemExit as e: print('  !',a,act,e);MEM[k]=None
    return MEM[k] or []
def money(a):
    E=[]
    learn(sorted({t['contractAddress'].lower() for t in tx('tokentx',a)}))
    for t in tx('tokentx',a):
        v=usd(t)
        if v>=1000: E.append((t['from'].lower(),t['to'].lower(),v,t['hash'],int(t['blockNumber']),int(t['timeStamp'])))
    for act in('txlist','txlistinternal'):
        for t in tx(act,a):
            v=int(t['value'])/1e18*EU
            if v>=1000 and t.get('isError')!='1': E.append((t['from'].lower(),(t['to'] or '').lower(),v,t['hash'],int(t['blockNumber']),int(t['timeStamp'])))
    return E
def read(s):
    x=J['S'][s];own=set(x['o']);E=money(s);runs={t['hash'] for t in tx('txlist',s) if t['to'].lower()==s and t.get('methodId')=='0x6a761202'}|{t['hash'] for t in tx('txlistinternal',s) if t['from'].lower()==s}
    F=collections.defaultdict(lambda:[0,0,0]);H=x['usd'];outh={h for f,t,v,h,b,ts in E if f==s}
    TXC={}
    for f,t,v,h,b,ts in E:
        if t==s and f!=s and (h not in runs) and not f.startswith(NE) and (f in P or f in AT(f)) and len(TXC)<40:
            if h not in TXC: z=rr('eth_getTransactionByHash',[h]);TXC[h]=(z['to'] if z['input'][:10]=='0x6a761202' else z['from']).lower()
            f=TXC[h] if TXC[h]!=s else f
        if t==s and f!=s: F[f][0]+=v;F[f][2]+=0 if h in runs and (h in outh or not int(f,16)) else v
        elif f==s and t!=s: F[t][1]+=v
    I=sum(F[a][0] for a in own if a in F);U=sum(F[a][1] for a in own if a in F);net={}
    for a,(i,o,u) in F.items():
        if a in own or not a: continue
        if int(a,16)==0: n=u
        elif code(a)==0: n=i-o
        elif a in P or a.startswith(NE) or AT(a): n=0
        else: n=u if o<=.2*i else 0
        if n>1: net[a]=n
    # funders: ETH to an owner before that owner last ran the Safe
    last={}
    for t in tx('txlist',s):
        f=t['from'].lower()
        if f in own and t['to'].lower()==s: last[f]=max(last.get(f,0),int(t['blockNumber']))
    fund={}
    for w,b in last.items():
        for act in('txlist','txlistinternal'):
            for t in tx(act,w):
                f=t['from'].lower()
                if t['to'] and t['to'].lower()==w and int(t['value'])>0 and int(t['blockNumber'])<b and f in net and code(f)==0 and nonce(f)<5000: fund.setdefault(f,(w,t['hash']))
    fu={a:v for a,v in net.items() if a in fund};ot={a:v for a,v in net.items() if a not in fund}
    # private money that reached an owner in the week before it paid the Safe
    ps=collections.defaultdict(float)
    for w in own:
        pay=sorted((ts,v) for f,t,v,h,b,ts in E if f==w and t==s)
        if not pay: continue
        inc=[(ts,f,v) for f,t,v,h,b,ts in money(w) if t==w and f!=s and f not in own and int(f,16) and code(f)==0 and f not in fund]
        left=collections.defaultdict(float)
        for ts,v in pay:
            need=v
            for i,(q,f,z) in enumerate(inc):
                if ts-604800<=q<=ts and need>0 and nonce(f)<15000:
                    u=min(need,z-left[i])
                    if u>0: left[i]+=u;need-=u;ps[f]+=u
    big={f:v for f,v in ps.items()}
    T=I+sum(net.values());O_=sum(ot.values());P_=sum(big.values());P_=P_ if P_>.01*T else 0;Fu=sum(fu.values());sh=(O_+P_)/T if T else 1
    if I+Fu<.01*T: V='';why='no owner part'
    elif sh<.01: V,why=('operator','') if T>=.8*H else ('','covers %d%%'%(100*T/H))
    elif I-U+Fu<=1000 and not(T>=.8*H and O_+P_<.8*H): V,why='','owners took all back'
    else: V,why='mixed',''
    top=lambda d,n=2: sorted(((v,a) for a,v in d.items()),reverse=True)[:n]
    return dict(v=V,why=why,I=I,U=U,fund=top(fu,3),ot=O_,top=top(ot,3),ps=top(big,2),P=P_,T=T,H=H,n=len(E),funder={a:fund[a] for a in fu},codes={a:code(a) for _,a in top(ot,3)})
if __name__=='__main__':
    R=json.load(open('/tmp/w14/sf/whose.json')) if os.path.exists('/tmp/w14/sf/whose.json') else {}
    k=lambda v:f'{v/1e6:.2f}M'
    for s in (sys.argv[1:] or [a for b in('b1','b2','b3','b6','b45') if os.path.exists('/tmp/w14/sf/'+b) for a in open('/tmp/w14/sf/'+b).read().split()]+list(J['S'])):
        if s in R and not sys.argv[1:]: continue
        try: R[s]=e=read(s)
        except Exception as ex: print(s[:10],'ERR',type(ex).__name__,str(ex)[:120],flush=True);continue
        json.dump(R,open('/tmp/w14/sf/whose.json','w'));print(s[:10],e['v'] or 'open',e['why'],'H',k(e['H']),'own',k(e['I']),'-',k(e['U']),'fund',[(a[:10],k(v)) for v,a in e['fund']],'other',k(e['ot']),[(a[:10],k(v),e['codes'][a],nonce(a)) for v,a in e['top']],'pass',k(e['P']),[(a[:10],k(v),nonce(a)) for v,a in e['ps']],flush=True)
