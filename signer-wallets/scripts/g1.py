from w_w21 import *
def first():
    a='0x139cfd93dbaf2682b2ceae7aef2465470cfb9ee3';F='MultiSigWalletImplementation.sol'
    ow='0x3b5e729537a607480f64e97658e678df03aab4be';d='0x'+cd('replaceOwner(address,address)',['address','address'],[ow,M]).hex()
    ln='[%s](https://etherscan.io/address/%s#code)'
    make(a,'multisigwalletproxy-139cfd93-owner-ecdsa-keys.md',"A quantum attacker with three owner keys empties this multisig wallet",
     "Three forged keys take everything; the owners can vote contract accounts in, and those don't sign with ECDSA.",
     "Replace every owner, through replaceOwner, with a contract account that checks post-quantum signatures.",
     "This multisig pays out when three of its eight owners sign with ECDSA, and anyone may submit the signatures. A quantum attacker who recovers three owner keys sends everything it holds to itself. Its owners can replace their keys with contract accounts.",
     f"- {ln%('batchSignature',a)} recovers each signature with ecrecover and requires three listed owners.",
     f"- {ln%('replaceOwner',a)} takes any address as an owner, by the wallet's own vote; an owner that is a contract confirms with a call instead of a signature.",
     "batchSignature (MultiSigWalletImplementation.sol 464) checks at least `required` signatures over the payment, each from a listed owner in ascending order, then makes the call. No role is needed to submit it.\n\nThe owners can also act by direct calls: submitTransaction and confirmTransaction (227) read only the caller. So the fix is in place: replace the owners, one vote each, by contract accounts that check post-quantum signatures. Once fewer than three owners are plain keys, no set of forged signatures passes. That takes several owners, so MEDIUM.",
     src('recover',a,F,485,'address currentOwner = ecrecover(digest, v, r, s);','each signature is recovered with ecrecover','what, evidence-1, justification')
     +src('direct',a,F,231,'ownerExists(msg.sender)','an owner confirms by its own call, without a signature','evidence-3, notes, justification')
     +call('owners',a,'  fn: getOwners()(address[])\n  is: '+json.dumps(list(decode(['address[]'],bytes.fromhex(ec(a,'0x'+sel('getOwners()'))[2:]))[0]))+'\n','the eight owners','what')
     +call('replace',a,f'  data: "{d}"\n  from: "{a}"\n  is: "0x"\n','a vote of the wallet can make a contract an owner','evidence-3, justification, action')
     +call('replace-owner-alone',a,f'  data: "{d}"\n  from: "{ow}"\n  reverts: true\n','one owner alone cannot','notes'),
     thr(a,'required()(uint256)',3),question="Whose money is it: the owners' own, or deposits of other people? The rating does not depend on it here, because the owners can fix the check.",
     notes="- The migration card shows $4,222,860 at block 26,438,999, and that was right then: 9.83 ETH, 7,497 USDT, 86,581 USDC, LINK, UNI and CRV. In block 26,627,885 the wallet received 13,298,593 USDT and 9,033,057 USDC.\n")
    a='0x8c33d309157553d69413d98ea853424689c0c2b1'
    make(a,'contract-8c33d309-owner-ecdsa-keys.md',"A quantum attacker with three owner keys empties this fixed-owner wallet",JF(3),ACT,
     "This wallet runs a call when three of its owners sign it with ECDSA. No function changes the owners. A quantum attacker who recovers three owner keys sends its 5,397 ETH to itself.",
     f"- [The wallet's code]({E}{a}#code) recovers each signature with ecrecover and requires three listed owners.",
     f"- [Its five functions]({E}{a}#code) include none that adds, removes or replaces an owner.",
     "Unverified code, read from the disassembly. execute (0x5bebe4ee) takes a signed, RLP-coded call, checks the nonce for the account that sends it, needs at least three signatures from listed owners in ascending order, and makes the call. The nonce names the sender, so an attacker signs for its own account and sends it.\n\nThe owners are set at deployment and nothing writes them later. The only thing they can do is move the money, which is what this card's action asks.",
     old('8c33d309',{'dispatch':['evidence-3','justification'],'recover':['what','evidence-1','justification'],'owner-check':['evidence-1'],'exectx':['notes'],'no1271a':['notes']}),
     thr(a,'threshold()(uint256)',3),question=WQ)
    a='0x8e3a4a7208aa489cc0a1c7290070811b07e60c87'
    make(a,'contract-8e3a4a72-owner-ecdsa-keys.md',"A quantum attacker with two signer keys empties this fixed-signer wallet",JF(2),ACT,
     "This wallet sends ETH or tokens when one of its three signers calls it with another signer's ECDSA signature. No function changes the signers. A quantum attacker who recovers two of the keys sends its 5,361 ETH to itself.",
     f"- [The wallet's code]({E}{a}#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.",
     f"- [Its seven functions]({E}{a}#code) include none that adds, removes or replaces a signer.",
     "Unverified code, read from the disassembly. The ETH send (0x97f6c448) hashes the word ETHER, the recipient, the amount, an expiry and a sequence number, recovers the signer, and requires it to be listed and different from the caller. The attacker needs one key to send the transaction and one to sign.\n\nThe signers are set at deployment and nothing writes them later. The only thing they can do is move the money, which is what this card's action asks.",
     old('8e3a4a72',{'dispatch':['evidence-3','justification','what'],'recover':['what','evidence-1','justification'],'callersigner':['evidence-1','what'],'otherthancaller':['evidence-1','what'],'s0':['notes'],'s1':['notes'],'s2':['what'],'s3':['what'],'no1271a':['notes']}),'',question=WQ)
