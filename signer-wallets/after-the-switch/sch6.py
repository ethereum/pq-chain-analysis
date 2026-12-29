from cards import *
from sch_v import V
S='0x0618275ceadd535c315eba326a8cde50aa1f3382';OW='0x828f86bc497849043d6ddfc9a72ec3aee18f15df';U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
C9='c9a4a6cd676ac95ddb937b6c21090ec28bc76d3ad271bd20e0e812676784c901';K1='0x931250786dfd106b1e63c7fd8f0d854876a45200'
A7='7a78eeaef7adcf781217829e4cd31cd87b965e5c9d9bf6fa7d59436a4fad1540';K2='0x758f33c6871d7b2cf46a53f3ee03665d7507046e'
D5='58a2f38e536ecd7c11fa95ec51a6dcb82a8c1f4c8a2cf276329c31b548fdde9b';R='0x'+'ab'*20
p=lambda a:bytes.fromhex(a[2:].rjust(64,'0'))
rv=lambda r,v,a:(S,bytes.fromhex('79b9123a'+r)+(p(v) if v else bytes(32))+p(a))
bal=lambda a:int(ec(U,'0x'+cd('balanceOf(address)',['address'],[a]).hex()),16)
fin=(U,cd('balanceOf(address)',['address'],[R]))
b0=bal(R);print('before',b0)
role=lambda a,v:ec(S,'0x918ab028'+a[2:].rjust(64,'0')+(v[2:].rjust(64,'0') if v else '0'*64))
for a in('0x3e3efe4c870e9488c9c742cf6b14b92a2c703234','0x1a326826887bc624998c441bf51e349988e060b9'):print(a,role(a,V[4]))
for v in V:
    o='0x'+ec(v,'0x8da5cb5b')[-40:];m=bal(v)
    rs=[rv(C9,None,K1),rv(A7,None,K2)]
    if v==V[4]: rs+=[rv(D5,v,a) for a in('0x3e3efe4c870e9488c9c742cf6b14b92a2c703234','0x1a326826887bc624998c441bf51e349988e060b9') if int(role(a,v),16)]
    ovS={OW:{'code':seq(rs,(U,cd('decimals()',[],[])))}}
    # after revokes, K1 withdraws: refused; K2: refused
    W_=cd('withdraw(address,uint256,address)',['address','uint256','address'],[U,m,R])
    for nm,who in (('owner',o),('K1',K1),('K2',K2)):
        if v==V[4] and nm=='owner':continue
        r=ec(who,'0x00000000',{**ovS,who:{'code':seq([(OW,b'\0'*4),(v,W_)],fin)}})
        print(v[:8],nm,'withdraw after revokes',r[:80],int(r,16)-b0==m if r[:3]!='ERR' else '')
    N='0x'+'cd'*20
    tr=cd('transferOwnership(address)',['address'],[N])
    r=ec(v,'0x'+tr.hex(),None,o);print('  transferOwnership',r[:100])
    r=ec(o,'0x00000000',{o:{'code':seq([(v,tr),(N,b'\0'*4)],fin)},N:{'code':seq([(v,W_)],fin)}});print('  after handover new owner withdraws',r[:90])
    r=ec(o,'0x00000000',{o:{'code':seq([(v,tr),(v,W_)],fin)}});print('  after handover old owner withdraws',r[:90])
X='0xd066649bcb7d8d3335fe29cad0aed6e17d5828b5';v=V[4];m=bal(v)
for f in('0x94df9fecce880ed11078b527a7e9a6ffee9b758b','0xe0b7deab801d864650dec58cbd1b3c441d058c79','0x'+'11'*20):
    d=cd('withdrawFromSubaccount(uint256,address)',['uint256','address'],[m,v]);print('fund pulls back from',f[:8],ec(X,'0x'+d.hex(),None,f)[:120])
    r=ec(f,'0x00000000',{**{OW:{'code':seq([rv(C9,None,K1),rv(A7,None,K2)]+[rv(D5,v,a) for a in('0x3e3efe4c870e9488c9c742cf6b14b92a2c703234','0x1a326826887bc624998c441bf51e349988e060b9') if int(role(a,v),16)],(U,cd('decimals()',[],[])))}},f:{'code':seq([(OW,b'\0'*4),(X,d)],(U,cd('balanceOf(address)',['address'],[X])))}});print('   after revokes, fund balance',r[:90],'before',bal(X),'vault',m)
