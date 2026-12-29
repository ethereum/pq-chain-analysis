import sys;ARG=sys.argv[1:];sys.argv=['x']
import g3
from g3 import *
for f in ('w5-av','w6'):RES.update(yaml.safe_load(open(f'/tmp/w9/{f}.yaml')) or {})
if os.path.exists('/tmp/w9/w5-v59d.yaml'):RES.update(yaml.safe_load(open('/tmp/w9/w5-v59d.yaml')))
WE='0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2';WB='0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
SY.update({WE:('WETH',18),WB:('WBTC',8)})
key=lambda x:[k for k in RES if k[2:10]==x][0]
def put(x,sev,title,just,act,what,ev1,ev2,ev3,mech,extra,ctl,whose=None,project=None,question=None,notes='',proxy=None,partial=False,takes=None,whose_src=''):
    """ctl: list of (key in RES, id, expected 'rev' or None for unchanged balance, says, for)"""
    a=key(x);f=sc(x);r=RES[a];t=r['t'];sy,dec=SY[t];s=open('/tmp/w9/sc/'+f).read()
    C=[k for k,v in r['take'].items() if len(str(v.get('code','')))>200][0] if r.get('X') is None else r['X']
    tgt=t or M;bfn='balanceOf(address)(uint256)' if t else 'getEthBalance(address)(uint256)'
    G=extra+whose_src+call('held',tgt,f'  fn: {bfn}\n  args: ["{a}"]\n  is: {r.get("held") or r["amt"]}\n',f"the contract's {sy}, {dec} decimals",'evidence-2')
    G+=call('taken',C,'  data: "0x00000000"\n'+ovr(r['take'])+f'  is: "{r["r_take"]}"\n',takes,'what, evidence-2, justification')
    for k,i,ex,says,fo in ctl:
        z=r['r_'+k];G+=call(i,C,'  data: "0x00000000"\n'+ovr(r[k])+('  reverts: true\n' if z[:3]=='ERR' else f'  is: "{z}"\n'),says,fo)
    for k,v in dict(title=q(title),severity=sev,category='quantum-exposure',impact='funds-loss',evidence_level='executed',justification=q(just),action=q(act)).items(): s=setf(s,k,v)
    if whose:s=setf(s,'whose',whose,'  ')
    if project:s=setf(s,'project',project,'  ')
    if proxy:s=setf(s,'proxy_of',q(proxy),'  ')
    rel=[os.path.basename(p)[:-3] for p in glob.glob(WT+f'fixed/*{x}*')+glob.glob(WT+f'findings/*{x}*')]
    s=s.replace('sources:\n','checks:\n'+G+'sources:\n',1).replace('related: []','related: ['+', '.join(sorted(rel))+']')
    k=re.search(r'### Checks\n\n(.*?)(?=\n### |\Z)',s,re.S).group(1).strip();Q=f'\n### Questions\n\n{question}\n' if question else ''
    s=s[:s.index('## What happens')]+f'## What happens\n\n{what}\n\n## Evidence\n\n{ev1}\n{ev2}\n{ev3}\n\n## Reviewer notes\n\n### Mechanism\n\n{mech}\n\n### Checks\n\n{k}\n{notes}- The rating follows the split proposed to the census on #209 on 2026-12-29.\n{Q}\n### History\n\n- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.\n- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.\n'
    open(WT+'triage/'+f,'w').write(s)
    vis=lambda e:len(re.sub(r'\]\([^)]*\)',']',e));bad=[n for n,v,m in(('title',len(title),80),('just',len(just),120),('act',len(act),140),('what',len(what),300),('e1',vis(ev1),200),('e2',vis(ev2),200),('e3',vis(ev3),200)) if v>m];print(f,bad or 'lengths ok')
