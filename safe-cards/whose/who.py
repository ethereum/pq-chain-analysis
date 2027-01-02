# who.py ADDRESS…: whose money a Safe holds at the block, by the three accountings of held.py. Writes R/<8hex>.json
import sys,json,os,collections,time,urllib.request
G='/home/user/workspace/repo/.amp/in/orb-backup/sg/';sys.path[:0]=[G+'held',G+'pos',G]
import es; from lib import *
def J(f,d=None): return json.load(open(f)) if os.path.exists(f) else ({} if d is None else d)
def W(f,x): json.dump(x,open(f,'w'))
os.makedirs(G+'raw/acc',exist_ok=True);os.makedirs(G+'R',exist_ok=True)
CF=G+'raw/code.json';NF=G+'raw/nonce.json';PF=G+'raw/px.json'
CODE=J(CF);NN=J(NF);PX=J(PF)
for v in J(G+'sf/prices.json').values(): PX[v[0].lower()]=v[2]
for v in J(G+'data/atok.json',[]): PX.setdefault(v['a'],v['p'])
import held as H
H.PX=PX;H.E=PX[H.WETH];H.CODE=CODE
BL=26740000;AO='0x9465fa0c962cc76958e6373a993326400c1c94f8be2fe3a952adfa7f60b2ea26';RO='0xf8d49fc529812e9a7c5c50e69c20f0dccc0db8fa95c98bc58cc9a4f1c1299eaf'
def lst(a):
    f=f'{G}raw/acc/{a}.json'
    if not os.path.exists(f): W(f,{k:es.allp(q,a) for k,q in(('tok','tokentx'),('int','txlistinternal'),('tx','txlist'))})
    return J(f)
def code(p):
    if p not in CODE:
        c=rr('eth_getCode',[p,B]) or '0x';CODE[p]=len(c)//2-1
        if 'a619486e' in c[:700] or c.startswith('0x608060405273ffffffffffffffffffffffffffffffffffffffff600054'): CODE[p]=100
    return CODE[p]
def nonce(p):
    if p not in NN: NN[p]=int(rr('eth_getTransactionCount',[p,B]),16)
    return NN[p]
def price(ts):
    n=sorted({t for t in ts if t not in PX})
    for i in range(0,len(n),60):
        try: r=json.load(urllib.request.urlopen(urllib.request.Request('https://coins.llama.fi/prices/historical/1798596023/'+','.join('ethereum:'+t for t in n[i:i+60])+'?searchWidth=12h',headers={'User-Agent':'curl/8'}),timeout=60))['coins']
        except Exception as e: print('llama',e);continue
        for t in n[i:i+60]: q=r.get('ethereum:'+t);PX[t]=q['price'] if q and q.get('confidence',1)>=.8 else 0
def val(z): return int(z['value'] or 0)/10**int(z.get('tokenDecimal') or 18)*H.px(z['contractAddress'] if 'tokenSymbol' in z else 'ETH')
def former(a):
    def ev(t): return [(int(z['blockNumber'],16),'0x'+(z['topics'][1] if len(z['topics'])>1 else z['data'])[-40:].lower()) for z in es.q(module='logs',action='getLogs',address=a,topic0=t,fromBlock=0,toBlock=BL,page=1,offset=1000)]
    return {o:b for b,o in ev(RO)}
def gas(o,a):
    import gasall as GA; return GA.gas(o,a)
CT=G+'raw/cctp.json'
def burner(h):
    # who burned the USDC on the other chain: messageSender in the message that Circle's MessageTransmitter (v1, v2) received
    for l in (rr('eth_getTransactionReceipt',[h]) or {}).get('logs',[]):
        t,x=l['topics'][0],l['data'][2:]
        if t not in('0xff48c13eda96b1cceacc6b9edeedc9e9db9d6226afbc30146b720c19d3addb1c','0x58200b4c34ae05ee816d710053fff3fb75af4395915d3d2a771b24aa10e3cc5d'): continue
        o=2*int(x[128:192],16);n=2*int(x[o:o+64],16);m=x[o+64:o+64+n]
        if len(m)>=2*132: return '0x'+m[2*100:2*132][-40:]
def cctp(a,d):
    X=J(CT);n=0
    for h in {z['hash'] for z in d['tok'] if z['from']==H.Z and z['to']==a and z['contractAddress']=='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48' and val(z)>500}:
        if h not in X: X[h]=burner(h);n+=1
        if X[h]: H.CCTP[h]=X[h]
    if n: W(CT,X)
