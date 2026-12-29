import sys,json;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/trust')
from cards import *
B=26738500
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/aave/hold.py').read().split("def ext(")[1].join(['def ext(','']).split('C=ext(H)')[0])
H=['0x'+l.strip() for l in open('/tmp/w10/h2.txt') if l.strip()!='0'*40]
C=ext(H);HH=ext(H,'3f');K=[a for a in H if C[a] not in(0,23)];print(len(H),'holders',len(K),'with code',sum(C[a]==23 for a in H),'7702',flush=True)
json.dump({a:[C[a],'%064x'%HH[a]] for a in H},open('/tmp/w10/codes2.json','w'))
eth=1534.0
T=[(v,d or 18,p) for val,v,d,p in json.load(open('/tmp/w10/vsel.json')) if val>=5e6]
X=['c3d688b66703497daa19211eedff47f25384cdc3','3afdc9bca9213a35503b077a6072f3d0d5ab0840','136471a34f6ef19fe571effc1ca711fdb8e49f2b','43415eb6ff9db7e26a15b704e7a3edce97d31c4e','7712c34205737192402172409a8f7ccef8aa2aec']
PX=[1,1,1.1,10.9,1]
T+=[('0x'+a,6,p) for a,p in zip(X,PX)]+[('0x96f6ef951840721adbf46ac996b59e0235cb985c',18,1.12),('0xa17581a9e3356d9a858b789d68b4d866e593ae94',18,eth),('0xf1c9acdc66974dfb6decb12aa385b9cd01190e38',18,eth*1.06),('0xa35b1b31ce002fbf2058d22f30f95d405200a15b',18,eth*1.07),('0x8c1bed5b9a0928467c9b1341da1d7bd5e10b6549',18,eth*1.09),('0x5e8422345238f34275888049021821e8e08caa1f',18,eth),('0x35fa164735182de50811e8e2e824cfb9b6118ac2',18,eth),('0xa2e3356610840701bdf5611a53974510ae27e2e1',18,eth*1.08)]
al=json.load(open('/tmp/w10/atok.json'));T+=[(t['a'],t['d'],t['p']) for t in al if t['tvl']>1e6]
W={}
for n,a in enumerate(K):
    r=multi([(t,'70a08231'+a[2:].rjust(64,'0')) for t,_,_ in T],B);h={}
    for (t,d,p),x in zip(T,r):
        if x[0]:
            v=int(x[1].hex()[:64] or '0',16)/10**d*p
            if 1000<v<3e10:h[t]=round(v)
    W[a]=h
    if n%50==0:print(n,flush=True)
json.dump(W,open('/tmp/w10/hold2.json','w'));print('done',sum(sum(h.values())>=1e6 for h in W.values()))
