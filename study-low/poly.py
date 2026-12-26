from sim import *
n=26699969; s=Sim(n); M='0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'; B='0x2a3dd3eb832af982ec71669e178424b10dca2ede'
t=rpc('eth_getTransactionByHash','0xf03dfddc9027a1f9fad5b1c1b9c17a8c3d0bd055bc59a215d0efe6e0bf5fc709'); T=['uint32','uint32','bytes32','bytes32','bytes','bytes']; F='verifyPessimisticTrustedAggregator(uint32,uint32,bytes32,bytes32,bytes,bytes)'; a=list(decode(T,bx(t['input'])[4:])); assert sel(F)==bx(t['input'])[:4]
rid=a[0]; print('rollup',rid,'leafcount',a[1],'route',a[4][:4].hex(),'sender',t['from'])
print('control: real proof passes',ok(s.raw(M,bx(t['input']),t['from']))[-60:]) if 0 else None
leaf=lambda tok,amt,meta:k(b'\0'+(0).to_bytes(4,'big')+bx(tok)+(0).to_bytes(4,'big')+bx(ME)+amt.to_bytes(32,'big')+k(meta))
P=[]; z='0x'+'00'*20
for nm_,(tk,d) in dict(ETH=(z,18),**TOK).items():
    b=s.e.get_balance(B) if tk==z else s.bal(tk,B)
    if b: P.append((nm_,tk,d,b))
Z=[bytes(32)]
for i in range(32): Z.append(k(Z[-1]+Z[-1]))
def tree(lv):
    L=[list(lv)]
    for h in range(32):
        c=L[-1]; c=c+[Z[h]] if len(c)%2 else c; L.append([k(c[i]+c[i+1]) for i in range(0,len(c),2)])
    return L
def proof(L,i):
    o=[]
    for h in range(32): x=L[h]; j=i^1; o.append(x[j] if j<len(x) else Z[h]); i>>=1
    return o
LV=[leaf(tk,b,b'') for _,tk,_,b in P]; LV+=[bytes(32)]*(8-len(LV)); OFF=2**31
S3=[LV]
for h in range(3): c=S3[-1]; S3.append([k(c[i]+c[i+1]) for i in range(0,len(c),2)])
def up(x):
    for h in range(3,32): x=k(Z[h]+x) if (OFF>>h)&1 else k(x+Z[h])
    return x
LER=up(S3[3][0])
def lproof(i): return [S3[h][(i>>h)^1] for h in range(3)]+[Z[h] for h in range(3,32)]
cnt=s.vi(M,'rollupCount()'); lers=[]
for r in range(1,cnt+1):
    w=s.v(M,'rollupIDToRollupDataV2(uint32)',r); lers.append(w[4*32:5*32])
RT=tree(lers); print('tree matches getRollupExitRoot',RT[32][0]==s.v(M,'getRollupExitRoot()'))
a[2]=LER; bad=cd(F,*a)
print('false exit root with the unmodified verifiers:',ok(s.raw(M,bad,t['from']))[-90:])
for x in('0x0459d576a6223feea177fb3df53c9c77bf84c459','0xc3c6dddac8829b233dc6536ec024775a57b0af2a'): s.code(x,'0000')
if a[4][:4].hex()!='0000000e': print('route used is',a[4][:4].hex())
print('false exit root, forged proof, stranger sends:',ok(s.raw(M,bad))[-60:]); r=s.raw(M,bad,t['from']); print('false exit root, forged proof (verifier stubbed), aggregator sends:',ok(r)[-90:])
lers[rid-1]=LER; RT=tree(lers); assert RT[32][0]==s.v(M,'getRollupExitRoot()')
G=s.va(M,'globalExitRootManager()'); mer=s.v(G,'lastMainnetExitRoot()')
for i,(nm_,tk,d,b) in enumerate(P):
    b0=s.e.get_balance(ME) if tk==z else s.bal(tk,ME)
    r=s.c(B,'claimAsset(bytes32[32],bytes32[32],uint256,bytes32,bytes32,uint32,address,uint32,address,uint256,bytes)',lproof(i),proof(RT,rid-1),((rid-1)<<32)|(OFF+i),mer,RT[32][0],0,tk,0,ME,b,b'')
    print('  claim',nm_,ok(r)[-90:],((s.e.get_balance(ME) if tk==z else s.bal(tk,ME))-b0)/10**d)
