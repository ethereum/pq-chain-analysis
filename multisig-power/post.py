from reach import *
F=json.load(open(O+'facts.json'))['ms']; N=json.load(open(O+'nest.json'))['n']
# id: (name, how, wait, cards)
P={
'3b0aaf6e':('Ethena: USDe bridge adapter, sUSDe, mint contract','owner through its timelock: new bridge peer, moves holders’ sUSDe, new custodian','24 h with the key of the guard’s listed sender; else 48 h, then 24 h'),
'4dff9b5b':('USDT0: USDT bridge adapter','upgrade','none'),
'fa7d2a99':('Polygon: ether and token bridge','gives itself the role that pays exits','none'),
'7bb41c30':('Base: portal, token bridge','upgrade','none'),
'8baccca3':('Compound: USDC, USDT and WETH markets, two v2 markets','upgrade (three markets), admin (two)','24 h, then 48 h'),
'5a0aae59':('Optimism and one more chain: ETH lockboxes, token bridge','upgrade','none'),
'187aae17':('Aave V4: four hubs','upgrade','none'),
'97a90ec9':('Lighter: exchange escrow','upgrade','3 weeks; none with four keys of its security council'),
'cdd57d11':('ether.fi: bridge adapter','upgrade','240 h'),
'4e59e778':('Mantle: portal, token bridge','upgrade','none'),
'eb009215+':('KuCoin: five vaults (`44f1b02d`, `bee64116`, `5b234aaa`, `6d6cc65e`, `651f1d41`)','upgrade; or gives an account the roles to pay and be paid','none'),
'a4fb12d1':('World Chain: token bridge','upgrade','none'),
'8d358b8a':('Hastra PRIME','upgrade','24 h'),
'1fe3fe2d':('Aster: vault','gives itself the roles that set validators and the hourly limit','none'),
'ca302172':('Custody wallet `b203e117`','upgrade','none'),
'33333333':('USD3 (about $10M can leave at once, the rest is lent out)','upgrade','168 h'),
'369e6f59':('EigenLayer: stETH strategy','upgrade','none'),
'b3696a81':('Kelp: deposit pool','upgrade','240 h'),
'62c004a8':('Derive: spot vault','upgrade','none'),
'42f38ec5':('Gnosis: xDAI bridge, Omnibridge','upgrade','none'),
'd1e66263':('Renzo: withdraw queue','upgrade','168 h'),
'76a07f14':('Compound: institutional USDC market','upgrade','none'),
'892bb7ee':('Linea: rollup','gives itself the roles that send the ether to a yield manager of its choice','none'),
'a4e99d8d':('USDT0: second USDT adapter','new bridge peer','none'),
'24686038':('OmniBridge (NEAR)','upgrade','none'),
'f92f14a0':('Custody wallet `e47e5335`','upgrade','none'),'60589964':('Custody wallet `26a59bae`','upgrade','none'),'52acc443':('Custody wallet `b5b4da2c`','upgrade','none'),
'242dae44':('Polygon: Agglayer bridge','upgrade','72 h'),
'26b2ec4e':('f(x): pool manager','gives itself the role that moves assets','72 h'),
'2bb6304c':('ETH vault `19449f0f`, owner unknown','upgrade','none'),
'3c46c05c':('An OP-stack portal, `9168765e`','upgrade','none'),
'4a496227':('An OP-stack token bridge, `4082c964`','upgrade','none'),
'cca54b09':('Scroll: messenger','upgrade','72 h'),
'08ae0946':('Moolah lending market (Lista)','upgrade','24 h')}
X={'8d358b8a':(161.1,4,7,None),'33333333':(114.9,3,5,3)}
GR=['eb009215','fa3bcd76','41af1f28','2dfdc3ad','57ae11e0']
f=lambda p:next(m for m in R if m[2:].startswith(p))
rows=[]
for k,(n,h,w) in P.items():
    if k in X: v,t,o,z=X[k]
    else:
        ms=[f(x) for x in GR] if '+' in k else [f(k)]; v=sum(V[a] for m in ms for a in R[m])/1e6; t,o,z=F[ms[0]]['thr'],F[ms[0]]['n'],N[ms[0]]
    rows.append((v,k,n,h,w,t,o,z))
rows.sort(reverse=True); print(len(rows),'rows; no wait',sum(r[4]=='none' for r in rows),'value no wait',round(sum(r[0] for r in rows if r[4]=='none')),'wait',round(sum(r[0] for r in rows if r[4]!='none')))
json.dump(rows,open(O+'rows.json','w'))
for i,r in enumerate(rows,1): print(i,round(r[0],1),r[1],r[5:],r[4])
shown={x for k in P for x in (GR if '+' in k else [k])}
print('left out',[(m[2:10],round(sum(V[a] for a in R[m])/1e6)) for m in R if m[2:10] not in shown])
