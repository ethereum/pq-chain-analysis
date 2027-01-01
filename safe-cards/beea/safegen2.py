# safegen.py : one card per simple Safe (all owners keys, no module, no guard)
import json,re,sys,os,subprocess,urllib.request
from eth_abi import encode,decode
from eth_account import Account
from eth_utils import keccak
BL=26740000;B=hex(BL);U='http://127.0.0.1:8546/s4338';W=os.environ.get('SW','/home/user/w6115');F1='0x'+f'{1:040x}';ZZ='0x000000000000000000000000000000000000dead'
env=dict(os.environ,ETH_RPC_URL='http://127.0.0.1:8546/s4338')
def rpc(m,p):
    return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=120))
sel=lambda s:keccak(text=s)[:4]
def cd(s,ty=(),va=()): return '0x'+(sel(s)+encode(list(ty),list(va))).hex()
def call(to,data,ov=None,fr='0x9999999999999999999999999999999999999999'):
    r=rpc('eth_call',[{'to':to,'data':data,'from':fr},B]+([ov] if ov else []));return r.get('result'),r.get('error')
KEYS=sorted((Account.from_key(keccak(text=f'pq safe test key {i}')) for i in range(12)),key=lambda a:int(a.address,16))
S={x['a']:x for x in json.load(open('/home/user/workspace/repo/.amp/in/orb-backup/sg/data/safes.json'))};C=json.load(open('/home/user/workspace/repo/.amp/in/orb-backup/sg/data/ocode.json'));H=json.load(open('/home/user/workspace/repo/.amp/in/orb-backup/sg/data/hold.json'));H2=json.load(open('/home/user/workspace/repo/.amp/in/orb-backup/sg/data/hold2.json'));AT={t['s']:t['a'] for t in json.load(open('/home/user/workspace/repo/.amp/in/orb-backup/sg/data/atok.json'))}
PL={};SH={}
if os.path.exists('/home/user/workspace/repo/.amp/in/orb-backup/sg/sf/in.json'):
    J_=json.load(open('/home/user/workspace/repo/.amp/in/orb-backup/sg/sf/in.json'));S.update(J_['S']);C.update(J_['C']);PL=J_['PL'];SH=J_.get('SH',{})
TPL={'1.3.0':('gnosissafe-a99f29a2-owner-ecdsa-keys',dict(exec='what, justification',execute='what, justification',legacy1271='action, justification, notes',magic='action, notes',approved='notes',ethsign='evidence-1, notes',ecdsa='what, evidence-1, justification',member='what, evidence-1, justification',**{'sel-legacy':'action, notes','sel-final':'action, notes'},swap='action, justification',selfauth='action, justification')),
'1.4.1':('safe-7440cd37-owner-ecdsa-keys',dict(checked='what, justification',exec='what, justification',ecdsa='what, evidence-1, justification',**{'owner-match':'what, evidence-1, justification','legacy-1271':'action, justification, notes','legacy-magic':'action, notes','legacy-bytecode':'action, notes','no-final-1271':'action, notes','self-call':'action, justification','swap-set':'action'},swap='action, justification')),
'1.5.0':('safe-2bf916f8-owner-ecdsa-keys',dict(exec='what, justification',ecdsa='what, evidence-1, justification',ethsign='evidence-1, notes',isowner='what, evidence-1, justification',approve='notes',erc1271='action, justification, notes',magic='action, notes',swap='action, justification',**{'exec-call':'what, justification','magic-code':'action, notes','legacy-absent':'action, notes','swap-auth':'action'},self='action, justification')),
'1.1.1':('gnosissafe-220866b1-owner-ecdsa-keys',dict(exec='what, justification',ecdsa='what, evidence-1, justification',approve='notes',erc1271='action, justification, notes',swap='action, justification',authorized='action, justification',**{'ecdsa-prefixed':'evidence-1, notes','owner-match':'what, evidence-1, justification','legacy-magic':'action, notes','legacy-bytes':'action, notes','no-final':'action, notes','self-only':'action, justification'}))}
DFS='0x7407974ddbf539e552f1d051e44573090912cc3d';AVT='0xccf3d848e08b94478ed8f46ffead3008faf581fd';BCS='0xbc841b0de0b93205e912cfbbd1d0c160a1ec6f00'
WD=['none','one','two','three','four','five','six','seven','eight','nine','ten','eleven','twelve','thirteen','fourteen','fifteen'];cap=lambda s:s[0].upper()+s[1:]
def t100():
    M='0xb6029ea3b2c51d09a50b53ca8012feeb05bda35a';o=''
    def z(i,l,h,says,fo):
        nonlocal o;o+=q(i,[f'source: "{M}"','file: GnosisSafe.sol',f'line: {l}' if isinstance(l,int) else f'lines: {l}','has: '+json.dumps(h)],says,fo)
    z('exec',629,'checkSignatures(keccak256(txHashData), txHashData, signatures, true);',"execTransaction checks the owners' signatures before executing the call",'what, justification')
    z('ecdsa',727,'currentOwner = ecrecover(dataHash, v, r, s);',"an owner's approval is recovered with ECDSA",'what, evidence-1, justification')
    z('owner-match',729,'currentOwner > lastOwner && owners[currentOwner] != address(0)','each recovered address must be a distinct owner','what, evidence-1, justification')
    z('approve',720,'require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0',"an owner can also approve from its own account",'notes')
    z('erc1271',714,'ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE',"a contract owner's approval is asked through ERC-1271",'action, justification, notes')
    z('legacy-magic',524,'EIP1271_MAGIC_VALUE = 0x20c13b0b;','a contract owner must answer the legacy ERC-1271 magic value 0x20c13b0b','action, notes')
    o+=q('no-final',[f'selector: "{M}"','fn: isValidSignature(bytes32,bytes)','absent: true'],"the singleton's code never uses the final ERC-1271 selector 0x1626ba7e",'action, notes')
    z('swap',[291,304],'owners[prevOwner] = newOwner;','swapOwner replaces an owner with a new address','action, justification')
    z('self-only',[291,293],'authorized','swapOwner carries the authorized modifier','action, justification')
    z('authorized',102,'require(msg.sender == address(this)','that modifier admits only the Safe itself, so a transaction the owners approve','action, justification')
    return o
