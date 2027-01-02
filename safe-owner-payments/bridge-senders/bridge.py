# bridge.py: for every wallet answered operator or mixed, what reached an owner-side payer from a bridge in the week before he paid in, and what a bridge paid the wallet itself
import who as WW;from who import *
SWAP={'0x9008d19f58aabd9ed0d60971565aa8510560ab41'}
F3={k[:-3] if k.endswith('.md') else k:v for k,v in json.load(open('/tmp/w14/pay/fin3.json')).items()};OWN=json.load(open('/tmp/w14/pay/c_own.json'));FOR=json.load(open('/tmp/w14/pay/c_former.json'))
for k,v in json.load(open('/tmp/w14/pay/c_code.json')).items(): CODE.setdefault(k,v)
for k,v in json.load(open('/tmp/w14/pay/c_nonce.json')).items(): NN.setdefault(k,v[1])
_rr=rr
def rr(m,p_):
    for i in range(5):
        r=_rr(m,p_)
        if r is not None: return r
        time.sleep(3)
    return r
WW.rr=rr
def nonce(p):
    if p not in NN: NN[p]=int(rr('eth_getTransactionCount',[p,B]),16)
    return NN[p]
lst0=lst
def lst(a):
    f=f'/tmp/w14/pay/{a}.json'
    if not os.path.exists(f'{G}raw/acc/{a}.json') and os.path.exists(f):
        d=J(f)
        if isinstance(d,dict) and {'tok','int','tx'}<=set(d): return d
    return lst0(a)
def full(a,t):
    """the stored lists shorten an address to ten characters; the wallet's own transfers give it back"""
    d=lst(a);S={x for k in d for z in d[k] for x in(z['from'],z['to'])}
    return {y for x in t for y in(S if len(x)<42 else {x}) if y.startswith(x)}
NB={'0xa3a7b6f88361f48403514059f1f16c8e78d60eec','0xcee284f754e854890e311e3280b767f80797180d','0xd3b5b60020504bc3489d6949d545893982ba3011','0x0b9857ae2d4a3dbe74ffe1d7df045bb7f96e4840','0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a','0x99c9fc46f92e8a1c0dec1b1747d010903e884be1','0xbeb5fc579115071764c7423a4f12edde41f106ed','0x3154cf16ccdb4c6d922629664174b904d80f2c35','0x49048044d57e1c92a77f79988d21fa8faf74e97e','0x40ec5b33f54e0e8a33a975908c5ba1c14e5bbbdf','0xa0c68c638235ee32657e8f720a23cec1bfc77c77','0x57891966931eb4bb6fb81430e6ce0a03aabde063','0x32400084c286cf3e17e7b677ea9583e60a000324','0xd19d4b5d358258f05d7b411e21a1460d11b0876f','0x051f1d88f0af5763fb888ec4378b4d8b29ea3319','0x88ad09518695c6c3712ac10a214be5109a655671','0x4aa42145aa6ebf72e164c9bbc74fbd3788045016'}
import glob
def wlist(p,bs):
    """the payer's transfers, only in the week before each of his payments; the whole list when it's stored already"""
    if p in bs or os.path.exists(f'{G}raw/acc/{p}.json') or os.path.exists(f'/tmp/w14/pay/{p}.json') or not bs: return lst(p)
    W_=[]
    for b in sorted(bs):
        if W_ and b-50400<=W_[-1][1]+1: W_[-1][1]=b
        else: W_.append([b-50400,b])
    D=dict(tok=[],int=[],tx=[])
    for k,act in(('tok','tokentx'),('int','txlistinternal'),('tx','txlist')):
        for lo,hi in W_:
            sb=lo;seen=set()
            for pg in range(25):
                r=es.q(module='account',action=act,address=p,startblock=sb,endblock=hi,page=1,offset=1000,sort='asc')
                for z in r:
                    q=(z.get('hash'),z['from'],z['to'],z['value'],z.get('contractAddress'),z.get('logIndex'),z.get('traceId'))
                    if q not in seen: seen.add(q);D[k].append(z)
                if len(r)<1000: break
                sb=int(r[-1]['blockNumber'])
            else: print('BUSY',p,lo,hi,file=sys.stderr,flush=True)
    return D
