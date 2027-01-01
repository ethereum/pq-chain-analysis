from lib import *
import sys
S=json.load(open('S.json'));FA={a[2:10]:a for a in S};O={a:[] for a in S}
def add(s,k,**v): O[s].append(dict(k=k,**v))
w=lambda s:bytes(12)+bytes.fromhex(s[2:]);call=lambda t,f,ty=(),v=():mc([(t,cd(f,ty,v))])[0]
def each(t,f,cb):
    for s,b in zip(S,mc([(t,sel(f)+w(s)) for s in S])):
        if b: cb(s,b)
say=lambda *a:print(*a,flush=True)
# Compound v3
CM={'cUSDCv3':'0xc3d688b66703497daa19211eedff47f25384cdc3','cWETHv3':'0xa17581a9e3356d9a858b789d68b4d866e593ae94','cUSDTv3':'0x3afdc9bca9213a35503b077a6072f3d0d5ab0840','cwstETHv3':'0x3d0bb1ccab520a66e607822fc55bc921738fafe3','cUSDSv3':'0x5d409e56d886231adaf00c8775665ad0f9897b56','cWBTCv3':'0xe85dc543813b8c2cfeaac371517b925a166a9293'}
for n,c in CM.items():
    base=AD(call(c,'baseToken()'));na=I(call(c,'numAssets()'))
    if not base: say('no comet',n);continue
    each(c,'balanceOf(address)',lambda s,b:I(b)>10 and add(s,'compound3 supply',m=n,c=c,t=base,v=I(b)));each(c,'borrowBalanceOf(address)',lambda s,b:I(b)>10 and add(s,'compound3 debt',m=n,c=c,t=base,v=I(b)))
    for i in range(na):
        x=AD(call(c,'getAssetInfo(uint8)',['uint8'],[i]),1)
        for s,b in zip(S,mc([(c,cd('userCollateral(address,address)',['address','address'],[s,x])) for s in S])):
            if I(b): add(s,'compound3 collateral',m=n,c=c,t=x,v=I(b))
