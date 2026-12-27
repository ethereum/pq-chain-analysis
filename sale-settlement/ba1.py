import sys; sys.path.insert(0,'.')
from role import rpc
from eth_utils import keccak as k
from eth_abi import encode
A='0xba14e91804ae0407f8010ac9a58e3138340e2d7b'; B=0x8f5347fbd5236ebfa53d59e03d9725b9b6dc4236b6416fe74c62beecac8f6800
N=hex(26718400)
g=lambda s:rpc('eth_getStorageAt',[A,hex(s),N])
for i in list(range(0,3))+list(range(8,22)):
    v=g(B+i)
    if int(v,16): print(hex(B+i)[-4:],v)
for key in ('6434e57e8d12b92bb4d0b1efb3274748b75196ea','afde2490236bc64950def5472296aa0d9758db0d','19993b3cf15c1055063468eb932f5e335a7526ea'):
    s=int.from_bytes(k(bytes(12)+bytes.fromhex(key)+(B+3).to_bytes(32,'big')),'big'); print(key,hex(s))
    for i in range(16):
        v=g(s+i)
        if int(v,16): print(' ',i,v)
hdr=lambda nonce,src,snd,dst,rcv: b'\x01'+nonce.to_bytes(8,'big')+src.to_bytes(4,'big')+snd.rjust(32,b'\0')+dst.to_bytes(4,'big')+rcv.rjust(32,b'\0')
if __name__=='__main__':
    H=hdr(7,30184,b'\x11'*20,30101,b'\x22'*20); P=bytes.fromhex(A[2:]).rjust(32,b'\0')+(123456).to_bytes(8,'big')
    try:
        r=rpc('eth_call',[{'to':'0x2853d8ddabf1d172104447942448c6a23762bb43','data':'0x54be1ad6'+encode(['bytes','bytes','address','uint32'],[H,P,A,30101]).hex()},N])
        for i in range(9): print(i,r[2+64*i:66+64*i])
    except Exception as e: print(e)
