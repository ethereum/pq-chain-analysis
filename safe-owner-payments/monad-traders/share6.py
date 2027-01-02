# share2.py: owners' share again for the cards bridge.py flags: money from outside in the week before, by plain accounts, small wallets and bridges, counts as the sender's
import bridge as BR,ast;import json as _j
SELF={k[:66] for k,v in _j.load(open('selfs6.json')).items() if v[5] and v[5][1]=='SELF'}
CLR=set(_j.load(open('clr6.json')))
from bridge import *;from bridge import lst,inn,wlist,nonce,rr,full
class ST:
    @staticmethod
    def same(q,T):
        if not 40<code(q)<300: return False
        x=mc([(q,bytes.fromhex('a0e67e2b'))])[0]
        try: o=set(decode(['address[]'],x)[0])
        except Exception: return False
        return bool(o) and len(o-T)==0
def one(u,a,w,n):
    f=f'{G}R/{a[2:10]}.json'
    if os.path.exists(f): R=J(f)
    else: r=F3[n[:-3]]['r'];R=dict(tied=sorted(full(a,set(r['tied'])|set(OWN[a])|set(FOR.get(a,{})))),owners=OWN[a],former=FOR.get(a,{}),V={})
    d=lst(a);T={x for x in R['tied'] if len(x)==42};own0=set(R['owners'])|set(R['former']);T-={p for p in T-own0 if nonce(p)>20000};price({z['contractAddress'] for z in d['tok']})
    def rep():
        o=[]
        for m in('prop','lifo','own'):
            S=H.replay(a,d,T,m,BL);o.append(S.mix());H.KEEP.clear()
        return [None if x is None else round(x,4) for x in o],S
    wal={z['hash'] for z in d['tx']}
    for h in {z['hash'] for z in d['tok'] if z['from']==H.Z and z['to']==a and z['hash'] not in wal and val(z)>500}: H.TXS[h]=rr('eth_getTransactionByHash',[h])['from']
    H.SH.clear();base,_=rep();P=collections.defaultdict(dict)
    for k in d:
        for z in d[k]:
            if z['to']==a and z['from'] in T and z['from']!=a and val(z)>100 and z.get('isError','0')=='0': q=P[z['from']].setdefault(z['hash'],[int(z['blockNumber']),0]);q[1]+=val(z)
    frm=collections.Counter();got=tot=0
    for p,L in P.items():
        if p=='0xa9d1e08c7793af67e9d92fe308d5697fb81d3e43' or nonce(p)>20000 or code(p)>300: continue
        bs=[q[0] for q in L.values()];D=wlist(p,bs);I_=[i[:3] for i in inn(p,a,T,0,bs) if i[3] not in SELF and i[2] not in CLR]
        for k in D:
            for z in D[k]:
                g=z['from']
                if z['to']==p and g not in T|{a,p} and g!=H.Z and z.get('isError','0')=='0' and val(z)>500:
                    c=code(g)
                    if c in(0,23) and nonce(g)<15000 or 40<c<300:
                        if z['hash'] not in SELF and g not in CLR and not ST.same(g,T): I_.append([int(z['blockNumber']),val(z),g])
        for h,(b,v) in sorted(L.items(),key=lambda q:q[1]):
            tot+=v;o_=0
            for i in sorted(I_,key=lambda q:-q[0]):
                if b-50400<=i[0]<=b and i[1]>0 and o_<v: t=min(i[1],v-o_);o_+=t;i[1]-=t;frm[i[2]]+=t
            if o_>0: H.SH[(p,h)]=1-o_/v;got+=o_
    [H.SH.setdefault((p,h),1.0) for p,L in P.items() for h in L];new,S=rep()
    print('\t'.join(map(str,[n[:-3],w,u,base,new,round(tot),round(got),[(k,round(v)) for k,v in frm.most_common(4)],[(k[:10],round(x)) for k,x in S.ot.most_common(3)]])),flush=True);W(CF,CODE);W(NF,NN);W(PF,PX)
if __name__=='__main__':
    B_={l.split('\t')[3].strip():l.rstrip('\n').split('\t') for l in open('bridge.txt')};done={l.split('\t')[0] for l in open('share2.out')} if os.path.exists('share2.out') else set();O=open('share2.out','a')
    for i in sys.argv[1:]:
        u,a,w,n=next(v for k,v in B_.items() if i in k);so=sys.stdout;sys.stdout=open('share6.out','a')
        try: one(int(u),a,w,n)
        except BaseException as e: import traceback;traceback.print_exc()
        sys.stdout.close();sys.stdout=so