def tpl(v):
    if v=='1.0.0': return t100()
    f,L=TPL[v];t=open(next(p for p in (f'{W}/findings/{f}.md',f'{W}/triage/{f}.md') if os.path.exists(p))).read();h=t[t.index('\nchecks:')+8:t.index('\nsources:')]+'\n';out='';got=set()
    for m in re.findall(r'(?m)^- id: .*\n(?:(?!- id: ).*\n)*',h):
        i=re.match(r'- id: (\S+)',m)[1]
        if i in L: got.add(i);out+=re.sub(r'(?m)^  for:.*\n(?:  - .*\n)*',f'  for: [{L[i]}]\n',m)
    assert got==set(L),set(L)-got;return out.replace('so two owners approve them','so its owners have to approve them')
def q(i,b,says,fo): assert 5<=len(says)<=140,says; return f'- id: {i}\n'+''.join(f'  {x}\n' for x in b)+f'  says: "{says}"\n  for: [{fo}]\n'
def ch(a): return a
def big(a):
    if a in PL: return sorted([(u,t,sy) for t,u,sy in PL[a]],key=lambda x:-x[0])
    h=[(u,AT[s],s) for s,u in H.get(a,{}).items() if s in AT]+[(u,t,None) for t,u in H2.get(a,{}).items() if t not in {AT.get(s) for s in H.get(a,{})}];h.sort(key=lambda x:-x[0]);return h
def fmt(v,d): x=v/10**d;return f'{x:,.0f}' if x>=100 else f'{x:,.2f}'
SWAPA="swap each owner for a post-quantum signer contract."
def modl(a,mods,says): return q('module',[f'call: "{a}"','fn: "getModulesPaginated(address,uint256)(address[],address)"',f'args: ["{F1}", 50]',f'is: [[{", ".join(chr(34)+m+chr(34) for m in mods)}], "{F1}"]'],says,'what, action, notes')
def off(a,m,prev=F1,i='module-off'):
    dm=cd('disableModule(address,address)',['address']*2,[prev,m]);assert call(a,dm,None,a)[0] is not None and not call(a,dm)[0]
    return q(i,[f'call: "{a}"',f'data: "{dm}"',f'from: "{a}"','is: "0x"'],"the Safe can disable the module, on its owners' approval",'action, notes')
def plain(i,y,says):
    c=rpc('eth_getCode',[y,B])['result'];assert c=='0x' or c.startswith('0xef0100'),y
    return q(i,[f'code: "{y}"','is: '+('empty' if c=='0x' else 'delegation')],says+(': a plain key' if c=='0x' else '; an EIP-7702 delegation, its key still acts'),'what, action, notes')
def DFX(a,x,n,t):
    assert x['mods']==[DFS];fin=x['v']=='1.5.0'
    c=modl(a,[DFS],"one module is enabled, the contract of DeFi Saver's automation")
    c+=q('module-executor',[f'source: "{DFS}"','file: SafeModuleAuth.sol','line: 501','has: "if (msg.sender != executorAddr){"'],"the module obeys the executor that DeFi Saver's registry names",'what, action, notes')
    c+=q('module-runs',[f'source: "{DFS}"','file: SafeModuleAuth.sol','line: 519','has: "ISafe.Operation.DelegateCall"'],'the module runs any code that executor names, as this Safe','what, action, notes')
    c+=q('registry-owner',[f'call: "{AVT}"','fn: "owner()(address)"',f'is: "{BCS}"'],"DeFi Saver's owner Safe can put another executor in the registry",'what, action, notes')
    c+=q('registry-need',[f'call: "{BCS}"','fn: "getThreshold()(uint256)"','is: 3'],'that owner Safe acts on three of its owners','what, action, notes')+off(a,DFS)
    return c,"DeFi Saver's automation module is a second way in: three forged keys of its owner Safe, then seven days.",f"Disable DeFi Saver's module, then swap {'the' if n==1 else 'each'} owner for a post-quantum signer contract answering isValidSignature({'bytes32' if fin else 'bytes'},bytes).",'disable the module','- The module is a separate key set: gnosissafe-bc841b0d-automation-owner-keys is the card of the Safe that controls it, with a run in which three forged keys take what lenders let go from ten such wallets. No guard is set.'
ALM='0xcfbfac74c26f8647cbdb8c5caf80bb5b32e43134'
def DLY(a,x,n,t):
    D=x['mods'][0];K='0xcab0abba8db20c209f8b4d9c3e6cdfa07073a369';c=modl(a,[D],'one module is enabled, a Zodiac Delay module')
    c+=q('delay-member',[f'call: "{D}"','fn: "getModulesPaginated(address,uint256)(address[],address)"',f'args: ["{F1}", 50]',f'is: [["{K}"], "{F1}"]'],'one account may queue transactions there','what, action, notes')+plain('delay-key',K,'that account has no code' if rpc('eth_getCode',[K,B])['result']=='0x' else 'that account')
    c+=q('delay-wait',[f'call: "{D}"','fn: "txCooldown()(uint256)"','is: 259200'],'a queued transaction waits 259,200 seconds, three days','what, action, notes')+q('delay-rule',[f'source: "{D}"','file: Delay.sol','line: 187','has: "block.timestamp - txCreationTimestamp >= txCooldown,"'],'after the wait anyone can have it run by the Safe','what, action, notes')+q('delay-stop',[f'source: "{D}"','file: Delay.sol','line: 114','has: "function setTxNonce(uint256 _nonce) public onlyOwner {"'],"the module's owner can skip a queued transaction meanwhile",'action, notes')+q('delay-owner',[f'call: "{D}"','fn: "owner()(address)"',f'is: "{a}"'],'the owner of the module is this Safe','action, notes')
    tk=big(a)[0][1];tr=bytes.fromhex(cd('transfer(address,uint256)',['address','uint256'],[ZZ,1])[2:]);dd=cd('execTransactionFromModule(address,uint256,bytes,uint8)',['address','uint256','bytes','uint8'],[tk,0,tr,0]);assert call(D,dd,None,K)[0]
    c+=q('delay-queue',[f'call: "{D}"',f'data: "{dd}"',f'from: "{K}"',f'is: "0x{1:064x}"'],"that account can queue a transfer of the Safe's tokens",'what, notes')+q('delay-queue-other',[f'call: "{D}"',f'data: "{dd}"','from: "0x9999999999999999999999999999999999999999"','reverts: true'],'another account cannot','notes')+off(a,D)
    return c,"One more forged key can queue any transaction in its delay module; it runs after three days unless the owners stop it.","Disable the delay module, or give it a post-quantum account; then "+SWAPA,'disable the module','- The Delay module is a separate key set of one key. Its transactions wait three days, in which the Safe can skip them. No guard is set.'
