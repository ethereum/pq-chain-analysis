# escrows behind a carded contract's keys that don't go by a plain code change of the Safe's own proxy. usage: shared3.py PORT
import sys; from run import *
import run as R_
from shared import setup,EXT
T_={t['symbol']:t['address'].lower() for t in json.load(open('../../tools/tokens.json'))['tokens'] if t['symbol']!='ETH'}
ME=ATT; z=bytes(32); NOW=lambda f:int(f.rpc('eth_getBlockByNumber',['latest',False])['timestamp'],16)
def b(f,t,a): return int(f.rpc('eth_getBalance',[a,'latest']),16) if t is None else bal(f,t,a)
def say(*x): print('  ',*x,flush=True)
def res(r): return True if r.get('ok') else 'refused: '+why(r)
def warp(f,n): f.rpc('evm_increaseTime',[int(n)+1]); f.rpc('evm_mine',[])
def fx(f):
    S='0x26b2ec4e02ebe2f54583af25b647b1d619e67bbf'; T='0x68863fb8855b04509a835082478d6e3d0be4e61a'; P='0x65c9a641afceb9c0e6034e558a319488fa0fa3be'; U=T_['USDC']; FU='0x085780639cc2cacd35e474e71f4d000e2405d8f6'; setup(f,S); r=Run(f); PA='0x'+f.rpc('eth_getStorageAt',[P,'0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103','latest'])[-40:]; st='0x'+f.sc(P,'allocations(address)',(U,))[26:66]; f.rpc('anvil_setCode',[DI,json.load(open('fx/out/D.sol/D.json'))['deployedBytecode']['object']])
    print('## f(x) stability pool',P,'by Safe',S,'threshold',I[S][0],'keys used',len(keys(S)),'timelock wait',int(f.sc(T,'getMinDelay()'),16),flush=True); say('USDC in the pool',b(f,U,P),'in its Aave strategy',st,int(f.sc(st,'totalSupply()'),16),'fxUSD in the pool',b(f,FU,P))
    k=cd('kill(address)',(U,)); sh=f.rpc('evm_snapshot',[]); q=r.ms(S,T,cd('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',(P,0,hb(k),z,z,259200)),short=True); f.rpc('evm_revert',[sh]); say('one key short',res(q))
    x=r.tl(S,T,P,k); say('the strategy gives its USDC back to the pool, by order of the timelock',res(x),'| run before the wait:',getattr(r,'early',None),'| USDC in the pool now',b(f,U,P)); x=r.tl(S,T,PA,upg(f,PA,P)); say('new code for the pool',res(x)); y=f.tx(ME,P,cd('go(address[],address)',([U,FU],ME))); say('pays',res(y),'| left USDC',b(f,U,P),'fxUSD',b(f,FU,P),'| test account got USDC',b(f,U,ME),'fxUSD',b(f,FU,ME))
if __name__=='__main__':
    f=Fork(BLK,int(sys.argv[1]))
    for n in ['fx']:
        sn=f.rpc('evm_snapshot',[])
        try: globals()[n](f)
        except BaseException as e: import traceback; print('FAILED',n,type(e).__name__,str(e)[:300],traceback.format_exc()[-700:],flush=True)
        f.rpc('evm_revert',[sn])
    print('END',flush=True); f.close()
