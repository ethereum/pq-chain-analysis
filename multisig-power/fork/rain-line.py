# Rain's credit line: which keys make the spigot obey the first Safe alone. Fork of block 26,740,000. Every order of a Safe goes through its owners' own approvals, no more than it needs.
import subprocess,time,json,urllib.request,os,sys
from eth_utils import keccak
from eth_abi import encode,decode
P=8791;L=f'http://127.0.0.1:{P}'
pr=subprocess.Popen(['anvil','--fork-url',os.environ['ETH_RPC_URL'],'--fork-block-number','26740000','--port',str(P),'--silent','--auto-impersonate','--no-storage-caching','--timeout','120000'])
def rpc(m,p):
    r=json.load(urllib.request.urlopen(urllib.request.Request(L,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=300));return r['result'] if 'result' in r else {'err':r['error']}
for _ in range(60):
    try: rpc('eth_blockNumber',[]);break
    except Exception: time.sleep(1)
def E(s,t=[],a=[]): return '0x'+(keccak(text=s)[:4]+encode(t,a)).hex()
def view(to,d): return rpc('eth_call',[{'to':to,'data':d},'latest'])
def tx(f,to,d,gas=5000000):
    rpc('anvil_setBalance',[f,hex(10**19)]);h=rpc('eth_sendTransaction',[{'from':f,'to':to,'data':d,'gas':hex(gas),'gasPrice':hex(3*10**9)}])
    if isinstance(h,dict): return False,str(h['err'])[:160]
    for _ in range(600):
        r=rpc('eth_getTransactionReceipt',[h])
        if r: break
        time.sleep(.1)
    if r['status']=='0x1': return True,''
    c=rpc('eth_call',[{'from':f,'to':to,'data':d,'gas':hex(gas)},'latest']);return False,(reason(c['err']) if isinstance(c,dict) else '')
def reason(e):
    d=e.get('data') or ''
    try: return decode(['string'],bytes.fromhex(d[10:]))[0]
    except Exception: return d[:10] or e.get('message','')[:80]
Z='0x'+'0'*40
def owners(s): return decode(['address[]'],bytes.fromhex(view(s,E('getOwners()'))[2:]))[0]
def safe(s,to,d,short=False):
    """an order of Safe s with as many owners as it needs (one fewer if short)"""
    t=int(view(s,E('getThreshold()')),16)-short;n=int(view(s,E('nonce()')),16);a=(to,0,bytes.fromhex(d[2:]),0,0,0,0,Z,Z)
    h=bytes.fromhex(view(s,E('getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address','uint256'],a+(n,)))[2:])
    os_=sorted(owners(s)[:t],key=lambda x:int(x,16))
    for o in os_: assert tx(o,s,E('approveHash(bytes32)',['bytes32'],[h]))[0]
    sg=b''.join(bytes(12)+bytes.fromhex(o[2:])+bytes(32)+b'\1' for o in os_)
    return tx('0x'+'22'*20,s,E('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)',['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address','bytes'],a+(sg,)))
A='0xeb0566b1ef38b95da2ed631ebb8114f3ac7b9a8a';S2='0x6454cf0127a153295435160768c85225cd19bf15';BO='0x173b49a347d471b42aa2116c1ba94ff5463ce467'
SP='0x6d1e1634e1fcc463d682123868a0567a27f2b7b6';LN='0x93ed61107799aa745c3f5ec1fc4b0221a9336bdb';BC='0xedc03f8abfc7685de60b7ca8cdc435985d8fc182'
USDC='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';USDT='0xdac17f958d2ee523a2206206994597c13d831ec7';EV='0x'+'33'*19+'01';ME='0x00000000000000000000000000000000000a77ac';LE='0x'+'55'*20
CC=['0xef92b8af3c92dc87d1526efb195c514608de15b5','0x8ea5d97a7cd261565d00a07ede8919ab12027428','0x65fd6925025446e5e5a624225f3a00aebb258b79','0x8688b9942c9cba2d95d3eb3937c9ef84de07520e']
CODE=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'D.json')))['deployedBytecode']['object']
bal=lambda t,a:int(view(t,E('balanceOf(address)',['address'],[a])),16)
status=lambda:{1:'ACTIVE',2:'LIQUIDATABLE',3:'REPAID',4:'INSOLVENT',5:'ABORTED'}[int(view(LN,E('healthcheck()')),16)]
op=lambda:'0x'+view(SP,E('operator()'))[-40:];impl=lambda:'0x'+view(BC,E('implementation()'))[-40:];own=lambda:'0x'+view(BC,E('owner()'))[-40:]
now=lambda:int(rpc('eth_getBlockByNumber',['latest',False])['timestamp'],16)
W=lambda d:time.strftime('%Y-%m-%d %H:%M:%S UTC',time.gmtime(d))
def deadline(i): return decode(['(uint256,uint256,uint256,uint256,uint8,address,uint256,bool,bool,uint16,uint256)'],bytes.fromhex(view(LN,E('getCreditPosition(uint256)',['uint256'],[i]))[2:]))[0]
newop=E('updateOperator(address)',['address'],[A]);allow=E('updateWhitelistedFunction(bytes4,bool)',['bytes4','bool'],[keccak(text='updateImplementation(address)')[:4],True]);ui=E('updateImplementation(address)',['address'],[EV]);name=E('operate(address,bytes)',['address','bytes'],[BC,bytes.fromhex(ui[2:])])
def take():
    b=[(bal(USDC,c),bal(USDT,c)) for c in CC]
    for c in CC: tx(ME,c,E('go(address[],address)',['address[]','address'],[[USDC,USDT],ME]))
    print('    the four contracts held',sum(x for x,_ in b)/1e6,'USDC and',sum(y for _,y in b)/1e6,'USDT; they hold',sum(bal(USDC,c) for c in CC)/1e6,'and',sum(bal(USDT,c) for c in CC)/1e6,'; the test account',bal(USDC,ME)/1e6,'and',bal(USDT,ME)/1e6)