def ROL(a,x,n,t):
    M=x['mods'][0];K='0x57de9c311e72ee105e5d0a2f6265ef45c9f2eea2';S8='0x8480bd34d0fd384fd5548c75b797738d52804657';c=modl(a,[M],'one module is enabled, a Zodiac Roles module')
    c+=q('role-members',[f'call: "{M}"','fn: "getModulesPaginated(address,uint256)(address[],address)"',f'args: ["{F1}", 50]',f'is: [["{K}", "{S8}"], "{F1}"]'],'two accounts may act through it','what, action, notes')+plain('role-key',K,'the first has no code')+q('role-safe',[f'call: "{S8}"','fn: "getOwners()(address[])"',f'is: ["{K}"]'],'the second is a Safe whose one owner is that same key','what, action, notes')
    c+=q('role-limits',[f'source: "{M}"','file: Roles.sol','line: 109','has: "Consumption[] memory consumptions = _authorize("'],'the module checks each call against the limits of the role','what, action, notes')+q('role-owner',[f'call: "{M}"','fn: "owner()(address)"',f'is: "{a}"'],'the owner of the module, who sets the limits, is this Safe','action, notes')+off(a,M)
    return c,"One more key can act for it alone, through a roles module, within the limits the owners set there.","Disable the roles module, or give it a post-quantum account; then "+SWAPA,'disable the module','- The Roles module is a separate key set of one key, 0x57de9c31. What its role allows was not read, so nothing here says how much that key alone can take. No guard is set.'
def ALW(a,x,n,t):
    c=modl(a,[ALM],'one module is enabled, the Allowance Module');U,V='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48','0xdac17f958d2ee523a2206206994597c13d831ec7';L=[('0xa5be3cba6d6b393779d9d0f833fdf7a0e74f684e',V),('0x307b2a5491b6011dafd9429fe61ceee09c83e9a5',U),('0xbbaea96e7b3f03ec198dae1d590cb4d782709522',U),('0xbbaea96e7b3f03ec198dae1d590cb4d782709522',V)]
    for i,y in enumerate(dict.fromkeys(l[0] for l in L)): c+=plain(f'delegate-{i+1}',y,'this delegate has no code')
    for i,(y,tk) in enumerate(L): v=decode(['uint256[5]'],bytes.fromhex(call(ALM,cd('getTokenAllowance(address,address,address)',['address']*3,[a,y,tk]))[0][2:]))[0];assert v[0]==10**11 and v[2]==10080;c+=q(f'allowance-{i+1}',[f'call: "{ALM}"','fn: "getTokenAllowance(address,address,address)(uint256[5])"',f'args: ["{a}", "{y}", "{tk}"]',f'is: [{", ".join(map(str,v))}]'],f'{y[:10]} may send 100,000 {"USDC" if tk==U else "USDT"} each week (10,080 minutes)','what, action, notes')
    c+=q('allowance-ecdsa',[f'source: "{ALM}"','file: AlowanceModule.sol','line: 270','has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"'],"a delegate's signature is recovered with ECDSA",'what, notes')+off(a,ALM)
    return c,"Its Allowance Module also lets three more keys each send 100,000 USDC or USDT a week, on one signature.","Disable the Allowance Module, or give it post-quantum delegates; then "+SWAPA,'disable the module',"- The Allowance Module is a separate key set: three delegates, one of whom may send both tokens. No guard is set."
def MAK(a,x,n,t):
    M=x['mods'][0];K={'0x9f0f855a7370cc30e24924258214681a782a34ac':'0xead0773bde3daa468f649751e43f1bd34f4be51b'}.get(a,'0x5a86d9c35ad526d836cb689ceae044ae29d18ea9');c=modl(a,[M],"one module is enabled, MakinaX's")
    c+=q('operator',[f'call: "{M}"','fn: "isOperator(address)(bool)"',f'args: ["{K}"]','is: true'],K[:10]+' is an operator of the module','what, action, notes')+plain('operator-key',K,'the operator has no code')+q('operator-swap',[f'source: "{M}"','file: MakinaXModule.sol','line: 213','has: "whenOperational onlyOperator {"'],"an operator can swap the Safe's tokens through it",'what, action, notes')+q('swap-loss',[f'call: "{M}"','fn: "maxSwapLossBps()(uint256)"','is: 20'],'a swap may lose at most 20 hundredths of a percent','what, notes')+q('mode',[f'call: "{M}"','fn: "operatingMode()(uint8)"','is: 1'],'its mode is 1, in which that limit is enforced','what, notes')+q('mode-rule',[f'source: "{M}"','file: MakinaXModule.sol','line: 309','has: "operatingMode != OperatingMode.OPEN"'],'every mode but the open one, 0, enforces the limits','what, notes')+(q('bridge',[f'logs: "{M}"','topic: "0x2d5285c9139ee3f11d60bb63c5049ea2d1c71105bdb78e8da70cd7ee413086e7"','from: 25596063','to: 25596063','min: 4'],'four other chains are listed for bridging, each with this same address as receiver','notes') if a.startswith('0x9f0f') else '')+q('no-instructions',[f'call: "{M}"','fn: "allowedInstrRoot()(bytes32)"',f'is: "0x{"0"*64}"'],'no instruction for managing positions is allowed','notes')+off(a,M)
    return c,"MakinaX's module also lets one more key swap its tokens, at a loss of up to 0.2% each time.","Disable MakinaX's module, or give it a post-quantum operator; then "+SWAPA,'disable the module',"- MakinaX's module is a separate key set of one operator, found from the module's OperatorAdded events (one, block "+('25,575,439' if a.startswith('0x9f0f') else '26,628,322')+"). It can swap within limits and cannot send the money away by itself."+(' It can bridge tokens to this same address on four other chains.' if a.startswith('0x9f0f') else '')+" No guard is set."
def UNK(a,x,n,t):
    M=x['mods'][0];c=modl(a,[M],'one module is enabled')+q('module-code',[f'code: "{M}"','is: contract'],'the module is a contract; Etherscan and Sourcify have no source for it','what, notes')+off(a,M)
    return c,"A module without published source can also act for it; who controls that is not known.","Disable the module, then "+SWAPA,'disable the module',"- The module 0x29585822 has no published source. One account, 0x4b2332ee, called it 110 times with one function, 0x491c18fa. What it lets that account do was not established. No guard is set."
