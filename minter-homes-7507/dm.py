from lib7 import *
import lib7
from home10 import cd as CD
lib7.B=hex(26740000);C=lambda s,*v:bytes.fromhex(CD(s,*v)[2:])
t='0xdf8ef8fef6fa5489d097652dedfb6617ce28a0d6'
for g in('dividends()','dividendTracker()','tracker()','distribution()','dividendsWallet()','marketingWallet()'):
    r=mc([(t,C(g))])[0];a=ad(r)
    if a: print(g,a,int(rpc('eth_getBalance',[a,lib7.B]),16)/1e18,len(rpc('eth_getCode',[a,lib7.B])))
d='0x2d3a1adc8c81d79251876ed686c996554fb31c1f';r=mc([(d,C('isTransferable()')),(d,C('isChild()'))]);print('DEUS transferable,child',[nu(x) for x in r])
h='0x255f1b39172f65dc6406b8bee8b08155c45fe1b6';r=mc([(h,C('tokenNFT()')),(h,C('id()'))]);n=ad(r[0]);i=nu(r[1]);q=mc([(n,C('ownerOf(uint256)',i)),(n,C('name()'))]);print('HAR nft',n,i,ad(q[0]),q[1][1][64:110])
p='0x0b4e03ecb66be6774c216ea9eca3663a85ee41fd'
