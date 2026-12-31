# 0x4e4f73f5: two owners, one of them a timelock that the other one runs alone
from run import *
import re
WR='0x00000961ef480eb55e80d19ad83579a64c007002'; CR='0x0000bbddc7ce488642fb579f8b00f3a590007251'
TG=re.search(r'TG = hex"([0-9a-f]{96})"',open('../dval/Move.t.sol').read())[1]
S='0x4e4f73f550c8632b1a0199ee0108beb7818c5fb8'; T='0xca08c76c3fbaf687c1f59f2618dedc045ba40a40'; O='0x5f48f5a16769bba479e162f0b27257c1bfaf0cdc'; Z='0x'+'0'*40
PK=dict(l.split() for l in open('../dval/pk.txt'))[S]; f=Fork(26740000,8681)
def tx(to,d,label,fr=O):
    x=f.tx(fr,to,d); print('  ',label+':','passed' if x['ok'] else 'refused '+str(why(x))[:90],flush=True); return x
try:
    f.rpc('anvil_setBalance',[O,hex(10**19)]); f.rpc('anvil_setBalance',[S,'0x2'])
    print('owners need',int(f.sc(S,'getThreshold()'),16),'| nonce',int(f.sc(S,'nonce()'),16),'| the timelock waits',int(f.sc(T,'getMinDelay()'),16)//86400,'days | code of the one key:',f.rpc('eth_getCode',[O,'latest']))
    n=int(f.sc(S,'nonce()'),16); hs=[];txs=[]
    for i,(c,d) in enumerate(((WR,PK+'0'*16),(CR,PK+TG))):
        a=(c,1,hb('0x'+d),0,0,0,0,Z,Z); h=f.sc(S,'getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',a+(n+i,)); hs.append(h); txs.append(a)
    def ex(i):
        us=sorted([T,O],key=lambda x:int(x,16)); sg=b''.join(bytes(12)+hb(u)+bytes(32)+b'\1' for u in us)
        return cd('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)',txs[i]+(sg,))
    tx(S,ex(0),'the one key alone, no approval by the timelock')
    q=([S,S],[0,0],[hb(cd('approveHash(bytes32)',(hb(h),))) for h in hs],bytes(32),bytes(32))
    sc=cd('scheduleBatch(address[],uint256[],bytes[],bytes32,bytes32,uint256)',q+(2419200,)); e=cd('executeBatch(address[],uint256[],bytes[],bytes32,bytes32)',q)
    tx(T,sc,'a stranger orders the approvals','0x'+'22'*20); tx(T,sc,'the one key orders the approvals in the timelock'); tx(T,e,'run at once')
    f.rpc('evm_increaseTime',[2419200]); f.rpc('evm_mine',[]); tx(T,e,'run after 28 days')
    for i,(c,nm) in enumerate(((WR,'exit'),(CR,'merge'))):
        x=tx(S,ex(i),'the one key makes the Safe order the '+nm); L=[l for l in x.get('logs',[]) if l['address'].lower()==c]; print('     request logged under the Safe:',bool(L) and L[0]['data'][2:42]==S[2:] and L[0]['data'][42:138]==PK)
finally: print('END'); f.close()
