import sys; sys.path.insert(0,'../dport')
from hubs import *
from eth_abi import encode,decode
AG='0x3e40d73eb977dc6a537af587d48316fee66e9c8c'; PZ='0xbe8e3e3618f7474f8cb1d074a26affef007e98fb'; GG='0x48301fe520f72994d32ead72e2b6a8447873cf50'
WST='0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'; USDS='0xdc035d45d973e3ec169d2276ddab16f1e407384f'; SUSDS='0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'; DAI='0x6b175474e89094c44da98b954eedeac495271d0f'; GRT='0xc944e90c64b2c07662a292be6244bdf05cda44a7'
DEC={}
RT='0x'+'c7'*20; ME='0x'+'be'*20; NEW='0x'+'d1'*20; L2M='4200000000000000000000000000000000000007'; IMPL='0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'; STUB='0x'+'5b'*20
W32=lambda n:'0x'+int(n).to_bytes(32,'big').hex(); pad=lambda a:'0x'+a[2:].rjust(64,'0'); kk=lambda *x:keccak(b''.join(x)); b32=lambda x:x.to_bytes(32,'big') if isinstance(x,int) else bytes(12)+bytes.fromhex(x[2:])
def standin(P,messenger):
    # code at the portal: relayMessage is passed on to the messenger, sent by the portal; every other call runs the portal's real code on its real storage (delegatecall)
    impl=ad(bytes.fromhex(node('eth_getStorageAt',[P,IMPL,B])[2:])); M=messenger[2:]; cp='36'+'6000'+'6000'+'37'
    fwd=cp+'6000'+'6000'+'36'+'6000'+'34'+'73'+M+'5a'+'f1'; a='6000'+'35'+'60e0'+'1c'+'63d764ad0b'+'1415'; j2=len(a)//2+3+len(fwd)//2+3+4; j1=j2+2
    t='5b'+cp+'6000'+'6000'+'36'+'6000'+'73'+impl[2:]+'5a'+'f4'+'50'+'3d'+'6000'+'6000'+'3e'+'3d'+'6000'+'f3'
    return {P:{'code':'0x'+a+f'60{j1:02x}57'+fwd+f'60{j2:02x}57'+'600080fd'+'5b00'+t,'stateDiff':{W32(50):pad('0x'+L2M)}}}
def lidostub():
    st='7f'+'a9059cbb'+'00'*28+'600052'+'73'+NEW[2:]+'600452'+'600435'+'602452'+'6020'+'6000'+'6044'+'6000'+'6000'+'73'+WST[2:]+'5af1'+'60005260206000f3'
    return '0x33'+'73'+AG[2:]+'14'+'601e57'+'600080fd'+'5b'+st
def agg(calls,ov=None,frm=None):
    d=cd('aggregate3((address,bool,bytes)[])',([(a,al,bytes.fromhex(x[2:])) for a,al,x in calls],)); t={'to':MC,'data':d}
    r=node('eth_call',[t,B]+([ov] if ov else [])); return d,r
def ob(M): 
    P=ad(mc([(M,cd('portal()'))])[0] or mc([(M,cd('PORTAL()'))])[0]); return P
def opmsg(M,P,snd,to,data):
    n=(1<<240)+(1<<200)+7
    return cd('relayMessage(uint256,address,address,uint256,uint256,bytes)',(n,snd,to,0,500000,bytes.fromhex(data[2:])))
def alslot(tok,own,sp):
    v=int.from_bytes(mc([(tok,cd('allowance(address,address)',(own,sp)))])[0],'big')
    for i in range(0,60):
        for f in (lambda i:kk(b32(sp),kk(b32(own),b32(i))),):
            s='0x'+f(i).hex()
            if int(node('eth_getStorageAt',[tok,s,B]),16)==v and v: return s,v
    raise Exception('slot')