def nxv_(a,f,n,own,name):
    up=yaml.safe_load(open('/tmp/w9/nxvup.yaml'))[a];S_='0x'+rpc('eth_getStorageAt',[a,'0x0',hex(B)])[26:]
    UX=[k for k,v in up['ov'].items() if 'code' in v and len(v['code'])>200][0]
    make(a,f,f"A quantum attacker with {NUM[n]} owner keys empties this NXV wallet",f"{NUM[n].capitalize()} forged keys take everything; the owners can vote new code into the wallet that checks other signatures.",
 "Vote new wallet code in that checks post-quantum signatures, or move the money to a wallet that does.",
 f"This wallet runs a transaction when {NUM[n]} of its {len(own)} owners sign it with ECDSA; there is no other way to approve one. A quantum attacker who recovers {NUM[n]} keys takes everything it holds. The owners can replace the wallet's code by the same vote.",
 f"- [checkNSignatures]({E}{S_}#code) recovers every signature with ecrecover and requires {NUM[n]} stored owners.",
 f"- [Executor]({E}{S_}#code) lets a signed transaction run other code inside the wallet; in a simulation one such vote replaces the wallet's code.",
 "execTransaction (NXV.sol 105) is open to any caller. It checks the signatures over the transaction and an unused number, then makes the call. checkNSignatures (157) has one branch, ecrecover: no contract signature, no approved hash and no owner's direct call. A swapped-in owner would sign with ECDSA too.\n\nThe fix is in place: a signed transaction may be a delegatecall (Executor.sol 28), and that can write slot 0, which names the code the proxy runs. In the simulation the wallet then answers from the new code. The owners vote it, a contract upgrade by several parties: MEDIUM.",
 old(a[2:10],{k:v for k,v in {'slot0':['proxy_of','notes'],'delegate':['proxy_of','evidence-3','notes'],'ecdsa':['what','evidence-1','justification'],'ownercheck':['evidence-1'],'no-approvehash':['what'],'no-1271':['what']}.items()})
 +src('executor',S_,'contracts/base/Executor.sol',28,'if (operation == Enum.Operation.DelegateCall) {','a signed transaction can be a delegatecall','evidence-3, justification, action')
 +call('new-code',UX,'  data: "0x00000000"\n'+ovr(up['ov'])+f'  is: "{up["r"]}"\n',f"a vote of {NUM[n]} test owners puts other code in slot 0, and the wallet answers from it",'evidence-3, justification, action')
 +call('owners',a,'  fn: getOwners()(address[])\n  is: '+json.dumps(list(own))+'\n','the owners','what'),
 thr(a,'getThreshold()(uint256)',n),question="Whose money is it: the owners' own, or deposits of other people? The rating does not depend on it, because the owners can replace the code.")
    p=WT+'triage/'+f;s=open(p).read();s=setf(s,'proxy_of',q(S_),'  ');open(p,'w').write(s)