def alone(t):
    print('  ',t,'| line',status(),'| operator',op()[:10])
    print('    the first Safe names itself operator, one key short:',safe(A,SP,newop,True)[0]);print('    the first Safe names itself operator:',safe(A,SP,newop),op()[:10])
    print('    it allows updateImplementation:',safe(A,SP,allow)[0]);print('    it has the spigot name new code:',safe(A,SP,name),'new code in place',impl()==EV)
    if impl()==EV: take()
def case(t,f):
    s=rpc('evm_snapshot',[]);print('##',t,flush=True)
    try: f()
    except Exception as e: import traceback;print('  FAILED',repr(e)[:200],traceback.format_exc()[-300:])
    rpc('evm_revert',[s]);sys.stdout.flush()
def late():
    d=deadline(5);print('   open position 5:',d[1]/1e6,'USDC drawn, deadline',d[10],W(d[10]));rpc('evm_setNextBlockTimestamp',[d[10]-600]);rpc('evm_mine',[]);s=rpc('evm_snapshot',[]);alone('ten minutes before the deadline');rpc('evm_revert',[s])
    rpc('evm_setNextBlockTimestamp',[d[10]+1]);rpc('evm_mine',[]);alone('past the deadline')
def borrower(short=False):
    n=int(view(LN,E('nonce()')),16);dl=now()+30;c=E('addCredit(uint256,uint128,uint128,uint256,address,address,bool,uint16,uint256)',['uint256','uint128','uint128','uint256','address','address','bool','uint16','uint256'],[n,0,0,0,USDC,LE,False,0,dl])
    print('   a stranger offers a loan of nothing, due in 30 seconds:',tx(LE,LN,c));
    if short: rpc('evm_increaseTime',[60]);rpc('evm_mine',[]);return alone("without the borrower's yes")
    print("   the borrower's one key accepts it:",tx(BO,LN,c),'open positions',decode(['uint256','uint256'],bytes.fromhex(view(LN,E('counts()'))[2:])));rpc('evm_increaseTime',[60]);rpc('evm_mine',[]);alone('a minute later')
def repaid(who,t):
    o=deadline(5);need=o[1]+o[2]+10**9;w='0x37305b1cd40574e4c5ce33f8e8306be057fd7341';payer=BO if who=='b' else A;print('   sent the payer',need/1e6,'USDC:',tx(w,USDC,E('transfer(address,uint256)',['address','uint256'],[payer,need])))
    ap=E('approve(address,uint256)',['address','uint256'],[LN,need]);cl=E('depositAndClose()')
    print('   ',t,'repays and closes the loan:',(tx(BO,USDC,ap),tx(BO,LN,cl)) if who=='b' else (safe(A,USDC,ap),safe(A,LN,cl)),'| line',status())
    rm=E('removeSpigot(address)',['address'],[BC]);print('    the second Safe takes the beacon, one key short:',safe(S2,SP,rm,True)[0]);print('    the second Safe takes the beacon:',safe(S2,SP,rm),'its owner now',own()[:10])
    print('    the second Safe names new code:',safe(S2,BC,ui),'new code in place',impl()==EV)
    if impl()==EV: take()
def nothing():
    rm=E('removeSpigot(address)',['address'],[BC]);print('    the second Safe takes the beacon while the loan is open:',safe(S2,SP,rm))
try:
    rpc('anvil_setCode',[EV,CODE]);print('block time',now(),W(now()),'borrower code',rpc('eth_getCode',[BO,'latest'])[:48])
    case('1. the first Safe alone, before and after the deadline',late)
    case("2. the first Safe and the borrower's key",borrower)
    case("3. the same without the borrower",lambda:borrower(True))
    case('4. the loan is repaid by the borrower, then the second Safe alone',lambda:repaid('b','the borrower'))
    case('5. the loan is repaid by the first Safe, then the second Safe alone',lambda:repaid('a','the first Safe'))
    case('6. the second Safe alone, loan open',nothing)
finally: pr.terminate();print('END')
