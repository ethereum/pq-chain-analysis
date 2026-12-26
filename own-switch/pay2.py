import os; os.environ['FP']='8613'
from pqr import *
C=json.load(open('chains_dport.json')); HB=json.load(open('names.json')); NM=HB['D']
L2M='0x4200000000000000000000000000000000000007'; SB='0x4200000000000000000000000000000000000010'; RT='0x'+'c7'*20
A=lambda a,s,ar=():'0x'+f.sc(a,s,ar)[-40:]
def sl(P,want):
    # find the slot of l2Sender by setting it
    for i in range(48,60):
        q=f.rpc('evm_snapshot',[]); f.rpc('anvil_setStorageAt',[P,hex(i) if False else '0x'+i.to_bytes(32,'big').hex(),'0x'+bytes(12).hex()+want[2:]])
        ok=A(P,'l2Sender()').lower()==want.lower()
        if ok: return i
        f.rpc('evm_revert',[q])
nc=[(1<<240)+(1<<200)]
def relay(M,P,snd,to,data,gas=3000000):
    nc[0]+=1; f.rpc('anvil_setBalance',[P,hex(max(int(f.rpc('eth_getBalance',[P,'latest']),16),10**18))])
    return f.tx(P,M,cd('relayMessage(uint256,address,address,uint256,uint256,bytes)',(nc[0],snd,to,0,500000,bytes.fromhex(data[2:]))),gas=gas)
def setup(M):
    try: P=A(M,'portal()')
    except Exception: P=A(M,'PORTAL()')
    if int(P,16)==0: P=A(M,'PORTAL()')
    print("messenger",M,"portal",P,"slot",sl(P,L2M)); return P
def pay(name,M,P,snd,to,data,tok,holder,am):
    b=B(tok,holder); r0=B(tok,RT); r=relay(M,P,snd,to,data); g=B(tok,RT)-r0; d,s=NM.get(tok,(18,'?')); print(name,s,'holder',holder[:10],'held',b/10**d,'paid',g/10**d,f'{100*g/b if b else 0:.2f}%',why(r)[:80])
def std(M,P,BR,tok,l2):
    dp=I(f.sc(BR,'deposits(address,address)',(tok,l2))); b=B(tok,BR); am=min(dp,b); print('   recorded',dp/10**NM.get(tok,(18,))[0]); pay('  standard bridge',M,P,SB,BR,cd('finalizeBridgeERC20(address,address,address,address,uint256,bytes)',(tok,l2,ME,RT,am,b'')),tok,BR,am)
if __name__=='__main__':
    S=f.rpc('evm_snapshot',[])
    try:
        WST='0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
        for nm,M,G in [('Base','0x866e82a600a1414e583f7f13623f1ac5d58b0afa','0x9de443adc5a411e83f1878ef24c3f52c61571e72'),('OP','0x25ace71c97b33cc4729cf772ae268934f7ab5fa1','0x76943c0d61395d8f2edf9060e1533529cae05de6')]:
            P=setup(M); o=None
            for s in('l2TokenBridge()','L2_TOKEN_BRIDGE()'):
                try: o=A(G,s); break
                except Exception: pass
            print(nm,'Lido L2 bridge',o)
            for s in('l2Token()','L2_TOKEN_NON_REBASABLE()'):
                try: t2=A(G,s); break
                except Exception: pass
            b=B(WST,G); pay(nm+' Lido',M,P,o,G,cd('finalizeERC20Withdrawal(address,address,address,address,uint256,bytes)',(WST,t2,ME,RT,b,b'')),WST,G,b)
        import sys
        for G,E,toks in [('0xa5874756416fa632257eea380cabd2e87ced352a','0x7f311a4d48377030bd810395f4ccfc03bdbe9ef3',None),('0x3d25b7d486cae1810374d37a48bcf0963c9b8057','0x467194771dae2967aef3ecbedd3bf9a310c76c65',None)]:
            M=A(G,'messenger()'); P=setup(M); o=A(G,'otherBridge()'); print('Sky bridge',G,'other',o,'escrow',A(G,'escrow()'))
            for t in ['0xdc035d45d973e3ec169d2276ddab16f1e407384f','0xa3931d71877c0e7a3148cb7eb4463524fec27fbd']:
                b=B(t,E); l2=A(G,'l1ToL2Token(address)',(t,)); print('  l2',l2)
                if b and int(l2,16): pay('Sky',M,P,o,G,cd('finalizeBridgeERC20(address,address,address,address,uint256,bytes)',(t,l2,ME,RT,b,b'')),t,E,b)
        G='0x10e6593cdda8c58a1d0f14c5164b376352a55f2f'; M='0x25ace71c97b33cc4729cf772ae268934f7ab5fa1'; P=setup(M); D='0x6b175474e89094c44da98b954eedeac495271d0f'; E='0x467194771dae2967aef3ecbedd3bf9a310c76c65'
        for s in('l2DAITokenBridge()','l2TokenBridge()'):
            try: o=A(G,s); break
            except Exception: pass
        b=B(D,E); pay('Sky DAI',M,P,o,G,cd('finalizeERC20Withdrawal(address,address,address,address,uint256,bytes)',(D,A(G,'l2Token()'),ME,RT,b,b'')),D,E,b)
        G='0x39ea01a0298c315d149a490e34b59dbf2ec7e48f'; X='0x5fd79d46eba7f351fe49bff9e87cdea6c821ef9f'; T='0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f'; print('SNX escrow',B(T,X)/1e18)
    finally: print('back',f.rpc('evm_revert',[S]))
