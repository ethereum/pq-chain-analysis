from eng import *
def p(n,f):
    try: print(n,str(f())[:900],flush=True)
    except Exception as e: print(n,'ERR',repr(e)[:260],flush=True)
short=lambda r:{k:v for k,v in r.items() if k in('ok','stranger','herr','serr','get','kind')}
o={'block':26438999}
P='0x305688c83216c2449782a7be48750c28841bb280'; W='0xfe83299a9928ce7449455fc4b3685ce7b934e088'
p('paid owner',lambda:(ad(call(o,P,'owner()')),kind(o,W),ad(call(o,P,'pendingAttester()'))))
p('paid propose',lambda:short(test(o,P,[('proposeAttester(address)',[NEW])],W,(P,'pendingAttester()',[]))))
p('paid accept alone',lambda:short(test(o,P,[('acceptAttester()',[])],W,(P,'attester()',[]))))
K='0x6b5815467da09daa7dc83db21c9239d98bb487b5'; KO='0x144a98cb1cdbb23610501fe6108858d9b7d24934'
p('sw',lambda:(kind(o,KO),call(o,K,'totalOracles()')))
p('sw add',lambda:short(test(o,K,[('addOracle(address)',[NEW])],KO,(K,'isOracle(address)',[NEW]))))
L=es(module='logs',action='getLogs',address=K,fromBlock=0,toBlock=26438999,topic0='0x'+keccak.new(digest_bits=256,data=b'OracleAdded(address)').hexdigest(),page=1,offset=100)
ors=['0x'+x['topics'][1][-40:] for x in L if len(x['topics'])>1]; ors=[a for a in dict.fromkeys(ors) if int(call(o,K,'isOracle(address)',[a]),16)]
p('sw oracles',lambda:(len(ors),[kind(o,a) for a in ors]))
if ors: p('sw remove',lambda:short(test(o,K,[('removeOracle(address)',[ors[0]])],KO,(K,'isOracle(address)',[ors[0]]))))
M='0x6be91ff26ab62b45eaedd06254b051589aa20a38'
core=ad(call(o,M,'genArtCoreContract_Base()')) or ad(call(o,M,'genArt721CoreAddress()')); print('core',core)
for i in range(4):
    a=ad(call(o,core,'projectIdToArtistAddress(uint256)',[i])) if core else None
    p(f'mmm {i}',lambda:(a,call(o,M,'projectConfig(uint256)',[i])[-40:],a and kind(o,a),a and short(test(o,M,[('updateSystemAddress(uint256,address)',[i,NEW])],a,(M,'projectConfig(uint256)',[i])))))
U='0x64de91f5a373cd4c28de3600cb34c7c6ce410c85'; MI='0x29a199a49af8d657c110418c2b0d2f932b025de7'; PP='0xbe8e3e3618f7474f8cb1d074a26affef007e98fb'
fe=[ad(call(o,U,'slot(uint8)',[i])) for i in range(256)]; fe=[x for x in fe if x]; print('feeds',len(fe))
f0=[x for x in fe if int(call(o,MI,'_ORCL_(address)',[x]),16)==1][0]
new=f0[:4]+'99'*19
p('mkr',lambda:[(a,err(b) if not a else b.hex()[-4:]) for a,b in multi(o,PP,[(U,cd('drop(address[])',[[f0]])),(U,cd('lift(address[])',[[new]])),(MI,cd('drop(address[])',[[f0]])),(MI,cd('lift(address[])',[[new]])),(MI,cd('_ORCL_(address)',[f0])),(MI,cd('_ORCL_(address)',[new]))])])
p('mkr stranger',lambda:[(a,err(b)) for a,b in multi(o,ST,[(U,cd('drop(address[])',[[f0]]))])])
p('ward',lambda:(kind(o,PP),ad(call(o,PP,'owner()'))))
G='0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'; R_=ad(call(o,G,'ttgRegistrar()')); print('ttg',R_,[ (x,ad(call(o,R_,x))) for x in ('standardGovernor()','emergencyGovernor()','powerToken()')])
