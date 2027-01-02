import json,sys,os
sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/hold2'];os.chdir('/home/user/workspace/repo/.amp/in/orb-backup/hold2')
from price import mc,sel,rpc,B
o=json.load(open('../downer2/own.json'))['0xb1748c79709f4ba2dd82834b8c82d4a505003f27'];C=sorted({(x if isinstance(x,str) else x[0]).lower() for v in o.values() for x in v})
extra='0x853d955acef822db058eb8505911ed77f175b99e 0x3432b6a60d23ca0dfca7761b7ab56459d9c964d0 0x04acaf8d2865c0714f79da09645c13fd2888977f 0xcf62f905562626cfcdd2261162a51fd02fc9c5b6 0xbfc4d34db83553725ec6c768da71d2d9c1456b55'.split();C=sorted(set(C)|set(extra))
S={'b1748c79709f4ba2dd82834b8c82d4a505003f27':'SAFE','8412ebf45bac1b340bbe8f318b928c466c4e39ca':'2DAY','b898ad2976b4d8f2e21521c9db16b7497825e503':'1DAY-4of7','ffffff4f3bac444b2c0ecf2a1840d018be783937':'4of7'}
F=['owner','timelock_address','owner_address','timelockAddress','admin','governor','timelock']
ad=lambda x:x[1][12:32].hex() if x[0] and len(x[1])==32 else None
def s(x):
    if not x[0] or len(x[1])<64: return ''
    n=int.from_bytes(x[1][32:64],'big');return x[1][64:64+min(n,40)].decode('utf8','replace')
Q=[(c,sel(f+'()')) for c in C for f in F]+[(c,sel('name()')) for c in C];R=mc(Q,150)
A={}
for i,c in enumerate(C):
    r=rpc('eth_getStorageAt',[c,'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103',B]);A[c]=r['result'][-40:]
P=[c for c in C if int(A[c],16)];RP=mc([('0x'+A[c],sel('owner()')) for c in P],100);po={c:ad(x) for c,x in zip(P,RP)}
for i,c in enumerate(C):
    g={f:S[ad(R[i*7+j])] for j,f in enumerate(F) if ad(R[i*7+j]) in S}
    if po.get(c) in S: g['UPGRADE']=S[po[c]]
    if A[c] in S: g['UPGRADE']=S[A[c]]
    if g: print(c,s(R[len(C)*7+i])[:38],g)
