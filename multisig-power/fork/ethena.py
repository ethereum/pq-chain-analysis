# Ethena's Safe has a guard that takes only listed senders. A: five owner keys and the listed sender's key. B: five owner keys alone.
import sys, run
from run import *
from special import SP
sys.modules['__main__']
S=full('3b0aaf6e'); G='0x74abe7805541c28f31953b3cda9711dc96278d29'; EX='0x352040dc5f272563a2d6e0ef7abcd567a7440e8f'
f=Fork(BLK,8665); c=lambda n:json.load(open(f'fx/out/D.sol/{n}.json'))['deployedBytecode']['object']; f.rpc('anvil_setCode',[DI,c('D')]); f.rpc('anvil_setCode',[CI,c('C')])
print('listed',int(f.sc(G,'executorWhitelist(address)',(EX,)),16),'code',f.rpc('eth_getCode',[EX,'latest']),'nonce',int(f.rpc('eth_getTransactionCount',[EX,'latest']),16),'delay h',int(f.sc(G,'timelockDelay()'),16)/3600,'guard owner','0x'+f.sc(G,'owner()')[-40:],'owners listed',[int(f.sc(G,'executorWhitelist(address)',(o,)),16) for o in I[S][1]],flush=True)
def three(tag,pre=None):
    for a,(p,k) in RE[S].items():
        sn=f.rpc('evm_snapshot',[]); r=Run(f)
        try: print(' ',tag,a[:10],SP[a](r,S,a,p),'| before',dec(f,r0(r,a)),'left',dec(f,r.held(a)[0]),flush=True)
        except BaseException as e: print(' ',tag,a[:10],'ERROR',str(e)[:250],flush=True)
        f.rpc('evm_revert',[sn])
r0=lambda r,a:H0[a]
H0={a:Run(f).held(a)[0] for a in RE[S]}
run.SENDER[S]=EX; r=Run(f); x=r.ms(S,ATT,'0x',short=True); print('four keys and the sender:',why(x)); three('A')
run.SENDER[S]='0x'+'22'*20
dis=cd('setGuard(address)',(Z,)); x=r.ms(S,S,dis); print('B: guard off at once:',x['ok'] or why(x),flush=True)
x=r.ms(S,G,cd('scheduleTimelockedOperation(address,bytes,uint8)',(S,hb(dis),0))); print('scheduled',x['ok'] or why(x)); r.skip(int(f.sc(G,'timelockDelay()'),16)); x=r.ms(S,S,dis); print('guard off after the delay',x['ok'] or why(x),f.rpc('eth_getStorageAt',[S,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8','latest'])[-8:],flush=True); three('B')
print('END'); f.close()
