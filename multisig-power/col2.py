import sys; sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/dpow')
from run2 import *
N=json.load(open(O+'nest.json')); I=N['I']; ROW=['eb009215','fa3bcd76','41af1f28','2dfdc3ad','57ae11e0','a4fb12d1','1fe3fe2d','8d358b8a','33333333','369e6f59','b3696a81','62c004a8','42f38ec5','d1e66263','76a07f14','892bb7ee','a4e99d8d','24686038','242dae44','26b2ec4e','2bb6304c','3c46c05c','4a496227','cca54b09','08ae0946']; X=json.load(open('x.json')); EXT={'8d358b8a':'0x8d358b8ae881f8ea92c3d07783abca21727c6309','33333333':'0x33333333bd7045f1a601a1e289d7ab21036fb5ef'}
GS='0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
g=lambda a,d:rpc('eth_call',[{'to':a,'data':d if d[:2]=='0x' else '0x'+sel(d).hex()},B]).get('result')
for p in ROW:
    m=EXT.get(p) or full(p)
    if m not in I:
        o=g(m,'getOwners()'); I[m]=(int(g(m,'getThreshold()'),16),['0x'+o[130+64*k+24:130+64*k+64] for k in range(int(o[66:130],16))])
        for z in I[m][1]: N['K'].setdefault(z,'eoa' if rpc('eth_getCode',[z,B])['result']=='0x' else 'code')
        json.dump(N,open(O+'nest.json','w'))
    if m in X: continue
    for s in [m]+[o for o in I[m][1] if o in I]:
        md=rpc('eth_call',[{'to':s,'data':'0x'+cd('getModulesPaginated(address,uint256)','0x'+'0'*39+'1',50).hex()},B]).get('result')
        X[s]={'single':'0x'+rpc('eth_getStorageAt',[s,'0x0',B])['result'][-40:],'guard':'0x'+rpc('eth_getStorageAt',[s,GS,B])['result'][-40:],'nonce':int(g(s,'nonce()'),16),'mods':md,'ver':g(s,'VERSION()'),'codelen':len(rpc('eth_getCode',[s,B])['result'])//2-1}
        print(p,s[:10],X[s]['single'],X[s]['guard'][:10],X[s]['nonce'],bytes.fromhex(X[s]['ver'][2:])[64:72],len(md)//2 if md else md,flush=True)
        json.dump(X,open('x.json','w'))
        for o in I[s][1]:
            if o not in I: X.setdefault('nonces',{})[o]=int(rpc('eth_getTransactionCount',[o,B])['result'],16)
json.dump(X,open('x.json','w')); print('END')
