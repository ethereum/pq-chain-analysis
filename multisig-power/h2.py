from run2 import *
f=full; Z=b'\0'*32; L=f('d19d4b5d'); TL=f('d6b95c96'); PA=f('f5058616'); up_=bytes.fromhex(ad(L,IM[L],s='99a88ec4')[2:]); S='(address,uint256,bytes,bytes32,bytes32,uint256)'
dec=lambda h:bytes.fromhex(h[136:] if len(h)%2==0 else h[136:-1])
D=json.load(open(O+'facts.json'))['delay']; print(D[TL], json.load(open(O+'facts.json'))['delay'].get(f('f5df3d27')))
def raw(frm,cs):
    from eth_abi import decode
    d=sel('aggregate3((address,bool,bytes)[])')+encode(['(address,bool,bytes)[]'],[[(t,True,c) for t,c in cs]])
    x=rpc('eth_call',[{'from':ST,'to':frm,'data':'0x'+d.hex()},B,{frm:{'code':MC}}]); return [(o,r[-100:] if not o else r[:40]) for o,r in decode(['(bool,bytes)[]'],bytes.fromhex(x['result'][2:]))[0]]
print(raw(f('b8f5524d'),[(TL,cd('schedule'+S,PA,0,up_,Z,Z,0))]))
print(raw(f('b8f5524d'),[(TL,cd('schedule'+S,PA,0,up_,Z,b'\1'*32,1)),(TL,cd('execute(address,uint256,bytes,bytes32,bytes32)',PA,0,up_,Z,b'\1'*32))]))
print(raw(f('7e10a625'),[(f('f5df3d27'),cd('schedule'+S,f('bc10f2e8'),0,b'\0'*4,Z,Z,86400*30))]))
