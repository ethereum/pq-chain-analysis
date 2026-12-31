# Safes with a recovery key: a plain account that may queue any order in the Safe's Delay module
from run import *
import re
WR='0x00000961ef480eb55e80d19ad83579a64c007002'; CR='0x0000bbddc7ce488642fb579f8b00f3a590007251'
TG=re.search(r'TG = hex"([0-9a-f]{96})"',open('../dval/Move.t.sol').read())[1]; PK=dict(l.split() for l in open('../dval/pk.txt')); f=Fork(26740000,8684); sg='(address,uint256,bytes,uint8)'
ok=lambda x:'passed' if x['ok'] else 'refused'
try:
    for S,D,K in(('0x4e71be21','0x414b470135d68c37d6f4ab4bf78b588be00a98ba','0xc50d0e9a205dfaf27eebdec3f72861611c540910'),('0x1f957b44','0xcc74e0f6379bc7c745476eea77cecb96f139fd89','0x291489ab6aa5022bacf946a9655f1e8b7c5940c4')):
        S=next(a for a in PK if a.startswith(S)); f.rpc('anvil_setBalance',[K,hex(10**19)]); b=int(f.rpc('eth_getBalance',[S,'latest']),16); f.rpc('anvil_setBalance',[S,hex(b+9)])
        w=int(f.sc(D,'txCooldown()'),16); print('##',S,'module',D,'waits',w//86400,'days | expires',int(f.sc(D,'txExpiration()'),16),'| queued before',int(f.sc(D,'queueNonce()'),16)-int(f.sc(D,'txNonce()'),16),'| Safe needs',int(f.sc(S,'getThreshold()'),16),'| the recovery key has code',f.rpc('eth_getCode',[K,'latest']))
        C=[(WR,1,hb('0x'+PK[S]+'0'*16),0),(CR,1,hb('0x'+PK[S]+TG),0)]
        print('   a stranger queues:',ok(f.tx('0x'+'22'*20,D,cd('execTransactionFromModule'+sg,C[0]))))
        for c in C: print('   the recovery key queues:',ok(f.tx(K,D,cd('execTransactionFromModule'+sg,c))))
        print('   run at once:',ok(f.tx(K,D,cd('executeNextTx'+sg,C[0])))); f.rpc('evm_increaseTime',[w+1]); f.rpc('evm_mine',[])
        for c,n in zip(C,('exit','merge')):
            x=f.tx(K,D,cd('executeNextTx'+sg,c)); L=[l for l in x.get('logs',[]) if l['address'].lower()==c[0]]; print('   after the wait, the',n+':',ok(x),'| request logged under the Safe:',bool(L) and L[0]['data'][2:42]==S[2:] and L[0]['data'][42:138]==PK[S])
finally: print('END'); f.close()
