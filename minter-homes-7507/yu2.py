exec(open('yu.py').read().split("A_=[")[0].rsplit('\n',1)[0]);import json
for t in ('0xa97458f4953dbb8e0f8af557cb5dfdb45fdb32b9','0xcf12293acdb2cbf4485eabb1105403683c000036'):
    r=mc([(t,C('collateralToken()')),(t,C('getEntireSystemDebt()')),(t,C('getEntireSystemColl()')),(t,C('getEntireSystemBalances()'))]);co=ad(r[0]);print(t,co,nu(r[1]),nu(r[2]),r[3][1].hex()[:200])
    if co:
        q=mc([(co,C('symbol()')),(co,C('balanceOf(address)',t)),(co,C('decimals()')),(co,C('balanceOf(address)','0x9593807414124328e9033756309a985799b1e7fe'))]);print(q[0][1][64:80],nu(q[1]),nu(q[2]),nu(q[3]))
for a in ('0xa97458f4953dbb8e0f8af557cb5dfdb45fdb32b9','0x0b4e03ecb66be6774c216ea9eca3663a85ee41fd'):
    x=es(1,module='contract',action='getsourcecode',address=a)[0];print(a,x['ContractName'],x.get('Implementation'))
    im=x.get('Implementation')
    if im: x=es(1,module='contract',action='getsourcecode',address=im)[0];print(x['ContractName'])
    try: print([y['name'] for y in json.loads(x['ABI']) if y['type']=='function' and y['stateMutability'] not in('view','pure')])
    except Exception: print(x['ABI'][:40])