def TWO(a,x,n,t):
    M,S2=x['mods'];c=modl(a,[M,S2],'two modules are enabled: a Zodiac Roles module and another Safe')
    O2=[y if isinstance(y,str) else '0x'+y.hex() for y in decode(['address[]'],bytes.fromhex(call(S2,cd('getOwners()'))[0][2:]))[0]]
    c+=q('safe-module-need',[f'call: "{S2}"','fn: "getThreshold()(uint256)"','is: 3'],'that Safe acts on three owner approvals','what, action, notes')+q('safe-module-owners',[f'call: "{S2}"','fn: "getOwners()(address[])"','is: ['+', '.join(f'"{y}"' for y in O2)+']'],'its five owners','what, action, notes')
    for i,y in enumerate(O2): c+=plain(f'safe-module-owner-{i+1}',y,'an owner of that Safe, without code')
    tk=big(a)[0][1];tr=bytes.fromhex(cd('transfer(address,uint256)',['address','uint256'],[ZZ,1])[2:]);dd=cd('execTransactionFromModule(address,uint256,bytes,uint8)',['address','uint256','bytes','uint8'],[tk,0,tr,0]);assert int(call(a,dd,None,S2)[0],16)==1
    c+=q('safe-module-moves',[f'call: "{a}"',f'data: "{dd}"',f'from: "{S2}"',f'is: "0x{1:064x}"'],"that Safe moves this one's tokens without its owners",'what, action, notes')+q('safe-module-other',[f'call: "{a}"',f'data: "{dd}"','from: "0x9999999999999999999999999999999999999999"','reverts: true'],'another account cannot','notes')
    c+=q('role-members',[f'call: "{M}"','fn: "getModulesPaginated(address,uint256)(address[],address)"',f'args: ["{F1}", 50]','is: [["0xf373b5b9f067e46197d4c35ecbfc593c7b4d6265", "0xfabca7957d67c680d3ab2c28b8dc003a5852123a"], "%s"]'%F1],'two contracts may act through the roles module, one of them a Safe','action, notes')+off(a,M)+off(a,S2,M,'module-off-2')
    return c,"Another Safe, enabled as a module, is a second way in: three keys of its own five move the money too.","Disable both modules, or give the module Safe post-quantum owners; then "+SWAPA,'disable the modules',"- Two separate key sets. The Safe 0xca771eda, a module, needs three of five plain keys and has no limit here. The Roles module lets 0xf373b5b9 and the Safe 0xfabca795 (two of nine) act within limits that were not read. No guard is set."
NIL='0x'+'0'*40
def AL2(a,x,n,t):
    c=modl(a,[ALM],'one module is enabled, the Allowance Module')
    if a.startswith('0xac665a44'): D=[('0x791e76a2c5b5ced4f124253809f28548f0382cba',[(NIL,'ETH')]),('0xcc2307ec48d1449560fe4a6f18d1059f5282c1c3',[(NIL,'ETH')]),('0x4710aefbc2a61b507b512d5e9feed840104a5fd8',[(NIL,'ETH')])]
    elif a.startswith('0xe094a223'): D=[(y,[(NIL,'ETH')]) for y in ('0x162567ab6477cd22e41b76a2527418e75cf28134','0x186e505097bfa1f3cf45c2c9d7a79de6632c3cdc','0x178a4f8f203968c01ef31a0555209a311514443a')]
    else: D=[('0xa2507c9284654df0ccc419becd458637b3eefc80',[('0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0','wstETH'),('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48','USDC'),('0xdac17f958d2ee523a2206206994597c13d831ec7','USDT')]),('0xb3905d77186c0024667da23449d3eb2b92afe994',[('0xd533a949740bb3306d119cc777fa900ba034cd52','CRV')])]
    ty=['address','address','address','uint96','address','uint96','address','bytes'];F='executeAllowanceTransfer(address,address,address,uint96,address,uint96,address,bytes)'
    for i,(y,L) in enumerate(D):
        c+=plain(f'delegate-{i+1}',y,('this delegate, also an owner,' if y in x['o'] else 'this delegate')+' has no code')
        for tk,sy in L:
            v=decode(['uint256[5]'],bytes.fromhex(call(ALM,cd('getTokenAllowance(address,address,address)',['address']*3,[a,y,tk]))[0][2:]))[0];d=18 if tk==NIL else int(call(tk,cd('decimals()'))[0],16);assert v[2]==1440 and v[1]==0
            bal=int(rpc('eth_getBalance',[a,B])['result'],16) if tk==NIL else int(call(tk,cd('balanceOf(address)',['address'],[a]))[0],16);m=min(bal,v[0])
            c+=q(f'allowance-{i+1}-{sy.lower()}',[f'call: "{ALM}"','fn: "getTokenAllowance(address,address,address)(uint256[5])"',f'args: ["{a}", "{y}", "{tk}"]',f'is: [{", ".join(map(str,v))}]'],f'{y[:10]} may send {v[0]/10**d:,.0f} {sy} each day (1,440 minutes)','what, action, notes')
            dd=cd(F,ty,[a,tk,ZZ,m,NIL,0,y,b'']);assert call(ALM,dd,None,y)[0] and not call(ALM,dd)[0]
            c+=q(f'allowance-{i+1}-{sy.lower()}-run',[f'call: "{ALM}"',f'data: "{dd}"',f'from: "{y}"','is: "0x"'],f'that key alone sends {fmt(m,d)} {sy} of the Safe to a stranger','what, notes')
        if i==0: c+=q('allowance-other',[f'call: "{ALM}"',f'data: "{dd}"','from: "0x9999999999999999999999999999999999999999"','reverts: true'],'the same call from another account is refused','what, notes')
    c+=q('allowance-ecdsa',[f'source: "{ALM}"','file: AlowanceModule.sol','line: 270','has: "owner = ecrecover(keccak256(transferHashData), v, r, s);"'],"a delegate's signature is recovered with ECDSA",'what, notes')+off(a,ALM)
    if a.startswith('0xe094a223'): return c,"Three of the owner keys can also each send 10 ETH a day alone, through its Allowance Module.","Disable the Allowance Module, or give it post-quantum delegates; then "+SWAPA,'disable the module',"- The Allowance Module is a separate key set of three delegates, each also an owner. Each may also send 10 stETH a day, of which the Safe holds none. Swapping the owners leaves the delegates their limits. No guard is set."
    if len(D)==3: return c,"Three keys, two of them owners, can also each send 10 ETH a day alone, through its Allowance Module.","Disable the Allowance Module, or give it post-quantum delegates; then "+SWAPA,'disable the module',"- The Allowance Module is a separate key set of three delegates. Each may also send 10 stETH a day, of which the Safe holds almost none. No guard is set."
    return c,"One of those keys alone can send its USDC, its USDT and 1,000 wstETH each day, through the Allowance Module.","Disable the Allowance Module, or give it post-quantum delegates; then "+SWAPA,'disable the module',"- The Allowance Module is a second way in, and the shorter one: delegate 0xa2507c92, also an owner, may take 1,000 wstETH, 3,000,000 USDC and 3,000,000 USDT a day, so one key empties the Safe within days. 0xb3905d77, another owner, may take 100,000 CRV a day. No guard is set."
