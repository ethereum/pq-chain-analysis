from sim2 import *
import re
from r11lib import push,blk
CH.clear()
S='0x431871229103b780868f8c6bb820cd16ecf942bc'; X='0x81d40f21f12a8f0e3252bccb954d722d4c464b64'; EU='0x1abaea1f7c830bd89acc67ec4af516284b1bc33c'; ST='0x2222222222222222222222222222222222222222'
T1=T[2:]
body='8b99e90a00000000000000026ca9e29fa53becc29becaf4a90b9ca7a995ad4d2234880da13ca38c657fb241c00000000000000000000000000000000000000000000000000000004957daa8c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000014000000004611cacfc562c882efb01bdda1e5326440c07ce2bca3039a18c0d2f2f84ba8a028c67290bc045afa'
def raw(am,n):
    b=bytes.fromhex(body.replace('00000000000000000000000000000000000000000000000000000004957daa8c',w(am).hex()).replace('bca3039a18c0d2f2f84ba8a028c67290bc045afa',T1))
    u=lambda x:x.to_bytes(4,'big'); a=lambda x:bytes.fromhex(x[2:]).rjust(32,b'\0')
    return u(1)+u(26)+u(0)+kk(b'forged nonce %d'%n)+a(S)+a(S)+w(0)+u(2000)+u(2000)+b
A2=AC[:2]  # sorted ascending
def rm(am,n,keys=2):
    m=raw(am,n); dg=kk(m); att=b''.join(Account.unsafe_sign_hash(dg,a.key).signature for a in A2[:keys]); return k('receiveMessage(bytes,bytes)')[:4]+encode(['bytes','bytes'],[m,att])
b5=int.from_bytes(kk(w(5)),'big'); OV={X:{'stateDiff':{**{'0x'+w(b5+i).hex():'0x'+A2[i].address[2:].lower().rjust(64,'0') for i in(0,1)},**{'0x'+mpa(a.address,w(6)).hex():'0x'+w(i+1).hex() for i,a in enumerate(A2)}}}}
def many(ams,tok=EU,pre=b''):
    c=pre+b''.join(blk(X,rm(a,i))+b'\x50' for i,a in enumerate(ams)); d=(k('balanceOf(address)')[:4]+encode(['address'],[T])).ljust(64,b'\0')
    return '0x'+(c+push(d[:32])+b'\x5f\x52'+push(d[32:])+push(b'\x20')+b'\x52'+push(b'\x20')+b'\x5f'+push(b'\x24')+b'\x5f\x5f'+push(bytes.fromhex(tok[2:]))+b'\x5a\xf1\x50'+push(b'\x20')+b'\x5f\xf3').hex()
if __name__=='__main__':
    print('@@@'); print('attester',call(X,'signatureThreshold()',[],['uint256']),call(X,'getNumEnabledAttesters()',[],['uint256']))
    tx=lambda d:{'from':T,'to':X,'data':'0x'+d.hex()}
    rec('eu-two',tx(rm(800000*10**6,0)),OV); rec('eu-one',tx(rm(800000*10**6,0,1)),OV); rec('eu-none',tx(rm(800000*10**6,0)))
    for a in(862068,862069,900000,4310000): rec('t%d'%a,tx(rm(a*10**6,0)),OV)
    def bal(ams,o={},pre=b'',at=ST): 
        r=rpc('eth_call',[{'to':at,'data':'0x00000000','gas':hex(30000000)},B,{**OV,at:{'code':many(ams,pre=pre)},**o}]); return int(r,16)/1e6 if isinstance(r,str) else r
    print('5x800k',bal([8*10**11]*5),'6x',bal([8*10**11]*6),'4.31M in 6',bal([8*10**11]*5+[310*10**9]))
    TID=bytes.fromhex(body[24:88]); print(TID.hex())
    P=call(S,'pauser()',[],['address']); O=call(S,'operator()',[],['address']); W_=call(S,'owner()',[],['address'])
    c1=k('pauseTokens(bytes32[])')[:4]+encode(['bytes32[]'],[[TID]]); c2=k('removeTrustedDomain(uint32)')[:4]+encode(['uint32'],[26]); c3=k('pause()')[:4]; c5=k('systemPause()')[:4]; c4=k('setRateLimits(bytes32[],uint256[])')[:4]+encode(['bytes32[]','uint256[]'],[[TID],[0]])
    for n,w_,c in(('pauseTokens',P,c1),('removeDomain',O,c2),('pause',P,c3),('systemPause',P,c5),('rate0',O,c4)):
        rec('eu-'+n,{'from':w_,'to':S,'data':'0x'+c.hex()}); print(n,'then forged:',bal([8*10**11],pre=blk(S,c)+b'\x50',at=w_))
    MM='0x02398771fd1db790ef2b656ca3bcb3075f27a72c'; TM='0x8c27579e24f9f19d96724e19fc059dacd1469e10'
    im='0x0931dc7af6d6b113c93016a59f3016e3405848cd'
    rec('eu-upgrade',{'from':W_,'to':S,'data':'0x'+(k('upgradeToAndCall(address,bytes)')[:4]+encode(['address','bytes'],[im,b''])).hex()}); rec('eu-upgrade-other',{'from':T,'to':S,'data':'0x'+(k('upgradeToAndCall(address,bytes)')[:4]+encode(['address','bytes'],[im,b''])).hex()})
    json.dump(CH,open('sim6.json','w'))
