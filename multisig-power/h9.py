from run2 import *
f=full; Z=b'\0'*32; S=lambda *a:cd('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',*a)
def show(n,r): print(n,[(o,h[-90:] if not o else h[:66]) for o,h in r] if isinstance(r,list) else r,flush=True)
HA='0x4acd2c83616d42b87788ecef4039e7355dd23a39'; HS='0x8d358b8ae881f8ea92c3d07783abca21727c6309'
show('hastra schedule',multi(HS,[(HA,S('0x19ebb35279a16207ec4ba82799cc64715065f7f6',0,b'\1',Z,b'\2'*32,86400))]))
L=f('97a90ec9'); G=f('94da8a99'); z='0x'+'0'*40
for n in range(1,6):
    r=multi(L,[(G,cd('startUpgrade(address[])',[z]*n)),(G,sel('startPreparation()'))]); show(f'lighter start with {n}',r)
    if isinstance(r,list) and r[0][0]: break
IS='0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
for p in('ca302172','f92f14a0','60589964','52acc443'):
    m=f(p); a=list(R[m])[0]; adm='0x'+rpc('eth_getStorageAt',[a,'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103',B])['result'][-40:]
    # as the admin the proxy answers implementation() itself, after the change
    show(p+f' admin slot is it: {adm==m}',multi(m,[(a,cd('upgradeTo(address)',M3)),(a,sel('implementation()'))]))
T_=f('6d903f60'); E_=f('efed08b7')
show('compound second timelock queue from first',multi(E_,[(T_,cd('queueTransaction(address,uint256,string,bytes,uint256)',f('6eab7c2e'),0,'',b'\1',rpc('eth_getBlockByNumber',[B,False])['result'] and int(rpc('eth_getBlockByNumber',[B,False])['result']['timestamp'],16)+172800+60))]))
show('compound v2 admin',multi(T_,[(f('ccf4429d'),cd('_setPendingAdmin(address)',ST)),(f('4ddc2d19'),cd('_setPendingAdmin(address)',ST))]))
