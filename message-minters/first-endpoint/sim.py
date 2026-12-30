from q1 import *
from eth_account import Account
kk=lambda b: keccak.new(digest_bits=256,data=b).digest()
T='0x1111111111111111111111111111111111111111'; w=lambda a:a.to_bytes(32,'big')
mpa=lambda a,s: kk(encode(['address','bytes32'],[a,s]))
AC=sorted([Account.from_key(kk(b'uncarded test key %d'%i)) for i in range(4)],key=lambda a:int(a.address,16))
CH={}
def rec(n,tx,ov=None,at=None):
    r=rpc('eth_call',[tx,hex(at or 26700000)]+([ov] if ov else [])); CH[n]=dict(call=tx['to'],data=tx['data'],**({'from':tx['from']} if 'from' in tx else {}),**({'at':at} if at else {}),**({'override':ov} if ov else {}),res=r if isinstance(r,str) else {'rev':r.get('error',{}).get('data',r.get('error',{}).get('message'))}); print(n,str(CH[n]['res'])[:200]); return r
R='0x8292bb45bf1ee4d140127049757c2e0ff06317ed'; MS='0x97e9d0b0bcbe86e1e230b0ffd3a5f1f9b8428591'
mint=k('mint(address,uint256)')[:4]+encode(['address','uint256'],[T,10**27])
no=call(MS,'nonce()',[],['uint256']); h=lambda s:bytes.fromhex(s)
dom=kk(encode(['bytes32','bytes32','bytes32','uint256','address','bytes32'],[h('d87cd6ef79d4e2b95e15ce8abf732db51ec771f1ca2edccf22a46c729ac56472'),h('a2743967920baf970a18574423a5e903484167f01ff6c1b931ebc9e87d7792b9'),h('c89efdaa54c0f20c7adf612882df0950f5a951637e0307cdcb4c672f298b8bc6'),1,MS,h('55c2a1c584c6a7013cb797a4622f427c630274bf9e8d9ec26ab9015ddaabcb33')]))
dg=kk(b'\x19\x01'+dom+kk(encode(['bytes32','address','bytes32','uint256','address','uint256'],[h('b8dc02dde922989f2f9c331431088d8b7e24696ed816c001c5b82192a1c91a8f'),R,kk(mint),no,T,500000])))
sg=[Account.unsafe_sign_hash(dg,a.key) for a in AC]
def ex(n): 
    s=sg[:n]; return '0x'+(k('execute(uint8[],bytes32[],bytes32[],address,address,uint256,bytes)')[:4]+encode(['uint8[]','bytes32[]','bytes32[]','address','address','uint256','bytes'],[[x.v for x in s],[w(x.r) for x in s],[w(x.s) for x in s],T,R,500000,mint])).hex()
def ovs(n): 
    d={}
    for a in AC[:n]:
        for sl in (3,4): d['0x'+mpa(a.address,w(sl)).hex()]='0x'+w(1).hex()
    return {MS:{'stateDiff':d}}
if __name__=='__main__':
    for sl in range(2,7):
        s0='0x08bf6b47a0c266d36f5beb6c4d5c9447510a3519'; print('slot',sl,rpc('eth_getStorageAt',[MS,'0x'+mpa(s0,w(sl)).hex(),B])[-2:],end=' ')
    print()
    rec('rl2',{'from':T,'to':MS,'data':ex(2)},ovs(2)); rec('rl1',{'from':T,'to':MS,'data':ex(1)},ovs(2)); rec('rl0',{'from':T,'to':MS,'data':ex(2)})
    MR=k('MINTER_ROLE'); g=lambda r,a:'0x'+(k('grantRole(bytes32,address)')[:4]+encode(['bytes32','address'],[r,a])).hex(); rv=lambda r,a:'0x'+(k('revokeRole(bytes32,address)')[:4]+encode(['bytes32','address'],[r,a])).hex()
    # RLUSD minter role hash from event prefix f0887b
    for nm in('MINTER_ROLE','MINTER','MINT_ROLE','ROLE_MINTER'): print(nm,k(nm).hex()[:6],end=' ')
    PM='0x3a4f41dac6000a59b79669b9356b5eb71bf4cc59'; AS='0x1e482b60bf19cb1cc859389e0ea3ded153f16bd7'; KY='0x6cbf64be2af1faf2041c34c877eea7dc2c135dd9'; US='0xfa2b947eec368f42195f24f36d2af29f7c24cec2'
    rec('pm-revoke',{'from':AS,'to':PM,'data':rv(MR,KY)}); rec('usdf-revoke',{'from':AS,'to':US,'data':rv(MR,PM)}); rec('usdf-grant',{'from':AS,'to':US,'data':g(MR,T)})
    a=AC[0].address; amt=10**27; ty=k('PreCollateralizedMint(bytes32 collateralRef,address recipient,uint256 amount,uint256 nonce,uint256 expiry)')
    dm=kk(encode(['bytes32','bytes32','bytes32','uint256','address'],[k('EIP712Domain(string name,string version,uint256 chainId,address verifyingContract)'),k('USDf Pre-Collateralized Minter'),k('1'),1,PM]))
    pp=(k('test'),T,amt,99999999999,2**40); hh=kk(b'\x19\x01'+dm+kk(encode(['bytes32','bytes32','address','uint256','uint256','uint256'],[ty,*pp]))); s=Account.unsafe_sign_hash(hh,AC[0].key)
    d='0x'+(k('preCollateralizedMint((bytes32,address,uint256,uint256,uint256),bytes)')[:4]+encode(['(bytes32,address,uint256,uint256,uint256)','bytes'],[pp,s.signature])).hex()
    st={PM:{'stateDiff':{'0x'+mpa(a,kk(MR+w(0))).hex():'0x'+w(1).hex()}}}
    rec('uf1',{'from':T,'to':PM,'data':d},st); rec('uf0',{'from':T,'to':PM,'data':d})
    json.dump(CH,open('sim1.json','w'))
