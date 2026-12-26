import os; os.environ['FP']='8613'
from pqr import *
from trie import HexaryTrie
import rlp
PT=json.load(open('port.json')); N=sys.argv[1]; d=PT[N]; P=d['portal']; BR=d['bridge']; F=d['fact']; ASR=d['asr']; PRO=d['proposer']; g=lambda a,s,ar=():f.sc(a,s,ar); gi=lambda *a:int(g(*a),16)
L2M='0x4200000000000000000000000000000000000007'; L2B='0x4200000000000000000000000000000000000010'; CDM='0x'+g(BR,'messenger()')[-40:]; RT='0x'+'c7'*20; LK=d['lock'] if int(d['lock'],16) else P
TK={'Boba':[('USDC','0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48','0x66a2a913e447d6b4bf33efbec43aaef87890fbbc'),('WBTC','0x2260fac5e5542a773aa44fbcfedf7c193bc2c599','0xdc0486f8bf31df57a952bcd3c1d3e166e3d9ec8b'),('DAI','0x6b175474e89094c44da98b954eedeac495271d0f','0xf74195bb8a5cf652411867c5c2c5b8c2a402be35')],'Zircuit':[('ZRC','0xfd418e42783382e86ae91e445406600ba144d162','0xfd418e42783382e86ae91e445406600ba144d162'),('weETH','0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee','0x3535df6e1d776631d0cba53fe9efd34bcbdceed4'),('USDT','0xdac17f958d2ee523a2206206994597c13d831ec7','0x46dda6a5a559d861c06ec9a95fb395f5c3db0742'),('WBTC','0x2260fac5e5542a773aa44fbcfedf7c193bc2c599','0x19df5689cfce64bc2a55f7220b0cd522659955ef')],'World Chain':[('SolvBTC?','0x163f8c2467924be0ae7b5347228cabf260318753','0x2cfc85d8e48f8eab294be644d9e25c3030863003'),('WBTC','0x2260fac5e5542a773aa44fbcfedf7c193bc2c599','0x03c7054bcb39f7b2e5b2c7acb37583e32d70cfa3'),('UNI','0x1f9840a85d5af5bf1d1762f925bdaddc4201f984','0x6fd31f56eb971113bea12c5883dec68337b3b7b5'),('USDC','0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48','0x79a02482a880bce3f13e09da970dc34db4cd24d1')],'BOB':[('WBTC','0x2260fac5e5542a773aa44fbcfedf7c193bc2c599','0x03c7054bcb39f7b2e5b2c7acb37583e32d70cfa3'),('DAI','0x6b175474e89094c44da98b954eedeac495271d0f','0x6c851f501a3f24e29a8e39a29591cddf09369080'),('rETH','0xae78736cd615f374d3085123a210448e74fc6393','0xb5686c4f60904ec2bda6277d6fe1f7caa8d1b41a'),('USDT','0xdac17f958d2ee523a2206206994597c13d831ec7','0x05d032ac25d322df992303dca074ee7392c117b9')]}[N]
bal=lambda a:int(f.rpc('eth_getBalance',[a,'latest']),16); S=f.rpc('evm_snapshot',[])
try:
    E=bal(LK); base=(1<<240)+(1<<200); W=[(base,ME,RT,E,100000,b'')]; print('==',N,'ETH held by',LK,E/1e18)
    LL=[]
    for i,(n,a,l2) in enumerate(TK,1):
        b=B(a,BR); dp=gi(BR,'deposits(address,address)',(a,l2)); sy=f.sc(a,'symbol()'); 
        try: sy=bytes.fromhex(sy[2:])[64:].strip(b'\0').decode()
        except Exception: pass
        am=min(b,dp); print('  ',sy or n,a,'held',b,'recorded',dp)
        if not am: continue
        LL.append((sy or n,a,b)); inner=bytes.fromhex(cd('finalizeBridgeERC20(address,address,address,address,uint256,bytes)',(a,l2,ME,RT,am,b''))[2:]); W.append((base+i,L2M,CDM,0,1500000,bytes.fromhex(cd('relayMessage(uint256,address,address,uint256,uint256,bytes)',(base+i,L2B,BR,0,500000,inner))[2:])))
    WT='(uint256,address,address,uint256,uint256,bytes)'; h=lambda x:keccak(encode(['uint256','address','address','uint256','uint256','bytes'],list(x))); T=HexaryTrie({}); K=[keccak(keccak(h(x)+bytes(32))) for x in W]
    for x in K: T[x]=rlp.encode(b'\1')
    pr=[[rlp.encode(n) for n in T.get_proof(x)] for x in K]; orp=(bytes(32),b'\5'*32,T.root_hash,b'\6'*32); root=keccak(encode(['bytes32']*4,list(orp)))
    l2=d['l2']+7; ex=w(l2); bond=gi(F,'initBonds(uint32)',(1,)); mk=lambda fr:f.tx(fr,F,cd('create(uint32,bytes32,bytes)',(1,root,ex)),value=bond,gas=5000000)
    print('stranger proposes',why(mk(ANY))[:110]); r=mk(PRO); print('proposer posts the false root',why(r)); ix=gi(F,'gameCount()')-1; G='0x'+g(F,'gameAtIndex(uint256)',(ix,))[-40:]; print('game',G)
    warp(300); print('prove',[why(f.tx(ANY,P,cd(f'proveWithdrawalTransaction({WT},uint256,(bytes32,bytes32,bytes32,bytes32),bytes[])',(x,ix,orp,q)),gas=3000000)) for x,q in zip(W,pr)])
    print('resolve at once',why(f.tx(ANY,G,cd('resolveClaim(uint256,uint256)',(0,0))))[:90]); warp(d['clock']+60); print('after the clock:',why(f.tx(ANY,G,cd('resolveClaim(uint256,uint256)',(0,0)))),why(f.tx(ANY,G,cd('resolve()'))),'status',gi(G,'status()'))
    fz=lambda x:why(f.tx(ANY,P,cd(f'finalizeWithdrawalTransaction({WT})',(x,)),gas=4000000)); print('withdraw now',fz(W[0])[:110]); s1=f.rpc('evm_snapshot',[])
    def guard(nm,to,data,by):
        q=f.rpc('evm_snapshot',[]); z=why(f.tx(by,to,data)); st=why(f.tx(ANY,to,data)); warp(8*86400); print('GUARD',nm,z,'| stranger',st[:40],'| then withdraw',fz(W[0])[:120]); f.rpc('evm_revert',[q])
    guard('guardian blacklists the game',ASR,cd('blacklistDisputeGame(address)',(G,)),d['guardian']); guard('owner sets another game program for type 1',F,cd('setImplementation(uint32,address)',(1,ANY)),d['fown'])
    warp(8*86400); print('8 days later',[fz(x)[:100] for x in W],'receiver ETH',bal(RT)/1e18,[(n,B(a,RT),'of',b) for n,a,b in LL])
finally: print('back',f.rpc('evm_revert',[S]))
