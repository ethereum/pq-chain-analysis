from lib import *
import sys
sys.path.insert(0,'../dpow')
f=Fork(BLK,8652); PK=[('0xeb0092150dde7348bf577277af30d92ddc940130','0x44f1b02d78ed39962600df6440cf8eed3e02a96b'),('0xfa3bcd76ece333342a4d4c45e903a8446a417aee','0xbee64116bd2b1b6373273d01664fbc5532dad06d'),('0x41af1f280d42d0b3577f51493e66ca30612dd3a7','0x5b234aaab0f61d346a3ef8faca474c1c19f80c1f'),('0x2dfdc3ade6140017d396ea10d5728c28c21a369e','0x6d6cc65e2060d0a280fcd47b6c22ec5636797fec'),('0x57ae11e010e64f9d2bed0ef0b4036bd361638347','0x651f1d419c548125d7e5456fb61f3df47c29600d')]
TK={'USDT':('0xdac17f958d2ee523a2206206994597c13d831ec7',6),'USDC':('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',6),'PEPE':('0x6982508145454ce325ddbe47a25d4ec3d2311933',18)}
try:
    code=json.load(open('fx/out/D.sol/D.json'))['deployedBytecode']['object']; I_='0x'+'33'*19+'01'; f.rpc('anvil_setCode',[I_,code])
    PR,PE=keccak(text='PAYER_ROLE'),keccak(text='PAYEE_ROLE'); eth=lambda a:int(f.rpc('eth_getBalance',[a,'latest']),16)
    for S,V in PK:
        ow=OW(f,S); k=ow[:3]; tk={n:(t,d,bal(f,t,V)) for n,(t,d) in TK.items()}; tk={n:x for n,x in tk.items() if x[2]}
        g=f.rpc('eth_getStorageAt',[S,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8','latest']); mod=f.sc(S,'getModulesPaginated(address,uint256)',('0x'+'0'*39+'1',10))[130:][:64]
        go=bytes.fromhex(cd('go(address[],address)',([t for t,_,_ in tk.values()],ATT))[2:]); up=cd('upgradeToAndCall(address,bytes)',(I_,go))
        print('==',V[:10],{n:b/10**d for n,(t,d,b) in tk.items()},'ETH',eth(V)/1e18,'guard',int(g,16),'modules',int(mod,16) if mod else '-','| short / stranger key:',missing(f,S,V,up,ow,3),flush=True)
        sn=f.rpc('evm_snapshot',[]); a0=eth(ATT); r=exe(f,S,V,up,k); print('  upgrade',r['ok'],'' if r['ok'] else why(r),'left',{n:bal(f,t,V) for n,(t,_,_) in tk.items()},eth(V),'taken',{n:bal(f,t,ATT)/10**d for n,(t,d,_) in tk.items()},(eth(ATT)-a0)/1e18,flush=True); f.rpc('evm_revert',[sn])
        sn=f.rpc('evm_snapshot',[]); ok=[exe(f,S,V,cd('grantRole(bytes32,address)',(x,ATT)),k)['ok'] for x in(PR,PE)]
        for n,(t,d,b) in tk.items(): ok.append(f.tx(ATT,V,cd('transferErc20(address,address,uint256)',(t,ATT,b)))['ok'])
        if eth(V): ok.append(f.tx(ATT,V,cd('transferEther(address,uint256)',(ATT,eth(V))))['ok'])
        print('  roles, then pay',ok,'left',{n:bal(f,t,V) for n,(t,_,_) in tk.items()},eth(V),flush=True); f.rpc('evm_revert',[sn])
finally: f.close()
