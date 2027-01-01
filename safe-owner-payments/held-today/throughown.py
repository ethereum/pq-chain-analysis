# today's share when money that reached an owner from outside accounts in the week before it paid in counts as theirs, not the owner's
import sys,json,os,collections;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/trust/pay','/tmp/w14/pay','/tmp/w14/fl','/tmp/w14/apos']
import es,re,rheld as Q,held as H
for F in('/tmp/w14/sf/llama21.json','/tmp/w14/nws/pr.json'):
    for t_,v_ in json.load(open(F)).items():
        p_=v_[0] if isinstance(v_,list) else v_
        if p_ and t_.lower() not in H.PX: H.PX[t_.lower()]=p_
def val(z): return int(z['value'])/10**int(z.get('tokenDecimal') or 18)*H.px(z['contractAddress'] if 'tokenSymbol' in z else 'ETH')
def lst(a):
    f=f'/tmp/w14/pay/{a}.json'
    if not os.path.exists(f): json.dump({k:es.allp(q,a) for k,q in(('tok','tokentx'),('int','txlistinternal'),('tx','txlist'))},open(f,'w'))
    return json.load(open(f))
o=H.replay
def one(x,outs,B=26738500,week=50400):
    n=[k for k in Q.CS if x in k and '-owner-ecdsa' in k][0];G={}
    def rp(a,d,t,m,B=26738500,upto=None): G.update(a=a,d=d,t=set(t));return o(a,d,t,m,B,upto)
    H.replay=rp;r=Q.run(n);H.replay=o;a,d,T=G['a'],G['d'],G['t'];own=set(Q.OW.get(a,[]))|set(Q.FM.get(a,{}));cut={p for p in T if any(p.startswith(u) for u in outs)}-own;T=T-cut
    base=[round(r[m]['sh'],4) if r[m]['sh'] is not None else None for m in('prop','lifo','own')]
    P=collections.defaultdict(dict)
    for k in d:
        for z in d[k]:
            if z['to']==a and z['from'] in T and z['from']!=a and val(z)>100: q=P[z['from']].setdefault(z['hash'],[int(z['blockNumber']),0]);q[1]+=val(z)
    sv=dict(H.SH);tot=got=0;rows=[]
    for p,L in P.items():
        w=lst(p);I=[]
        for k in w:
            for z in w[k]:
                f=z['from']
                if z['to']==p and f not in T|{a,p} and any(f.startswith(u) for u in outs) and val(z)>1000 and z.get('isError','0')=='0': I.append([int(z['blockNumber']),val(z),f,z['hash']])
        pay=sorted((b,h,v) for h,(b,v) in L.items());tot+=sum(v for _,_,v in pay)
        for b,h,v in pay:
            need=v;o_=0
            for i in sorted(I,key=lambda q:-q[0]):
                if i[0]<=b and i[0]>=b-week and i[1]>0 and o_<v: t=min(i[1],v-o_);o_+=t;i[1]-=t
            if o_>0: H.SH[(p,h)]=1-o_/v;got+=o_;rows.append((b,p[:10],h,round(v),round(o_)))
    rt=[o(a,d,T,m,B).mix() for m in('prop','lifo','own')];H.KEEP.update(own);FS=[o(a,d,T,m,B) for m in('prop','lifo','own')];out=[s.mix() for s in FS];POSN=[sorted(((round(sum(l[0] for l in L)),p[:12],round(sum(l[0]*l[1] for l in L)/max(1e-9,sum(l[0] for l in L)),4)) for p,L in s.c.items() if sum(l[0] for l in L)>5e5),reverse=True)[:12] for s in FS];HV=[round(sum(q*H.px(k) for k,L in s.h.items() for q,_ in L)) for s in FS];H.KEEP.clear();H.SH.clear();H.SH.update(sv)
    print('==',n,Q.CS[n]['w'],'owners paid in',round(tot),'of it passed through',round(got),'| no longer counted as tied',[p[:10] for p in cut]);print('   as published',base,'-> if what an owner took out comes back first',[None if q is None else round(q,4) for q in rt],'-> adjusted',[None if q is None else round(q,4) for q in out],flush=True)
    print('   in hand',HV);[print('   sent and not back',m,p) for m,p in zip(('prop','lifo','own'),POSN)]
    for q in sorted(rows): print('     ',*q)
    return n,base,out,rows
if __name__=='__main__':
    for s in sys.argv[1:]:
        x,u=s.split(':')
        try: one(x,u.split(','))
        except Exception as e: import traceback;traceback.print_exc()
