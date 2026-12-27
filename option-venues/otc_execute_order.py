import sys,re,os; sys.path.insert(0,'.'); import pyrevm
from role import rpc
from eth_abi import encode,decode; from eth_utils import keccak; from eth_account import Account
N=26650000; T0=int(rpc('eth_getBlockByNumber',[hex(N),False])['timestamp'],16)
A='0x5feda53467125c7789c30376f91082b1fcae4989'; US='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
S=lambda s:keccak(text=s)[:4]
v=pyrevm.EVM(fork_url='http://127.0.0.1:8546/s4338',fork_block=hex(N)); v.set_block_env(pyrevm.BlockEnv(number=N,timestamp=T0,basefee=0,gas_limit=60000000))
def call(fr,to,d,q=False):
    try:return 'ok',bytes(v.message_call(caller=fr,to=to,calldata=d,gas=9000000,is_static=q))
    except Exception as x:
        m=re.search(r'output: 0x([0-9a-f]*)',str(x)); b=bytes.fromhex(m[1]) if m else b''
        return 'REVERT',(decode(['string'],b[4:])[0] if b[:4].hex()=='08c379a0' else str(x)[-200:])
X='0x'+'11'*20
def rd(to,sg,args=(),ret=('uint256',)):
    ty=[t for t in re.search(r'\((.*)\)',sg)[1].split(',') if t]; r=call(X,to,S(sg)+encode(ty,list(args)),True); 
    return decode(list(ret),r[1]) if r[0]=='ok' else r
OR=('address','address','bool','uint256','uint256','uint256','uint256','address','address','uint256','address','uint256','uint256')
for i in (193,192,191,190): print(i,rd(A,'orders(uint256)',(i,),OR),rd(A,'orderStatus(uint256)',(i,)))
for g in ('oracle()','whitelist()','controller()','marginRequirements()','addressbook()','OTokenFactory()'): print(g,rd(A,g,(),('address',)))
print('fillDeadline',rd(A,'fillDeadline()'))
print('----'); WE='0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'; PERP='0x3832d2f059e55934220881f831be501d180671a7'; WB='0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
MM='0x54c39a7fa0d8caa251bad55c7abefa43bc8ba749'
O=rd(A,'oracle()',(),('address',))[0]
print('mm listed',rd(A,'isWhitelistedMarketMaker(address)',(MM,)),'code',len(rpc('eth_getCode',[MM,hex(N)])))
WH='0xb7fef6d81a09a15a986f804dc71a1d05b7fa08f3'
for n,u in(('WETH',WE),('WBTC',WB),('PERP?',PERP),('USDC',US)):
    print(n,'price',rd(O,'getPrice(address)',(u,)),'minmax',rd(A,'minMaxNotional(address)',(u,),('uint256','uint256')),'coll',rd(WH,'isWhitelistedCollateral(address)',(u,)),'dev',rd(A,'maxDeviation(address)',(u,)))
B=Account.from_key(keccak(text='pq-standin-buyer')); BA=B.address.lower()
def bal(slotkey,tok,amt): v.insert_account_storage(tok,int.from_bytes(slotkey,'big'),amt)
bal(keccak(encode(['address','uint256'],[BA,9])),US,10**13); bal(keccak(encode(['address','uint256'],[MM,9])),US,10**13); bal(keccak(encode(['address','uint256'],[MM,3])),WE,10**24)
for t in (US,WE): call(MM,t,S('approve(address,uint256)')+encode(['address','uint256'],[A,2**256-1]))
print('buyer approves',call(BA,US,S('approve(address,uint256)')+encode(['address','uint256'],[A,2**256-1]))[0])
nx=T0-T0%86400+8*3600
fri=[nx+d*86400 for d in range(1,60) if ((nx//86400+d)%7)==1]
def trade(u,put,k,exp,size,col,camt,prem=1000*10**6):
    r=call(BA,A,S('placeOrder(address,bool,uint256,uint256,uint256,uint256)')+encode(['address','bool','uint256','uint256','uint256','uint256'],[u,put,k,exp,prem,size]))
    if r[0]!='ok': return 'place',r
    i=rd(A,'latestOrder()')[0]; P='(uint256,uint256,address,uint8,bytes32,bytes32)'
    sel=S('executeOrder(uint256,'+P+','+P+',uint256,address,uint256)')
    pm=lambda a,m:(m,2**255,a,27,bytes(32),bytes(32))
    return i,call(MM,A,PSEL+encode(['uint256',PT,PT,'uint256','address','uint256'],[i,pm(BA,prem),pm(MM,camt),prem,col,camt]))
PT='(uint256,uint256,address,uint8,bytes32,bytes32)'; PSEL=S('executeOrder(uint256,'+PT+','+PT+',uint256,address,uint256)')
MR='0xc272f964a74ab7d2b4fd4ba27f6cc27887b833a7'
ub=lambda t:rd(t,'balanceOf(address)',(BA,)) 
for u,k,sz in ((WE,1400*10**8,80*10**8),(WE,1200*10**8,80*10**8),(WE,1500*10**8,80*10**8),(WB,45000*10**8,3*10**8),(PERP,12*10**6,10**14)):
  for put in (True,False):
    for camt in (130_000*10**6,400_000*10**6):
      for exp in (fri[0],fri[3]):
        cp=v.snapshot(); b0=rd(US,'balanceOf(address)',(BA,))[0]; m0=rd(US,'balanceOf(address)',(MM,))[0]
        r=trade(u,put,k,exp,sz,US,camt); b1=rd(US,'balanceOf(address)',(BA,))[0]; m1=rd(US,'balanceOf(address)',(MM,))[0]
        print(u[:6],'put' if put else 'call',k/1e8,camt/1e6,(exp-T0)//86400,'d',r if r[0]=='place' else (r[0],r[1][0],r[1][1][-200:] if r[1][0]!='ok' else (b1-b0,m1-m0)),flush=True); v.revert(cp)
