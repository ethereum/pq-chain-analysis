from run2 import *
Z=b'\0'*32; S3='0x33333333bd7045f1a601a1e289d7ab21036fb5ef'; U='0x056b269eb1f75477a8666ae8c7fe01b64dd55ecc'; PA='0x41c838664a9c64905537ff410333b9f5964cc596'; T1='0x3d3c41419ab401cd25055e8f9421d7d96d887885'; T2='0x1dccd4628d48a50c1a7adea3848bcc869f08f8c2'
for s in('0xe75235b8','0xa0e67e2b'): 
    x=rpc('eth_call',[{'to':S3,'data':s},B]).get('result'); print(x[:140] if x else x)
ow=['0x'+x[130+64*k+24:130+64*k+64] for k in range(int(x[66:130],16))]; print([(o[:10],len(rpc('eth_getCode',[o,B])['result'])) for o in ow])
SG='(address,uint256,bytes,bytes32,bytes32,uint256)'
def show(n,r): print(n,[(o,h[-90:] if not o else '') for o,h in r] if isinstance(r,list) else r,flush=True)
I_='0xd1f1c3f485063712873285bf4ef25ab068f13893'
print('PA',len(rpc('eth_getCode',[PA,B])['result']))
show('usd3 PA upgrade by timelock',multi(T1,[(PA,bytes.fromhex(ad(U,I_,s='99a88ec4')[2:])),(PA,bytes.fromhex('9623609d')+encode(['address','address','bytes'],[U,I_,b'']))]))
show('usd3 schedule 168h',multi(S3,[(T1,cd('schedule'+SG,PA,0,b'\1',Z,b'\2'*32,604800)),(T2,cd('schedule'+SG,U,0,b'\1',Z,b'\2'*32,86400))]))
X='0x19ebb35279a16207ec4ba82799cc64715065f7f6'; HA='0x4acd2c83616d42b87788ecef4039e7355dd23a39'
show('prime upgrade by 4acd2c83',multi(HA,[(X,cd('upgradeToAndCall(address,bytes)','0x881fe0e5e91c54fabbf0198a1bb2fc6e5747d4c5',b''))]))
print('hastra admin delay',rpc('eth_call',[{'to':HA,'data':'0xf27a0c92'},B]).get('result'))