ln=lambda t,a:f'[{t}]({E}{a}#code)'
def two():
    for x in('d5a21a6a','4aa4568e'):
        a=key(x);nxv_(a,sc(x),RES[a]['n'],owners(a),'')
    a=key('e2d86d99')
    make(a,sc('e2d86d99'),"A quantum attacker with three owner keys empties this fixed-owner wallet",JF(3),ACT,
 f"This wallet makes a payment when three of its five owners sign it with ECDSA, and the attacker may send it. No function changes the owners. A quantum attacker who recovers three owner keys sends its {fmt(RES[a]['amt'],18)} ETH to itself.",
 f"- {ln(chr(84)+'he wallet’s code'.replace('’',chr(39)),a)} recovers each signature with ecrecover and requires three listed owners in increasing order.",
 f"- {ln('Its five functions',a)} include none that adds, removes or replaces an owner.",
 "Unverified code in the layout of SimpleMultiSig, read from the disassembly. execute hashes the payment, a counter and the sender named to make it, recovers each signature, and makes the call. The sender can be any account, so an attacker names its own.\n\nThe owners are set at deployment and nothing writes them later. The only thing they can do is move the money, which is what this card's action asks.",
 old('e2d86d99',{'dispatch':['evidence-3','justification','what'],'executor':['what'],'ecrec':['evidence-1','what','justification'],'order':['evidence-1'],'owners':['what'],'no1271a':['notes']}),
 thr(a,'threshold()(uint256)',3),question=WQ)
    a=key('794c60af')
    make(a,sc('794c60af'),"A quantum attacker with two signer keys empties this fixed-signer wallet",JF(2),ACT,
 f"This wallet sends ETH or tokens when one of its three signers calls it with another signer's ECDSA signature. No function changes the signers. A quantum attacker who recovers two of the keys sends its {fmt(RES[a]['amt'],18)} ETH to itself.",
 f"- [The wallet's code]({E}{a}#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.",
 f"- [Its seven functions]({E}{a}#code) include none that adds, removes or replaces a signer.",
 "Unverified code, read from the disassembly. The ETH send (0x97f6c448) hashes the word ETHER, the recipient, the amount, an expiry and a sequence number, recovers the signer, and requires it to be listed and different from the caller. The attacker needs one key to send the transaction and one to sign.\n\nThe signers are set at deployment and nothing writes them later. The only thing they can do is move the money, which is what this card's action asks.",
 old('794c60af',{'dispatch':['evidence-3','justification','what'],'recover':['what','evidence-1','justification'],'callersigner':['evidence-1','what'],'otherthancaller':['evidence-1','what'],'s0':['notes'],'s1':['notes'],'s2':['what'],'s3':['what'],'no1271a':['notes']}),'',question=WQ)
    a=key('3ef1c813');F='src/RelayContract.sol'
    put('3ef1c813','MEDIUM',"One forged controller key empties this relay wallet","One forged key takes everything; the controller can't be changed, so its holder must move the money.",
 "Have the controller's holder move the money to a wallet that checks post-quantum signatures.",
 "This wallet runs any call that its one controller key signs with ECDSA, and anyone may submit it. The controller was set once and can never be changed. A quantum attacker who recovers that key sends the wallet's 125.49 WETH to itself.",
 f"- {ln('isVerifiedController',a)} recovers the signature with ecrecover and accepts only the stored controller.",
 f"- In a simulation, one test key set as controller sends all 125.49 WETH of [the wallet]({E}{a}) to the attacker; a call without its signature moves nothing.",
 f"- {ln('setController',a)} works only while no controller is set, and one is set.",
 "executeTransaction (RelayContract.sol 87) is open to any caller. It hashes the recipient, the data and the value, recovers the signer (128) and makes the call.\n\nThere is no owner, no upgrade and no delegatecall. The only thing the controller can do is sign the money away, which is what this card's action asks: MEDIUM.",
 old('3ef1c813',{'cmp':['evidence-1','what'],'rec':['evidence-1'],'exec':['what'],'once':['evidence-3','what','justification'],'ctrl':['evidence-3','what'],'ctrlcode':['notes']})
 +src('recover',a,F,128,'return ecrecover(prefixedHash, signature.v, signature.r, signature.s);','the signature is recovered with ecrecover','evidence-1, what, justification'),
 [('short','unsigned',None,'the same call without a valid signature moves nothing','evidence-2'),('real','not-listed',None,"without the test key as controller, the same call is refused",'notes')],
 question=WQ,takes="with a test key as controller, one signature sends the wallet's whole WETH to the attacker")
    a=key('ec0377a6');S_='0x3afa86022a76e8ca6db1b530a93e33de2081428e';F='DEXVaultV1.sol'
    put('ec0377a6','MEDIUM',"Two forged signer keys pay out this exchange vault's deposits","Two forged keys withdraw users' deposits up to the limits; the owner Safe can upgrade the vault's code.",
 "Upgrade the vault to check post-quantum signatures; until then the owner can move the deposits out itself.",
 "This vault holds an exchange's deposits and pays out when two of its three signers sign a withdrawal with ECDSA; anyone may submit it. A quantum attacker who recovers two of the keys withdraws the deposits, up to the limit per payment and per day.",
 f"- {ln('withdrawERC20',S_)} recovers each signature with ECDSA and requires two different stored signers. It doesn't check the caller.",
 f"- In a simulation, two test keys send the 142,000 USDT that one payment may move from [the vault]({E}{a}) to the attacker; with one signature it fails.",
 f"- The owner, [a Safe with 3 of 5 owners]({E}0xd2f73c7a0e63294953382350c06c2d87f0242a19), can upgrade the vault or withdraw everything.",
 "withdrawERC20 (DEXVaultV1.sol 263) and withdrawETH (186) check a limit per payment and per day, hash the payment with the vault's address and a request number, recover both signers and pay. USDT moves at most 142,000 per payment and 284,000 per day.\n\nchangeSigners (399) only installs other ECDSA keys. The fix is new code: _authorizeUpgrade (422) lets the owner Safe install it, so MEDIUM.",
 old('ec0377a6',{'ecdsa-erc20':['what','evidence-1','justification'],'ecdsa-eth':['what'],'two':['evidence-1'],'allowed':['evidence-1','what'],'signers':['what'],'owner':['evidence-3','justification'],'safethr':['evidence-3'],'safeowners':['evidence-3'],'ownerexit':['evidence-3','action'],'deposits':['whose','what']})
 +src('upgrade',S_,F,422,'function _authorizeUpgrade(address) internal override onlyOwner {}','the owner installs new code','evidence-3, action, justification')
 +src('limit',S_,F,288,'require(amount <= tokenWithdrawLimit[token]','each payment has a limit','what, justification')
 +call('daily',a,f'  fn: dailyWithdrawLimit(address)(uint256)\n  args: ["{UT}"]\n  is: 284000000000\n','the daily USDT limit, 6 decimals','what, notes'),
 [('short','one-short',None,'with one signature the payment is refused','evidence-2'),('dup','same-twice',None,'one signature given twice does not count as two','notes'),('real','not-listed',None,'without the test keys on the list, the same call is refused','notes')],
 whose='users',proxy=S_,takes="with two test keys as signers, their signatures send 142,000 USDT to the attacker")

