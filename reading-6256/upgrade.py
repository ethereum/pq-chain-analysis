exec(open('/home/user/workspace/repo/.amp/in/orb-backup/d6249/sui.py').read().split("t=open('/home")[0])
cfg='0x72246ae097e1380f8474df16b6044e8cbd68170b'
print(call(cfg,'tokenAddressOf(uint8)',['uint8'],[1]))
for i in range(0,10):
    r=call(cfg,'tokenAddressOf(uint8)',['uint8'],[i]); 
    if isinstance(r,str) and int(r,16):
        a='0x'+r[-40:]; print(i,a,call(a,'balanceOf(address)',['address'],[V],['uint256']))
# upgrade with a test key given 5,001 stake: does the fix path work?
print('--tokens')
for i in range(0,14):
    r=call(cfg,'tokenAddressOf(uint64)',['uint64'],[i]); 
    if isinstance(r,str) and int(r,16):
        a='0x'+r[-40:]; b=call(a,'balanceOf(address)',['address'],[V],['uint256']); print(i,a,b)
print('--upgrade')
from eth_account import Account
import json as J
k=Account.from_key(keccak(text='test member 1')); slotmap=None
def msg(ty,nonce,chain,payload): return b'SUI_BRIDGE_MESSAGE'+bytes([ty,1])+nonce.to_bytes(8,'big')+bytes([chain])+payload
def up(target,impl,stake):
    p=encode(['address','address','bytes'],[target,impl,b'']); m=(5,1,0,10,p); h=keccak(msg(5,0,10,p)); s=bytes(Account.unsafe_sign_hash(h,k.key).signature)
    d='0x'+(keccak(text='upgradeWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))')[:4]+encode(['bytes[]','(uint8,uint8,uint64,uint8,bytes)'],[[s],m])).hex()
    ov={}
    if stake:
        for sl in range(45,60):
            sk='0x'+keccak(encode(['address','uint256'],[k.address,sl])).hex(); r=rpc('eth_call',[{'to':C,'data':'0x'+(keccak(text='committeeStake(address)')[:4]+encode(['address'],[k.address])).hex()},B,{C:{'stateDiff':{sk:'0x%064x'%stake}}}])
            if isinstance(r,str) and int(r,16)==stake: ov={C:{'stateDiff':{sk:'0x%064x'%stake}}}; break
    r=rpc('eth_call',[{'to':target,'from':'0x'+'99'*20,'data':d},B]+([ov] if ov else [])); return r if isinstance(r,str) else r.get('message'),d,ov
for n,t,i in(('bridge',BR,'0x59665fea2aaaab35b7afddbb5753770d618f34fa'),('committee',C,'0x1757944e10325e8f44e8cff4974dcc3857411b37')):
    for st in(5001,5000,0): r=up(t,i,st); print(n,st,r[0]); 
    r=up(t,i,5001); J.dump(r[1:],open(f'/tmp/up_{n}.json','w'))
