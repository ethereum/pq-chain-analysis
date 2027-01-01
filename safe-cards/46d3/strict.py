# Money an owner took out and paid in again keeps its outsiders' part (the census, 8271534419, point 2).
# strict.py ADDRESS…: owners' share of today's holdings when money that reached an owner-side payer from outside in the week before it paid in counts as the outsider's. Adds R['strict'], R['passed'], R['frm']
import sys,os;sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)));import who as WW;from who import *
# contracts that pay out money of their own or of others, and not something the wallet had put in or swapped: an exchange's wallet, a bridge, a DAO's treasury
OUT={'0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43','0x4aa42145aa6ebf72e164c9bbc74fbd3788045016','0x25f2226b597e8f9514b3f68f00f494cf4f286491','0xa1116930326d21fb917d5a27f1e9943a9595fb47','0x464c71f6c2f760dda6093dcb91c24c39e5d6e18c'}
for p_ in OUT: CODE[p_]=100
def same(q,T):
    if not 40<code(q)<300: return False
    x=mc([(q,bytes.fromhex('a0e67e2b'))])[0]
    try: o=set(decode(['address[]'],x)[0])
    except Exception: return False
    return bool(o) and len(o-T)==0
def go(a):
    R=J(f'{G}R/{a[2:10]}.json');d=lst(a);T=set(R['tied']);own0=set(R['owners'])|set(R['former']);R['same']=sorted(((R['V'][p][0],p) for p in T-own0 if code(p)>23 and p in R['V'] and R['V'][p][0]>1000),reverse=True);T-={p for p in T-own0 if code(p)>23};T-={p for p in T-own0 if nonce(p)>20000};P=collections.defaultdict(dict);own=set(R['owners'])|set(R['former'])
    price({z['contractAddress'] for z in d['tok']})
    for k in d:
        for z in d[k]:
            if z['to']==a and z['from'] in T and z['from']!=a and val(z)>100 and z.get('isError','0')=='0': q=P[z['from']].setdefault(z['hash'],[int(z['blockNumber']),0]);q[1]+=val(z)
    sv=dict(H.SH);tot=got=0;frm=collections.Counter();sib=set();busy=[]
    for p,L in P.items():
        if nonce(p)>20000: busy.append(p);continue
        D=lst(p);price({z['contractAddress'] for z in D['tok']});I_=[]
        for k in D:
            for z in D[k]:
                f=z['from']
                if z['to']==p and f not in T|{a,p} and f!=H.Z and f!='0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43' and z.get('isError','0')=='0' and val(z)>500:
                    c=code(f)
                    if c in(0,23) and nonce(f)<15000 or 40<c<300:
                        if same(f,T): sib.add(f);continue
                        I_.append([int(z['blockNumber']),val(z),f])
        for h,(b,v) in sorted(L.items(),key=lambda q:q[1]):
            tot+=v;o_=0
            for i in sorted(I_,key=lambda q:-q[0]):
                if b-50400<=i[0]<=b and i[1]>0 and o_<v: t=min(i[1],v-o_);o_+=t;i[1]-=t;frm[i[2]]+=t
            if o_>0: H.SH[(p,h)]=1-o_/v;got+=o_
    wal={z['hash'] for z in d['tx']}
    for h in {z['hash'] for z in d['tok'] if z['from']==H.Z and z['to']==a and z['hash'] not in wal and val(z)>500}: H.TXS[h]=rr('eth_getTransactionByHash',[h])['from']
    [H.SH.setdefault((p,h),1.0) for p,L in P.items() for h in L];ST_=[H.replay(a,d,T,m,BL) for m in('prop','lifo','own')];R['strict']=[x.mix() for x in ST_];R['sot']=[(k,round(x)) for k,x in ST_[0].ot.most_common(8) if x>1000];R['paid'],R['passed'],R['frm'],R['sib'],R['busy']=tot,got,frm.most_common(6),sorted(sib),busy
    H.KEEP.clear();H.SH.clear();H.SH.update(sv);W(f'{G}R/{a[2:10]}.json',R);W(CF,CODE);W(NF,NN);W(PF,PX)
    print('==',a,'base',[None if R[m]['sh'] is None else round(R[m]['sh'],4) for m in('prop','lifo','own')],'strict',[None if q is None else round(q,4) for q in R['strict']],'paid',round(tot),'passed',round(got),[(p[:10],round(v)) for p,v in R['frm']],'SIBLING SAFES',R['sib'],'busy',busy,flush=True)
if __name__=='__main__':
    for a in sys.argv[1:]: go(a.lower())
    print('END')
