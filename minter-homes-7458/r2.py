import json,sys
sys.path.insert(0,'../sgb')
from ext import es
from home10 import rpc,cd as CD
U={'bsc':['https://bsc-dataseed.binance.org','https://bsc-rpc.publicnode.com'],'base':['https://mainnet.base.org','https://base-rpc.publicnode.com'],'arb':['https://arb1.arbitrum.io/rpc'],'op':['https://mainnet.optimism.io'],'eth':['http://127.0.0.1:8546/c7458'],'poly':['https://polygon-bor-rpc.publicnode.com'],'avax':['https://api.avax.network/ext/bc/C/rpc']}
B='latest'
def c(n,a,s,*v):
    for u in U[n]:
        r=rpc(u,'eth_call',[{'to':a,'data':CD(s,*v)},hex(26740000) if n=='eth' else B])
        if 'result' in r: return r['result'] if r['result']!='0x' else None
    return None
A=lambda r:'0x'+r[-40:] if r and len(r)>=66 else None
N=lambda r:int(r,16) if r and len(r)==66 else None
S=lambda r:bytes.fromhex(r[2:])[64:].strip(b'\0').decode(errors='replace') if r and len(r)>130 else r
def tok(n,t): d=N(c(n,t,'decimals()'));return S(c(n,t,'symbol()')),d,(N(c(n,t,'totalSupply()')) or 0)/10**(d or 0)
for w,n,a in (('RJV','bsc','0x335095094b8bf3d435dd7bde6298ebd8499f2665'),('DUEL','bsc','0xa1ed0bd9a4776830c5b7ba004f26427b71152ca5'),('DUEL','base','0x16f1759fabbcc66d3f21eb8e4ad0d75b83a804e1'),('DUEL','eth','0xa1ed0bd9a4776830c5b7ba004f26427b71152ca5'),('EDU','bsc','0x67fb304001ad03c282266b965b51e97aa54a2fab'),('EDU','arb','0xf8173a39c56a554837c4c7f104153a005d284d11'),('EDU','base','0xf8173a39c56a554837c4c7f104153a005d284d11')):
    t=A(c(n,a,'token()'));cs=c(n,a,'circulatingSupply()')
    if not t: print(w,n,a[:10],'no token()',rpc(U[n][0],'eth_getCode',[a,hex(26740000) if n=='eth' else B]).get('result','')[:12]);continue
    k=tok(n,t);b=(N(c(n,t,'balanceOf(address)',a)) or 0)/10**(k[1] or 0);print(w,n,a[:10],'token','self' if t==a else t,k,'holds',b,'circulating',(N(cs) or 0)/10**(k[1] or 1),'back',(c(n,a,'trustedRemoteLookup(uint16)',101) or '')[130:190])
for w,n,a in (('WCT','op','0x164be303480f542336be0bbe0432a13b85e6fd1b'),('WCT','base','0x164be303480f542336be0bbe0432a13b85e6fd1b')):
    t=A(c(n,a,'token()'));k=tok(n,t);print(w,n,'mode',N(c(n,a,'getMode()')),t,k,'holds',(N(c(n,t,'balanceOf(address)',a)) or 0)/10**k[1],'peer back',(c(n,a,'getPeer(uint16)',2) or '')[:66])
a='0x1e9a8531548aed9b7fb83e80ef66422d182998c3'
t=A(c('bsc',a,'wrappedToken()'));k=tok('bsc',t or a);print('CENT bsc router',a[:10],'wrapped',t,k,'holds',(N(c('bsc',t,'balanceOf(address)',a)) or 0)/10**k[1] if t else '','router back',c('bsc',a,'routers(uint32)',1),'ism',A(c('bsc',a,'interchainSecurityModule()')))
P='0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f'
for n in ('base','arb','op','bsc','poly','avax'):
    x=A(c(n,P,'xERC20()'))
    if x: print('POKT',n,x,tok(n,x),'lockbox',A(c(n,x,'lockbox()')))
    else: print('POKT',n,'no adapter')
for a in ('0xf9fc8804062c3b0ab37fb99646c6bed1c19fa0c8','0xfcb5e07cb29ea6840ef01852113bfba6b556bbda','0x0d90a9ede570349adcd359653e547a8eec340630','0xb94e8e80cf43429fb0857037c4d6de6f3be77458','0x60ee022965229409421bddd61a2a94d555fac909','0xaf6775d329b6fb20cb6df29ffe9e21ffbd34a7fd','0x2bbacb406d043d93997344f28a74a25069f3e9e3'):
    r=es(1,module='contract',action='getsourcecode',address=a)[0];print(a[:10],r['ContractName'],'sim',r.get('SimilarMatch'),len(r['SourceCode']));open('src_'+a[:10],'w').write(r['SourceCode'])
