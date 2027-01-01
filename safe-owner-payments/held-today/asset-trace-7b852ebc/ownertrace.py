# An owner's account replayed asset by asset: what share of each payment into the Safe came from the named outside accounts, however long before.
# Every other sender counts as the owner's own side. Swaps, deposits and repayments hand on the shares of what went in.
import sys,collections,throughown as TO;from throughown import H,Q,lst,val
def trace(safe,own,outs,B=26738500,week=0):
    d=lst(own);V=collections.Counter()
    for k in d:
        for z in d[k]: V[z['from'] if z['to']==own else z['to']]+=val(z)
    Q.codes([p for p,v in V.items() if v>1000])
    bad={p for p in V if any(p.startswith(u) for u in outs)};T={p for p in V if not H.proto(p)}-bad-{H.Z}
    print('owner',own,'outside',sorted(bad));R=collections.OrderedDict()
    for k in d:
        for z in d[k]:
            if z['to']==safe and z.get('isError','0')=='0' and int(z['blockNumber'])<=B and int(z['value']): R.setdefault(z['hash'],[int(z['blockNumber']),[]])[1].append((z.get('tokenSymbol') or 'ETH',z['contractAddress'] if 'tokenSymbol' in z else 'ETH',int(z['value'])/10**int(z.get('tokenDecimal') or 18)))
    out={}
    for h,(b,L) in sorted(R.items(),key=lambda r:r[1][0]):
        v=sum(q*H.px(t) for _,t,q in L)
        if v<1000: continue
        r=[]
        if week:
            H.KEEP|=bad;[H.SH.__setitem__((z['from'],z['hash']),0.0 if b-week<=int(z['blockNumber'])<=b else 1.0) for k in d for z in d[k] if z['from'] in bad]
        for m in('prop','lifo','own'):
            S=H.replay(own,d,T|bad if week else T,m,B,upto=h);g=o=0;det=[]
            for s,t,q in L:
                t='ETH' if t==H.WETH else t
                x,y=S.take([list(l) for l in S.h[t]] if 0 else S.h[t],q);f=y/x if x else S.base();g+=q*H.px(t);o+=q*H.px(t)*f;det.append((s,round(q,2),round(x/q,3) if q else 0,round(1-f,5)))
            r.append(1-o/g)
        out[h]=(b,v,r);print(b,h,round(v),'outside share',[round(x,5) for x in r],det if max(r)>1e-4 or v>1e6 else '')
    return out
if __name__=='__main__':
    o=trace(sys.argv[1],sys.argv[2],sys.argv[3].split(','),week=int((sys.argv+['0'])[4]))
    for i,m in enumerate(('prop','lifo','own')): print(m,'outside $',round(sum(v*r[i] for _,v,r in o.values())),'of',round(sum(v for _,v,_ in o.values())))
    n=[k for k in Q.CS if sys.argv[1][2:10] in k and '-owner-ecdsa' in k][0]
    H.KEEP.add(sys.argv[2])
    for w,g in (('proportional',lambda r:r[0]),('newest first',lambda r:r[1]),("owner's own out first",lambda r:r[2]),('least outside',min),('most outside',max)):
        H.SH.update({(sys.argv[2],h):1-g(r) for h,(_,_,r) in o.items()});R=Q.run(n)
        print('payments labelled',w+':',"the owner's share of what the Safe holds today, Safe replayed three ways",[round(R[m]['sh'],6) for m in('prop','lifo','own')],flush=True)
