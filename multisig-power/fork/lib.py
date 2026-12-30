import sys; sys.path.insert(0,'../d6482'); sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/d6482')
from fk import *
ATT='0x00000000000000000000000000000000000a77ac'; BLK=26740000
OW=lambda f,s:['0x'+x for x in __import__('re').findall('0{24}([0-9a-f]{40})',f.sc(s,'getOwners()')[2+128:])]
Z='0x'+'0'*40
def exe(f,safe,to,data,keys,extra=b''):
    n=int(f.sc(safe,'nonce()'),16); d=bytes.fromhex(data[2:])
    h=f.sc(safe,'getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',(to,0,d,0,0,0,0,Z,Z,n)); hb=bytes.fromhex(h[2:])
    for k in keys:
        r=f.tx(k,safe,cd('approveHash(bytes32)',(hb,))); assert r.get('ok'),r
    sg=b''.join(bytes(12)+bytes.fromhex(k[2:])+bytes(32)+b'\1' for k in sorted(keys,key=lambda x:int(x,16)))+extra
    return f.tx('0x'+'22'*20,safe,cd('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)',(to,0,d,0,0,0,0,Z,Z,sg)),gas=15000000)
def why(r):
    x=str(r.get('why') or r); import re; m=re.search(r'GS\d+',x); return m[0] if m else x[:200]
def missing(f,safe,to,data,ow,t):
    sn=f.rpc('evm_snapshot',[]); r=exe(f,safe,to,data,ow[:t-1]); a='paid?' if r['ok'] else why(r); f.rpc('evm_revert',[sn])
    # the last signature by a key that is not an owner
    sn=f.rpc('evm_snapshot',[]); A=max((Account.from_key(bytes([i])*32) for i in range(1,60)),key=lambda q:int(q.address,16)); n=int(f.sc(safe,'nonce()'),16); d=bytes.fromhex(data[2:]); h=f.sc(safe,'getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',(to,0,d,0,0,0,0,Z,Z,n)); s=A.unsafe_sign_hash(bytes.fromhex(h[2:])) if hasattr(A,'unsafe_sign_hash') else A.signHash(bytes.fromhex(h[2:]))
    ks=[o for o in ow if int(o,16)<int(A.address,16)][:t-1]
    b='not tried'
    if len(ks)==t-1: r=exe(f,safe,to,data,ks,w(s.r)+w(s.s)+bytes([s.v])); b='paid?' if r['ok'] else why(r)
    f.rpc('evm_revert',[sn]); return a,b
bal=lambda f,t,a:int(f.sc(t,'balanceOf(address)',(a,)),16)