EXT={'0xe094a22330b1eb7d69bb6342a63c59c07c1a5b4c':AL2,'0xac665a44d46194eb9826d6f93fb5cc93bc2654b4':AL2,'0x6f3f68525e5edad6f06f8b0eae0dd7b9f695af13':AL2,'0x9f0f855a7370cc30e24924258214681a782a34ac':MAK,'0x616de58c011f8736fa20c7ae5352f7f6fb9f0669':TWO,'0xc367f7e88a5684a7712c29282fb41765281df68f':DLY,'0xaf3f8594261bbb4b913b21870614262981bcb9ef':ROL,'0x13134b8d770907ecb263cb88a67f9af833007afc':ALW,'0x40e93a52f6af9fcd3b476aedadd7feabd9f7aba8':MAK,'0x1cebd13797636b94c5cad7108cebe42d2fce7732':UNK}
GF={'0xa711a3a64f2b2d7e05dc3f564d3862d7499c6d69':'0x352040dc5f272563a2d6e0ef7abcd567a7440e8f'}
PK={}
OG={'0x24d2486f5b2c2c225b6be8b4f72d46349cbf4458':('0x5bc67ccfee16b268b9c3a56bf9919265ffd57488','0xfcad670592a3b24869c0b51a6c6fded4f95d6975')}
OPG={'0x0e928b196f0ba723de312a7798027b014a7f1055':('0x3f34df04a401e42a7d6b2063d8b11d783f2af3db','0x1b5acbc5a03f82612e5212777cc8ddbfd99f39a0')}
def gdiff(tk,to,no,h):
    m=lambda ty,k,i:'0x'+keccak(encode([ty,'uint256'],[k,i])).hex();o1='0x'+f'{1:064x}'
    return {m('address',to,2):o1,m('uint256',no,4):h}
