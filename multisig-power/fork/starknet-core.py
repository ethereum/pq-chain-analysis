# on a local anvil fork: does removing the delayed executor as a governor of Starknet's ETH bridge stop the attacker who holds the Safe's keys?
import subprocess,time,json,urllib.request,os
U=os.environ['FORK_URL']; P=8756; L=f'http://127.0.0.1:{P}'
CR='fd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783'; A='00000000000000000000000000000000000a77ac'; ME='0x'+A
def rpc(m,p):
    r=json.load(urllib.request.urlopen(urllib.request.Request(L,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=120)); return r['result'] if 'result' in r else {'err':r['error']}
def cast(*a): return subprocess.run(['cast',*a],capture_output=True,text=True,check=True).stdout.strip()
def tx(f,to,d):
    rpc('anvil_setBalance',[f,hex(10**19)]); rpc('anvil_impersonateAccount',[f])
    h=rpc('eth_sendTransaction',[{'from':f,'to':to,'data':d,'gas':hex(3000000)}])
    if isinstance(h,dict): return 'refused: '+str(h['err'].get('message'))[:110]
    for _ in range(600):
        r=rpc('eth_getTransactionReceipt',[h])
        if r: break
        time.sleep(.05)
    return 'done' if r['status']=='0x1' else 'refused: '+str(rpc('eth_call',[{'from':f,'to':to,'data':d},'latest']))[-130:]
call=lambda to,d:rpc('eth_call',[{'to':to,'data':d},'latest'])
def safe(S,need,owners,to,d,sender=None):
    'an order of the Safe: each owner approves the hash from his own account, which stands for a forged signature'
    n=int(call(S,'0xaffed0e0'),16); Z='0x'+'0'*40
    h=call(S,cast('calldata','getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',to,'0',d,'0','0','0','0',Z,Z,str(n)))
    os_=sorted(owners,key=lambda x:int(x,16))[:need]; sg=''
    for o in os_: tx(o,S,'0xd4d9bdcd'+h[2:]); sg+=o[2:].rjust(64,'0')+'0'*64+'01'
    return tx(sender or ME,S,cast('calldata','execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)',to,'0',d,'0','0','0','0',Z,Z,'0x'+sg))
def own(S): return ['0x'+call(S,'0xa0e67e2b')[2:][128+64*i+24:128+64*i+64] for i in range(int(call(S,'0xa0e67e2b')[66:130],16))]
def fork(b):
    p=subprocess.Popen(['anvil','--fork-url',U,'--fork-block-number',str(b),'--port',str(P),'--silent','--no-rate-limit','--timeout','60000'])
    for _ in range(60):
        try: rpc('eth_blockNumber',[]); break
        except Exception: time.sleep(1)
    return p
S='0x83c0a700114101d1283d1405e2c8f21d3f03e988'; X='0xca112018feb729458b628aadc8f996f9decbca0c'; O='0x15e8c684fd095d4796a0c0cf678554f4c1c7c361'; BR='0xae0ee0a63a2ce6baeeffe56e7714fb4efe48d419'; CO='0xc662c410c0ecf747543f5ba90660f6abebd9c8c4'
BRS=[('USDC','0xf6080d9fbeebcd44d89affbfd42f098cbff92816','0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',6),('USDT','0xbb3400f107804dfb482565ff1ec8d8ae66747605','0xdac17f958d2ee523a2206206994597c13d831ec7',6),('wstETH','0xbf67f59d2988a46fbff7ed79a621778a3cd3985b','0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0',18),('rETH','0xcf58536d6fab5e59b654228a5a4ed89b13a876c2','0xae78736cd615f374d3085123a210448e74fc6393',18),('STRK','0xce5485cfb26914c5dce00b9baf0580364dafc7a4','0xca14007eff0db1f8135f4c25b34de49ab0d42766',18),('tBTC','0x2111a49ebb717959059693a3698872a0ae9866b9','0x18084fba666a33d37592fa2633fd49a74dd93a88',18),('DAI','0xca14057f85f2662257fd2637fdec558626bce554','0x6b175474e89094c44da98b954eedeac495271d0f',18),('LBTC','0x96c8ae2ac9a5cd5fc354e375db4d0ca75fc0685e','0x8236a87084f8b84306f72007f36f2618a5634494',8),('DAI (the older bridge, paid from its escrow 0x0437465d)','0x9f96fe0633ee838d0298e8b8980e6716be81388d','0x6b175474e89094c44da98b954eedeac495271d0f',18)]
HO={'0x9f96fe0633ee838d0298e8b8980e6716be81388d':'0x0437465dfb5b79726e35f08559b0cbea55bb585c'}
NEW=('tBTC','DAI','LBTC') # these bridges take the token as an argument too
def wd(n,t,q): return cast('calldata','withdraw(address,uint256,address)',t,str(q),ME) if n in NEW else cast('calldata','withdraw(uint256,address)',str(q),ME)
N1='0x'+'0'*36+'bb01'; N2='0x'+'0'*36+'bb02'; eth=lambda a:int(rpc('eth_getBalance',[a,'latest']),16)/1e18
def order(to,impl): return ['['+to+','+to+']','['+cast('calldata','addImplementation(address,bytes,bool)',impl,'0x','false')+','+cast('calldata','upgradeTo(address,bytes,bool)',impl,'0x','false')+']']
import sys
if len(sys.argv)<2: # 'more' runs only the last two parts
  p=fork(26740000)
  try:
      EO=own(S); rpc('anvil_setCode',[N1,'0x5f5f5f5f47335af1005f'[:18]+'00']); rpc('anvil_setCode',[N2,'0x60206000f3'])
      # N1 sends all ETH to whoever calls it, once in place, with five bytes of data; to anything else it answers zero
      rpc('anvil_setCode',[N1,'0x36600514600c5760206000f35b5f5f5f5f47335af100'])
      for title,rm in (('nobody acts',()),('the other governor removes the executor from the bridge',(BR,)),('he removes it from the bridge and from the Starknet core contract',(BR,CO))):
          sn=rpc('evm_snapshot',[]); print('##',title); b=order(BR,N1); c=order(CO,N2)
          print('  the Safe orders new code for the bridge:',safe(S,2,EO,X,cast('calldata','registerMultiTransaction(address[],bytes[])',*b)))
          print('  and new code for the core contract, whose messages the bridge trusts:',safe(S,2,EO,X,cast('calldata','registerMultiTransaction(address[],bytes[])',*c)))
          for t in rm: print('  the other governor removes the executor from',t,tx(O,t,cast('calldata','proxyRemoveGovernor(address)',X)))
          rpc('evm_increaseTime',[691205]); rpc('evm_mine',[]); bb=eth(BR); s2=rpc('evm_snapshot',[])
          print('  after eight days, the order for the bridge:',safe(S,2,EO,X,cast('calldata','execMultiTransaction(address[],bytes[])',*b)),'| the new code pays out:',tx(ME,BR,'0x1234567800'),'| bridge holds',eth(BR),'of',bb); rpc('evm_revert',[s2])
          print('  the order for the core contract:',safe(S,2,EO,X,cast('calldata','execMultiTransaction(address[],bytes[])',*c)))
          for n,br,t,dc in BRS:
              bal=lambda w:int(call(t,cast('calldata','balanceOf(address)',w)),16); q=bal(HO.get(br,br)); w=tx(ME,br,wd(n,t,q)); print('  the same from the',n,'bridge',br[:10]+':',w[:120],'| it held',q/10**dc,'left',bal(HO.get(br,br))/10**dc,'the attacker has',bal(ME)/10**dc)
          a=eth(ME); w=tx(ME,BR,cast('calldata','withdraw(uint256,address)',str(int(rpc('eth_getBalance',[BR,'latest']),16)),ME)); print('  the attacker withdraws everything with no message from Starknet:',w,'| bridge holds',eth(BR),'of',bb); rpc('evm_revert',[sn])
  finally: p.terminate(); p.wait()
  print("## the other governor's nine keys, with no wait")
  p=fork(26740000)
  try:
      NO=own(O); NE=[o for o in NO if len(rpc('eth_getCode',[o,'latest']))<=2 or rpc('eth_getCode',[o,'latest']).startswith('0xef0100')]; need=int(call(O,'0xe75235b8'),16); print('  it needs',need,'of',len(NO),'owners,',len(NE),'of them plain accounts')
      rpc('anvil_setCode',[N2,'0x60206000f3']); a1=cast('calldata','addImplementation(address,bytes,bool)',N2,'0x','false'); a2=cast('calldata','upgradeTo(address,bytes,bool)',N2,'0x','false')
      print('  with one key fewer:',safe(O,need-1,NE,CO,a1)); print('  new code for the core contract:',safe(O,need,NE,CO,a1)); print('  and the switch to it:',safe(O,need,NE,CO,a2))
      for n,br,t,dc in BRS:
          bal=lambda w:int(call(t,cast('calldata','balanceOf(address)',w)),16); q=bal(HO.get(br,br)); w=tx(ME,br,wd(n,t,q)); print('  the attacker withdraws from the',n,'bridge',br[:10]+':',w[:120],'| it held',q/10**dc,'left',bal(HO.get(br,br))/10**dc,'the attacker has',bal(ME)/10**dc)
      bb=eth(BR); w=tx(ME,BR,cast('calldata','withdraw(uint256,address)',str(int(rpc('eth_getBalance',[BR,'latest']),16)),ME)); print('  and from the ETH bridge:',w,'| bridge holds',eth(BR),'of',bb)
  finally: p.terminate(); p.wait()
print('## the STRK bridge by its own new code, when the executor was removed from the ETH bridge and the core contract only')
SB='0xce5485cfb26914c5dce00b9baf0580364dafc7a4'; SK='0xca14007eff0db1f8135f4c25b34de49ab0d42766'; N3='0x'+'0'*36+'bb03'; AG='0x77dd0cf03e1ccbdc750c9e5fdc34b8a3671f88c5'
p=fork(26740000)
try:
    EO=own(S); rpc('anvil_setCode',[N3,'0x36600514600c5760206000f35b6370a0823160005230602052602060606024601c73ca14007eff0db1f8135f4c25b34de49ab0d427665afa5063a9059cbb60005233602052606051604052602060806044601c600073ca14007eff0db1f8135f4c25b34de49ab0d427665af100']); rpc('anvil_setCode',[N2,'0x60206000f3']); bal=lambda w:int(call(SK,cast('calldata','balanceOf(address)',w)),16)/1e18
    for t in (BR,CO): print('  the other governor removes the executor from',t,tx(O,t,cast('calldata','proxyRemoveGovernor(address)',X)))
    b=order(SB,N3); print('  the Safe orders new code for the STRK bridge:',safe(S,2,EO,X,cast('calldata','registerMultiTransaction(address[],bytes[])',*b))); rpc('evm_increaseTime',[691205]); rpc('evm_mine',[])
    sn=rpc('evm_snapshot',[]); q=bal(SB); print('  after eight days:',safe(S,2,EO,X,cast('calldata','execMultiTransaction(address[],bytes[])',*b)),'| the new code pays out:',tx(ME,SB,'0x1234567800'),'| the bridge held',q,'left',bal(SB),'the attacker has',bal(ME)); rpc('evm_revert',[sn])
    print('  the other governor removes it there too:',tx(O,SB,cast('calldata','revokeUpgradeGovernor(address)',X)),'| then the order:',safe(S,2,EO,X,cast('calldata','execMultiTransaction(address[],bytes[])',*b)))
finally: p.terminate(); p.wait()
print('## a limit on withdrawals, set by a guard account of the bridges after the core contract has the new code')
p=fork(26740000)
try:
    EO=own(S); rpc('anvil_setCode',[N2,'0x60206000f3']); c=order(CO,N2); print('  order:',safe(S,2,EO,X,cast('calldata','registerMultiTransaction(address[],bytes[])',*c))); rpc('evm_increaseTime',[691205]); rpc('evm_mine',[]); print('  after eight days:',safe(S,2,EO,X,cast('calldata','execMultiTransaction(address[],bytes[])',*c)))
    for n,br,t,dc in BRS:
        bal=lambda w:int(call(t,cast('calldata','balanceOf(address)',w)),16); q=bal(HO.get(br,br)); print(' ',n,'bridge: the account',AG[:10],'limits withdrawals:',tx(AG,br,cast('calldata','enableWithdrawalLimit(address)',t))[:60]); w=lambda a:tx(ME,br,wd(n,t,a))[:40]
        print('    all:',w(q),'| 5%:',w(q//20),'| 5% again the same day:',w(q//20)); rpc('evm_increaseTime',[86400]); rpc('evm_mine',[]); print('    5% a day later:',w(q//22),'| left',bal(HO.get(br,br))/10**dc,'of',q/10**dc)
finally: p.terminate(); p.wait()