say('comets')
# Compound v2
mk=decode(['address[]'],call('0x3d9819210a31b4961b30ef54be2aed79b9c9cd3b','getAllMarkets()'))[0];un=dict(zip(mk,mc([(m,sel('underlying()')) for m in mk])))
for m in mk: each(m,'getAccountSnapshot(address)',lambda s,b:(I(b,1) and add(s,'compound2 supply',c=m,t=AD(un[m]) or 'ETH',v=I(b,1)*I(b,3)//10**18),I(b,2) and add(s,'compound2 debt',c=m,t=AD(un[m]) or 'ETH',v=I(b,2))))
say('compound2',len(mk))
for n,p in {'aave3':'0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2','aave3prime':'0x4e033931ad43597d96d6bcc25c280717730b58b1','aave3etherfi':'0x0aa97c284e98396202b6a04024f5e2c65026f3c0','aave3horizon':'0xae05cd22df81871bc7cc2a04becfb516bfe332c8','spark':'0xc13e21b648a5ee794902342038ff3adab66be987','aave2':'0x7d2768de32b0b80b7a3454c06bdac94a69ddc7a9'}.items():
    each(p,'getUserAccountData(address)',lambda s,b:(I(b) or I(b,1)) and add(s,'account',m=n,coll=I(b),debt=I(b,1)))
say('aave')
# Aave v4 spokes: every contract of the event list that answers getReserveCount
AL=sorted({l.split()[2] for f in('e1','e2') for l in open(f+'.txt') if l[0]=='E'});SP=[(a,I(b)) for a,b in zip(AL,mc([(a,sel('getReserveCount()')) for a in AL])) if b and len(b)==32 and 0<I(b)<200];say('spokes',SP)
for a,n in SP:
    for i in range(n):
        for f,k in(('getUserSuppliedAssets(uint256,address)','aave4 supply'),('getUserTotalDebt(uint256,address)','aave4 debt')):
            for s,b in zip(S,mc([(a,cd(f,['uint256','address'],[i,s])) for s in S])):
                if I(b): add(s,k,c=a,r=i,v=I(b))
# Liquity
T='0xa39739ef8b0231dbfa0dcda07d7e29faabcf4bb2'
each(T,'getTroveColl(address)',lambda s,b:I(b) and add(s,'liquity1 collateral',t='ETH',v=I(b)));each(T,'getTroveDebt(address)',lambda s,b:I(b) and add(s,'liquity1 debt',t='0x5f98805a4e8be255a32880fdec7f6728c6568ba0',v=I(b)))
each('0x66017d22b0f8556afdd19fc67041899eb65a21bb','getCompoundedLUSDDeposit(address)',lambda s,b:I(b) and add(s,'liquity1 stability pool',t='0x5f98805a4e8be255a32880fdec7f6728c6568ba0',v=I(b)));each('0x4f9fbb3f1e99b56e0fe2892e623ed36a76fc605d','stakes(address)',lambda s,b:I(b) and add(s,'LQTY staked',t='0x6dea81c8171d0ba574754ef6f8b412f2ed88c54d',v=I(b)))
# Morpho
MO='0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb';MM=sorted({(FA[l.split()[1]],l.split()[2]) for f in('e1','e2') for l in open(f+'.txt') if l[0]=='M'})
for (s,i),b in zip(MM,mc([(MO,sel('position(bytes32,address)')+bytes.fromhex(i[2:])+w(s)) for s,i in MM])):
    if b and (I(b) or I(b,1) or I(b,2)):
        m=mc([(MO,sel('market(bytes32)')+bytes.fromhex(i[2:])),(MO,sel('idToMarketParams(bytes32)')+bytes.fromhex(i[2:]))]);q=lambda a,x,y:a*(I(m[0],x)+1)//(I(m[0],y)+10**6)
        if I(b): add(s,'morpho supply',c=i,t=AD(m[1]),v=q(I(b),0,1))
        if I(b,1): add(s,'morpho debt',c=i,t=AD(m[1]),v=q(I(b,1),2,3))
        if I(b,2): add(s,'morpho collateral',c=i,t=AD(m[1],1),v=I(b,2))
say('morpho',len(MM))
# Maker
CD='0x5ef30b9986345249bc32d8928b7ee64de9435e39';VAT='0x35d1b3f3d7966a1dfe207aa4514c12a259a0492b';cs=[]
each(CD,'count(address)',lambda s,b:I(b) and cs.append((s,I(b))))
def vault(s,ilk,u,k):
    x=mc([(VAT,sel('urns(bytes32,address)')+ilk+w(u)),(VAT,sel('ilks(bytes32)')+ilk)]);ink,art,rate=I(x[0]),I(x[0],1),I(x[1],1)
    if ink or art: add(s,k,ilk=ilk.rstrip(b'\0').decode(),urn=u,ink=ink,debt=art*rate//10**27)
for s,n in cs:
    i=I(call(CD,'first(address)',['address'],[s]))
    for _ in range(n):
        x=mc([(CD,cd(f,['uint256'],[i])) for f in('ilks(uint256)','urns(uint256)','list(uint256)')]);vault(s,x[0],AD(x[1]),'maker vault');i=I(x[2],1)
LS='0xce01c90de7fd1bcfa39e237fe6d8d9f569e8a6a3';ls=[];each(LS,'ownerUrnsCount(address)',lambda s,b:I(b) and ls.append((s,I(b))));ilk=call(LS,'ilk()')
for s,n in ls:
    for i in range(n): vault(s,ilk,AD(call(LS,'ownerUrns(address,uint256)',['address','uint256'],[s,i])),'sky lockstake')
say('maker',len(cs),len(ls))
# queues, locks
WQ='0x889edc2edab5f40e902b864ad4d7ade8e412f9b1';wq=[];each(WQ,'getWithdrawalRequests(address)',lambda s,b:wq.append((s,decode(['uint256[]'],b)[0])))
for s,i in wq:
    if i: z=decode(['(uint256,uint256,address,uint256,bool,bool)[]'],call(WQ,'getWithdrawalStatus(uint256[])',['uint256[]'],[list(i)]))[0];add(s,'lido withdrawal',t='ETH',v=sum(y[0] for y in z if not y[5]),n=len(i))
each('0x9d39a5de30e57443bff2a8307a4256c8797a3497','cooldowns(address)',lambda s,b:I(b,1) and add(s,'ethena cooldown',t='0x4c9edd5852cd905f086c759e8383e09bff1e68b3',v=I(b,1)))
for n,c,f,t in(('vlCVX','0x72a19342e8f1838460ebfccef09f6585e32db86e','lockedBalanceOf(address)','0x4e3fbd56cd56c3e72c1403e103b45db9da5b9d2b'),('veCRV','0x5f3b5dfeb7b28cdbd7faba78963ee202a494e2a2','locked(address)','0xd533a949740bb3306d119cc777fa900ba034cd52'),('vlAURA','0x3fa73f1e5d8a792c80f426fc8f84fbf7ce9bbcac','lockedBalanceOf(address)','0xc0c293ce456ff0ed870add98a0828dd4d2903dbf'),('veBAL','0xc128a9954e6c874ea3d62ce62b468ba073093f25','locked(address)','0x5c6ee304399dbdb9c8ef030ab642b10820db8f56')): each(c,f,lambda s,b:I(b) and add(s,n,t=t,v=I(b)))
SM='0x858646372cc42e1a627fce94aa7a7033e7cf075a'
def eig(s,b):
    x=decode(['address[]','uint256[]'],b)
    for st,sh in zip(*x):
        if sh: y=mc([(st,sel('underlyingToken()')),(st,cd('sharesToUnderlyingView(uint256)',['uint256'],[sh]))]);add(s,'eigenlayer',c=st,t=AD(y[0]),v=I(y[1]))
each(SM,'getDeposits(address)',eig);say('locks')
# enumerable position NFTs
import math
for n,N,fac in(('uniswap3','0xc36442b4a4522e871399cd717abdd847ab11fe88','0x1f98431c8ad98523631ae4a59f267346ea31f984'),('pancake3','0x46a15b0b27311cedf172ab29e4f4766fbe7f4364','0x0bfbcf9fa4f9c56b0f40a671ad40e0805a091865')):
    z=[];each(N,'balanceOf(address)',lambda s,b:I(b) and z.append((s,I(b))))
    for s,c in z:
        ids=[I(b) for b in mc([(N,cd('tokenOfOwnerByIndex(address,uint256)',['address','uint256'],[s,i])) for i in range(min(c,300))])]
        for i,b in zip(ids,mc([(N,cd('positions(uint256)',['uint256'],[i])) for i in ids])):
            L=I(b,7)
            if not L and not I(b,10) and not I(b,11): continue
            t0,t1,fee=AD(b,2),AD(b,3),I(b,4);sg=lambda v:v-2**256 if v>>255 else v;lo,hi=sg(I(b,5)),sg(I(b,6));pool=AD(call(fac,'getPool(address,address,uint24)',['address','address','uint24'],[t0,t1,fee]));sq=I(call(pool,'slot0()'))/2**96;a_,b_=1.0001**(lo/2),1.0001**(hi/2);p=min(max(sq,a_),b_)
            add(s,n,id=i,t0=t0,t1=t1,v0=int(L*(1/p-1/b_))+I(b,10),v1=int(L*(p-a_))+I(b,11),fee=fee)
for n,N in(('fluid','0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d'),('etherfi withdrawal','0x7d5706f6ef3f89b3951e23e557cdfbc3239d4e2c'),('uniswap4','0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'),('trove eth','0x1a0fc0b843afd9140267d25d4e575cb37a838013'),('trove wsteth','0x857aecebf75f1012dc18e15020c97096aea31b04'),('trove reth','0x7ae430e25b67f19b431e1d1dc048a5bcf24c0873'),('convex locker nft','0x0') )[:6]: each(N,'balanceOf(address)',lambda s,b:I(b) and add(s,'nft '+n,c=N,n=I(b)))
json.dump(O,open('ded.json','w'));say('DONE',sum(1 for x in O.values() if x))
