import sys;sys.path[:0]=['/tmp/w14/apos','/home/user/workspace/repo/.amp/in/orb-backup/trust/pay']
import held as H
from lib import *
import cctp
import json,re,glob,collections,subprocess,os
OW=json.load(open('/tmp/w14/pay/c_own.json'));OW.update(json.load(open('/tmp/w14/pay/b/c_own.json')));L3=json.load(open('/tmp/w14/fl/l3.json'))
OA=json.load(open('/tmp/w14/fl/ownacc.json'));CS=json.load(open('/tmp/w14/cset.json'))
W={'wfu':'/home/user/wfu','w6753':'/home/user/w6753','wc4':'/home/user/wc4','w81':'/home/user/w81'}
if os.path.exists('/tmp/w14/pay/c_cctp.json'): H.CCTP.update(json.load(open('/tmp/w14/pay/c_cctp.json')))
FM=json.load(open('/tmp/w14/pay/c_former.json')) if os.path.exists('/tmp/w14/pay/c_former.json') else {}
FT='/tmp/w14/pay/c_fund.json';FUND=json.load(open(FT)) if os.path.exists(FT) else {}
NF='/tmp/w14/pay/c_nonce.json';NN=json.load(open(NF)) if os.path.exists(NF) else {}
def plain(p):       # a person's account or a Safe; not a router, WETH, or a service that pays thousands of accounts
    if p not in NN: NN[p]=[len(rr('eth_getCode',[p,B]) or '0x')//2-1,int(rr('eth_getTransactionCount',[p,B]),16)];json.dump(NN,open(NF,'w'))
    c,n=NN[p];return (c in(0,23) and n<50000) or (40<c<300)
FUND={a:{p:v for p,v in d.items() if plain(p)} for a,d in FUND.items()}
if os.path.exists('/tmp/w14/pay/psafe.json'):
    for k_,v_ in json.load(open('/tmp/w14/pay/psafe.json')).items():
        last=0.0
        for b_,h_,s_ in v_['pay']:
            last=min(x if x is not None else 0.0 for x in s_)
            if v_['p'] not in OW.get(k_[:42],[]) and v_['p'] not in FUND.get(k_[:42],{}): H.SH[(v_['p'],h_)]=last      # an owner's own payment counts whole
if os.path.exists('/tmp/w14/pay/c_bw.json'): H.BW.update({k:v for k,v in json.load(open('/tmp/w14/pay/c_bw.json')).items() if v})
POS=('0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb','0xbf10bdfe177de0336afd7fccf80a904e15386219')
if os.path.exists('/tmp/w14/pay/c_txs.json'): H.TXS.update(json.load(open('/tmp/w14/pay/c_txs.json')))
def card(x):
    for d in ('/home/user/w6753','/home/user/wc4','/home/user/wfu'):
        for f in glob.glob(f'{d}/*/*{x}-owner-ecdsa*')+glob.glob(f'{d}/*/{x}*'):
            yield d,f
def text(n):
    best=None
    for d in ('/home/user/wfu','/home/user/w6753','/home/user/wc4','/home/user/w81'):
        for s in('findings','triage'):
            f=f'{d}/{s}/{n}.md'
            if os.path.exists(f):
                r=subprocess.run(['git','-C',d,'diff','--quiet','origin/main','--',f'{s}/{n}.md']).returncode
                if best is None or r: best=open(f).read()
    return best
def codes(ps):
    new=[p for p in ps if p not in H.CODE]
    for i in range(0,len(new),60):
        for p in new[i:i+60]:
            c=rr('eth_getCode',[p,B]) or '0x';H.CODE[p]=len(c)//2-1
            if 'a619486e' in c[:700] or c.startswith('0x608060405273ffffffffffffffffffffffffffffffffffffffff600054'): H.CODE[p]=100
    if new: json.dump(H.CODE,open(H.CF,'w'))
OF='/tmp/w14/pay/c_own1.json';O1=json.load(open(OF)) if os.path.exists(OF) else {}
def own1(p,sg):
    k=p+sg
    if k not in O1:
        import urllib.request
        try: x=json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/pos',json.dumps(dict(jsonrpc='2.0',id=1,method='eth_call',params=[{'to':p,'data':sg,'gas':'0x493e0'},B])).encode(),{'Content-Type':'application/json'}),timeout=20)).get('result') or ''
        except Exception: x=''
        O1[k]=x;json.dump(O1,open(OF,'w'))
    return bytes.fromhex(O1[k][2:]) if O1[k] else None
def run(n):
    c=CS[n];a=c['a'];TX=text(n) or c['t'];t=TX;d=json.load(open(f'/tmp/w14/pay/{a}.json'))
    note=' '.join(l for l in t.split('\n') if l.startswith('- Whose money'));pre=re.split(r'Other accounts|Others left|No other account|[Nn]othing shows|nothing ties|largest other account|But 0x|But another|reached them from|had come to (?:an|the) owner',note)[0]
    fm=set((L3.get(a) or {}).get('former',{}))|set(FM.get(a,{}));acc={k.split()[1] for k in OA if k.startswith(a)}
    par=set();V=collections.Counter()
    for k in d:
        for z in d[k]:
            p=H.px(z['contractAddress'] if 'tokenSymbol' in z else 'ETH')
            if not p or not int(z['value']): continue
            o=z['from'] if z['to']==a else z['to'];par.add(o);V[o]+=int(z['value'])/10**int(z.get('tokenDecimal') or 18)*p
    pref=set(re.findall(r'0x[0-9a-f]{8}',pre))-{'0x37305b1c','0xd8da6bf2','0x0d070796','0xef1f360d','0x67ff5c42','0xc9f5296e'};named={p for p in par if p[:10] in pref and p!=a and V[p]>0}
    big=[p for p,v in V.items() if v>1000];codes(big)
    tied=set(OW.get(a,[]))|fm|acc|(set() if os.environ.get('NONAMED') else named)|set(FUND.get(a,{}))
    wal={z['hash'] for z in d['tx']};mh={z['hash'] for z in d['tok'] if z['from']==H.Z and z['to']==a and z['hash'] not in wal and int(z['value'])/10**int(z['tokenDecimal'] or 0)*H.px(z['contractAddress'])>500}
    for h in mh:
        if h not in H.TXS: H.TXS[h]=rr('eth_getTransactionByHash',[h])['from']
    json.dump(H.TXS,open('/tmp/w14/pay/c_txs.json','w'))
    for h in {z['hash'] for z in d['tok'] if z['from']==H.Z and z['to']==a and z['tokenSymbol']=='USDC' and int(z['value'])>1e9}:
        if h not in H.CCTP:
            s_=[m['sender'][-40:] for m in cctp.msg(h)]
            if s_: H.CCTP[h]='0x'+s_[0]
    json.dump(H.CCTP,open('/tmp/w14/pay/c_cctp.json','w'))
    sm=[p for p in big if p!=a and 23<H.CODE.get(p,0)<=3000 and p not in tied]   # accounts that an owner owns
    if sm:
        r=[own1(p,'0x8da5cb5b') for p in sm]+[own1(p,'0xa0e67e2b') for p in sm]
        for p,x,y in zip(sm,r[:len(sm)],r[len(sm):]):
            if x and len(x)==32 and AD(x) in tied: tied.add(p)
            elif y and len(y)>95:
                try:
                    z=decode(['address[]'],y)[0]
                    if z and set(z)<=tied: tied.add(p)
                except Exception: pass
    out={}
    bal=None
    for m in('prop','lifo','own'):
        S=H.replay(a,d,tied,m)
        if bal is None:
            T=[t for t in S.h if t!='ETH'];r=mc([(t,cd('balanceOf(address)',('address',),(a,))) for t in T]+[(MC,cd('getEthBalance(address)',('address',),(a,)))]);dec={z['contractAddress']:int(z['tokenDecimal'] or 0) for z in d['tok']}
            bal={t:(I(x) if x else 0)/10**dec.get(t,18) for t,x in zip(T,r)};bal['ETH']=(I(r[-1]) if r[-1] else 0)/1e18+I(mc([(H.WETH,cd('balanceOf(address)',('address',),(a,)))])[0])/1e18
        v=o=miss=0;top=[]
        for t,q in bal.items():
            x=q*H.px(t)
            if x<100: continue
            L=S.h.get(t) or [];s=sum(l[0] for l in L);f=sum(l[0]*l[1] for l in L)/s if s>0 else None
            if f is None: miss+=x;continue
            v+=x;o+=x*f;top.append((round(x),round(f,3),t[:10],round(s/q,2)))
        pv=0
        for p in POS:
            for q,f in S.c.get(p,[]): pv+=q;v+=q;o+=q*f
        out[m]=dict(sh=o/v if v else None,held=v,miss=miss,unk=S.unk,bw=round(S.bw),via=[(k_[:10],round(v_)) for k_,v_ in S.via.most_common(4) if v_>1000],top=sorted(top,reverse=True)[:4],pos=pv,ot=[(k_[:10],round(v_)) for k_,v_ in S.ot.most_common(5) if v_>1000])
    return dict(w=re.search(r'(?m)^  whose: *(\w*)',TX)[1],st=c['st'],tied=[p[:10] for p in tied if V[p]>100],**out)
if __name__=='__main__':
    N=sys.argv[1:] or [n for n,c in CS.items() if c['w'] in('mixed','operator') and '-owner-ecdsa' in n or n in json.load(open('/tmp/w14/pay/more.json')) or n in('gnosissafe-bfb74a55-staked-eth-owner-keys','safe-3fd8462e-staked-eth-owner-keys')]
    for n_ in N: pass
    F='/tmp/w14/pay/held.json';R=json.load(open(F)) if os.path.exists(F) and not sys.argv[1:] else {}
    for n in N:
        n=[k for k in CS if n in k and '-owner-ecdsa' in k][0] if n not in CS else n
        if n in R: continue
        try: r=run(n)
        except Exception as e: import traceback; traceback.print_exc(); print(n,'ERR',type(e).__name__,str(e)[:120],flush=True);continue
        R[n]=r;p=lambda x:'-' if x is None else f'{x:.1%}'
        print(n[:33],r['w'],r['st'][:4],'|',p(r['prop']['sh']),p(r['lifo']['sh']),p(r['own']['sh']),'| held',round(r['prop']['held']/1e3),'k miss',round(r['prop']['miss']/1e3),'unk',round(r['prop']['unk']/1e3),'|',r['prop']['top'][:2],r['tied'][:5],'OT',r['prop']['ot'][:4],'VIA',r['prop']['via'],flush=True)
        if not sys.argv[1:]: json.dump(R,open(F,'w'))
