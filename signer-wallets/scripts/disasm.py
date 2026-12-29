import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from node import *
b=bytes.fromhex(rpc('eth_getCode',[sys.argv[1],hex(26732540)])[2:]);lo,hi=int(sys.argv[2],16),int(sys.argv[3],16)
N={0:'STOP',1:'ADD',2:'MUL',3:'SUB',4:'DIV',0x10:'LT',0x11:'GT',0x14:'EQ',0x15:'ISZERO',0x16:'AND',0x17:'OR',0x18:'XOR',0x19:'NOT',0x1a:'BYTE',0x1b:'SHL',0x1c:'SHR',0x20:'SHA3',0x30:'ADDRESS',0x33:'CALLER',0x34:'CALLVALUE',0x35:'CDLOAD',0x36:'CDSIZE',0x37:'CDCOPY',0x39:'CODECOPY',0x3d:'RDSIZE',0x3e:'RDCOPY',0x46:'CHAINID',0x50:'POP',0x51:'MLOAD',0x52:'MSTORE',0x54:'SLOAD',0x55:'SSTORE',0x56:'JUMP',0x57:'JUMPI',0x5a:'GAS',0x5b:'JUMPDEST',0x5f:'PUSH0',0xf3:'RETURN',0xfa:'STATICCALL',0xfd:'REVERT',0xf1:'CALL'}
i=lo;out=[]
while i<hi:
    o=b[i]
    if 0x60<=o<=0x7f:n=o-0x5f;out.append(f'{i:x}:{b[i+1:i+1+n].hex()}');i+=n+1;continue
    out.append(('\n%x:'%i if o==0x5b else '')+(N.get(o) or (f'DUP{o-0x7f}' if 0x80<=o<0x90 else f'SWAP{o-0x8f}' if 0x90<=o<0xa0 else hex(o))));i+=1
print(' '.join(out))