OPS={
 'lido-base':dict(H='0x9de443adc5a411e83f1878ef24c3f52c61571e72',G='0x9de443adc5a411e83f1878ef24c3f52c61571e72',M='0x866e82a600a1414e583f7f13623f1ac5d58b0afa',o='0xac9d11cd4d7ef6e54f14643a393f68ca014287ab',toks=[(WST,'l2Token()')],fn='finalizeERC20Withdrawal'),
 'lido-op':dict(H='0x76943c0d61395d8f2edf9060e1533529cae05de6',G='0x76943c0d61395d8f2edf9060e1533529cae05de6',M='0x25ace71c97b33cc4729cf772ae268934f7ab5fa1',o='0x8e01013243a96601a86eb3153f0d9fa4fbfb6957',toks=[(WST,'L2_TOKEN_NON_REBASABLE()')],fn='finalizeERC20Withdrawal'),
 'sky-base':dict(H='0x7f311a4d48377030bd810395f4ccfc03bdbe9ef3',G='0xa5874756416fa632257eea380cabd2e87ced352a',M='0x866e82a600a1414e583f7f13623f1ac5d58b0afa',o='0xee44cdb68d618d58f75d9fe0818b640bd7b8a7b7',toks=[(SUSDS,None),(USDS,None)],fn='finalizeBridgeERC20'),
 'sky-op':dict(H='0x467194771dae2967aef3ecbedd3bf9a310c76c65',G='0x3d25b7d486cae1810374d37a48bcf0963c9b8057',M='0x25ace71c97b33cc4729cf772ae268934f7ab5fa1',o='0x8f41dbf6b8498561ce1d73af16cd9c0d8ee20ba6',toks=[(SUSDS,None),(USDS,None)],fn='finalizeBridgeERC20',dai='0x10e6593cdda8c58a1d0f14c5164b376352a55f2f'),
}
bl=lambda t,a:int.from_bytes(mc([(t,cd('balanceOf(address)',(a,)))])[0],'big')
def runop(k):
    d=OPS[k]; P=ob(d['M']); out=dict(k=k,**d,P=P); msgs=[]
    for i,(t,s) in enumerate(d['toks']):
        l2=ad(mc([(d['G'],cd(s) if s else cd('l1ToL2Token(address)',(t,)))])[0]); b=bl(t,d['H']); msgs.append((t,d['G'],opmsg(d['M'],P,d['o'],d['G'],cd(d['fn']+'(address,address,address,address,uint256,bytes)',(t,l2,ME,RT,b,b''))),b))
    if d.get('dai'):
        g=d['dai']; o=ad(mc([(g,cd('l2DAITokenBridge()'))])[0]); l2=ad(mc([(g,cd('l2Token()'))])[0]); b=bl(DAI,d['H']); msgs.insert(0,(DAI,g,opmsg(d['M'],P,o,g,cd('finalizeERC20Withdrawal(address,address,address,address,uint256,bytes)',(DAI,l2,ME,RT,b,b''))),b)); out['daiother']=o
    # distinct nonces
    ms=[]
    for i,(t,g,m,b) in enumerate(msgs):
        n=(1<<240)+(1<<200)+7+i; m='0x'+m[2:10]+n.to_bytes(32,'big').hex()+m[10+64:]; ms.append((t,g,m,b))
    calls=[(P,False,m) for _,_,m,_ in ms]+[(t,False,cd('balanceOf(address)',(RT,))) for t,_,_,_ in ms]
    ov=standin(P,d['M']); D,R=agg(calls,ov); assert isinstance(R,str),R
    res=decode(['(bool,bytes)[]'],bytes.fromhex(R[2:]))[0]; got=[int.from_bytes(y,'big') for _,y in res[len(ms):]]; print(k,'portal',P,'held',[b for *_,b in ms],'paid',got); assert got==[b for *_,b in ms]
    if 'lido' in k: ov2=dict(ov); ov2[d['H']]={'stateDiff':{IMPL:pad(STUB)}}; ov2[STUB]={'code':lidostub()}
    else:
        ov2=dict(ov)
        for t,g,_,_ in ms:
            s,v=alslot(t,d['H'],g); ov2.setdefault(t,{'stateDiff':{}}); ov2[t]['stateDiff'][s]=W32(0)
    _,R2=agg(calls,ov2); res2=decode(['(bool,bytes)[]'],bytes.fromhex(R2[2:]))[0]; print('  after switch',[(ok,int.from_bytes(y,'big')) for ok,y in res2]); assert not any(int.from_bytes(y,'big') for _,y in res2[len(ms):])
    out.update(ms=[(t,g,b) for t,g,_,b in ms],D=D,R=R,R2=R2,ov=ov,ov2=ov2)
    # no forged message: the caller without the stand-in
    if 'lido' in k:
        mv='0x12345678'+ms[0][3].to_bytes(32,'big').hex(); r=node('eth_call',[{'from':AG,'to':d['H'],'data':mv},B,{d['H']:ov2[d['H']],STUB:ov2[STUB]}]); print('  agent moves',r); out['mv']=mv; out['mvr']=r
        sw=cd('proxy__upgradeTo(address)',('0x168cfea1ad879d7032b3936ef3b0e90790b6b6d4' if k=='lido-op' else '0x313819736457910ac1dd21a712a37f3d7595645a',)); out['sw']=[(d['H'],sw,AG)]
    else: out['sw']=[(d['H'],cd('approve(address,address,uint256)',(t,NEW,(1<<256)-1)),PZ) for t,*_ in ms]
    for a,x,w in out['sw']: print('  switch',node('eth_call',[{'from':w,'to':a,'data':x},B]),'other',str(node('eth_call',[{'from':'0x'+'11'*20,'to':a,'data':x},B]))[:90])
    return out
