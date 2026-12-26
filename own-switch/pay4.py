from pay2 import *
CH={c['id']:c for c in C if c['stack']=='arb'}
hd=json.load(open('../dport/hold.json'))
def out(c,snd,to,val,data):
    O=c['outbox']; RL=A(c['bridge'],'rollup()'); d=bytes.fromhex(data[2:]); nc[0]+=1; ix=(1<<39)+nc[0]%(1<<20)
    leaf=keccak(bx(snd)+bx(to)+w(1)+w(2)+w(3)+w(val)+d); root=keccak(leaf)
    # path: index must be < 2**len(proof); use proof length 20 of zeros
    pr=[bytes(32)]*40; h=root; i=ix
    for p in pr: h=keccak(p+h) if i&1 else keccak(h+p); i>>=1
    f.rpc('anvil_setBalance',[RL,hex(10**18)]); a=f.tx(RL,O,cd('updateSendRoot(bytes32,bytes32)',(h,b'\7'*32)))
    if not a.get('ok'): print('root',why(a))
    return f.tx(ANY,O,cd('executeTransaction(bytes32[],uint256,address,address,uint256,uint256,uint256,uint256,bytes)',(pr,ix,snd,to,1,2,3,val,d)),gas=3000000)
def gw(cid,G,tok,H,note=''):
    c=CH[cid]; b=B(tok,H); r0=B(tok,RT); o=A(G,'counterpartGateway()'); r=out(c,o,G,0,cd('finalizeInboundTransfer(address,address,address,uint256,bytes)',(tok,ME,RT,b,encode(['uint256','bytes'],[1,b'']))))
    g=B(tok,RT)-r0; d,s=NM.get(tok,(18,'?')); print(cid,s[:8],'gateway',G[:10],'holder',H[:10],'held',b/10**d,'paid',g/10**d,f'{100*g/b if b else 0:.2f}%',why(r)[:100])
S=f.rpc('evm_snapshot',[])
try:
    gw(42161,'0x01cdc91b0a9ba741903aa3699bf4ce31d6c5cc06','0xc944e90c64b2c07662a292be6244bdf05cda44a7','0x36aff7001294dae4c2ed4fdefc478a00de77f090')
    gw(42161,'0x6142f1c8bbf02e6a6bd074e8d564c9a5420a0676','0x58b6a8a3302369daec383334672404ee733ab239','0x6a23f4940bd5ba117da261f98aae51a8bffa210a')
    for G,cid,mn in [('0xcee284f754e854890e311e3280b767f80797180d',42161,1e6),('0xa3a7b6f88361f48403514059f1f16c8e78d60eec',42161,1e6),('0x85001cc4867c5e1c22da4b79bb8852b9e2a06da0',4663,1e6),('0x8f31c7a6806432f05a936ade26a7407c968f13ea',190415,1e6)]:
        for u,s,q,t,_ in hd[G][1]:
            if u>mn and s!='wUSDL' and t!='eth': 
                try: gw(cid,G,t,G)
                except Exception as e: print(s,str(e)[:120])
    c=CH[6301]; T=c['native']; b=B(T,c['bridge']); r=out(c,ME,RT,b,'0x'); print('6301 DUAL held',b/1e18,'paid',B(T,RT)/1e18,why(r)[:100])
finally: print('back',f.rpc('evm_revert',[S]))
