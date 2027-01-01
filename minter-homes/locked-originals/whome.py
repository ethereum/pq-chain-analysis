from axlib import *
import yaml
CORE='0x98f3c9e6e3face36baad05fe09d375ef1464288b';W_T='0xb0ffa8000886e57f86dd5264b9582b2ad87b2b91';MAN='0xc072b1aef336edde59a049699ef4e8fa9d594a48';TRX='0xdb55492d7190d1bae8acbe03911c4e3e7426870c'
KS=[Account.from_key(1000+i if False else (1000+i).to_bytes(32,'big')) for i in range(19)]
base=int.from_bytes(kk(encode(['uint256','uint256'],[8,2])),'big');ar=int.from_bytes(kk(base.to_bytes(32,'big')),'big')
OV={CORE:{'stateDiff':{'0x'+(ar+i).to_bytes(32,'big').hex():'0x'+x.address[2:].lower().rjust(64,'0') for i,x in enumerate(KS)}}}
r=mm([(TRX,'getWormholePeer(uint16)',(1,)),(MAN,'getPeer(uint16)',(1,))]);em=dc(r[0],'bytes32');pm=r[1][:32]
AM6=3900000*10**6;u=lambda n,b:n.to_bytes(b,'big');me=bytes.fromhex(ST[2:]).rjust(32,b'\0')
ntt=bytes.fromhex('994E5454')+u(6,1)+u(AM6,8)+u(1,32)+me+u(2,2)
m=u(77,32)+u(66,32)+u(len(ntt),2)+ntt
p=bytes.fromhex('9945FF10')+pm+bytes.fromhex(MAN[2:]).rjust(32,b'\0')+u(len(m),2)+m+u(0,2)
body=u(1,4)+u(7,4)+u(1,2)+em+u(987654321,8)+u(1,1)+p;h=kk(kk(body))
def vaa(n):
    s=b''
    for i in range(n):
        g=Account.unsafe_sign_hash(h,KS[i].key).signature;s+=u(i,1)+g[:64]+u(g[64]-27,1)
    return u(1,1)+u(8,4)+u(n,1)+s+body
am=AM6*10**12
def bal(off):
    q=(k('balanceOf(address)')[:4]+encode(['address'],[ST])).ljust(64,b'\0')
    return push(q[:32])+b'\x61\x02\x00\x52'+push(q[32:])+b'\x61\x02\x20\x52'+push(b'\x20')+push(off)+push(b'\x24')+b'\x61\x02\x00'+b'\x5f'+push(bytes.fromhex(W_T[2:]))+b'\x5a\xf1\x50'
def tx(n,ov):
    c=blk(TRX,k('receiveMessage(bytes)')[:4]+encode(['bytes'],[vaa(n)]))+b'\x50'+bal(b'\x10\x00')
    c+=blk(W_T,k('approve(address,uint256)')[:4]+encode(['address','uint256'],[MAN,am]))+b'\x50'
    c+=blk(MAN,k('transfer(uint256,uint16,bytes32,bytes32,bool,bytes)')[:4]+encode(['uint256','uint16','bytes32','bytes32','bool','bytes'],[am,1,u(0xA77AC,32),u(0xA77AC,32),False,bytes.fromhex('01000101')]))+b'\x61\x10\x40\x52'
    c+=bal(b'\x10\x20')+b'\x60\x60\x61\x10\x00\xf3'
    z=dict(call=ST,data='0x00000000',override={ST:{'code':hx(c)},**ov});z['from']=T
    z['is']=rpc('eth_call',[{'from':T,'to':ST,'data':'0x00000000'},B,z['override']]);return z
for n,ov in((13,OV),(12,OV),(13,{})):
    z=tx(n,ov);x=z['is'][2:];print(n,bool(ov),[int(x[i:i+64],16) for i in(0,64,128)],len(z['override'][ST]['code'])//2)
yaml.safe_dump([tx(13,OV),tx(12,OV)],open('whome.yaml','w'),sort_keys=False)
