# Lighter: the security council's four keys end the three-week wait at once
from run import *
import run
f=Fork(BLK,8668); c=json.load(open('fx/out/D.sol/D.json'))['deployedBytecode']['object']; f.rpc('anvil_setCode',[DI,c])
m=full('97a90ec9'); G=full('94da8a99'); a=full('3b4d794a'); K_='0x92b12c9d85bf7bd2ef5d2f53f4cd4ce0be432045'; I[K_]=(int(f.sc(K_,'getThreshold()'),16),OW(f,K_)); KD.update({o:'eoa' if f.rpc('eth_getCode',[o,'latest'])=='0x' else 'code' for o in I[K_][1]}); print('council',I[K_][0],'of',len(I[K_][1]),[KD[o] for o in I[K_][1]],'shared owners',set(I[K_][1])&set(I[m][1]))
r=Run(f); print('start',r.ms(m,G,cd('startUpgrade(address[])',([Z,Z,DI,Z],)))['ok']); ts=int(f.sc(G,'upgradeStartTimestamp()'),16)
x=r.ms(m,G,cd('startPreparation()')); print('prepare before',x['ok']); x=r.ms(K_,G,cd('cutUpgradeNoticePeriod(uint256)',(ts,)),short=True); print('council one short',x['ok'] or why(x)); x=r.ms(K_,G,cd('cutUpgradeNoticePeriod(uint256)',(ts,))); print('cut',x['ok'] or why(x),'period',int(f.sc(G,'approvedUpgradeNoticePeriod()'),16))
print('prepare',r.ms(m,G,cd('startPreparation()'))['ok'],'finish',r.ms(m,G,cd('finishUpgrade(bytes[])',([b'']*4,)))['ok'])
h,e=r.held(a); x,_,_=r.drain(a); print('before',dec(f,h),e/1e18,'pay',x['ok'],'left',dec(f,r.held(a)[0]),int(f.rpc('eth_getBalance',[a,'latest']),16),'seconds',r.now()-ts); print('END'); f.close()
