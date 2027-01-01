from axlib import *
import axlib as AXL
from axlib import *
import yaml
AXL.T=ST  # the forged mint goes to the calling contract, which then sends the units home
t='0x516d31321928700c6b4fb0db0c8c6bc5d6799787';tid=bytes.fromhex('91e104d86483f05635e0dbb3a9016677e00a7504572ea1890ca478eb8750bcfe')
cap=49147488319131629; am=cap
dest=b'GDSTRSHXHGJ7ZIVRBXEYE5Q74XUVCUSEKEBR7UCHEUUEK72N7I7KJ6JH'
send=(IT,k('interchainTransfer(bytes32,string,bytes,uint256,bytes,uint256)')[:4]+encode(['bytes32','string','bytes','uint256','bytes','uint256'],[tid,'stellar',dest,am,b'',0]))
def bal(off): # balanceOf(this) -> mem[off]
    q=(k('balanceOf(address)')[:4]+encode(['address'],[ST])).ljust(64,b'\0')
    return push(q[:32])+b'\x61\x02\x00\x52'+push(q[32:])+b'\x61\x02\x20\x52'+push(b'\x20')+push(off)+push(b'\x24')+b'\x61\x02\x00'+b'\x5f'+push(bytes.fromhex(t[2:]))+b'\x5a\xf1\x50'
def tx(n,ov,snd=True):
    c=b''.join(blk(p,y)+b'\x50' for p,y in AXL.route(tid,am,n))
    c+=bal(b'\x10\x00')
    c+=(blk(*send) if snd else push(b'\0'))+b'\x61\x10\x40\x52'
    c+=bal(b'\x10\x20')
    c+=b'\x60\x60\x61\x10\x00\xf3'
    z=dict(call=ST,data='0x00000000',override={ST:{'code':hx(c)},**ov});z['from']=T
    z['is']=rpc('eth_call',[{'from':T,'to':ST,'data':'0x00000000'},B,z['override']]);return z
for n,ov in((3,OVA),(2,OVA),(3,{})):
    z=tx(n,ov);h=z['is'][2:];print(n,bool(ov),[int(h[i:i+64],16) for i in(0,64,128)],len(z['override'][ST]['code'])//2)
g=tx(3,OVA);b=tx(2,OVA);yaml.safe_dump([g,b],open('shxhome.yaml','w'),sort_keys=False)
