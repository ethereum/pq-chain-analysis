from eng import *
short=lambda r:{k:v for k,v in r.items() if k in('ok','stranger','herr','serr','get','kind')}
o={'block':26438999}; N='0x39e2f550fef9ee15b459d16bd4b243b04b1f60e5'; m='0x52141418b87cdd657382f2c89f97277bcf44b04d'
nid=bytes.fromhex(NEW[2:]).ljust(32,b'\0'); e=bytes.fromhex('19e6d8d6e0d7d0d9e2d74105333c5115c378ae177285575234cdef5811ff6f62')
print('entity',short(test(o,N,[('setEntity(bytes32,bytes32)',[nid,e])],m,(N,'getEntity(bytes32)',[nid]))))
I='0x4a2457948cf69f6747af1a7d5e3f84707bf1ab84'; S='0xead140af0ec3de7d47c18efc17b1b1e479f2326c'
print('issuer',short(test(o,I,[('addOfficialEntity(string,address,string,string)',['Registrar',NEW,'test','1'])],S,(I,'isOfficialEntityFast(bytes32,address)',[k(b'Registrar') if 0 else keccak.new(digest_bits=256,data=b'Registrar').digest(),NEW]))))
print('issuer kind',kind(o,S))
print('pausable?',[call(o,'0x487e087179babe8699bdf30f71ae9e5efb3f2f23',x) for x in ('totalSupply()',)])