S_='0x1ddd5c586317d321aa99185011d2bc8d92209297'
def owners(a): return decode(['address[]'],bytes.fromhex(ec(a,'0x'+sel('getOwners()'))[2:]))[0]
if __name__=='__main__':
    first()
    nxv_('0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d','nxv-3715ebd8-owner-ecdsa-keys.md',3,owners('0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d'),'')
    nxv_('0xe7bfde727524f913118cb7756cde33af1ff29071','nxv-e7bfde72-owner-ecdsa-keys.md',2,owners('0xe7bfde727524f913118cb7756cde33af1ff29071'),'')
RID='0x9667e80708b6eeeb0053fa0cca44e028ff548e2a9f029edfeac87c118b08b7c8'
def ripple(a,f):
    n8=a[2:10];r=RES[a];sh=1 if n8=='f8a1c5c0' else 0;MF='MultiSign.sol'
    make(a,f,"A quantum attacker with two signer keys empties this Ripple wallet","Two forged keys take its RLUSD; new signers would use ECDSA too, so Ripple must move the RLUSD.",
 "Move the RLUSD to a wallet that checks post-quantum signatures, and give that wallet RLUSD's burner role.",
 f"This Ripple wallet holds {fmt(r['amt'],18)} RLUSD and the token's burner role. It runs any call that two of its 31 signers sign with ECDSA. A quantum attacker who recovers two of those keys sends the RLUSD to itself.",
 f"- [execute]({E}{a}#code) recovers each signature with ECDSA and needs a total weight of 2.",
 f"- [setSigners]({E}{a}#code) changes the signers only by the wallet's own vote, and any new signer signs with ECDSA too.",
 "execute (MultiSign.sol) requires the signed executor to be the caller, recovers each signer, adds the weights and makes the call. The executor can be any account, so an attacker signs for its own.\n\nThe wallet's administration is the same set of signers, and it can only name signers who use ECDSA. The money is Ripple's: the wallet holds RLUSD's burner role, which the issuer gives to its own accounts. So Ripple moving it is the fix, MEDIUM. The multisig 0x97e9d0b0, with the same code, is LOW because RLUSD's admin can take its minter role away; that does not protect RLUSD already held here.",
 src('recover',a,'MultiSign.sol',174-sh,'address recovered = ECDSA.recover(digest, sigV[i], sigR[i], sigS[i]);','each signature is recovered with ECDSA, so a contract cannot be a signer','what, evidence-1, evidence-3, justification')
 +src('self-only',a,'MultiSign.sol',139-sh,'require(msg.sender == address(this)','only the wallet itself can change its signers','evidence-3')
 +src('author',a,'MultiSign.sol',12-sh,'ipple',"the wallet's code names Ripple",'project, what')
 +call('burner',RL,f'  fn: hasRole(bytes32,address)(bool)\n  args: ["{RID}", "{a}"]\n  is: true\n',"the wallet holds RLUSD's burner role",'what, whose, action')
 +call('burner-id',RL,f'  fn: BURNER_ROLE()(bytes32)\n  is: "{RID}"\n',"that role id is the burner role",'what, whose'),
 thr(a,'quorum()(uint256)',2,'the weight a call needs'),whose='operator',notes='- Each of the 31 signers weighs 1.\n')
    p=WT+'triage/'+f;s=open(p).read();s=setf(s,'project','ripple','  ');open(p,'w').write(s)
if __name__=='__main__':
    ripple('0xf8a1c5c010c4028123fcbe75391f588b74e69b83','multisign-f8a1c5c0-owner-ecdsa-keys.md')
    if os.path.exists('/tmp/w9/sc/multisign-d48ede10-owner-ecdsa-keys.md'): ripple('0xd48ede10152fcad67621fc5a6ae30b5b79fedd68','multisign-d48ede10-owner-ecdsa-keys.md')
