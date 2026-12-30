from lib import *
f=Fork(BLK,8653); S='0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea'; V='0x604dd02d620633ae427888d41bfd15e38483736e'; NAT='0x'+keccak(text='NATIVE')[:20].hex()
TK=[('USDT','0xdac17f958d2ee523a2206206994597c13d831ec7',6),('USDC','0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',6),('WBTC','0x2260fac5e5542a773aa44fbcfedf7c193bc2c599',8)]
try:
    ow=OW(f,S); k=ow[:4]; A=Account.from_key(b'\7'*32); VS=[(A.address,100)]
    role=lambda n,a:int(f.sc(V,'hasRole(bytes32,address)',(keccak(text=n),a)),16)
    print('threshold',int(f.sc(S,'getThreshold()'),16),'Safe holds ADMIN',role('ADMIN_ROLE',S),'OPERATE',role('OPERATE_ROLE',S),'paused',int(f.sc(V,'paused()'),16),'hourly limit',int(f.sc(V,'hourlyLimit()'),16)/1e8,'guard',int(f.rpc('eth_getStorageAt',[S,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8','latest']),16),'modules',f.sc(S,'getModulesPaginated(address,uint256)',('0x'+'0'*39+'1',10))[130:][:64][-4:],'eth token',f.sc(V,'supportToken(address)',(NAT,))[:66],flush=True)
    add=cd('addValidator((address,uint256)[])',(VS,)); print('short / stranger key',missing(f,S,V,add,ow,4),flush=True)
    t0=int(f.rpc('eth_getBlockByNumber',['latest',False])['timestamp'],16)
    print('addValidator',exe(f,S,V,add,k)['ok'],'limit',exe(f,S,V,cd('updateHourlyLimit(uint256)',(10**30,)),k)['ok'],flush=True)
    eb=int(f.rpc('eth_getBalance',[V,'latest']),16)
    for i,(n,t,d) in enumerate(TK+[('ETH',NAT,18)]):
        b=eb if n=='ETH' else bal(f,t,V); g=lambda a:int(f.rpc('eth_getBalance',[a,'latest']),16) if n=='ETH' else bal(f,t,a)
        a0=g(ATT); wid=10**40+i; dg=keccak(encode(['uint256','uint256','address','address','uint256','uint256','address'],[wid,1,V,t,b,0,ATT])); h=keccak(b'\x19Ethereum Signed Message:\n32'+dg); s=A.unsafe_sign_hash(h)
        r=exe(f,S,V,cd('withdraw(uint256,(address,uint256)[],(address,uint256,uint256,address),bytes[])',(wid,VS,(t,b,0,ATT),[w(s.r)+w(s.s)+bytes([s.v])])),k)
        print(n,b/10**d,r['ok'],'' if r['ok'] else why(r),'left',g(V),'taken',(g(ATT)-a0)/10**d,flush=True)
    print('seconds',int(f.rpc('eth_getBlockByNumber',['latest',False])['timestamp'],16)-t0,'paused',int(f.sc(V,'paused()'),16))
finally: f.close()
