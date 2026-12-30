from run2 import *
f=full; MG=keccak(text='MANAGER_ROLE'); ATT='0x00000000000000000000000000000000000a77ac'
def show(n,r): print(n,[(o,h[:80] if not o else '') for o,h in r] if isinstance(r,list) else r,flush=True)
def imp(a): return '0x'+rpc('eth_call',[{'to':a,'data':'0x5c60da1b'},B]).get('result','0x'+'0'*64)[-40:]
P=f('fa7d2a99')
for a in('8484ef72','40ec5b33'): print(a,'impl',imp(f(a)))
L=f('d19d4b5d'); VS=keccak(text='VERIFIER_SETTER_ROLE')
show('linea 5/9 verifier',multi(f('892bb7ee'),[(L,cd('grantRole(bytes32,address)',VS,f('892bb7ee'))),(L,cd('setVerifierAddress(address,uint256)',ATT,0))]))
TL=f('d6b95c96'); PA=f('f5058616'); Z=b'\0'*32; up_=bytes.fromhex(ad(L,IM[L],s='99a88ec4')[2:])
S='(address,uint256,bytes,bytes32,bytes32,uint256)'; X='(address,uint256,bytes,bytes32,bytes32)'
show('linea 3/5 schedule+execute same tx',multi(f('b8f5524d'),[(TL,cd('schedule'+S,PA,0,up_,Z,Z,0)),(TL,cd('execute'+X,PA,0,up_,Z,Z))]))
show('usdtoft peer',multi(f('a4e99d8d'),[(f('1f748c76'),cd('setPeer(uint32,bytes32)',30110,Z[:12]+bytes.fromhex(ATT[2:])))]))
show('usde adapter peer from timelock',multi(f('e8dc0fab'),[(f('5d3a1ff2'),cd('setPeer(uint32,bytes32)',30110,Z[:12]+bytes.fromhex(ATT[2:])))]))
G=f('94da8a99'); print('gatekeeper', [ (s,rpc('eth_call',[{'to':G,'data':'0x'+sel(s).hex()},B]).get('result')) for s in('getMaster()','upgradeStatus()','getNoticePeriod()','noticePeriodFinishTimestamp()','governanceContract()','mainContract()')])
for a in('4aa42145','88ad0951'):
    v=int(rpc('eth_call',[{'to':f(a),'data':'0x'+sel('version()').hex()},B])['result'],16); show(a+' upgradeTo',multi(f('42f38ec5'),[(f(a),cd('upgradeTo(uint256,address)',v+1,f('42f38ec5')))]))
A=f('604dd02d'); M=f('1fe3fe2d'); AR=keccak(text='ADMIN_ROLE')
show('aster',multi(M,[(A,cd('grantRole(bytes32,address)',AR,M)),(A,cd('updateHourlyLimit(uint256)',10**30)),(A,cd('grantRole(bytes32,address)',keccak(text='OPERATE_ROLE'),M))]))
SO=f('79857640')
c=f('6774bcbd'); adm=rpc('eth_getStorageAt',[c,'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103',B])['result']; adm='0x'+adm[-40:]; own=rpc('eth_call',[{'to':adm,'data':'0x8da5cb5b'},B])['result']; print('scroll proxy admin',adm,'owner',own[-40:])
show('scroll upgrade from its owner',multi('0x'+own[-40:],[(adm,bytes.fromhex(ad(c,IM[c],s='99a88ec4')[2:]))]))
CT=f('7e10a625'); TS=f('f5df3d27')
for d in(48,24*7,24*11,24*30): show(f'staking schedule {d}h',multi(CT,[(TS,cd('schedule'+S,f('bc10f2e8'),0,b'\0'*4,Z,Z,d*3600))]))