def off(i,a,data,fr,says,fo): return call(i,a,f'  data: "{data}"\n  from: "{fr}"\n  is: "0x"\n',says,fo)
bc=lambda i,a,has,says,fo,absent=False:f'- id: {i}\n  bytecode: "{a}"\n  has: "{has}"\n'+('  absent: true\n' if absent else '')+f'  says: {q(says)}\n  for: [{fo}]\n'
nl=('real','not-listed',None,'without the test key on the list, the same call is refused','notes')
def three():
    I='0x05de8ecffcdf28304bfe8f1bb418fbfe6da3fe67'
    for x in('a2a4bcc3','9bf1fde5'):
        a=key(x);ad=decode(['address[]'],bytes.fromhex(ec(a,'0x'+sel('getAllAdmins()'))[2:]))[0];am=fmt(RES[a]['amt'],6)
        put(x,'MEDIUM',"One forged admin key empties this thirdweb account","One forged ECDSA admin key takes everything; the admin can add a contract admin and remove itself.",
 "Add a contract account that checks post-quantum signatures as an admin, then remove the old admin key.",
 "This thirdweb account obeys whatever its one admin signs with ECDSA, and anyone may submit the signed request. A quantum attacker who recovers the admin's key adds itself as an admin and sends the account's money to itself.",
 f"- {ln('verifySignerPermissionRequest',I)} recovers the signer with ECDSA and accepts any admin.",
 f"- In a simulation, one signature of a test admin makes the attacker an admin, which then takes all {am} USDT of [the account]({E}{a}); another key's signature is refused.",
 f"- {ln('execute',I)} takes direct calls from an admin, so an admin can be a contract that never signs with ECDSA.",
 "setPermissionsForSigner (AccountPermissions.sol 57) is open to any caller. It recovers the request's signer (145), requires an admin (146) and adds or removes an admin. User operations are checked the same way (AccountCore.sol 215).\n\nThe fix is in place: the admin signs a request that adds a contract account as admin, and that one removes the old key. An admin that is a contract calls execute directly (Account.sol 46). The card rates one account.",
 src('recover',I,'AccountPermissions.sol',229,'return _hashTypedDataV4(keccak256(_encoded)).recover(_signature);','the request signer is recovered with ECDSA','what, evidence-1, justification')
 +src('admin',I,'AccountPermissions.sol',146,'isAdmin(signer);','any admin is accepted','evidence-1, what')
 +src('userop',I,'AccountCore.sol',215,'address signer = hash.recover(userOp.signature);','user operations are checked with ECDSA too','notes')
 +src('direct',I,'Account.sol',46,'isAdmin(msg.sender)','an admin may call the account directly','evidence-3, action, justification')
 +call('admins',a,'  fn: getAllAdmins()(address[])\n  is: '+json.dumps(list(ad))+'\n','the account has one admin','what')
 +f'- id: admin-code\n  code: "{ad[0]}"\n  is: empty\n  says: "the admin is a plain key"\n  for: [what]\n',
 [('short','other-key',None,"another key's signature is refused",'evidence-2'),nl],whose='users',question=None,proxy=I,takes="with a test key as admin, its one signature adds the attacker as admin, which takes the account's whole USDT",
 whose_src=src('own',I,'Account.sol',111,'onlyAdminOrEntrypoint','only the admin, or an operation it signs, moves the money: it is the admin\'s own','whose'))
    a=key('5dc76fd1');F='contracts/WrapMultisig.sol'
    put('5dc76fd1','CRITICAL',"Three forged keys take the tokens locked in Wrap's Tezos bridge","Three forged keys take users' locked tokens; the check can't be changed and users can't leave without the signers.",
 "Move the locked tokens to a new bridge contract that checks post-quantum signatures.",
 "Wrap's bridge locks tokens that users wrapped on Tezos and releases them when three of its five owners sign with ECDSA; anyone may submit the signatures. A quantum attacker who recovers three owner keys releases everything to itself.",
 f"- {ln('_checkSignatures',a)} recovers each signature with ECDSA and requires three listed owners.",
 f"- In a simulation, three test keys release all 2.72 WBTC of [the bridge]({E}{a}) to the attacker; with one signature fewer it fails.",
 f"- {ln('swapOwner',a)} lets the administrator Safe replace an owner, but a new owner signs with ECDSA too, and nothing upgrades the code.",
 "execTransaction (WrapMultisig.sol 151) is open to any caller. It marks the named Tezos operation as used, checks the signatures and makes the call. It doesn't check the operation itself, so the attacker names one that never happened.\n\nThe administrator, a Safe with four of six owners, can change the owners, never the check. A holder of wrapped tokens gets them back only through the owners' signatures, so not all users can move: CRITICAL. The bridge also holds USDC, USDT, WETH, DAI and LINK.",
 old('5dc76fd1',{'ecdsa':['what','evidence-1','justification'],'isowner':['evidence-1'],'exec':['what'],'wrap':['whose','what'],'swap':['evidence-3','justification'],'auth':['evidence-3'],'owners':['what'],'threshold':['what','evidence-1','justification'],'admin':['evidence-3'],'adminswap':['evidence-3'],'safethr':['notes'],'direct':['justification','notes']}),
 [('short','one-short',None,'with one signature fewer the release is refused','evidence-2'),('dup','same-twice',None,'one signature given twice does not count as two','notes'),nl],whose='users',takes="with three test keys as owners, their signatures release the bridge's whole WBTC to the attacker")
    a=key('4d1be6c3');S_='0x9ac0c8bade28dfe1f44ae4fd75465e3cce6f0152';F='contracts/contracts/SunperpVault.sol'
    put('4d1be6c3','MEDIUM',"Forged validator keys pay out Sunperp's vault to an attacker","Forging an operator key and three validator keys pays out users' deposits; the upgrader Safe can install new code.",
 "Upgrade the vault to check post-quantum signatures, and give the operator role to a post-quantum account.",
 "Sunperp's vault holds traders' deposits. It pays a withdrawal when an operator account sends it with ECDSA signatures of all three validators. A quantum attacker who recovers an operator's key and the three validators' keys pays everything to itself.",
 f"- {ln('verifyValidatorSignature',S_)} recovers each signature with ECDSA and needs the full power of a stored validator set.",
 f"- In a simulation, an operator's call with three test validators' signatures sends all 207,694 USDT of [the vault]({E}{a}) to the attacker; with one signature fewer it fails.",
 f"- The [upgrader]({E}0x09d2fa4c9536c58a672b469e017654e9d61b4923), a Safe, can install new code.",
 "withdraw (SunperpVault.sol 215) requires OPERATE_ROLE. Its two holders are plain accounts, so an attacker recovers their keys as well. The hourly limit is 2,000,000 USDT, more than the vault holds.\n\nA new validator set would sign with ECDSA too, so the fix is new code: the upgrader installs it, MEDIUM.",
 old('4d1be6c3',{'recover':['what','evidence-1','justification'],'match':['evidence-1'],'full':['evidence-1','what'],'set3':['what'],'deposit':['whose','what'],'upgrader':['evidence-3','justification','action'],'upgradefn':['evidence-3','justification','action'],'withdraw':['what'],'opcount':['notes','what']})
 +f'- id: operator-code\n  code: "{RES[a]["X"]}"\n  is: empty\n  says: "the operator that sends the simulated withdrawal is a plain account"\n  for: [what, justification]\n'
 +call('upgrader-safe','0x09d2fa4c9536c58a672b469e017654e9d61b4923','  fn: getThreshold()(uint256)\n  is: 2\n','the upgrader is a Safe that needs two signatures','evidence-3, justification'),
 [('short','one-short',None,'with one signature fewer the withdrawal is refused','evidence-2'),('dup','same-twice',None,'one signature given twice does not count as two','notes'),nl],whose='users',proxy=S_,takes="with three test keys as the validator set, an operator's withdrawal sends the vault's whole USDT to the attacker")
    a=key('850a21e4');S_='0xbee121b1fcdfd271de5746aa1a697c131cb33bde';F='src/AssetVault.sol'
    put('850a21e4','MEDIUM',"Forged validator keys pay out this asset vault to an attacker","Forging an operator key and four validator keys pays out the deposits; the vault's code can be upgraded.",
 "Upgrade the vault to check post-quantum signatures, and give the operator role to a post-quantum account.",
 "This vault holds deposits and pays a withdrawal when an operator account sends it with ECDSA signatures of all four validators. A quantum attacker who recovers an operator's key and the four validators' keys pays the vault out to itself.",
 f"- {ln('_verifyValidatorSignature',S_)} recovers each signature with ECDSA and needs the power stored for the set, all of its keys.",
 f"- In a simulation, an operator's call with four test validators' signatures sends 135,577 USDT of [the vault]({E}{a}) to the attacker at once; with one signature fewer it fails.",
 f"- {ln('_authorizeUpgrade',S_)} lets the holder of the upgrade role, a contract, install new code.",
 "requestWithdraw (AssetVault.sol 410) requires OPERATOR_ROLE. Its holders are plain accounts, so an attacker recovers their keys as well. One withdrawal pays at most 80% of a token's balance at once; more waits for a challenge period, and the allowance refills with time.\n\nA new validator set would sign with ECDSA too, so the fix is new code: the upgrade role's holder installs it, MEDIUM.",
 old('850a21e4',{'recover':['what','evidence-1','justification'],'match':['evidence-1'],'withdraw':['what']})
 +call('set-required',a,'  fn: validatorRequiredPowers(bytes32)(uint256)\n  args: ["0x93db2fd75eb65d34d0c3b0bb81311076d35fed7aef771f58cd68dc9df24533ff"]\n  is: 80\n','the set in use needs power 80, all four keys of power 20','what, evidence-1, justification')
 +f'- id: set-log\n  logs: "{a}"\n  topic: "0x69ed361dd8367cb9f4ff4a266ac08a848390b6b32913193f8f1adca2ff9a08d2"\n  from: 26691841\n  to: 26691841\n  count: 1\n  has: "ac289f8de76ab562f21158646ae2cf8558e99983"\n  says: "the log that added the set names four validators"\n  for: [what]\n'
 +call('operator-role',a,f'  fn: hasRole(bytes32,address)(bool)\n  args: ["0x{keccak(b"OPERATOR_ROLE").hex()}", "{RES[a]["X"]}"]\n  is: true\n','the simulated sender holds the operator role','what')
 +f'- id: operator-code\n  code: "{RES[a]["X"]}"\n  is: empty\n  says: "that operator is a plain account"\n  for: [what, justification]\n'
 +src('upgrade',S_,F,222,'internal override(UUPSUpgradeable) onlyRole(UPGRADE_ROLE) {}','the upgrade role installs new code','evidence-3, justification, action')
 +call('upgrader',a,f'  fn: hasRole(bytes32,address)(bool)\n  args: ["0x{keccak(b"UPGRADE_ROLE").hex()}", "0x88bf2c372aafb1eef3d1e4d4716ebcc924d8cfcf"]\n  is: true\n','0x88bf2c37 holds the upgrade role','evidence-3, justification')
 +'- id: upgrader-code\n  code: "0x88bf2c372aafb1eef3d1e4d4716ebcc924d8cfcf"\n  is: contract\n  says: "that holder is a contract"\n  for: [evidence-3]\n',
 [('short','one-short',None,'with one signature fewer the withdrawal is refused','evidence-2'),('dup','same-twice',None,'one signature given twice does not count as two','notes'),nl],whose='users',proxy=S_,whose_src=src('deposit',S_,F,115,'address indexed forAccount','deposits are credited to an account','whose, what'),takes="with four test keys as the validator set, an operator's withdrawal sends 135,577 USDT to the attacker")
