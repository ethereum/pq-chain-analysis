# Grove's pocket: what the orders of the 2-of-4 Safe can reach
import sys; from run import *
from eth_abi import encode
N=json.load(open('../dpow/nest.json')); I.update({k:tuple(v) for k,v in N['I'].items()}); KD.update(N['K'])
ME='0x00000000000000000000000000000000000a77ac'; hb_=lambda h:bytes.fromhex(h[2:]); z=bytes(32)
def E(sg,*a):
    t=[];q='';d=0
    for ch in sg[sg.index('(')+1:-1]:
        if ch==',' and d==0: t.append(q); q=''; continue
        d+=(ch=='(')-(ch==')'); q+=ch
    if q: t.append(q)
    return '0x'+(keccak(text=sg)[:4]+encode(t,list(a))).hex()
def step(n,x): print('  ',n+':',x['ok'] or why(x),flush=True); return x
USDC='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'; STETH='0xae7ab96520de3a18e5e111b5eaab095312d7fe84'; WE='0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'; XX='0x'+'44'*20
f=Fork(BLK,8677)
# a gas price above zero: one guard met before let every call without a gas price pass
def tx_(frm,to,data,value=0,gas=15000000):
    f.rpc('anvil_setBalance',[frm,hex(10**20)]) if frm!=ME else None; h=f.rpc('eth_sendTransaction',[{'from':frm,'to':to,'data':data,'gas':hex(gas),'gasPrice':'0x3b9aca00'}])
    if isinstance(h,dict): return {'ok':False,'why':h}
    for _ in range(400):
        x=f.rpc('eth_getTransactionReceipt',[h])
        if x: break
        time.sleep(.5)
    x['ok']=x['status']=='0x1'
    if not x['ok']: x['why']=f.rpc('eth_call',[{'from':frm,'to':to,'data':data,'gasPrice':'0x3b9aca00'},'latest'])
    return x
f.tx=tx_
try:
    r=Run(f); BA='0xf08943f817e1f902debc884c7b19ea5764594ac9'; P='0x2cd296095788a2741e72056d66b3ae1faee23ea2'; T='0xa52dc9876ab4a9db6dafbb83410554086054d140'; S='0x9184ddbcc4824b76ce2aefa72534a1a87aa5037c'; SP='0x1369f7b2b38c76b6478c0f0e66d94923421891ba'; USDS='0xdc035d45d973e3ec169d2276ddab16f1e407384f'; RL=keccak(text='MANAGER_ADMIN_ROLE')
    b=lambda a:int(f.sc(USDS,'balanceOf(address)',(a,)),16); D=int(f.sc(T,'getMinDelay()'),16); q=b(P); print('pocket',P[:10],'holds',q/1e18,'USDS | basin',BA[:10],'| timelock',T[:10],'delay',D,'| Safe',S[:10],'keys',len(keys(S))); g=E('grantRole(bytes32,address)',RL,ME); a=(BA,0,hb_(g),z,z); sc=E('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',*a,D); ex=E('execute(address,uint256,bytes,bytes32,bytes32)',*a)
    step('1. the Safe orders the role that names the pocket',r.ms(S,T,sc)); f.rpc('evm_increaseTime',[D]); f.rpc('evm_mine',[]); step('2. after seven days, run by the Safe',r.ms(S,T,ex)); step('   run by one of its owners',f.tx(sorted(keys(S))[0],T,ex)); step('   run by a stranger',f.tx('0x'+'22'*20,T,ex))
    for w in ('0x'+'0'*40,SP,S): print('   may run orders:',w[:10],int(f.sc(T,'hasRole(bytes32,address)',(keccak(text='EXECUTOR_ROLE'),w)),16))
    step('3. run by Grove\'s proxy itself',f.tx(SP,T,ex)); f.rpc('anvil_setBalance',[ME,hex(10**19)]); f.rpc('anvil_setCode',['0x'+'55'*20,'0x'+'73'+BA[2:]+'5f5260205ff3']); step('4. the new role holder names a pocket of his own',f.tx(ME,BA,E('setPocket(address)','0x'+'55'*20))); print('   pocket now holds',b(P)/1e18,'| the new one',b('0x'+'55'*20)/1e18)
finally: print('END'); f.close()
