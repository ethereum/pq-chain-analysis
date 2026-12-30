from sim import *
import gen1 as g1
CH.clear()
A='0xa341190e685b5cf170317443774c8f3c94ed45ba'; SI=g1.SI; at=26699967
IN=g1.IN; c=g1.c; D=list(g1.D)
def batch(cert,frm=A): return dict(**{'from':frm},to=SI,data='0x'+(IN[:4]+encode(['uint256','bytes','uint256','address','uint256','uint256'],[D[0],cert,*D[2:]])).hex())
rec('g-real',batch(c),at=at)
fd=kk(b'data nobody else holds'); q=0x73eda753299d7d483339d80809a1d80553bda402fffe5bfeffffffff00000001
sk=int.from_bytes(kk(b'test committee key'),'big')%q
msg=fd+c[65:74]
hm=g1.H(msg); sigE=bytes.fromhex(g1.pc('c',hm+w(sk))[2:]); pkE=bytes.fromhex(g1.pc('e',g1.G2+w(sk))[2:]); s96=sigE[16:64]+sigE[80:128]
cf=c[:33]+fd+c[65:82]+s96
rec('g-forged',batch(cf),at=at); rec('g-noks',batch(c[:1]+kk(b'x')+c[33:]),at=at); rec('g-other',batch(cf,T),at=at)
pkr=g1.enc(g1.PK,(1,0,3,2)); F='0x'+'0'*38+'0f'
rec('v-real',dict(to=F,data='0x'+g1.pair(g1.sig,g1.msg,pkr).hex())); rec('v-test',dict(to=F,data='0x'+g1.pair(s96,msg,pkE).hex())); rec('v-wrong',dict(to=F,data='0x'+g1.pair(s96,msg,pkr).hex()))
own=call(g1.RU,'owner()',[],['address']); inv='0x'+(k('invalidateKeysetHash(bytes32)')[:4]+c[1:33]).hex()
rec('g-inv',{'from':own,'to':SI,'data':inv}); rec('g-inv-other',{'from':T,'to':SI,'data':inv})
ks=b'new'; rec('g-set',{'from':own,'to':SI,'data':'0x'+(k('setValidKeyset(bytes)')[:4]+encode(['bytes'],[ks])).hex()})
# MCM
MC='0x177a2884d8d3f78d9b4c758a7ea7f86d42920c2d'; TL='0x9a709b7b69ea42d5eeb1cebc48674c69e1569ec6'; LK='0x514910771af9ca656af840dff83e8264ecf986ca'
r=rpc('eth_call',[{'to':MC,'data':'0x'+k('getConfig()')[:4].hex()},B]); cfg=decode(['((address,uint8,uint8)[],uint8[32],uint8[32])'],bytes.fromhex(r[2:]))[0]; a0=cfg[0][0][0]
print('quorums',cfg[1][:8],'parents',cfg[2][:8])
for sl in range(0,6):
    v=rpc('eth_getStorageAt',[MC,'0x'+mpa(a0,w(sl)).hex(),B])
    if int(v,16): print('signers slot',sl,v,cfg[0][0]); SS=sl; break
bal=call(LK,'balanceOf(address)',[TL],['uint256']); oc=call(MC,'getOpCount()',[],['uint40'])
pay='0x'+(k('bypasserExecuteBatch((address,uint256,bytes)[])')[:4]+encode(['(address,uint256,bytes)[]'],[[(LK,0,k('transfer(address,uint256)')[:4]+encode(['address','uint256'],[T,bal]))]])).hex()
MDS=k('MANY_CHAIN_MULTI_SIG_DOMAIN_SEPARATOR_METADATA'); ODS=k('MANY_CHAIN_MULTI_SIG_DOMAIN_SEPARATOR_OP')
md=(1,MC,oc,oc+1,True); lm=kk(encode(['bytes32','(uint256,address,uint40,uint40,bool)'],[MDS,md]))
op=(1,MC,oc,TL,0,bytes.fromhex(pay[2:])); lo=kk(encode(['bytes32','(uint256,address,uint40,address,uint256,bytes)'],[ODS,op]))
root=kk(min(lm,lo)+max(lm,lo)); vu=2000000000
dg2=kk(b'\x19Ethereum Signed Message:\n32'+kk(encode(['bytes32','uint32'],[root,vu])))
sgs=[Account.unsafe_sign_hash(dg2,a.key) for a in AC]
def sr(n): return '0x'+(k('setRoot(bytes32,uint32,(uint256,address,uint40,uint40,bool),bytes32[],(uint8,bytes32,bytes32)[])')[:4]+encode(['bytes32','uint32','(uint256,address,uint40,uint40,bool)','bytes32[]','(uint8,bytes32,bytes32)[]'],[root,vu,md,[lo],[(s.v,w(s.r),w(s.s)) for s in sgs[:n]]])).hex()
GR=[2,2,4,5]
def ov2(n): return {MC:{'stateDiff':{'0x'+mpa(AC[i].address,w(SS)).hex():'0x'+w(int(AC[i].address,16)|(i<<160)|(GR[i]<<168)).hex() for i in range(n)}}}
rec('m4',{'from':T,'to':MC,'data':sr(4)},ov2(4)); rec('m3',{'from':T,'to':MC,'data':sr(3)},ov2(3)); rec('m0',{'from':T,'to':MC,'data':sr(4)})
rec('m-bypass',{'from':MC,'to':TL,'data':pay}); rec('m-bypass-other',{'from':T,'to':TL,'data':pay})
# both steps in one call: stub at T calls setRoot, execute, then returns LINK balance of T
ex='0x'+(k('execute((uint256,address,uint40,address,uint256,bytes),bytes32[])')[:4]+encode(['(uint256,address,uint40,address,uint256,bytes)','bytes32[]'],[op,[lm]])).hex()
def push(b): return bytes([0x5f+len(b)])+b
def blk(tgt,data):
    d=bytes.fromhex(data[2:]); o=b''
    for i in range(0,len(d),32): o+=push(d[i:i+32].ljust(32,b'\0'))+push(i.to_bytes(3,'big'))+b'\x52'
    return o+b'\x5f\x5f'+push(len(d).to_bytes(3,'big'))+b'\x5f\x5f'+push(bytes.fromhex(tgt[2:]))+b'\x5a\xf1'
bo='0x'+(k('balanceOf(address)')[:4]+encode(['address'],[T])).hex()
code=blk(MC,sr(4))+b'\x50'+blk(MC,ex)+b'\x50'
d=bytes.fromhex(bo[2:]).ljust(64,b'\0'); code+=push(d[:32])+b'\x5f\x52'+push(d[32:])+push(b'\x20')+b'\x52'+push(b'\x20')+b'\x5f'+push(b'\x24')+b'\x5f\x5f'+push(bytes.fromhex(LK[2:]))+b'\x5a\xf1\x50'+push(b'\x20')+b'\x5f\xf3'
S2='0x2222222222222222222222222222222222222222'
o=ov2(4); o[S2]={'code':'0x'+code.hex()}; rr=rec('m-both',{'to':S2,'data':'0x00000000'},o); print('LINK moved',int(rr,16)/1e18 if isinstance(rr,str) else rr, bal/1e18, 'bal T before',call(LK,'balanceOf(address)',[T],['uint256']))
o3={S2:{'code':'0x'+code.hex()}}; rec('m-both-nokey',{'to':S2,'data':'0x00000000'},o3)
json.dump(CH,open('sim2.json','w'))
