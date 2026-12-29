import sys; sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/d6132')
from eng import *
def p(n,f):
    try: print(n,str(f())[:1100],flush=True)
    except Exception as e: print(n,'ERR',repr(e)[:260],flush=True)
short=lambda r:{k:v for k,v in r.items() if k in('ok','stranger','herr','serr','get','kind')}
kk=lambda s:'0x'+keccak.new(digest_bits=256,data=s.encode()).hexdigest()
o={'block':26722000}; OR='0x668ad4467129d49ecbe6274d95197797c0e262aa'; TL='0xfe89cc7abb2c4183683ab71653c4cdc9b02d44b7'; Z='0x'+'0'*40
for r in ('PROPOSER_ROLE','EXECUTOR_ROLE','CANCELLER_ROLE','TIMELOCK_ADMIN_ROLE'):
    p(r,lambda:[(a,kind(o,a)) for a in grantees(o,TL,kk(r))])
p('setAlg',lambda:short(test(o,OR,[('setAlgorithm(uint8,address)',[8,Z])],TL,(OR,'algorithms(uint8)',[8]))))
p('setAnchors',lambda:short(test(o,OR,[('setAnchors(bytes)',[b'\0\0'])],TL,(OR,'owner()',[]))))
RT='0xab528d626ec275e3fad363ff1393a41f581c5897'
def logs(a,ev,frm=0,page=1): return es(module='logs',action='getLogs',address=a,topic0=kk(ev),fromBlock=frm,toBlock=26722000,page=page,offset=1000)
p('root owner',lambda:ad(call(o,RT,'owner()')))
def ctr(a,ev):
    s=[]
    for x in logs(a,ev):
        w=('0x'+x['topics'][1][-40:]) if len(x['topics'])>1 else '0x'+x['data'][26:66]
        if w not in s: s.append(w)
    return [(w,kind(o,w)) for w in s if int(call(o,a,'controllers(address)',[w]) or '0x0',16)==1]
p('root controllers',lambda:ctr(RT,'ControllerChanged(address,bool)'))
RG='0x084462610a20efbdb686b30fe587eca0e234d2ef'; NODE=bytes.fromhex('ac2c11ea5d4a4826f418d3befbf0537de7f13572d2a433edfe4a7314ea5dc896'); REG='0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
p('com lock',lambda:call(o,RT,'locked(bytes32)',[bytes.fromhex(kk('com')[2:])]))
p('root takes com by TL',lambda:short(test(o,RT,[('setController(address,bool)',[TL,True]),('setSubnodeOwner(bytes32,address)',[bytes.fromhex(kk('com')[2:]),NEW])],TL,(REG,'owner(bytes32)',[NODE]))))
A='0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'; S='0x589198af132aa196866478677535ee2f343a945c'; L=bytes.fromhex('53728f23ecc4cd81508c26715f88c5fa9a962203516ba94cd1f53ee2573bc490')
p('safe',lambda:(kind(o,S),call(o,S,'getModulesPaginated(address,uint256)',['0x'+'0'*39+'1',10]),slot(o,S,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8')))
for w in ('0x0104c88ea4f55c26df89f5cd3ec62f3c8288d69b','0x2d037f66b9e0ede90c2080558a7d3ff7be36e9a1','0x645cf432e829f9def6eb8e3974d3aee4580cbcdd'): p('owner',lambda:kind(o,w))
p('unreserve',lambda:short(test(o,A,[('unreserve(bytes32)',[L])],S,(A,'claimDomain(bytes32)',[L]))))
BR='0x961a030ed67f52ab0589c6e0f41c9b50d16e3e12'
p('base',lambda:[(x,ad(call(o,BR,x))) for x in('owner()',)]); p('base name',lambda:[bytes.fromhex(call(o,BR,x)[2:]) for x in('name()','symbol()')])
p('base ctrs',lambda:ctr(BR,'ControllerAdded(address)'))
