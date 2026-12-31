# controllers found behind contracts for which the first search had found none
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
f=Fork(BLK,8676)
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
    r=Run(f); bal=lambda t,a:int(f.sc(t,'balanceOf(address)',(a,)),16) if t else int(f.rpc('eth_getBalance',[a,'latest']),16); f.rpc('anvil_setCode',[XX,json.load(open('fx/out/X.sol/X.json'))['deployedBytecode']['object']]); f.rpc('anvil_setCode',[DI,json.load(open('fx/out/D.sol/D.json'))['deployedBytecode']['object']])
    W=sys.argv[1:] or ['imx9','imx2','stark3','restaker','tree']
    def stark(B_,how,tok):
        q=bal(tok,B_); a1=E('addImplementation(address,bytes,bool)',XX,b'',False); a2=E('upgradeTo(address,bytes,bool)',XX,b'',False); how(B_,a1,a2); f.rpc('anvil_setBalance',[ME,hex(10**19)]); step('the new code pays out',f.tx(ME,B_,E('go(address[],address)',[tok] if tok else [],ME))); print('   before',q,'left',bal(tok,B_),'test account got',bal(tok,ME))
    def direct(S,sh=True):
        def h(B_,a1,a2):
            print('   keys',len(keys(S)));
            if sh: step('one key short',r.ms(S,B_,a1,short=True))
            step('add the new code',r.ms(S,B_,a1)); step('switch to it',r.ms(S,B_,a2))
        return h
    IMX='0xae0ee0a63a2ce6baeeffe56e7714fb4efe48d419'; sn=f.rpc('evm_snapshot',[])
    if 'imx9' in W: print('## StarkEx bridge',IMX[:10],'by 0x15e8c684'); stark(IMX,direct('0x15e8c684fd095d4796a0c0cf678554f4c1c7c361'),None)
    f.rpc('evm_revert',[sn]); sn=f.rpc('evm_snapshot',[])
    if 'imx2' in W:
        S='0x83c0a700114101d1283d1405e2c8f21d3f03e988'; T='0xca112018feb729458b628aadc8f996f9decbca0c'
        def h(B_,a1,a2):
            D=int(f.sc(T,'executionDelay()'),16); print('   keys',len(keys(S)),'delay',D); a=([B_,B_],[hb_(a1),hb_(a2)]); step('register, one key short',r.ms(S,T,E('registerMultiTransaction(address[],bytes[])',*a),short=True)); step('register',r.ms(S,T,E('registerMultiTransaction(address[],bytes[])',*a))); step('run at once',r.ms(S,T,E('execMultiTransaction(address[],bytes[])',*a))); f.rpc('evm_increaseTime',[D]); f.rpc('evm_mine',[]); step('run after the wait',r.ms(S,T,E('execMultiTransaction(address[],bytes[])',*a)))
        print('## StarkEx bridge',IMX[:10],'by 0x83c0a700 through the delayed executor'); stark(IMX,h,None)
    f.rpc('evm_revert',[sn]); sn=f.rpc('evm_snapshot',[])
    if 'stark3' in W: print('## StarkEx bridge 0xe3cbe3a6 by 0xff57a3bb'); stark('0xe3cbe3a636ab6a754e9e41b12b09d09ce9e53db3',direct('0xff57a3bb6465501c993acf8f3b29125a862661c0'),USDC)
    f.rpc('evm_revert',[sn]); sn=f.rpc('evm_snapshot',[])
    def tl(S,T,to,d):
        D=int(f.sc(T,'getMinDelay()'),16); print('   keys',len(keys(S)),'delay',D); a=(to,0,hb_(d),z,z); sc=E('schedule(address,uint256,bytes,bytes32,bytes32,uint256)',*a,D); ex=E('execute(address,uint256,bytes,bytes32,bytes32)',*a); step('order, one key short',r.ms(S,T,sc,short=True)); step('order',r.ms(S,T,sc)); step('run at once',r.ms(S,T,ex)); f.rpc('evm_increaseTime',[D]); f.rpc('evm_mine',[]); step('run after the wait',r.ms(S,T,ex))
    if 'restaker' in W:
        R_='0x1b7a4c3797236a1c37f8741c0be35c2c72736fff'; q=bal(STETH,R_); print("## ether.fi's restaker",R_[:10],'by 0xcdd57d11'); tl(full('cdd57d11'),'0x9f26d4c958fd811a1f59b01b86be7dffc9d20761',R_,E('upgradeTo(address)',DI)); f.rpc('anvil_setBalance',[ME,hex(10**19)]); step('the new code pays out',f.tx(ME,R_,E('go(address[],address)',[STETH],ME))); print('   before',q/1e18,'stETH, left',bal(STETH,R_)/1e18,'test account got',bal(STETH,ME)/1e18)
    f.rpc('evm_revert',[sn]); sn=f.rpc('evm_snapshot',[])
    if 'tree' in W:
        A='0x60d2d94acb969ca54e781007ee89f04c1a2e5943'; q=bal(WE,A); print('## strategy',A[:10],'by 0x22261b4d'); tl('0x22261b4d6f629d8cf946c3524df86bf7222901f6','0x2225dabffc7f862c99477381e971e8b1fdab467e','0x97c03f52244e60bb18511cbf03f890d5886f1f47',E('setStrategyExecutor(address)',ME)); f.rpc('anvil_setBalance',[ME,hex(10**19)]); t=E('go(address[],address)',[WE],ME); x=step('the new executor has the strategy run its code',f.tx(ME,A,E('callExecute(address,bytes)',DI,hb_(t)))); print('   before',q/1e18,'left',bal(WE,A)/1e18,'test account got',bal(WE,ME)/1e18)
finally: print('END'); f.close()