def four():
    a=key('98a4def7');I='0xf825e70c23668b55d92f52f466f7323195aab48c';O='0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859'
    put('98a4def7','MEDIUM',"One forged signer key pays out this cross-chain vault's deposits","One forged key pays the vault out to anyone; its owner can upgrade the code.",
 "Upgrade the vault to check a post-quantum signature on fast withdrawals.",
 "This vault holds deposits for a cross-chain hub and pays a fast withdrawal when its one stored signer approves it with ECDSA. The user named in it can be anyone. A quantum attacker who recovers that key pays the vault out to its own account.",
 f"- {ln('The code',I)} takes a FastWithdrawalPermit signed by the named user and by the stored signer.",
 f"- In a simulation, a test key as signer sends 82,077 USDT, all but two cents of [the vault]({E}{a})'s USDT, to an attacker who never deposited; with another key it fails.",
 f"- Its [owner]({E}{O}), one account, can upgrade the code; anyone else is refused.",
 "Unverified code, read from the disassembly. The fast withdrawal (0xcc090b38) builds a typed hash over a nonce, the chain, the token, the amount, the user and the caller, recovers the user's and the signer's signatures, and pays. It reads no balance of the user on this chain: the hub elsewhere keeps the accounts and the signer vouches for them.\n\nThe owner can also replace the signer, but only by another ECDSA key. The fix is an upgrade: MEDIUM.",
 old('98a4def7',{'signer':['what','evidence-1'],'signer-code':['what'],'withdraw-selector':['evidence-1','notes'],'withdraw-tx':['what'],'set-signer-owner':['notes'],'owner':['evidence-3'],'upgrade-owner':['evidence-3','justification','action'],'upgrade-other':['evidence-3']})
 +bc('permit',I,b'FastWithdrawalPermit(uint256 non'.hex(),'the code hashes a FastWithdrawalPermit','evidence-1, what'),
 [('short','other-key',None,"another key's signature is refused",'evidence-2'),nl],whose=None,question="Do all of the vault's deposits belong to the hub's users? The code credits deposits to accounts, but the hub that keeps them was not read.",proxy=I,takes="with a test key as signer, one permit sends the vault's USDT to an account that never deposited")
    a=key('5978c615')
    put('5978c615','CRITICAL',"One forged signer key drains this vault of its users' deposits","One forged key takes users' deposits, 20 ETH in one day; nothing can change the key or the check.",
 "Stop taking deposits, pay users back, and open a new vault that checks post-quantum signatures.",
 "This vault holds its users' deposits and pays a withdrawal when one stored key signs it with ECDSA. No function replaces that key. A quantum attacker who recovers it signs withdrawals to itself until the vault is empty.",
 f"- [The code]({E}{a}#code) recovers the signature with ecrecover and compares the signer with one stored address.",
 f"- In a simulation of a new day, a test key as signer sends 20 of [the vault]({E}{a})'s 63 ETH to the attacker; another key is refused.",
 f"- [The code]({E}{a}#code) reads the stored signer in two places and writes it in none.",
 "Unverified code, read from the disassembly. The withdrawal (0x11bd1621) hashes the amount, a withdrawal number, the currency, a second hash and the recipient, recovers the signer and pays. A limit applies per day and anyone can start the next day's: 20 ETH passes in the simulation, 25 ETH doesn't.\n\nThe owner can pause for up to seven days at a time and store another public key, which the check doesn't read. It can't move the money. Users leave only through the same signer, so CRITICAL.",
 old('5978c615',{'signer-slot':['what','evidence-3'],'signer-compare':['what','evidence-1','justification'],'allgas':['evidence-1'],'signer-eoa':['notes'],'userid':['whose','what'],'owner-imm':['notes'],'user-tx':['what','action']})
 +bc('no-write',a,'600b60006101000a815481','no instruction sequence writes an address to the signer\'s slot','evidence-3, justification, what',True)
 +bc('daily',a,'4572726f72207769746864726177616c206c696d6974','a withdrawal above the daily limit reverts with Error withdrawal limit','justification, notes'),
 [('short','other-key',None,"another key's signature is refused",'evidence-2'),nl],whose='users',takes="with a test key as signer and the daily limit due for reset, one signature sends 20 ETH to the attacker")
    us="USDC's own transfer by signature asks a contract holder's isValidSignature, and pays when it says yes."
    ctl=[('other','other-key',None,"another key's signature is refused",'evidence-2'),('real','not-listed',None,'without the test key registered, the same transfer is refused','notes')]
    a=key('2e69797d');AD='0xc493f943a1fd910d01dcabea86e61415ce43e787';R='e2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70';SG='71ee594280e058006a33e9b25b31ce3abf91a7d0'
    put('2e69797d','LOW',"One forged signer key signs away this contract's tokens","One forged key signs the contract's USDC away; its admin can revoke both signers' role.",
 "Revoke the signer role from both ECDSA keys, and put post-quantum signature checks in a new contract.",
 "This contract tells other contracts whether a message is signed for it. It says yes when ECDSA recovers one of its two registered signers. A quantum attacker who recovers either key signs transfers of the contract's tokens to itself.",
 f"- {ln('isValidSignature',a)} recovers the signer with ECDSA and accepts a holder of the signer role.",
 f"- In a simulation, one signature of a test signer moves all 175,025 USDC of [the contract]({E}{a}) to the attacker through USDC's transfer by signature; another key is refused.",
 f"- The [admin]({E}{AD}) can revoke the signer role; anyone else is refused.",
 us+" Any account can submit it. Markets that ask the same question, where the contract has approved them, would sell its other tokens the same way.\n\nThe admin is one account. Revoking the role from both keys stops the signatures at once, one known operator changing a setting: LOW.",
 old('2e69797d',{'isvalidsel':['what','evidence-1'],'rolecheck':['what','evidence-1'],'signer-is':['what'],'signer-code':['what'],'admin':['evidence-3','justification']})
 +call('signers-two',a,'  fn: getRoleMemberCount(bytes32)(uint256)\n  args: ["0x'+R+'"]\n  is: 2\n','two keys hold the signer role','what')
 +call('signer-two',a,'  fn: getRoleMember(bytes32,uint256)(address)\n  args: ["0x'+R+'", 1]\n  is: "0xeddbdcd74f3e4a8c7435b380ef4866631051cd19"\n','the second signer','what')
 +'- id: signer-two-code\n  code: "0xeddbdcd74f3e4a8c7435b380ef4866631051cd19"\n  is: empty\n  says: "the second signer is a plain key"\n  for: [what]\n'
 +off('revoke-two',a,'0xd547741f'+R+'0'*24+'eddbdcd74f3e4a8c7435b380ef4866631051cd19',AD,'the admin can revoke the second signer too','evidence-3, justification, action')
 +off('revoke',a,'0xd547741f'+R+'0'*24+SG,AD,'the admin can revoke the signer','evidence-3, justification, action')
 +call('revoke-other',a,'  data: "0xd547741f'+R+'0'*24+SG+'"\n  from: "0x000000000000000000000000000000000000dEaD"\n  reverts: true\n','anyone else is refused','evidence-3'),
 ctl,question="Whose money is it? The code and the holdings look like a trading firm's, but nothing on chain shows it. The rating does not depend on it.",takes="with a test key holding the signer role, one signature moves the contract's whole USDC to the attacker")
    a=key('33b41fe1');I='0x53ca894d205fce72e3fa094432520f44347deae6';SF='0x9f8102b1bb05785bad2874f2c7b1aaea4c6d976a'
    put('33b41fe1','MEDIUM',"One forged key signs away this trading contract's tokens","Any one of three keys fixed in the code signs the money away; the admin Safe can install new code.",
 "Upgrade the contract to accept only a post-quantum signature, and drop the three fixed keys.",
 "This contract tells other contracts whether a message is signed for it. It says yes when ECDSA recovers any of three keys fixed in its code. A quantum attacker who recovers one of them signs transfers of the contract's tokens to itself.",
 f"- {ln('The code',I)} recovers the signer with ecrecover and compares it with three fixed addresses.",
 f"- In a simulation, one signature of a test key moves all 438,298 USDC of [the contract]({E}{a}) to the attacker through USDC's transfer by signature; another key is refused.",
 f"- The [admin Safe]({E}{SF}), three of four owners, can install new code.",
 us+" Any account can submit it. Before the check the code binds the message to this contract's address, unless the 1inch router asks.\n\nThe three keys can also move the money by direct calls, so an attacker holding one needs no signature at all. No setting removes a key: they are constants, and the simulation replaces the first one in the code. The fix is an upgrade by the Safe: MEDIUM.",
 f'- id: impl\n  storage: "{a}"\n  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"\n  is: "0x000000000000000000000000{I[2:]}"\n  says: "the proxy runs this code"\n  for: [proxy_of, notes]\n'
 +bc('recover',I,'6080915f935282805260015afa','the signer is recovered by the ecrecover precompile','evidence-1, what')
 +''.join(bc(f'key{i}',I,'7f000000000000000000000000'+k,f'key 0x{k[:8]} is a constant in the code','what, evidence-1, justification') for i,k in enumerate(('c2896016249ac195b0127a02b20192147f777fad','38f038b7b6de627e61d81fdb26402a5a4ae51b0c','e684311f0767e4b5376596c9543ba35c80d684f1'),1))
 +old('33b41fe1',{'admin':['evidence-3'],'pa-src':['evidence-3','justification','action'],'pa-owner':['evidence-3','justification'],'safe-th':['evidence-3'],'safe-owners':['evidence-3'],'k1-code':['what']}),
 ctl,whose=None,proxy=I,question="Whose money is it? Only the fixed keys move it, which points to the operator, but nothing on chain names one. The rating does not depend on it.",takes="with a test key in place of the first fixed one, one signature moves the contract's whole USDC to the attacker")
    a=key('fff71b0b');I='0x62c9e5e52351e02635f48072fa20c03bb650f787';SC='0x0618275ceadd535c315eba326a8cde50aa1f3382';OW='0x828f86bc497849043d6ddfc9a72ec3aee18f15df';BT='0x931250786dfd106b1e63c7fd8f0d854876a45200'
    put('fff71b0b','LOW',"One forged role key signs away this vault's $874,000 of USDC".replace("$874,000 of ",""),"One forged key signs the vault's USDC away; the scheme's owner can revoke that key's role with one call.",
 "Revoke the signing role from ECDSA keys, and upgrade the vault to check post-quantum signatures.",
 "This vault tells other contracts whether a message is signed for it. It says yes when ECDSA recovers an account with a signing role in the vault's security scheme. A quantum attacker who recovers such a key signs the vault's USDC over to itself.",
 f"- {ln('isValidSignature',I)} recovers the signer with ECDSA and asks the security scheme for its role.",
 f"- In a simulation, a test key with that role signs one transfer that moves all 873,517 USDC of [the vault]({E}{a}) to the attacker; another key is refused.",
 f"- The scheme's [owner]({E}{OW}) can revoke the role from [the key that holds it]({E}{BT}).",
 us+" Any account can submit it. The key 0x93125078 holds a role that covers every vault of the scheme and may pass this check.\n\nIn the simulation the scheme's owner gives the same role to a test key first, which then plays the recovered key. The owner is one account; revoking the role stops the signatures at once, one known operator changing a setting: LOW.",
 old('fff71b0b',{'impl':['proxy_of','notes'],'ivs':['what','evidence-1'],'ecr':['what','evidence-1'],'lookup2':['evidence-1'],'perm':['evidence-1'],'scheme':['what'],'botrole':['what','evidence-3'],'botperm':['what','justification'],'botcode':['what'],'sowner':['evidence-3'],'revokeok':['evidence-3','justification','action']}),
 [('other','other-key',None,"another key's signature is refused",'evidence-2'),('real','no-role',None,'without the role, the same key is refused','notes')],whose=None,proxy=I,question="Whose money is it? The scheme covers many vaults of the same code; whether they hold the operator's money or customers' is not shown on chain.",takes="after a test key gets the same role, its one signature moves the vault's whole USDC to the attacker")
