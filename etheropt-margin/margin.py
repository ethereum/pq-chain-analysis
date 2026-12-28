# Etheropt 0xa3d4d7df: is a user's margin freed without the stored signer? eth_call at block 26,438,999, nothing sent.
import os,json,urllib.request
from Crypto.Hash import keccak
from eth_abi import encode,decode
MC='0xca11bde05977b3631167028862be2a173976ca11'
def R(m,*p):
    q=urllib.request.Request(os.environ['ETH_RPC_URL'],json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=list(p))).encode(),{'content-type':'application/json'}); r=json.load(urllib.request.urlopen(q,timeout=60)); return r.get('result',r.get('error'))
k4=lambda s:keccak.new(digest_bits=256,data=s.encode()).digest()[:4]
from eth_keys import keys
import hashlib
A='0xa3d4d7df3988d48c48728787cb5910a8a4cc4d26'; B=hex(26438999); C=R('eth_getCode',MC,B); p=lambda x:(x%2**256).to_bytes(32,'big'); K=lambda b:keccak.new(digest_bits=256,data=b).digest()
kx=keys.PrivateKey(b'\x11'*32); X=kx.public_key.to_address(); ks=keys.PrivateKey(b'\x22'*32); SG=ks.public_key.to_address(); W=keys.PrivateKey(b'\x33'*32)
U='0x4444444444444444444444444444444444444444'
base=int(K(p(0)+p(0)).hex(),16); fact=bytes.fromhex(R('eth_getStorageAt',A,hex(base+4),B)[2:])
def agg(calls): return bytes.fromhex('174dea71')+encode(['(address,bool,uint256,bytes)[]'],[[(t,True,v,d) for t,v,d in calls]])
f=lambda s,ty,a: k4(s)+encode(ty,a)
E18=10**18
def order(size,match,oid):
    pr=E18; h=hashlib.sha256(p(0)+p(0)+p(pr)+p(size)+p(oid)+p(30000000)).digest(); g=kx.sign_msg_hash(h)
    return f('orderMatch(uint256,uint256,uint256,int256,uint256,uint256,address,uint8,bytes32,bytes32,int256)',['uint256']*3+['int256','uint256','uint256','address','uint8','bytes32','bytes32','int256'],[0,0,pr,size,oid,30000000,X,g.v+27,p(g.r),p(g.s),match])
def exp(k,acct):
    val=p(420*E18); h=K(fact+val); g=k.sign_msg_hash(h); return f('expire(uint256,uint256,uint8,bytes32,bytes32,bytes32)',['uint256','uint256','uint8','bytes32','bytes32','bytes32'],[acct,0,g.v+27,p(g.r),p(g.s),val])
gf=lambda a:(A,0,f('getFundsAndAvailable(address)',['address'],[a]))
def run(name,extra,key=None):
    ov={U:{'code':C,'balance':hex(100*E18)},X:{'code':C}}
    if key: ov[A]={'stateDiff':{hex(base+5):'0x'+'0'*24+key[2:]}}
    steps=[(A,10*E18,k4('addFunds()')),(X,10*E18,agg([(A,10*E18,k4('addFunds()'))])),gf(U),(A,0,order(E18,-E18,1)),gf(U)]+extra+[gf(U)]
    r=R('eth_call',{'from':U,'to':U,'value':hex(20*E18),'data':'0x'+agg(steps).hex(),'gas':hex(30000000)},B,ov)
    if not isinstance(r,str): print(name,r); return
    o=decode(['(bool,bytes)[]'],bytes.fromhex(r[2:]))[0]; print(name,[ [round(x/1e18,3) for x in decode(['int256','int256'],z[1])] if len(z[1])==64 else z[0] for z in o])
out=k4('withdrawFunds(uint256)')
run('locked, wrong key',[(A,0,exp(W,24))])
run('settled by the stored signer (test key put in its slot)',[(A,0,exp(ks,24))],SG)
run('counter trade',[(A,0,order(-E18,E18,2))])
run('withdraw 10 while locked',[(A,0,out+p(10*E18))])
