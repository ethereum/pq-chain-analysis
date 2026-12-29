import sys;sys.argv=['cr','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/cr.py').read())
def t(lab,caller,calls,fin,al):
    j=raw(caller,{caller:{'code':seq([(QM,b'')]+calls,fin)},**aliasr(al),**JK});print(lab,j.get('result') and int(j['result'],16),json.dumps(j.get('error',''))[:230],flush=True)
for x in('c5a6349a','09becf6e','c4df68e5','136d841d','c1251023','cfeb4011','12617f31','5bd25d2f','07964f13','aaaaaace','99fa02b3'):print(x,{k:round(v) for k,v in V[full[x]].items()})
m0=mark(0);v=vrs(m0)
# options exchange: a forged voucher credits at most 1,000 units of fee rebate
w=full['03cc979c'];o=gA(w,'owner()');RBT=lambda n:(w,cd('claimFeeRebate(uint256,bytes32,bytes32,bytes32,uint8)',['uint256','bytes32','bytes32','bytes32','uint8'],[n,W(7),v[1],v[2],v[0]]))
fin=(w,cd('feeRebates(address)',['address'],[X]))
t('rebate 1000',X,[RBT(1000)],fin,[o]);t('rebate 1001',X,[RBT(1001)],fin,[o])
# stake pool: the reward comes out of one token's own counter
w=full['cfeb4011'];usr='0x191d684768072d3501850156698af262ab7759a7';ak=gA(w,'aToken()');print('aToken',ak,'held',bal(ak,w))
import re
# yield dollar: the server's signature sets a price, but the mint gives the oracle's amount at most
w=full['c4df68e5'];cfg=[f for f in ('aegisConfig()','aegisOracle()','yusd()','mintPaused()','redeemPaused()')];print({f:get(w,f)[-40:] for f in cfg});ac=gA(w,'aegisConfig()');sg=gA(ac,'trustedSigner()');print('trusted signer',sg)
o3={'whitelist off':get(ac,'whitelistDisabled()')[-1:]};print(o3)
OR='(uint8,address,address,uint256,uint256,uint256,uint256,uint256,bytes)'
y=gA(w,'yusd()');od=(0,X,UT,10**6,10**24,1,TS+600,777,b'')
t('mint for 1 USDT, signed for 1,000,000',X,[(w,cd(f'mint({OR},bytes)',[OR,'bytes'],[od,m0]))],(y,c('balanceOf(address)',X)),[sg])