def five():
    RES.update(yaml.safe_load(open('/tmp/w9/w5-engm.yaml')));a=key('00f2b67b');O='0x23e8bbeef63328620d9029d97cc12d306713d666'
    slot='0x'+keccak(b'\0'*32+(5).to_bytes(32,'big')).hex()
    put('00f2b67b','CRITICAL',"One forged engine key drains this exchange's pooled deposits","One forged key takes the pooled deposits; keys can be switched off, but then the pool pays nobody.",
 "Pay users back, stop taking deposits, and open a new exchange contract that checks post-quantum signatures.",
 "This exchange contract pools its users' deposits and pays out on the ECDSA signature of one of its engine keys, 11 today. It trusts the engine for how much each user is owed. A quantum attacker who recovers one engine key pays the pool to itself.",
 f"- [The code]({E}{a}#code) recovers the engine's signature with ecrecover and accepts any engine key on its list.",
 f"- In a simulation, a test engine key pays all 112.52 ETH pooled in [the contract]({E}{a}) to an account that never deposited; another key is refused.",
 f"- The [owner]({E}{O}) can take a key off the list, but the pool pays only on an engine's signature.",
 "Unverified code, read from the disassembly and from real transactions. A batch (0x2091d079) holds records signed by users, and one engine signature over all of them. It moves the named amount from the pool to the user's balance and compares it only with the pool. The signed withdrawal (0x35107cd7) then pays that balance, again on the user's and an engine's signature. The attacker is its own user, so it forges only the engine.\n\nMoney credited to a user on chain, 50.71 ETH and other tokens, can leave without an engine through a delayed exit. The pool can't: it holds 112.52 ETH and other tokens. The owner has no function that takes money out or changes the check, and not every user can be made to sign out, so CRITICAL.",
 old('00f2b67b',{'batch-engine':['what','evidence-1'],'engine-wl':['evidence-1','what'],'engine-eq':['evidence-1','what','justification'],'rec-gas':['evidence-1'],'dw-engine':['what'],'wl-engine':['what'],'code-engine':['what'],'deposit-user':['whose','what'],'tx-batch':['notes'],'exit-start':['notes','whose'],'exit-finish':['notes'],'batch-revert':['evidence-3'],'wl1-cfd614':['what'],'wl1-c64bc0':['what'],'wl1-1b8459':['what'],'wl1-7fab4c':['what'],'wl1-22c186':['what'],'wl1-cd5bac':['what'],'wl1-2989b8':['what'],'wl1-79d115':['what'],'wl1-cfc856':['what'],'wl1-621446':['what'],'wl1-32552b':['what']})
 +f'- id: credited\n  storage: "{a}"\n  slot: "0x'+keccak(b'\0'*32+(4).to_bytes(32,'big')).hex()+f'"\n  is: "0x{0x12e3c4f0d:064x}"\n  says: "50.70671629 ETH is credited to users on chain, in units of 1e-8"\n  for: [notes]\n'
 +f'- id: pool\n  storage: "{a}"\n  slot: "{slot}"\n  is: "0x{0x29ea9e0d7:064x}"\n  says: "the pool records 112.51867863 ETH, in units of 1e-8"\n  for: [evidence-2, notes]\n'
 +off('drop-key',a,'0xc23c033c'+'0'*24+'32552b430ad057cfb36e3aa0400e703fca747d87',O,'the owner can take an engine key off the list','evidence-3, justification'),
 [('short','other-key',None,"another key's signature is refused",'evidence-2, evidence-3'),nl],whose='users',takes="with a test key on the engine list, a batch and a withdrawal pay all pooled ETH to an account that never deposited")
if __name__=='__main__':globals()[ARG[0]]()
