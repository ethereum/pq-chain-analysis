"""Axelar end to end: test operators (stand-in weighted set) -> real AxelarGateway.execute(approveContractCall) -> real InterchainTokenService.execute -> token minted."""
from gen65 import *
G='0x4f4495243837681061c4743b74b3eedf548d56a5'; AM='0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'; IT='0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c'; HUB='axelar1aqcj54lzz0rk22gvqgcn8fr5tx4rzwdv5wv5j9dmnacgefvd7wzsy2j2mr'
ep=dc(mm([(AM,'currentEpoch()',())])[0],'uint256'); print('epoch',ep)
OPS=[x.address.lower() for x in KEYS[:5]]; W8=[1]*5; TH=3; oh=kk(encode(['address[]','uint256[]','uint256'],[OPS,W8,TH]))
OVA={AM:{'stateDiff':{'0x'+kk(oh+w(s)).hex():'0x'+w(ep).hex() for s in range(2,5)}}}
def route(tid,am,n):
    inner=encode(['uint256','bytes32','bytes','bytes','uint256','bytes'],[0,tid,b'\1'*20,bytes.fromhex(T[2:]),am,b'']); pay=encode(['uint256','string','bytes'],[4,'base',inner]); cid=kk(b'forged command'+tid)
    data=encode(['uint256','bytes32[]','string[]','bytes[]'],[1,[cid],['approveContractCall'],[encode(['string','string','address','bytes32','bytes32','uint256'],['axelar',HUB,IT,kk(pay),b'\0'*32,0])]])
    h=kk(b'\x19Ethereum Signed Message:\n32'+kk(data)); proof=encode(['address[]','uint256[]','uint256','bytes[]'],[OPS,W8,TH,[Account.unsafe_sign_hash(h,x.key).signature for x in KEYS[:n]]])
    return [(G,k('execute(bytes)')[:4]+encode(['bytes'],[encode(['bytes','bytes'],[data,proof])])),(IT,k('execute(bytes32,string,string,bytes)')[:4]+encode(['bytes32','string','string','bytes'],[cid,'axelar',HUB,pay]))]
