"""who can move the money: for each uncarded contract, every address its getters, proxy slots and first storage slots name, followed two steps"""
import sys,json,os;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/trust')
from cards import *
from eth_abi import decode
B=26738500;exec(open('/tmp/w10/sum.py').read().split('print(')[0].replace('/tmp/w10/','/tmp/w10/'))
OUT='/tmp/w10/chain.json';R=json.load(open(OUT)) if os.path.exists(OUT) else {}
G=['owner()','admin()','getOwner()','governance()','governor()','guardian()','manager()','operator()','controller()','authority()','roleManager()','management()','keeper()','timelock()','accessManager()','ACL()','acl()','aclManager()','addressesProvider()','ADDRESSES_PROVIDER()','factory()','vault()','VAULT()','portal()','messenger()','bridge()','MESSENGER()','curator()','treasury()','dao()','accessController()','accessControl()','wallet()','signer()','trustedSigner()','verifier()','validator()','oracle()','strategist()','proxyAdmin()','getAdmin()','poolManager()','fundsAdmin()','roleRegistry()','emergencyAdmin()','master()','parent()','shareLocker()','pool()','POOL()','hub()','relayer()','relayerManager()','provisioner()','core()','registry()','getVault()','delegatecallExecutor()','index()','instaIndex()','connector()','accountFactory()','guard()']
S4=[sel(x).replace('0x','') for x in G]
SL={'impl':'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc','adminslot':'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103','beacon':'0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'}
def size(L):
    o={}
    for i in range(0,len(L),300):
        q=L[i:i+300];X='0x'+'77'*20
        r=rpc('eth_call',[{'to':X,'data':'0x'+''.join(a[2:].rjust(64,'0') for a in q)},hex(B),{X:{'code':'0x5f5b8036146013578035'+'3b'+'8152602001600156'+'5b5ff3'}}])[2:]
        for j,a in enumerate(q):o[a]=int(r[64*j:64*j+64],16)
    return o
def look(a):
    e={}
    for g,x in zip(G,multi([(a,s) for s in S4],B)):
        if x[0] and len(x[1])==32 and 2**80<int(x[1].hex(),16)<2**160:e[g]='0x'+x[1].hex()[24:]
    for k,s in SL.items():
        v=rpc('eth_getStorageAt',[a,s,hex(B)]);
        if int(v,16):e[k]='0x'+v[-40:]
    x=multi([(a,sel('getOwners()').replace('0x','')),(a,sel('getThreshold()').replace('0x','')),(a,sel('getMinDelay()').replace('0x',''))],B)
    try:e['owners']=[o.lower() for o in decode(['address[]'],x[0][1])[0]] if x[0][0] and len(x[0][1])>64 else None
    except Exception:e['owners']=None
    e['thr']=int(x[1][1].hex() or '0',16) if x[1][0] and len(x[1][1])==32 else None
    if x[2][0] and len(x[2][1])==32:e['delay']=int(x[2][1].hex(),16)
    return e
SF={'b89c1b3b','d7d408eb','aea7d425','4e381985','a522828b','08c5547e'}
Q=[a for a in sorted(u,key=lambda a:-T[a]) if C[a][1][:8] not in SF];print(len(Q),flush=True)
for n,a in enumerate(Q):
    todo=[(a,0)]
    while todo:
        x,d=todo.pop(0)
        if x in R:
            e=R[x]
        else:
            z=size([x])[x];e={'size':z}
            if z not in(0,23):e.update(look(x))
            R[x]=e
        if d<2 and e.get('size',0) not in(0,23) and not(e.get('owners') and e.get('thr')):
            for k,v in e.items():
                if isinstance(v,str) and v.startswith('0x') and k not in('impl','beacon') and v!=x:todo.append((v,d+1))
    if n%5==0:json.dump(R,open(OUT,'w'));print(n,len(R),flush=True)
json.dump(R,open(OUT,'w'))
