import json,re
src=open('univ.py').read().split("for c in json.load")[0];exec(src);U.update(json.load(open('univ.json')))
b=len(U)
r=get('https://api.curve.finance/v1/getPools/all/ethereum')
for p in ((r or {}).get('data') or {}).get('poolData',[]): add(p.get('lpTokenAddress'),'curve',p.get('symbol') or p.get('name',''));add(p.get('gaugeAddress'),'curvegauge',(p.get('symbol') or '')+'-gauge')
r=get('https://api.curve.finance/v1/getLendingVaults/all/ethereum')
for p in ((r or {}).get('data') or {}).get('lendingVaultData',[]): add(p.get('address'),'llamalend',p.get('name',''));add(p.get('gaugeAddress'),'llamalend','gauge')
r=get('https://ydaemon.yearn.fi/1/vaults/all?limit=2000')
for p in r or []: add(p.get('address'),'yearn',p.get('symbol',''));add((p.get('staking') or {}).get('address'),'yearn','staking')
for s in range(0,3000,1000):
    r=get('https://api-v3.balancer.fi/',{'query':'{poolGetPools(first:1000,skip:%d,where:{chainIn:[MAINNET],minTvl:100000}){address symbol staking{gauge{gaugeAddress}}}}'%s});I=((r or {}).get('data') or {}).get('poolGetPools') or []
    for p in I: add(p['address'],'balancer',p['symbol']);add(((p.get('staking') or {}).get('gauge') or {}).get('gaugeAddress'),'balancer',p['symbol']+'-gauge')
    if len(I)<1000: break
r=get('https://api.fluid.instadapp.io/v2/lending/1/tokens')
for p in ((r or {}).get('data') or []): add(p.get('address'),'fluid',p.get('symbol',''))
r=get('https://raw.githubusercontent.com/euler-xyz/euler-labels/master/1/vaults.json')
for a,v in (r or {}).items(): add(a,'euler',v.get('name','') if isinstance(v,dict) else '')
for a,s in (('0xc3d688b66703497daa19211eedff47f25384cdc3','cUSDCv3'),('0xa17581a9e3356d9a858b789d68b4d866e593ae94','cWETHv3'),('0x3afdc9bca9213a35503b077a6072f3d0d5ab0840','cUSDTv3'),('0x5d409e56d886231adaf00c8775665ad0f9897b56','cUSDSv3'),('0x3d0bb1ccab520a66e607822fc55bc921738fafe3','cwstETHv3'),('0xe85dc543813b8c2cfeaac371517b925a166a9293','cWBTCv3'),('0x4ddc2d193948926d02f9b1fe9e1daa0718270ed5','cETH'),('0x39aa39c021dfbae8fac545936693ac917d5e7563','cUSDC'),('0xf650c3d88d12db855b8bf7d11be6c55a4e07dcc9','cUSDT'),('0x5d3a536e4d6dbd6114cc1ead35777bab948e3643','cDAI')): add(a,'compound',s)
for s,x in json.load(open('../sg/sf/prices.json')).items(): add(x[0] if isinstance(x,list) else '','ours',s)
T=json.load(open('/home/user/workspace/repo/tools/tokens.json'))
for a in re.findall(r'0x[0-9a-fA-F]{40}',json.dumps(T)): add(a,'ours')
# Aave v3 markets and Spark straight from the chain
import subprocess
def cast(a,f,*x):
    return subprocess.run(['cast','call',a,f,*x,'-b','26740000','--rpc-url','http://127.0.0.1:8546/s4338'],capture_output=True,text=True).stdout
for pool in('0x87870bca3f3fd6335c3f4ce8392d69350b4fa4e2','0x4e033931ad43597d96d6bcc25c280717730b58b1','0x0aa97c284e98396202b6a04024f5e2c65026f3c0','0xc13e21b648a5ee794902342038ff3adab66be987','0xae05cd22df81871bc7cc2a04becfb516bfe332c8'):
    L=re.findall(r'0x\w{40}',cast(pool,'getReservesList()(address[])'));print(pool[:10],len(L))
    for u in L:
        d=cast(pool,'getReserveData(address)(uint256,uint128,uint128,uint128,uint128,uint128,uint40,uint16,address,address,address)',u);m=re.findall(r'0x\w{40}',d)
        if m: add(m[0],'aave')
json.dump(U,open('univ.json','w'));import collections;print(b,len(U),collections.Counter(s for v in U.values() for s in v['src']))
