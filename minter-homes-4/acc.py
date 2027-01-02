import json,re,glob
from lib7 import *
G={}
code=lambda a:len(rpc('eth_getCode',[a,B]))//2-1
def AD(x): return decode(['address[]'],x[1])[0] if x[0] and len(x[1])>63 else None
F1='0x'+'0'*39+'1'
def acct(a,d=0):
    r=mc([(a,cd('getThreshold()')),(a,cd('getOwners()')),(a,keccak(text='getModulesPaginated(address,uint256)')[:4]+encode(['address','uint256'],[F1,10])),(a,cd('getMinDelay()')),(a,cd('owner()'))]);c=code(a)
    o=dict(a=a,code=c)
    if nu(r[0]) and AD(r[1]):
        ow=AD(r[1]);o.update(kind='safe',k=nu(r[0]),owners=[(x,code(x)) for x in ow],mods=decode(['address[]','address'],r[2][1])[0] if r[2][0] else None,guard=rpc('eth_getStorageAt',[a,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8',B])[-40:])
    elif nu(r[3]) is not None and c>100: o.update(kind='timelock',delay=nu(r[3]))
    elif c in(0,23): o['kind']='key'
    elif ad(r[4]): o.update(kind='owned',owner=ad(r[4]))
    return o
EP='0x1a44076050125825900e736c501f859c50fe728c';seen={}
for w,a in A.items():
    x=mc([(EP,cd('delegates(address)',a)),(a,cd('owner()'))]);de,ow=ad(x[0]),ad(x[1]);adm='0x'+rpc('eth_getStorageAt',[a,'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103',B])[-40:];
    print('==',w,'delegate',de,'owner',ow,'proxy admin',adm if int(adm,16) else '-')
    for y in {de,ow}-{None}|({adm} if int(adm,16) else set()):
        if y not in seen: seen[y]=acct(y)
        print('   ',json.dumps(seen[y]))
        if seen[y].get('kind')=='owned':
            z=seen[y]['owner'];seen.setdefault(z,acct(z));print('       owner->',json.dumps(seen[z]))
json.dump(seen,open('acc.json','w'))
