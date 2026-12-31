# StakeWise vaults: six oracle keys and the vault manager's key merge a vault's validator into any other
from run import *
import re
from eth_abi import encode
from eth_keys import keys as EK
TG=re.search(r'TG = hex"([0-9a-f]{96})"',open('../dval/Move.t.sol').read())[1]; CR='0x0000bbddc7ce488642fb579f8b00f3a590007251'
KP='0x6b5815467da09daa7dc83db21c9239d98bb487b5'; CK='0x033e5bae5bdc459cbb7d388b41a9d62020be810f'; ST='0x'+'22'*20
PK={l.split()[0]:l.split()[1] for l in open('../dval/pk.txt')}
V=[('0xac0f906e433d58fa868f936e8a43230473652885',PK['0xac0f906e433d58fa868f936e8a43230473652885'])]
f=Fork(BLK,8675); k_=lambda b:keccak(b) if isinstance(b,bytes) else keccak(b.encode())
try:
    ks=sorted([EK.PrivateKey(k_(b'oracle%d'%i)) for i in range(6)],key=lambda k:int(k.public_key.to_address(),16)); ow='0x'+f.sc(KP,'owner()')[-40:]
    print('oracles needed',int(f.sc(KP,'validatorsMinOracles()'),16),'of',int(f.sc(KP,'totalOracles()'),16))
    dom=k_(encode(['bytes32','bytes32','bytes32','uint256','address'],[k_('EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)'),k_('ConsolidationsChecker'),k_('1'),1,CK]))
    for v,pk in V:
        mg='0x'+f.sc(v,'validatorsManager()')[-40:]; vals=bytes.fromhex(pk+TG); h=k_(b'\x19\x01'+dom+k_(encode(['bytes32','address','bytes32'],[k_('ConsolidationsChecker(address vault,bytes validators)'),v,k_(vals)])))
        sg=[k.sign_msg_hash(h) for k in ks]; sg=[s.r.to_bytes(32,'big')+s.s.to_bytes(32,'big')+bytes([s.v+27]) for s in sg]; fe=int(f.rpc('eth_call',[{'to':CR,'data':'0x'},'latest']),16)
        call=lambda s:cd('consolidateValidators(bytes,bytes,bytes)',(vals,b'',s)); t=lambda n,who,s: (lambda x:(print('  ',n+':',x['ok'] or why(x),flush=True),x)[1])(f.tx(who,v,call(s),value=fe,gas=3000000))
        print('vault',v,'manager',mg,'code at the manager',len(f.rpc('eth_getCode',[mg,'latest']))//2-1); t('the manager alone, no oracles',mg,b''); t('with six keys that are not oracles',mg,b''.join(sg))
        for k in ks: x=f.tx(ow,KP,cd('addOracle(address)',(k.public_key.to_address(),))); assert x['ok'],why(x)
        print('   six test keys made oracles, in place of six forged ones'); t('five oracles',mg,b''.join(sg[:5])); t('six oracles, but not the manager',ST,b''.join(sg)); x=t('six oracles and the manager',mg,b''.join(sg)); L=[l for l in x.get('logs',[]) if l['address'].lower()==CR]; print('   merge request logged under the vault:',bool(L) and L[0]['data'][2:42]==v[2:] and L[0]['data'][42:138]==pk and L[0]['data'][138:234]==TG)
finally: print('END'); f.close()