def ovt_(a,ov): return ['override:',f'  "{a}":','    stateDiff:']+[f'      "{sl}": "0x{1:064x}"' for sl in ov[a]['stateDiff']]
def one(a):
    x=S[a];x['guard']=x['guard'] or '0x'+'0'*40;x['fb']=x['fb'] or '0x'+rpc('eth_getStorageAt',[a,'0x6c9a6c4a39284e37ed1cf53d337577d14212a4870fb976a4366c693b939918d5',B])['result'][26:];t,o=x['t'],x['o'];n=len(o);v=x['v'];T=KEYS[:t];sg=x['m0'] or '0x'+rpc('eth_getStorageAt',[a,'0x0',B])['result'][26:];FR=GF.get(a,'0x9999999999999999999999999999999999999999');gd=a in GF;og=a in OPG
    if og: FR=T[0].address.lower()
    ov={a:{'stateDiff':{'0x'+keccak(encode(['address','uint256'],[k.address,2])).hex():'0x'+f'{1:064x}' for k in T}}}
    pick=PK.get(a)
    for u,tok,sy in ([] if pick else big(a) or [(0,ZZ,'ETH')]):
        eth=tok==ZZ
        bal=int(rpc('eth_getBalance',[a,B])['result'],16) if eth else int(call(tok,cd('balanceOf(address)',['address'],[a]))[0],16)
        if not sy: sy=decode(['string'],bytes.fromhex(call(tok,cd('symbol()'))[0][2:]))[0]
        dec=18 if eth else int(call(tok,cd('decimals()'))[0],16)
        for part in (bal,bal*9//10,bal//2,bal//4,bal//10,bal//30,bal//60,bal//500,bal//2000,bal//10000):
            val=part if eth else 0;inner=b'' if eth else bytes.fromhex(cd('transfer(address,uint256)',['address','uint256'],[ZZ,part])[2:]);ty=['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address'];z='0x'+'0'*40
            h=call(a,cd('getTransactionHash(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,uint256)',ty+['uint256'],[tok,val,inner,0,0,0,0,z,z,x['n']]))[0]
            def ex(ks): return cd('execTransaction(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,bytes)',ty+['bytes'],[tok,val,inner,0,0,0,0,z,z,b''.join((lambda s:s.r.to_bytes(32,'big')+s.s.to_bytes(32,'big')+bytes([s.v]))(Account.unsafe_sign_hash(bytes.fromhex(h[2:]),k.key)) for k in ks)])
            if og: ov[OPG[a][0]]={'stateDiff':gdiff(tok,ZZ,x['n'],h)}
            r,e=call(a,ex(T),ov,FR)
            if r and int(r,16)==1: pick=(tok,sy,dec,bal,part,ex(T),u);break
            err=str(e)[:700]
        if pick: break
    if not pick: return a,'no run: '+err
    tok,sy,dec,bal,part,data,u=pick;r,e=call(a,data,None,FR);assert not r,'passes without override'
    nm=subprocess.run(['uv','run','-q','tools/new_finding.py',a,'--pattern','PQ-12','--issue','owner-ecdsa-keys','--block',str(BL),'--who','parithosh:01a25a43-beea, Claude'],cwd=W,env=env,capture_output=True,text=True)
    m=re.search(r'triage/\S+\.md',nm.stdout+nm.stderr)
    if not m: return a,'scaffold: '+(nm.stdout+nm.stderr)[-200:]
    p=W+'/'+m[0];s=open(p).read();E='https://etherscan.io/address/';final=v=='1.5.0'
    def put(k,val,opt=False):
        nonlocal s
        s,c=re.subn(rf'(?m)^({re.escape(k)}:).*$',lambda g:g[1]+' '+val,s,count=1);assert c or opt,k
    w=WD[t];key='key' if t==1 else 'keys';dele=[y for y in o if C[y]==23];pl=n-len(dele)
    con=[y for y in o if C[y] not in(0,23)];wal=[y for y in con if (call(y,cd('getThreshold()'))[0] or '0x')=='0x'];assert not wal or len(con)==len(wal),wal;SFE='a contract wallet' if wal else 'a Safe'
    who=('Its one owner is an ECDSA key' if n==1 else f'All {WD[n]} owners are ECDSA keys' if not con else f'{cap(WD[n-len(con)])} owners are ECDSA keys, and {WD[len(con)]} {"is itself "+SFE if len(con)==1 else ("are contract wallets" if wal else "are themselves Safes")}');assert n-len(con)>=t
    put('title',f'"{cap(w)} forged owner {key} can empty this {t}-of-{n} Safe"');put('severity','MEDIUM')
    put('justification',f'"{cap(w)} forged owner {key} move{"s" if t==1 else ""} all it holds; its owner{"" if n==1 else "s"} can swap in post-quantum signer contracts."');put('category','quantum-exposure')
    put('  proxy_of',f'"{sg}"');put('  upgradeable','"yes"');put('impact','funds-loss');put('evidence_level','executed')
    act=f'Use swapOwner to replace {"the" if n==1 else "each"} ECDSA owner with a post-quantum signer contract that answers isValidSignature({"bytes32" if final else "bytes"},bytes).';assert len(act)<=140;put('action',f'"{act}"')
    all_=part==bal;am=fmt(bal,dec)
    k=tpl(v).replace({'1.3.0':'0xd9db270c1b5e3bd161e8c8503c55ceabee709552','1.4.1':'0x41675c099f32341bf84bfc5382af534df5c7461a'}.get(v,'-none-'),x['m0'])
    k+=q('threshold',[f'call: "{a}"','fn: "getThreshold()(uint256)"',f'is: {t}'],f'{w} owner approval{"" if t==1 else "s"} run{"s" if t==1 else ""} a transaction','what, evidence-2, justification, action, notes')
    k+=q('owners',[f'call: "{a}"','fn: "getOwners()(address[])"','is: ['+', '.join(f'"{y}"' for y in o)+']'],'the one owner' if n==1 else f'the {WD[n]} owners','what, evidence-2, justification, action, notes')
    for i,y in enumerate(o): k+=q(f'owner-{i+1}',[f'code: "{y}"','is: '+('delegation' if C[y]==23 else 'empty' if C[y]==0 else 'contract')],'this owner has an EIP-7702 delegation; its ECDSA key still signs here' if C[y]==23 else 'this owner has no code: a plain ECDSA key' if C[y]==0 else f'this owner is itself {SFE}','what, evidence-2, justification, notes')
    for i,y in enumerate(o):
        if y in con and y not in wal: k+=q(f'owner-{i+1}-need',[f'call: "{y}"','fn: "getThreshold()(uint256)"',f'is: {int(call(y,cd("getThreshold()"))[0],16)}'],'the signatures that Safe needs','action, notes')
    k+=q('version',[f'call: "{a}"','fn: "VERSION()(string)"',f'is: "{v}"'],f'the Safe runs version {v}','notes')
    k+=q('singleton',[f'storage: "{a}"','slot: "0x0"',f'is: "0x{"0"*24}{sg[2:]}"'],'slot 0 names the code the Safe runs, whose source is cited','proxy_of, upgradeable, evidence-1, notes')
    k+=q('nonce',[f'call: "{a}"','fn: "nonce()(uint256)"',f'is: {x["n"]}'],f'the Safe has run {x["n"]:,} transactions, so its owners act','action, notes')
    dfs=bool(x['mods']);mx=None
    if dfs: mx=EXT[a](a,x,n,t) if a in EXT else DFX(a,x,n,t);k+=mx[0]
    else: k+=q('no-modules',[f'call: "{a}"','fn: "getModulesPaginated(address,uint256)(address[],address)"',f'args: ["{F1}", 50]',f'is: [[], "{F1}"]'],'no module is enabled: nothing runs without the owners','what, action, notes')
    if gd:
        assert not call(a,data,ov)[0];k+=q('guard',[f'storage: "{a}"','slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"',f'is: "0x{"0"*24}{x["guard"][2:]}"'],'a transaction guard is set, EthenaSafeGuard','what, action, notes')
        k+=q('guard-sender',[f'call: "{x["guard"]}"','fn: "executorWhitelist(address)(bool)"',f'args: ["{FR}"]','is: true'],'the guard lets 0x352040dc send transactions','what, evidence-2, notes')+plain('sender-key',FR,'that sender has no code').replace('for: [what, action, notes]','for: [what, evidence-2, notes]')
        k+=q('other-sender',[f'call: "{a}"',f'data: "{data}"','from: "0x9999999999999999999999999999999999999999"']+ovt_(a,ov)+['reverts: true'],'the same signatures sent by an unlisted account are refused','what, evidence-3, notes')
        k+=q('guard-rule',[f'source: "{x["guard"]}"','file: EthenaSafeGuard.sol','line: 325','has: "if (!executorWhitelist[msgSender]) {"'],'the guard refuses every other sender','what, evidence-2, notes')+q('guard-off',[f'source: "{x["guard"]}"','file: EthenaSafeGuard.sol','lines: [298, 300]','has: "if (_isDisableGuardOperation(msg.sender, to, data, operation)) {"'],'but anyone may send the removal of the guard once its wait is over','notes')+q('guard-wait',[f'call: "{x["guard"]}"','fn: "timelockDelay()(uint256)"','is: 172800'],'that wait is 172,800 seconds, two days','notes')
    elif og:
        G,OP=OPG[a];k+=q('guard',[f'storage: "{a}"','slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"',f'is: "0x{"0"*24}{G[2:]}"'],'a transaction guard is set; its source is not published','what, action, notes')
        k+=q('operator',[f'call: "{G}"','fn: "operators(address)(bool)"',f'args: ["{OP}"]','is: true'],'the guard names 0x1b5acbc5 an operator','what, action, justification, notes')+plain('operator-key',OP,'that operator has no code').replace('for: [what, action, notes]','for: [what, action, justification, notes]')
        hh='0x1fe36a2f'+list(ov[G]['stateDiff'].values())[1][2:];rc='0xedb88ae9'+ZZ[2:].rjust(64,'0')+f'{1:064x}'
        for i,d_,sa in (('operator-hash',hh,"the operator can post the hash of the owners' next transaction"),('operator-receiver',rc,'and can list a new receiver')):
            assert call(G,d_,None,OP)[0] is not None and not call(G,d_)[0]
            k+=q(i,[f'call: "{G}"',f'data: "{d_}"',f'from: "{OP}"','is: "0x"'],sa,'what, justification, notes')+q(i+'-other',[f'call: "{G}"',f'data: "{d_}"','from: "0x9999999999999999999999999999999999999999"','reverts: true'],'another account cannot','notes')
        no={a:ov[a]};assert not call(a,data,no,FR)[0];k+=q('no-operator',[f'call: "{a}"',f'data: "{data}"',f'from: "{FR}"']+ovt_(a,ov)+['reverts_with: "SafeGuard: receiver not allowed"'],"three owner signatures alone are refused by the guard",'what, evidence-2, evidence-3, justification, notes')
        k+=q('guard-admin',[f'call: "{G}"','fn: "admin()(address)"','is: "0x7e38d7ca404300fac9ca067ee8d9362286517e39"'],"another Safe is the guard's admin",'notes')
        AD='0x7e38d7ca404300fac9ca067ee8d9362286517e39';k+=q('guard-admin-need',[f'call: "{AD}"','fn: "getThreshold()(uint256)"','is: 2'],'that Safe needs two signatures','notes')
        pr='0x46d85211'+f'{0:064x}'+ZZ[2:].rjust(64,'0')+f'{1:064x}';rr_=call(G,pr,None,AD);assert rr_[0] and len(rr_[0])==66 and not call(G,pr)[0]
        k+=q('guard-admin-names',[f'call: "{G}"',f'data: "{pr}"',f'from: "{AD}"',f'is: "{rr_[0]}"'],'it can propose a new operator','notes')+q('guard-wait',[f'call: "{G}"','fn: "TIMELOCK_DELAY()(uint256)"','is: 86400'],'a proposal waits 86,400 seconds, one day','notes')
    elif a in OG:
        GA,GC=OG[a];k+=q('guard',[f'storage: "{a}"','slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"',f'is: "0x{"0"*24}{GA[2:]}"'],"a transaction guard is set, YieldNest's SafeGuard",'what, notes')+q('guard-is-off',[f'call: "{GA}"','fn: "checkTransactionEnabled()(bool)"','is: false'],'the guard is switched off: it checks no transaction at the block','what, notes')+q('guard-admin',[f'call: "{GA}"','fn: "hasRole(bytes32,address)(bool)"',f'args: ["0x839211746851e794805f52097982ec1e4d77a31687f4b1f29ce32d75a83e1706", "{GC}"]','is: true'],GC[:10]+' can switch it on again','notes')
    else: k+=q('no-guard',[f'storage: "{a}"','slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"','is: 0'],'no transaction guard is set','what, notes')
    k+=q('holds',['call: "0xca11bde05977b3631167028862be2a173976ca11"' if eth else f'call: "{tok}"','fn: "getEthBalance(address)(uint256)"' if eth else 'fn: "balanceOf(address)(uint256)"',f'args: ["{a}"]',f'is: {bal}'],f'the Safe holds {am} {sy}','what, evidence-3')
    ovt=ovt_(a,ov)
    if og: ovt+=[f'  "{G}":','    stateDiff:']+[f'      "{sl}": "{vv}"' for sl,vv in ov[G]['stateDiff'].items()]
    k+=q('taken',[f'call: "{a}"',f'data: "{data}"',f'from: "{FR}"']+ovt+[f'is: "0x{1:064x}"'],f'with {w} test {key} set as owner{"" if t==1 else "s"}, {"its signature sends" if t==1 else "their signatures send"}{" (after the operator's two calls)" if og else ""} {"all" if all_ else fmt(part,dec)} of the {sy} to a stranger','what, evidence-3, justification')
    k+=q('refused',[f'call: "{a}"',f'data: "{data}"',f'from: "{FR}"','reverts: true'],'with the real owners the same call is refused','evidence-3, notes')
    if t>1:
        cut=json.loads(json.dumps(ov));sl=list(cut[a]['stateDiff'])[-1];del cut[a]['stateDiff'][sl];r,e=call(a,data,cut,FR);assert not r
        k+=q('one-short',[f'call: "{a}"',f'data: "{data}"',f'from: "{FR}"']+[l for l in ovt if sl not in l]+['reverts: true'],'with one test key fewer among the owners it is refused too','evidence-3, notes')
    sw=cd('swapOwner(address,address,address)',['address']*3,[F1,o[0],'0xca11bde05977b3631167028862be2a173976ca11']);assert call(a,sw,None,a)[0] is not None and not call(a,sw)[0]
    k+=q('swap-run',[f'call: "{a}"',f'data: "{sw}"',f'from: "{a}"','is: "0x"'],'the Safe, on its owners\' approval, can put a contract in an owner\'s place','justification, action, notes')
    k+=q('swap-stranger',[f'call: "{a}"',f'data: "{sw}"','from: "0x9999999999999999999999999999999999999999"','reverts: true'],'nobody else can','action, notes')
    if v=='1.0.0':
        k=k.replace('fn: "getModulesPaginated(address,uint256)(address[],address)"\n  args: ["'+F1+'", 50]\n  is: [[], "'+F1+'"]','fn: "getModules()(address[])"\n  is: []').replace('no transaction guard is set','the slot newer versions use for a guard is empty; version 1.0.0 has no guards')
        assert 'getModules()' in k
    s=s.replace('\nchecks: []','');s=s.replace('\nsources:\n','\nchecks:\n'+k+'sources:\n',1).replace('verdict: reported','verdict: reported\n  rating: MEDIUM',1)
    what=f'This Safe runs any transaction that {w if n>1 else "its one owner signs" } '+(f'of its {WD[n]} owners sign{"s" if t==1 else ""}' if n>1 else '')
    what=what.strip()+f'. {who}. A quantum attacker who derives {"that key" if n==1 else ("one of them" if t==1 else w+" of them")} can take all it holds, above all {am} {sy}.'
    if dfs:
        own_='its one owner, an ECDSA key' if n==1 else f'{w} of its {WD[n]} owners, {"all" if n>2 else "both"} ECDSA keys' if not con else f'{w} of its {WD[n]} owners; {WD[n-len(con)]} are ECDSA keys'
        what=f"This Safe obeys {own_}. A quantum attacker who derives {'that key' if n==1 else 'one of them' if t==1 else 'both' if t==n==2 else w+' of them'} can take all it holds, above all {am} {sy}. {mx[1]}"
        act=mx[2];assert len(act)<=140,len(act);put('action',f'"{act}"')
        if mx[3]: put('justification',f'"{cap(w)} forged owner {key} move{"s" if t==1 else ""} all it holds; its owner{"" if n==1 else "s"} can {mx[3]} and change signers."')
    if gd:
        what=f"This Safe runs any transaction that {w} of its {WD[n]} owners sign and a listed account sends. All of them are ECDSA keys. A quantum attacker who derives {w} owner keys and that account's can take all it holds, above all {am} {sy}.";put('title',f'"{cap(WD[t+1])} forged keys can empty this {t}-of-{n} Safe"');put('justification',f'"{cap(w)} forged owner keys and a sender key move all it holds; its owners can swap in post-quantum signer contracts."')
        act="Swap each owner for a post-quantum signer contract, and list a post-quantum account as the sender in the guard.";put('action',f'"{act}"')
    if og:
        what=f"This Safe runs what three of its six owners sign, once an operator of its guard has posted that transaction and listed the receiver. A quantum attacker who derives three owner keys and the operator's can take all it holds, above all {am} {sy}.";put('title','"Four forged keys can empty this 3-of-6 Safe, its guard included"');put('justification','"Three forged owner keys and the guard operator\'s move all it holds; its owners can swap in post-quantum signer contracts."')
        act="Swap each owner for a post-quantum signer contract, and make a post-quantum account the guard's operator.";put('action',f'"{act}"')
    what=what.replace('obeys two of its two owners, both ECDSA keys','obeys both its owners, ECDSA keys')
    if len(what)>300 and not dfs: what=what.replace(' runs any transaction that',' obeys').replace(' sign.','.')
    assert len(what)<=300
    src='recovers each owner\'s signature with ECDSA and then asks only whether that address is an owner.'
    dl=(', none with code' if not dele else (f'; {WD[len(dele)] if len(dele)<n else "all"} of them carr{"ies" if len(dele)==1 else "y"} an EIP-7702 delegation' if n>1 else ', a key with an EIP-7702 delegation')) if n>1 else (', a plain key' if not dele else ', a key with an EIP-7702 delegation')
    if con: dl=f'; {WD[n-len(con)]} are keys and {WD[len(con)]} {"is itself "+SFE if len(con)==1 else ("are contract wallets" if wal else "are themselves Safes")}'
    if gd: dl=f'; its [guard]({E}{x["guard"]}#code) also needs a listed sender. All are ECDSA keys'
    if og: dl=f'; its [guard]({E}{G}#code) also refuses what no operator has posted. All seven are plain keys'
    ev=[f'[checkNSignatures]({E}{sg}#code) {src}',f'[This Safe]({E}{a}#readProxyContract) needs {"its one owner" if n==1 else w+" of its "+WD[n]+" owners"}{dl}.',
        f'In a simulation, {w} test {key} in the owner{"" if t==1 else "s"}\'{"s" if t==1 else ""} place{"" if t==1 else "s"} make{"s" if t==1 else ""} the Safe send {"all its" if all_ else fmt(part,dec)} [{sy}]({E+a if eth else f'{E}{tok}?a={a}'}) to a stranger; with its real owner{"" if n==1 else "s"} it refuses the same call.']
    for y in ev: assert len(re.sub(r'\[([^\]]*)\]\([^)]*\)',r'\1',y))<=200,y
    dep=sum(u for u,_,_ in big(a))
    HOLD=('- What it holds, by our price list: '+', '.join(f'{sy_} worth ${u_:,.0f}' for u_,_,sy_ in big(a)[:6])+'.' if a in PL else '- `value.usd` counts what the Safe holds.' if eth else f"- `value.usd` counts only the tokens our tool prices. The Safe's deposits in Aave, Spark or large vaults were worth about ${dep:,.0f} at the block, by those protocols' own prices.")+(chr(10)+SH[a] if a in SH else '')
    ck=s.split('### Checks')[1].split('### History')[0].strip();s=s[:s.index('## What happens')]+f'''## What happens

{what}

## Evidence

'''+'\n'.join('- '+y for y in ev)+f'''

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count {t} valid owner approval{"" if t==1 else "s"}, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature({"bytes32" if final else "bytes"},bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

{ck}
{'' if not con else ("- The owners that are contract wallets are not needed for the attack: the plain keys are enough. Who controls them was not read; they have to change their own keys too, or the owners replace them." if wal else f'- An owner that is itself {SFE} is not needed for the attack: the plain keys are enough. Its own owners have to swap their keys too, or the owners replace it.')+chr(10)}{mx[4] if dfs else "- No module is enabled. A guard is set, YieldNest's SafeGuard, but it is switched off at the block. When it is on, it lets only listed calls through. It adds no key that moves the money." if a in OG else '- No module is enabled. The guard 0x3f34df04 has no published source. It was read from its code and tried with calls: it refuses a sender that is no owner, delegatecalls, a receiver that is not listed, and any transaction whose hash no operator posted. Its operators post the hash and list receivers at once, with no wait. Its admin, the 2-of-3 Safe 0x7e38d7ca, can name an operator after one day; that way needs one forged key more.' if og else '- No module and no guard at the block, so no other key set moves the money.' if not gd else '- No module is enabled. The guard belongs to 0xa07591b0, who lists the senders. Owner signatures alone can also remove the guard after its wait of two days, so the sender key only saves the attacker that time.'}
{HOLD}
- The simulation writes test keys into the owner list{", and into the guard what the operator's two calls write; the owner who sends is one of the test keys" if og else ""} and changes nothing else.{"" if all_ else " A transfer of the whole balance fails, because the deposit backs a debt; the amount in the simulation is what passed, not the most that can leave."}

### Questions

- Whose money is it: the owners' own, or deposits of other people? The chain does not show it. The rating does not depend on it, because the owners can change the signers.

### History

- {'2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).' if a in PL else '2026-12-30: filed for #6610, from the list of Safes with large deposits (#209).'}
'''
    open(p,'w').write(s);return a,p.split('/')[-1]+f' {sy} {am} {"all" if all_ else "part"} ${dep/1e6:.1f}M'
if __name__=='__main__':
    L=sys.argv[1:]
    for a in L:
        try: print(*one(a),flush=True)
        except Exception as e: print(a,'ERR',type(e).__name__,str(e)[:200],flush=True)