def rungrt():
    G='0x01cdc91b0a9ba741903aa3699bf4ce31d6c5cc06'; H='0x36aff7001294dae4c2ed4fdefc478a00de77f090'; O='0x0b9857ae2d4a3dbe74ffe1d7df045bb7f96e4840'; o=ad(mc([(G,cd('counterpartGateway()'))])[0]); b=bl(GRT,H)
    data=bytes.fromhex(cd('finalizeInboundTransfer(address,address,address,uint256,bytes)',(GRT,ME,RT,b,encode(['uint256','bytes'],[1,b''])))[2:]); ix=0
    leaf=keccak(bytes.fromhex(o[2:])+bytes.fromhex(G[2:])+b32(1)+b32(2)+b32(3)+b32(0)+data); ix=(1<<39)+7; h=keccak(leaf); i=ix; pr=[bytes(32)]*40
    for p in pr: h=keccak(p+h) if i&1 else keccak(h+p); i>>=1
    ex=cd('executeTransaction(bytes32[],uint256,address,address,uint256,uint256,uint256,uint256,bytes)',(pr,ix,o,G,1,2,3,0,data)); calls=[(O,True,ex),(GRT,False,cd('balanceOf(address)',(RT,)))]
    slot='0x'+kk(h,b32(3)).hex(); ov={O:{'stateDiff':{slot:W32(7)}}}; D,R=agg(calls,ov); dec=lambda R:[(ok,y.hex()[:20] if len(y)!=32 else int.from_bytes(y,'big')) for ok,y in decode(['(bool,bytes)[]'],bytes.fromhex(R[2:]))[0]]; print('grt held',b,dec(R)); _,R0=agg(calls); print(' no root',dec(R0))
    s,v=alslot(GRT,H,G); ov2=dict(ov); ov2[GRT]={'stateDiff':{s:W32(0)}}; _,R2=agg(calls,ov2); print(' after revoke',dec(R2))
    sw=[(H,cd('revokeAll(address)',(G,)),GG),(H,cd('approveAll(address)',(NEW,)),GG)]
    for a,x,w in sw: print('  switch',node('eth_call',[{'from':w,'to':a,'data':x},B]),'other',str(node('eth_call',[{'from':'0x'+'11'*20,'to':a,'data':x},B]))[:90])
    z=mc([(G,cd('accumulatedL2MintAllowanceAtBlock(uint256)',(26700000,))),(G,cd('totalMintedFromL2()')),(G,cd('escrow()'))]); print(' mint room',[int.from_bytes(y,'big')/1e18 for y in z[:2]])
    return dict(k='grt',G=G,H=H,O=O,o=o,b=b,D=D,R=R,R0=R0,R2=R2,ov=ov,ov2=ov2,sw=sw,rootslot=slot)
if __name__=='__main__':
    J={}
    for k in OPS: J[k]=runop(k)
    J['grt']=rungrt(); json.dump(J,open('sim.json','w'),indent=0)
