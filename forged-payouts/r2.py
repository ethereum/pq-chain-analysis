from fx import *
import el
amt=20000000; REF='0x'+'33'*32
def out(n,a,d,ov,extra={}):
    print(n,'forged ->',str(d[1])[:300]); 
    if d[0]:
        o2={k:v for k,v in ov.items() if k!=a}; o2={**o2,**extra}; o2[RUN]={'code':RC}; print('   as deployed ->',str(sim(RUN,d[0],o2))[:230])
K1='0x00a3b4f0688734ef0c6086f126b12d5ffe2070dc'
for A in ('0x5bb674ce064213cdaa1cfe3621a93e4d2a65b07c','0xc86f080e8f9ef4c087b366ab57ad5fc0363c6ee6'):
    ov={A:{'code':code(A,[(K1,AD[0])])},**bal(USDC,9,RUN,amt)}
    pre=[(USDC,cd('approve(address,uint256)',A,amt)),(A,cdr('0x74b40814','address,uint256,uint256',USDC,56,amt))]
    n=int(sim(A,cd('nonces(address)',ATT)),16)
    mk=lambda s: cdr('0x3dd5bb1c','(address,address,uint256,uint256,bytes)',f'({USDC},{ATT},{amt},{n},{s[0]})')
    out(A[:10]+' release',A,forged(A,mk,1,ov,pre=pre,tok=USDC),ov)
    mm=lambda s: cdr('0xfffba2ea','(address,address,uint256,uint256,bytes,uint256,(string,string))',f'({USDC},{ATT},{10**24},{n},{s[0]},56,(Tether,USDT))')
    # wrapped token address read back through wrappedTokens
    d=forged(A,mm,1,ov); print('  mint',str(d[1])[:120])
A='0x47e367f936414002b3aed852bdcbc5d88835c9f0'; K='0x%040x'%308294657618220614784596694188098975003718506773
sol='0x'+'44'*32
print('dep',str(sim(A,cdr('0x84268f7d','string,string,bytes32,string','Coin','COIN',sol,'uri'))),str(sim(A,cdr('0x63304cba','string,string,bytes32,string','Coin','COIN',sol,'uri'))))
tk='0x'+sim(A,cdr('0x84268f7d','string,string,bytes32,string','Coin','COIN',sol,'uri'))[-40:]
a2=int(sim(RUN,multi([(A,cdr('0x84268f7d','string,string,bytes32,string','Coin','COIN',sol,'uri')),bo(tk,A)]),{RUN:{'code':RC}}),16); print('pool gets',a2); ov={A:{'code':code(A,[(K,AD[0])])}}
mk=lambda s: cdr('0x0b8eaa1e','address,address,uint256,bytes32,bytes,bytes',tk,ATT,a2,REF,s[0],s[1])
out('47e367f9',A,forged(A,mk,2,ov,pre=[(A,cdr('0x84268f7d','string,string,bytes32,string','Coin','COIN',sol,'uri'))],tok=tk,order=[0,0]),ov)
A='0x8ac0785b2524509700be4fef6459d816f54a80fb'
print({f:sim(A,cd(f+'()')) for f in('admin','attester','cosigner','guardian','launcher','paused','defaultDailyCap','pendingAdmin')})
for i in range(16): print(i,rpc('eth_getStorageAt',A,hex(i),B),end=' '); 
L=[l for l in el.logs(A) if l['topics'][0].startswith('0xf61043aa')]; print(); tk='0x'+L[0]['topics'][2][-40:]; print(tk,int(sim(tk,cd('balanceOf(address)',A)),16)/1e18, int(sim(tk,cd('totalSupply()')),16)/1e18, sim(A,cdr('0xf5dab711','address',tk)))
# 8ac0785b: forge with stand-ins stored as the two signers
bal8=10**13; S6='0x'+'%064x'%6; S7='0x%064x'%7
ov={A:{'stateDiff':{S6:'0x'+w(AD[0]),S7:'0x'+w(AD[1])}}}
mk=lambda s: cd('release(address,address,uint256,bytes32,bytes,bytes)',tk,ATT,bal8,REF,s[0],s[1])
f=forged(A,mk,2,ov,tok=tk); out('8ac0785b',A,f,ov)
ADM='0xad5252c4cc5dbdd84688ef82f036937b19bcbbb4'
print('setSigners by admin',sim(A,cd('setSigners(address,address)',AD[0],AD[1]),frm=ADM),'by other',str(sim(A,cd('setSigners(address,address)',AD[0],AD[1])))[:120],'transferAdmin',sim(A,cd('transferAdmin(address)',RUN),frm=ADM))
