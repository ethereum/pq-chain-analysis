# Reruns the owner trace of gnosissafe-7b852ebc from owner-inputs.json alone. argv: 0 for the whole life, 50400 for one week.
import sys,json,os,glob,collections
J=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'owner-inputs.json')))
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),sys.argv[2] if len(sys.argv)>2 else '../held.py')).read()
a=src.index("for q in ('/tmp/w14");b=src.index("E = 1533");src=src[:a]+src[b:]       # prices and code sizes come from the inputs
H=type(sys)('held');exec(compile(src,'held.py','exec'),H.__dict__)
H.PX.update(J['prices']);H.E=J['eth'];H.CODE.clear();H.CODE.update(J['code_size']);H.SAFES|=set(J['safes']);H.TXS.update(J['txs']);H.CCTP.update(J['cctp'])
week=int(sys.argv[1]);own=J['owner'];safe=J['safe'];bad=set(J['outside']);d=J['transfers'];B=J['last_block']
T={z[k] for l in d.values() for z in l for k in('from','to') if z[k]!=own and not H.proto(z[k])}-bad-{H.Z}
R=collections.OrderedDict()
for k in d:
    for z in d[k]:
        if z['to']==safe and z.get('isError','0')=='0' and int(z['blockNumber'])<=B and int(z['value']): R.setdefault(z['hash'],[int(z['blockNumber']),[]])[1].append((z['contractAddress'] if 'tokenSymbol' in z else 'ETH',int(z['value'])/10**int(z.get('tokenDecimal') or 18)))
s=[0,0,0];tot=0
for h,(b,L) in sorted(R.items(),key=lambda r:r[1][0]):
    v=sum(q*H.px(t) for t,q in L)
    if v<1000: continue
    if week:
        H.KEEP|=bad
        for l in d.values():
            for z in l:
                if z['from'] in bad: H.SH[(z['from'],z['hash'])]=0.0 if b-week<=int(z['blockNumber'])<=b else 1.0
    r=[]
    for m in('prop','lifo','own'):
        S=H.replay(own,d,T|bad if week else T,m,B,upto=h);g=o=0
        for t,q in L:
            x,y=S.take(S.h['ETH' if t==H.WETH else t],q);f=y/x if x else S.base();g+=q*H.px(t);o+=q*H.px(t)*f
        r.append(1-o/g)
    tot+=v;s=[i+v*j for i,j in zip(s,r)];print(b,h,round(v),[round(x,5) for x in r])
print('outside $',[round(x) for x in s],'of',round(tot))
