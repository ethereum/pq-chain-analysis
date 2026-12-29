import sys
args=sys.argv[1:];sys.argv=['x','']
from w21 import *
a_=lambda x:bytes.fromhex(x[2:]);ts=int(rpc('eth_getBlockByNumber',[hex(B),False])['timestamp'],16);OUT={}
def usdc(w,ovf,real,C=X,pre=None,bind=lambda h:h):
    """a third party submits USDC.transferWithAuthorization(bytes signature) for the wallet; USDC asks the wallet's isValidSignature"""
    amt=bal(U,w);nn=b'\x55'*32;va,vb=0,ts+3600
    TH=keccak(b'TransferWithAuthorization(address from,address to,uint256 value,uint256 validAfter,uint256 validBefore,bytes32 nonce)')
    D=a_(get(U,'DOMAIN_SEPARATOR()'));h=keccak(b'\x19\x01'+D+keccak(TH+encode(['address','address','uint256','uint256','uint256','bytes32'],[w,X,amt,va,vb,nn])))
    mk=lambda k:cd('transferWithAuthorization(address,address,uint256,uint256,uint256,bytes32,bytes)',['address','address','uint256','uint256','uint256','bytes32','bytes'],[w,X,amt,va,vb,nn,sign(k,bind(h))])
    R={'w':w,'t':U,'amt':amt,'n':1,'b0':bal(U,X)};final=(U,cd('balanceOf(address)',['address'],[X]))
    for nm,k,o in(('take',K[0],True),('other',K[1],True),('real',K[0],False)):
        ov={C:{'code':seq(([pre(addr(K[0]))] if pre and o else [])+[(U,mk(k))],final)}}
        if o:ov.update(ovf(addr(K[0])))
        R[nm]=ov;R['r_'+nm]=ec(C,'0x00000000',ov)
    ok=R['r_take'][:3]!='ERR' and int(R['r_take'],16)-R['b0']==amt;R['ok']=ok
    print(w[:10],amt,'TAKEN' if ok else R['r_take'],'| another key:',R['r_other'][:110],'| not listed:',R['r_real'][:110],flush=True)
    if ok:OUT[w]=R
def slot2(w,k1,k2,want=None,n=20):
    """mapping(k1=>mapping(k2=>..)) base slot by scanning; returns slot of the entry"""
    for s in range(n):
        e=keccak(k2+keccak(k1+W(s)));v=int(rpc('eth_getStorageAt',[w,'0x'+e.hex(),hex(B)]),16)
        if v:return s,hex(v)
if __name__=='__main__':
    w='0x2e69797d37e888d62974a1ffa20816a5f55f898d';role=a_('0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70');r=slot2(w,role,pad('0x71ee594280e058006a33e9b25b31ce3abf91a7d0'));print(r)
    usdc(w,lambda k:{w:{'stateDiff':{'0x'+keccak(pad(k)+keccak(role+W(r[0]))).hex():one}}},None)
    w='0x33b41fe18d3a39046ad672f8a0c8c415454f629c';im='0x'+rpc('eth_getStorageAt',[w,'0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc',hex(B)])[26:];c=rpc('eth_getCode',[im,hex(B)]);key='c2896016249ac195b0127a02b20192147f777fad'
    usdc(w,lambda k:{im:{'code':c.replace(key,k[2:])}},None,bind=lambda h:keccak(h+a_(w)))
    w='0xfff71b0b66f076c60fa2f176a34a6ea709ccf21b';sch='0x0618275ceadd535c315eba326a8cde50aa1f3382'
    usdc(w,lambda k:{},None,'0x828f86bc497849043d6ddfc9a72ec3aee18f15df',lambda k:(sch,a_('0xd1801851c9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901'+'0'*64)+pad(k)))
    yaml.safe_dump(OUT,open('/tmp/w9/w6.yaml','w'))
