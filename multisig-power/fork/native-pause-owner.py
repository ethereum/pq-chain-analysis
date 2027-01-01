# on a local anvil fork: which orders of Native's control contract run while it is paused, with arguments that fit each
import subprocess,time,json,urllib.request,sys
from Crypto.Hash import keccak
import os
U=os.environ['FORK_URL']; B=26740000
k=lambda s:keccak.new(digest_bits=256,data=s.encode()).hexdigest()
V='0xe3d41d19564922c9952f692c5dd0563030f5f2ef'; C='0x9b9dc7c56e18cfda57d402ca7ded491b1544dc56'; S='0x83fc28e6962e41e38f7854308eff827e3f6b906b'
from eth_abi import encode
P=8753; L=f'http://127.0.0.1:{P}'
pr=subprocess.Popen(['anvil','--fork-url',U,'--fork-block-number',str(B),'--port',str(P),'--silent','--no-rate-limit','--auto-impersonate','--timeout','60000'])
def rpc(m,p):
    r=json.load(urllib.request.urlopen(urllib.request.Request(L,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=120)); return r['result'] if 'result' in r else {'err':r['error']}
for _ in range(60):
    try: rpc('eth_blockNumber',[]); break
    except Exception: time.sleep(1)
def E(sg,*a):
    i=sg[sg.index('(')+1:-1]; t=[];q='';d=0
    for ch in i:
        if ch==',' and d==0: t.append(q); q=''; continue
        d+=(ch in '(')-(ch in ')'); q+=ch
    if q: t.append(q)
    return '0x'+k(sg)[:8]+encode(t,list(a)).hex()
def tx(f,to,d):
    h=rpc('eth_sendTransaction',[{'from':f,'to':to,'data':d,'gas':hex(5000000)}])
    if isinstance(h,dict): return False,str(h['err'].get('message'))[:90],[]
    for _ in range(400):
        r=rpc('eth_getTransactionReceipt',[h])
        if r: break
        time.sleep(.05)
    ok=r['status']=='0x1'
    w='' if ok else str(rpc('eth_call',[{'from':f,'to':to,'data':d},'latest']))[:160]
    return ok,w,[(l['address'][:10],l['topics'][0][:10]) for l in r['logs']]
def view(to,sg,*a): return rpc('eth_call',[{'to':to,'data':E(sg,*a)},'latest'])
ME='0x00000000000000000000000000000000000a77ac'; RC='0x00000000000000000000000000000000000a77ad'; PA='0x347568b9d9343dd4ca8e54afe0b00b5151938f92'; WE='0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
try:
    for a in (ME,RC,PA,S): rpc('anvil_setBalance',[a,hex(10**19)])
    US='0xdac17f958d2ee523a2206206994597c13d831ec7'; WB='0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'; TK=((WE,'WETH',18),(US,'USDT',6),(WB,'WBTC',8))
    bal=lambda t,a:int(view(t,'balanceOf(address)',a),16)
    own=lambda:('vault owner 0x'+view(V,'owner()')[-40:],'pending 0x'+view(V,'pendingOwner()')[-40:],'paused',int(view(C,'emergencyPaused()'),16))
    def run(order):
        sn=rpc('evm_snapshot',[]); print('## a pauser pauses',order,'the Safe proposes'); 
        if order=='before': print('  pause by',PA,tx(PA,C,E('emergencyPause()'))[0])
        ok,w,_=tx(S,C,E('propose(uint8,bytes)',9,encode(['address'],[ME]))); m=int(view(C,'lastOperationId()'),16); print('  the Safe proposes the new vault owner:',ok,w)
        print('  executes at once:',tx(S,C,E('execute(uint256)',m))[:2])
        if order=='after': print('  pause by',PA,tx(PA,C,E('emergencyPause()'))[0])
        rpc('evm_increaseTime',[86405]); rpc('evm_mine',[]); print('  a day later, still paused:',own())
        print('  a stranger executes:',tx(RC,C,E('execute(uint256)',m))[:2]); print('  the Safe executes:',tx(S,C,E('execute(uint256)',m))[:2],own())
        print('  the new owner accepts:',tx(ME,V,E('acceptOwnership()'))[:2],own())
        b={n:bal(t,V) for t,n,_ in TK}
        print('  lets itself take the tokens:',tx(ME,V,E('setAllowance((address,uint256)[],address)',[(t,2**160) for t,_,_ in TK],ME))[:2])
        for t,n,d in TK: print('   ',n,'taken',tx(ME,t,E('transferFrom(address,address,uint256)',V,ME,b[n]))[0],'before',b[n]/10**d,'left',bal(t,V),'the thief holds',bal(t,ME)/10**d)
        rpc('evm_revert',[sn])
    run('after'); run('before')
    sn=rpc('evm_snapshot',[]); print('## without the Safe'); print('  a stranger proposes:',tx(RC,C,E('propose(uint8,bytes)',9,encode(['address'],[ME])))[:2]); print('  a pauser proposes:',tx(PA,C,E('propose(uint8,bytes)',9,encode(['address'],[ME])))[:2])
    tx(S,C,E('propose(uint8,bytes)',9,encode(['address'],[ME]))); m=int(view(C,'lastOperationId()'),16); print('  a pauser revokes the order:',tx(PA,C,E('revoke(uint256)',m))[:2]); print('  the Safe revokes it:',tx(S,C,E('revoke(uint256)',m))[:2]); rpc('evm_revert',[sn])
    sn=rpc('evm_snapshot',[]); print('## every kind of order while the control contract is paused, with one address as its argument (kind 2: the allowance)')
    print('  pause:',tx(PA,C,E('emergencyPause()'))[0])
    for kd in range(0,16):
        s2=rpc('evm_snapshot',[])
        arg=encode(['address'],[ME]) if kd!=2 else encode(['(address,uint256)[]','address'],[[(t,2**160) for t,_,_ in TK],ME])
        ok,w,_=tx(S,C,E('propose(uint8,bytes)',kd,arg))
        if not ok: print('  kind',kd,'proposal refused',w[-150:]); rpc('evm_revert',[s2]); continue
        m=int(view(C,'lastOperationId()'),16); rpc('evm_increaseTime',[86405]); rpc('evm_mine',[]); r=tx(S,C,E('execute(uint256)',m)); print('  kind',kd,'proposed; a day later, paused:','runs' if r[0] else 'refused '+r[1][-150:],[x for x in r[2]]); rpc('evm_revert',[s2])
    rpc('evm_revert',[sn])
finally: pr.terminate()