def inn(p,a,T,lo,bs=()):
    """inflows to p that come out of a contract, or are minted, in a transaction p did not send (a payout by a relayer) or from a known bridge; not where p gave something in the same transaction"""
    D=wlist(p,bs);price({z['contractAddress'] for z in D['tok']});own={z['hash'] for z in D['tx'] if z['from']==p};gave=collections.Counter()
    for k in D:
        for z in D[k]:
            if z['from']==p and z.get('isError','0')=='0' and val(z)>100: gave[z['hash']]+=1
    o=[]
    for k in D:
        for z in D[k]:
            f=z['from']
            if z['to']!=p or z.get('isError','0')!='0' or val(z)<1000 or f in SWAP or f in T|{a,p} or k=='tx': continue
            if not(f in NB or z['hash'] not in own and not gave[z['hash']]) or f!=H.Z and f not in NB and code(f)<=300: continue
            o.append([int(z['blockNumber']),val(z),f,z['hash'],z.get('tokenSymbol','ETH')])
    return o
def go(u,a,w,n):
    f=f'{G}R/{a[2:10]}.json';g=f.replace('/sgb/','/sg/')
    if not os.path.exists(f) and os.path.exists(g): W(f,J(g))
    if not os.path.exists(f) and n[:-3] in F3 and a in OWN:
        r=F3[n[:-3]]['r'];R=dict(tied=sorted(full(a,set(r['tied'])|set(OWN[a])|set(FOR.get(a,{})))),**{m:r[m] for m in('prop','lifo','own')})
    elif not os.path.exists(f): run(a)
    R=J(f) if os.path.exists(f) else R
    T={x for x in R['tied'] if len(x)==42};d=lst(a);price({z['contractAddress'] for z in d['tok']});P=collections.defaultdict(list)
    for k in d:
        for z in d[k]:
            if z['to']==a and z['from'] in T and z['from']!=a and val(z)>500 and z.get('isError','0')=='0': P[z['from']].append([int(z['blockNumber']),val(z),z['hash']])
    tot=br=0;src=collections.Counter();ex={}
    for p,L in P.items():
        if p=='0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43' or nonce(p)>20000 or code(p)>300: continue
        I_=inn(p,a,T,0,[q[0] for q in L])
        for b,v,h in sorted(L):
            tot+=v;g=0
            for i in sorted(I_,key=lambda q:-q[0]):
                if b-50400<=i[0]<=b and i[1]>0 and g<v: t=min(i[1],v-g);g+=t;i[1]-=t;src[i[2]]+=t;ex.setdefault(i[2],(p,i[3],i[4]))
            br+=g
    Z=inn(a,a,T,0);dz=collections.Counter()
    for i in Z: dz[i[2]]+=i[1]
    print('\t'.join(map(str,[n[:-3],w,u,round(tot),round(br),[(k[:10],round(v),ex[k]) for k,v in src.most_common(3)],'direct',[(k[:10],round(v)) for k,v in dz.most_common(3)],[R[m]['sh'] and round(R[m]['sh'],3) for m in('prop','lifo','own')]])),flush=True);W(CF,CODE);W(NF,NN);W(PF,PX)
if __name__=='__main__':
    done={l.split('\t')[0] for l in open('bridge.out')} if os.path.exists('bridge.out') else set();sys.stdout=open('bridge.out','a')
    for l in open('bridge.txt'):
        u,a,w,n=l.rstrip('\n').split('\t')
        if n[:-3] in done: continue
        try: go(int(u),a,w,n)
        except BaseException as e: print(n[:-3]+'\tERR\t'+str(e)[:150],flush=True)
    print('BDONE',flush=True)
