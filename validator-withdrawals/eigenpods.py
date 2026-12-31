# EigenPods: the switch that holds the code of all pods, taken by the two key groups behind EigenLayer's upgrade Safe
from run import *
S=full('369e6f59'); TL='0xc06fd4f821eac1ff1ae8067b36342899b57baa2d'; PR='0x461854d84ee845f905e0ecf6c288ddeeb4a9533f'; CO='0xfea47018d632a77ba579846c840d5706705dc598'; BEA='0x5a2a4f2f3c18f09179b6703e63d9edd165909073'
WR='0x00000961ef480eb55e80d19ad83579a64c007002'; CR='0x0000bbddc7ce488642fb579f8b00f3a590007251'; ST='0x'+'22'*20; X='0x'+'33'*19+'0e'
CODE='0x60403603604060003760006000604036036000602035600035 5af160235760006000fd5b60006000f3'.replace(' ','')
TG='958d1b2e82f60dca24da19ccd2ffaf3db7a4ef601140b27b437be181d150107e44'  # start of 46d3's target; the full key is read below
import re; TG=re.search(r'TG = hex"([0-9a-f]{96})"',open('../dval/Move.t.sol').read())[1]
PODS=[('0xfc1dc93c70576684ceae71213c6cbd39bd9ea16f','a538a38970260348b6258eec086b932a76d369c96b5c87de5645807657c6128312e0c76bcd9987469ffe16d425bc971e')]
f=Fork(BLK,8673)
def owners(m): o=f.sc(m,'getOwners()')[2:]; return ['0x'+o[128+64*i+24:192+64*i] for i in range(int(o[64:128],16))]
def load(m):
    ow=owners(m); I[m]=(int(f.sc(m,'getThreshold()'),16),ow)
    for o in ow: KD.setdefault(o,'eoa' if len(f.rpc('eth_getCode',[o,'latest']))<4 else 'contract')
def fee(c): return int(f.rpc('eth_call',[{'to':c,'data':'0x'},'latest']),16)
def orders(tag):
    print('  ',tag)
    for pod,pk in PODS:
        for c,nm,d in((WR,'exit',pk+'0'*16),(CR,'merge into another validator',pk+TG)):
            fe=fee(c); x=f.tx(ST,pod,'0x'+c[2:].rjust(64,'0')+hex(fe)[2:].rjust(64,'0')+d,value=fe) if 'value' in Fork.tx.__code__.co_varnames else None
            L=[l for l in x.get('logs',[]) if l['address'].lower()==c]; print('     pod',pod[:10],nm+':',x['ok'] or why(x),'| request logged by the system contract:',bool(L) and L[0]['data'][2:42]==pod[2:] and L[0]['data'][42:138]==pk,'| to',L[0]['data'][138:234][:16] if L and c==CR else '',flush=True)
        b=int(f.rpc('eth_getBalance',[pod,'latest']),16); f.rpc('anvil_setBalance',[pod,hex(b+32*10**18)]); a0=int(f.rpc('eth_getBalance',['0x'+'44'*20,'latest']),16); x=f.tx(ST,pod,'0x'+('44'*20).rjust(64,'0')+hex(b+32*10**18)[2:].rjust(64,'0')); print('     ETH that arrives in the pod (32 added, as an exit does; it held',b/1e18,') is sent to the attacker:',x['ok'] or why(x),(int(f.rpc('eth_getBalance',['0x'+'44'*20,'latest']),16)-a0)/1e18,flush=True)
try:
    r=Run(f); f.rpc('anvil_setCode',[X,CODE]); [load(m) for m in(PR,CO)]; print('beacon owner','0x'+f.sc(BEA,'owner()')[-40:],'code now','0x'+f.sc(BEA,'implementation()')[-40:]); print('ordering Safe',I[PR][0],'of',len(I[PR][1]),'| council Safe',I[CO][0],'of',len(I[CO][1]))
    for pod,pk in PODS: x=f.tx(ST,pod,'0x'+WR[2:].rjust(64,'0')+'1'.rjust(64,'0')+pk+'0'*16); print('before: a stranger asks the pod for an exit:',x['ok'])
    u=cd('upgradeTo(address)',(X,)); D=int(f.sc(TL,'getMinDelay()'),16); sn=f.rpc('evm_snapshot',[])
    ET='execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)'; go=cd(ET,(BEA,0,hb(u),0,0,0,0,Z,Z,p32(TL)+bytes(32)+b'\1'))
    sch=cd('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',(S,0,hb(go),bytes(32),bytes(32),D)); ex=cd('execute(address,uint256,bytes,bytes32,bytes32)',(S,0,hb(go),bytes(32),bytes(32)))
    print('A. three keys, wait',D,'s'); x=r.ms(PR,TL,sch,short=True); print('   order with two keys:',x['ok'] or why(x)); x=r.ms(PR,TL,sch); print('   order with three keys:',x['ok'] or why(x)); x=r.ms(PR,TL,ex); print('   run at once:',x['ok'] or why(x)); f.rpc('evm_increaseTime',[D]); f.rpc('evm_mine',[]); x=r.ms(PR,TL,ex); print('   run after the wait, same three keys:',x['ok'] or why(x),'| new code',('0x'+f.sc(BEA,'implementation()')[-40:])==X); orders('a stranger gives the orders'); f.rpc('evm_revert',[sn])
    print('B. nine keys, no wait'); I[S]=(1,[CO]); x=r.ms(CO,S,cd('approveHash(bytes32)',(bytes(32),)),short=True); print('   eight keys:',x['ok'] or why(x)); x=r.ms(S,BEA,u); print('   nine keys:',x['ok'] or why(x),'| new code',('0x'+f.sc(BEA,'implementation()')[-40:])==X); orders('a stranger gives the orders')
finally: print('END'); f.close()