H.CCTP.update({h:b for h,b in J(CT).items() if b})     # every script that replays a wallet knows the burners read so far
def run(a):
    d=lst(a);price({z['contractAddress'] for z in d['tok']});own=AL(a);fm={o:b for o,b in former(a).items() if o not in own}
    V=collections.defaultdict(lambda:[0,0])
    for k in d:
        for z in d[k]:
            if z.get('isError')=='1' or z['from']==z['to']: continue
            v=val(z)
            if z['to']==a: V[z['from']][0]+=v
            elif z['from']==a: V[z['to']][1]+=v
    big=[p for p,v in V.items() if sum(v)>1000 and p];[code(p) for p in big];W(CF,CODE);W(PF,PX)
    fund={}
    for o in own+list(fm):
        if code(o)>23 or nonce(o)==0 or nonce(o)>20000: continue
        r=gas(o,a)
        if r:
            for p,c in r[1].items():
                if p!=a and (code(p) in(0,23) and nonce(p)<50000 or 40<code(p)<300): fund.setdefault(p,[]).append([o,c,r[0]]+list(r[2][p]))
    W(NF,NN)
    tied=set(own)|set(fm)|set(fund)
    for p in big:
        if p!=a and 23<code(p)<=3000 and p not in tied:
            x=mc([(p,bytes.fromhex('8da5cb5b')),(p,bytes.fromhex('a0e67e2b'))])
            if x[0] and len(x[0])==32 and AD(x[0]) in tied: tied.add(p)
            elif x[1] and len(x[1])>95:
                try:
                    z=decode(['address[]'],x[1])[0]
                    if z and set(z)<=tied: tied.add(p)
                except Exception: pass
    # a Safe or other contract that paid in counts as the owners' only by its own owners' share, which isn't read here: leave it out
    half=[p for p in tied if p not in own and p not in fm and 23<code(p)];tied-=set(half)
    cctp(a,d);wal={z['hash'] for z in d['tx']}
    for h in {z['hash'] for z in d['tok'] if z['from']==H.Z and z['to']==a and z['hash'] not in wal and val(z)>500}: H.TXS[h]=rr('eth_getTransactionByHash',[h])['from']
    res={}
    for m in('prop','lifo','own'):
        S=H.replay(a,d,tied,m,BL);T=[t for t in S.h if t!='ETH'];r=mc([(t,cd('balanceOf(address)',('address',),(a,))) for t in T]+[(MC,cd('getEthBalance(address)',('address',),(a,))),(H.WETH,cd('balanceOf(address)',('address',),(a,)))]);dec={z['contractAddress']:int(z['tokenDecimal'] or 0) for z in d['tok']}
        bal={t:I(x)/10**dec.get(t,18) for t,x in zip(T,r)};bal['ETH']=(I(r[-2])+I(r[-1]))/1e18;v=o=miss=0;top=[]
        for t,q in bal.items():
            x=q*H.px(t)
            if x<100: continue
            L=S.h.get(t) or [];s=sum(l[0] for l in L);f=sum(l[0]*l[1] for l in L)/s if s>0 else None
            if f is None: miss+=x;continue
            v+=x;o+=x*f;top.append((round(x),round(f,4),t[:10],round(s/q,2)))
        res[m]=dict(sh=o/v if v else None,held=round(v),miss=round(miss),unk=round(S.unk),top=sorted(top,reverse=True)[:5],ot=[(k,round(x)) for k,x in S.ot.most_common(8) if x>1000],out=sorted(((round(sum(l[0] for l in L)),p[:12],round(sum(l[0]*l[1] for l in L)/max(1e-9,sum(l[0] for l in L)),3)) for p,L in S.c.items() if sum(l[0] for l in L)>1e5),reverse=True)[:6])
    R=dict(a=a,half=half,owners=own,former=fm,fund=fund,tied=sorted(tied),V={p:[round(x) for x in v]+[CODE.get(p),None] for p,v in sorted(V.items(),key=lambda q:-sum(q[1])) if sum(v)>1000},**res);W(f'{G}R/{a[2:10]}.json',R);return R
def AL(a): return list(decode(['address[]'],mc([(a,bytes.fromhex('a0e67e2b'))])[0])[0])
if __name__=='__main__':
    for a in sys.argv[1:]:
        a=a.lower()
        try: R=run(a)
        except BaseException as e: import traceback;traceback.print_exc();print(a,'ERR',e,flush=True);continue
        print('=====',a,'shares',[None if R[m]['sh'] is None else round(R[m]['sh'],4) for m in('prop','lifo','own')],'held',R['prop']['held'],'miss',R['prop']['miss'],'unk',R['prop']['unk']);print(' top',R['prop']['top']);print(' former',R['former']);print(' fund',{p:x[0] for p,x in R['fund'].items()})
        for p,v in list(R['V'].items())[:22]: print('  ','O' if p in R['owners'] else 'T' if p in R['tied'] else ' ',p,'in',v[0],'out',v[1],'code',v[2],'nonce',nonce(p) if p!=H.Z else '')
        print(' untied',R['prop']['ot'][:8]);print(' sent',R['prop']['out'],flush=True)
    print('END')
