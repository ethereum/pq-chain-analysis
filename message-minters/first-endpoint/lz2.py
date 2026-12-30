"""End to end on LayerZero V2: test DVN signer keys -> DVN.execute(verify) for each required DVN -> ReceiveUln302.commitVerification -> EndpointV2.lzReceive, all real code.
Overrides: only each DVN's signers mapping (two or more test keys) and one ADMIN_ROLE grant is avoided by calling from the DVN's real admin."""
from sim6 import *
from mc3 import many as mm,dec as dc
import sys
E2='0x1a44076050125825900e736c501f859c50fe728c'
def slotmap(addr,name='signers'): pass
def info(a,eid):
    r=mm([(E2,'getReceiveLibrary(address,uint32)',(a,eid)),(a,'peers(uint32)',(eid,))]); lib=dc(r[0],'address'); peer=dc(r[1],'bytes32')
    u=decode(['(uint64,uint8,uint8,uint8,address[],address[])'],mm([(lib,'getUlnConfig(address,uint32)',(a,eid))])[0])[0]
    ln=dc(mm([(E2,'lazyInboundNonce(address,uint32,bytes32)',(a,eid,peer))])[0],'uint64'); ino=dc(mm([(E2,'inboundNonce(address,uint32,bytes32)',(a,eid,peer))])[0],'uint64')
    return lib,peer,u,ln,ino
if __name__=='__main__':
    print('@@@')
    for a,eid in (('0xafc34e2ed3037d5d52209ed27a93d6df46c07c35',30184),):
        lib,peer,u,ln,ino=info(a,eid); print(lib,peer.hex(),u,ln,ino)
        for d in list(u[4])+list(u[5]):
            r=mm([(d,'quorum()',()),(d,'signerSize()',()),(d,'vid()',()),(d,'hasRole(bytes32,address)',(k('MESSAGE_LIB_ROLE'),lib))]); print(d,cl(d),[dc(x,'uint256') if x else None for x in r]); 
            from hq4 import c4
            print('  ',c4.fetch(d).get('ContractName'),'mapping slot probe')
