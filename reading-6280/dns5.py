import sys; sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/d6132')
from eng import *
o={'block':26722000}; X='0x95123b1ec97df0d3c52c728ab38fbbb7a3ca6da6'; S='0xaa5cd05f6b62c3af58ae9c4f3f7a2acc2cdc2cc7'; REG='0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
kb=lambda s:keccak.new(digest_bits=256,data=s).digest(); com=kb(b'com'); node=kb(b'\0'*32+com); D='0x084462610a20efbdb686b30fe587eca0e234d2ef'
C=[(X,cd('disableTLD(bytes32)',[com])),(REG,cd('owner(bytes32)',[node])),(REG,cd('resolver(bytes32)',[node])),(D,cd('enableNode(bytes)',[b'\x03com\0']))]
for w in (S,ST): print(w[:6],[(a,b.hex()[-40:] if a else err(b)) for a,b in multi(o,w,C)])
print('before',[(a,b.hex()[-64:] if a else err(b)) for a,b in multi(o,ST,C[3:])])
ow=lambda a:decode(['address[]'],bytes.fromhex(call(o,a,'getOwners()')[2:]))[0]
a=ow(S); b=ow('0x7101b78638e34444f0a5ade9e1149fbeec029931'); print(len(set(a)&set(b))); print(a); print([kind(o,x) for x in a])
print('com', com.hex(), 'node', node.hex(), 'data', C[0][1].hex())
print('guard',slot(o,S,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'),call(o,S,'getModulesPaginated(address,uint256)',['0x'+'0'*39+'1',5]))
o2={'block':26588000}; print('old block',int(call(o2,'0xab528d626ec275e3fad363ff1393a41f581c5897','controllers(address)',[X]),16),ad(call(o2,X,'owner()')),[(z,y.hex()[-40:] if z else err(y)) for z,y in multi(o2,S,C[:3])])
