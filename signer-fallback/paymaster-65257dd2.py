exec(open('/tmp/w14/yr.py').read().split("R='0xb3bd")[0])
P='0x65257dd2242b980d7529b1394d1e7997f284dbe5';K='0x706431177041c87beb1c25fa29b92057cb3c7089';OT='0x'+'77'*20
YES='0x631626ba7e60e01b5f5260205ff3';NO='0x5f5f5260205ff3'
T0='(address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes)';f=f'validatePaymasterUserOp({T0},bytes32,uint256)'
from eth_abi import encode as en
for w in(K,OT):
  sg=b'\x22'*65+b'\0'*12+bytes.fromhex(w[2:])+b'\2'
  pd=bytes.fromhex(P[2:])+en(['uint48','uint48','bytes'],[2**47,1,sg]);d=cd(f,[T0,'bytes32','uint256'],[('0x'+'12'*20,0,b'',b'',0,0,0,0,0,pd,b''),b'\x33'*32,0])
  for nm,ov in(('says yes',{w:{'code':YES}}),('says no',{w:{'code':NO}}),('no code',{})):
    r,e=call(P,d,ov,'0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789');print('relayer' if w==K else 'other',nm,r and [r[2+i:66+i] for i in range(0,len(r)-2,64)],str(e)[:90],flush=True)
    if w==K and r and nm=='says yes': open('/tmp/w14/pmcall.txt','w').write(d+'\n'+r)
