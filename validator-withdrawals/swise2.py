# StakeWise's vaults without a merge function: the admin's key installs the listed versions, then six oracle keys and that admin merge a validator into a stranger's
from run import *
import re
from eth_abi import encode
from eth_keys import keys as EK
TG=re.search(r'TG = hex"([0-9a-f]{96})"',open('../dval/Move.t.sol').read())[1]; CR='0x0000bbddc7ce488642fb579f8b00f3a590007251'
KP='0x6b5815467da09daa7dc83db21c9239d98bb487b5'; CK='0x033e5bae5bdc459cbb7d388b41a9d62020be810f'; ST='0x'+'22'*20; REG='0x3a0008a588772446f6e656133c2d5029cc4fc20e'
PK=dict(l.split() for l in open('/tmp/pk3.txt'))
IM={int(l.split()[1][1:]):l.split()[2] for l in open('../dsw/impls.txt') if l.startswith('0xa90b5863')}
FOX='0x4fef9d741011476750a243ac70b9789a63dd47df'
f=Fork(BLK,8676); k_=lambda b:keccak(b) if isinstance(b,bytes) else keccak(b.encode())
def adm(v,to,data,short=False):
    a='0x'+f.sc(v,'admin()')[-40:]
    if len(f.rpc('eth_getCode',[a,'latest']))<4: return f.tx(ST if short else a,to,data,gas=3000000)
    t=int(f.sc(a,'getThreshold()'),16); ow=OW(f,a)
    if short: return f.tx(ST,to,data,gas=3000000) if t==1 else exe(f,a,to,data,ow[:t-1])
    return exe(f,a,to,data,ow[:t])
try:
    ks=sorted([EK.PrivateKey(k_(b'oracle%d'%i)) for i in range(6)],key=lambda k:int(k.public_key.to_address(),16)); ow='0x'+f.sc(KP,'owner()')[-40:]
    for k in ks: x=f.tx(ow,KP,cd('addOracle(address)',(k.public_key.to_address(),))); assert x['ok'],why(x)
    print('oracles needed',int(f.sc(KP,'validatorsMinOracles()'),16),'; six test keys made oracles, in place of six forged ones')
    dom=k_(encode(['bytes32','bytes32','bytes32','uint256','address'],[k_('EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)'),k_('ConsolidationsChecker'),k_('1'),1,CK]))
    fe=int(f.rpc('eth_call',[{'to':CR,'data':'0x'},'latest']),16)
    for v in ['0xb266274f55e784689e97b7e363b0666d92e6305b','0x4425bb38d4ca95e522f9308175ec7d8188e8284e']:
        ver=lambda:int(f.sc(v,'version()'),16); a='0x'+f.sc(v,'admin()')[-40:]; pk=PK[v]
        print('vault',v,'version',ver(),'admin',a,'a plain account' if len(f.rpc('eth_getCode',[a,'latest']))<4 else 'a Safe, %d of %d'%(int(f.sc(a,'getThreshold()'),16),len(OW(f,a))),flush=True)
        x=adm(v,v,cd('upgradeToAndCall(address,bytes)',(IM[ver()+1],b'')),True); print('   a stranger installs the next version:',x['ok'] or why(x))
        vals=bytes.fromhex(pk+TG); h=k_(b'\x19\x01'+dom+k_(encode(['bytes32','address','bytes32'],[k_('ConsolidationsChecker(address vault,bytes validators)'),v,k_(vals)])))
        sg=[k.sign_msg_hash(h) for k in ks]; sg=[s.r.to_bytes(32,'big')+s.s.to_bytes(32,'big')+bytes([s.v+27]) for s in sg]
        call=lambda s:cd('consolidateValidators(bytes,bytes,bytes)',(vals,b'',s))
        x=f.tx(ST,v,call(b''.join(sg)),value=fe,gas=3000000); print('   merge before the upgrade:',x['ok'] or why(x))
        while ver()<5:
            n=ver()+1; x=adm(v,v,cd('upgradeToAndCall(address,bytes)',(IM[n],b''))); print('   the admin installs version',n,':',x['ok'] or why(x),'now',ver(),flush=True); assert ver()==n
        x=adm(v,v,cd('setValidatorsManager(address)',(ATT,))); print('   the admin names the attacker as manager:',x['ok'] or why(x),'0x'+f.sc(v,'validatorsManager()')[-40:])
        for n,who,s in [('manager and five oracles',ATT,sg[:5]),('six oracles, not the manager',ST,sg),('manager and six oracles',ATT,sg)]:
            x=f.tx(who,v,call(b''.join(s)),value=fe,gas=3000000); print('   merge,',n+':',x['ok'] or why(x))
        L=[l for l in x.get('logs',[]) if l['address'].lower()==CR]; print('   merge request logged under the vault:',bool(L) and L[0]['data'][2:42]==v[2:] and L[0]['data'][42:138]==pk and L[0]['data'][138:234]==TG,flush=True)
    v=FOX; print('vault',v,'version',int(f.sc(v,'version()'),16),'its own code listed for upgrades:',int(f.sc(REG,'vaultImpls(address)',('0x'+f.rpc('eth_getStorageAt',[v,'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc','latest'])[-40:],)),16)==1)
    ok=0
    L=[l.split() for l in open('../dsw/impls.txt')]
    for l in L:
        sn=f.rpc('evm_snapshot',[]); x=adm(v,v,cd('upgradeToAndCall(address,bytes)',(l[2],b''))); ok+=bool(x['ok']); f.rpc('evm_revert',[sn])
    print('   the admin tries each of the',len(L),'listed versions; accepted:',ok)
    vals=bytes.fromhex(PK[v]+TG); x=f.tx('0x'+f.sc(v,'admin()')[-40:],v,cd('consolidateValidators(bytes,bytes,bytes)',(vals,b'',b'')),value=fe,gas=3000000); print('   a merge at this vault:',x['ok'] or why(x))
finally: print('END'); f.close()
