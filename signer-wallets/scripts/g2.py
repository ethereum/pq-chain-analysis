import w_w21
from w_w21 import *
from g1 import nxv_,ripple,owners,JF
def own_(a,f,kind,S_,src_file,line,initl,extra_mech):
    r=RES[a];n=r['n'];ow=owners(a)
    make(a,f,f"A quantum attacker with {NUM[n]} owner keys empties this Ownbit wallet",JF(n),ACT,
 f"This Ownbit wallet pays out when {NUM[n]} of its {NUM[len(ow)]} owners sign with ECDSA, and anyone may submit the signatures. Its owners can never be changed. A quantum attacker who recovers {NUM[n]} keys sends everything it holds to itself.",
 f"- [_validSignature]({E}{S_}#code) recovers each signature with ecrecover and requires {NUM[n]} distinct owners.",
 f"- [The code]({E}{S_}#code) sets the owners once, at deployment, and has no function that changes them.",
 f"{extra_mech} The attacker signs a payment to itself and sends it from any account.\n\nNobody administers the wallet: no owner change, no upgrade, no delegatecall. The only thing the owners can do is move the money, which is what this card's action asks.",
 src('recover',S_,src_file,line,'ecrecover(message, vs[i]+27, rs[i], ss[i])','each signature is recovered with ecrecover','what, evidence-1, justification')
 +initl+call('owners',a,'  fn: getOwners()(address[])\n  is: '+json.dumps(list(ow))+'\n','the owners','what'),
 thr(a,'getRequired()(uint256)',n),question=WQ)
def px(f,impl):
    p=WT+'triage/'+f;s=open(p).read();a=re.search(r'address: "(0x\w+)"',s).group(1)
    s=setf(s,'proxy_of',q(impl),'  ').replace('sources:\n',f'- id: impl\n  bytecode: "{a}"\n  has: "{impl[2:]}"\n  says: "the wallet runs the code at this fixed address"\n  for: [proxy_of, notes]\nsources:\n',1);open(p,'w').write(s)
def tv():
    a='0xb5378cf59f35e6e8bf5679ec6c22d1c5ff912433';im='0x013d0dc75808d097b00a1ce8dc6d464fb7c7746e';d=yaml.safe_load(open('/tmp/w9/tv.yaml'));f='contract-b5378cf5-trader-key.md';ow=d['ow']
    s=open('/tmp/w9/sc/'+f).read()
    G=old('b5378cf5',{'adapter':['evidence-1','notes'],'istrader':['what'],'withdraw-owner':['whose','evidence-3'],'withdraw-trader':['whose'],'settrader-other':['notes']})
    G+=call('held',U,f'  fn: balanceOf(address)(uint256)\n  args: ["{a}"]\n  is: {d["amt"]}\n',"the vault's USDC, 6 decimals",'evidence-2')
    XX=[k for k in d['take'] if len(d['take'][k].get('code',''))>200][0]
    G+=call('taken',XX,'  data: "0x00000000"\n'+ovr(d['take'])+f'  is: "{d["r"]}"\n',"with a test key registered as trader, one signed 1inch order moves the vault's whole USDC for one unit of a worthless token",'what, evidence-1, evidence-2, justification')
    G+=call('not-listed',XX,'  data: "0x00000000"\n'+ovr(d['real'])+'  reverts: true\n','the same order is refused when the signer is not a trader','evidence-2, notes')
    G+=call('off',a,f'  data: "{d["off"]}"\n  from: "{ow}"\n  is: "0x"\n','the owner can remove the trader','justification, evidence-3, action')
    for k,v in dict(title=q("One forged trader key signs away this trading vault's money"),severity='LOW',category='quantum-exposure',impact='funds-loss',evidence_level='executed',justification=q("One forged key empties the vault through signed orders; its owner can remove the trader with one setting."),action=q("Remove the trader, through setTrader, and upgrade the vault to check a post-quantum signature.")).items(): s=setf(s,k,v)
    s=setf(s,'whose','operator','  ').replace('sources:\n','checks:\n'+G+'sources:\n',1).replace('related: []','related: [tradingvault-b5378cf5-rotate-signer-before-migrating]')
    sc=re.search(r'### Checks\n\n(.*?)(?=\n### |\Z)',s,re.S).group(1).strip()
    s=s[:s.index('## What happens')]+f'''## What happens

This vault tells trading venues whether an order is signed. It says yes when ECDSA recovers its registered trader. A quantum attacker who recovers that one key signs orders that sell everything the vault holds for nothing.

## Evidence

- [The code]({E}{im}#code) accepts an order from a registered venue when the recovered signer is a trader.
- In a simulation, one order signed by a test trader takes all {fmt(d['amt'],6)} USDC of [the vault]({E}{a}) through 1inch; without that listing it fails.
- The [owner]({E}{ow}) can remove a trader or withdraw the tokens; nobody else can.

## Reviewer notes

### Mechanism

A venue asks isValidSignature. The vault takes the order's digest from the adapter registered for that venue, recovers the signer with ECDSA and looks it up among its traders. The price is not checked: the simulated order sells the USDC for one unit of a worthless token. Any account can fill it at 1inch.

The owner is one account. Removing the trader stops signed orders at once, one known operator changing a setting, so LOW. The money is the operator's: only the owner withdraws it.

### Checks

{sc}
- The vault also holds USDT, WETH, WBTC and cbBTC, which the same key can sell where the vault has approved a venue.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
'''
    open(WT+'triage/'+f,'w').write(s)
if __name__=='__main__':
    todo=sys.argv[1:]
    I='0x95ca2f7959f8848795dfb0868c1b0c59dd4e9330';FI='OwnbitMultiSigImplementation.sol'
    init=src('once',I,FI,48,'require(owners.length == 0, "Already initialized");','the owners are set once','evidence-3, justification')
    sp='spend (OwnbitMultiSigImplementation.sol 99) hashes the wallet, the recipient, the amount, the data and a counter, recovers each signature (121) and makes the call.'
    if 'tv' in todo: tv()
    if 'own' in todo:
        for a,f in(('0x3e408dfe32f242e36dc9ddc58fa25d30b1c6f754','contract-3e408dfe-owner-ecdsa-keys.md'),('0x5481fd7c9b121135f2425c58bc55972621e3e44f','ownbitmultisigproxy-5481fd7c-owner-ecdsa-keys.md')):
            own_(a,f,'n',I,FI,121,init,sp);px(f,I)
        J='0x8ff6ebd112577e471530d175ce151f1dcbdc4b8a';FJ='OwnbitMultiSig_Standard.sol'
        own_('0x38968cd2ab1630c74769f7a90d173c243c6a3dcd','ownbitmultisigproxy-38968cd2-owner-ecdsa-keys.md','chain',J,FJ,131,src('once',J,FJ,52,'require(owners.length == 0, "Already initialized");','the owners are set once','evidence-3, justification'),sp.replace('OwnbitMultiSigImplementation.sol 99','OwnbitMultiSig_Standard.sol 107').replace('(121)','(131)'))
        a='0xac48c3712cc677d59566c37e6eb5eccccd207d1b'
        own_(a,[os.path.basename(x) for x in glob.glob('/tmp/w9/sc/*ac48c371*')][0],'old',a,'OwnbitMultiSig.sol',167,src('once',a,'OwnbitMultiSig.sol',70,'isOwner[_owners[i]] = true;','only the constructor writes the owners','evidence-3, justification'),'spendERC20 (OwnbitMultiSig.sol 130) hashes the wallet, the token, the recipient, the amount and a counter, recovers each signature (167) and transfers the tokens.')
    if 'rest' in todo:
        ripple('0xa2eea193444b16fe2d18cfe977aceeea6dd9c367','multisign-a2eea193-owner-ecdsa-keys.md')
        a='0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81';nxv_(a,'nxv-3f1ada2c-owner-ecdsa-keys.md',2,owners(a),'')
        a='0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'
        make(a,[os.path.basename(x) for x in glob.glob('/tmp/w9/sc/*14a63554*')][0],"A quantum attacker with two owner keys empties this fixed-owner wallet",JF(2),ACT,
 "This wallet pays out when two of its owners sign with ECDSA. The owners are fixed when the wallet is set up, and no function changes them. A quantum attacker who recovers two owner keys sends its 1.15 million USDC to itself.",
 f"- [The wallet's code]({E}{a}#code) recovers each signature with ecrecover and requires two different owners.",
 f"- [The wallet's setup]({E}{a}#code) is the only code that writes the owners, and it cannot run again.",
 "Unverified code, read from the disassembly and a decompiler. The payment (0x0adcf464) takes exactly two signatures over the recipient, the amount, the token and a counter, recovers each, requires a listed owner and no repeat, and pays. It does not read the caller, so any account can send it.\n\nNothing writes the owners after setup and there is no delegatecall. The only thing the owners can do is move the money, which is what this card's action asks.",
 old('14a63554',{'recover':['what','evidence-1','justification'],'ownerstr':['evidence-1'],'initstr':['evidence-3','justification'],'initwrite':['evidence-3','justification'],'initialized':['evidence-3','justification'],'signernum':['what','evidence-1','justification'],'spendtx':['notes']}),'',question=WQ,notes='- 139 addresses run this code by the migration card; this card covers this address only.\n')
        a='0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1';F='contracts/core/ZklinkFastPool.sol'
        make(a,'zklinkfastpool-bdc4dd4d-signer-quorum.md',"zkLink's fast pool pays out on two signer keys an attacker could forge",JF(2),"Have the signers move the pool's money to a new pool that checks post-quantum signatures.",
 "This pool pays zkLink withdrawals early from the operator's own money when two of three signers fixed at deployment sign with ECDSA. A quantum attacker who recovers two of the keys signs a withdrawal of the whole pool to itself.",
 f"- [withdrawErc20]({E}{a}#code) recovers each signature with ECDSA and requires two different listed signers.",
 f"- [The constructor]({E}{a}#code) stores the three signers; no other code writes them.",
 "withdrawErc20 (ZklinkFastPool.sol 162) and withdrawETH (118) are open to any caller. Each hashes the recipient, the amount, an expiry and an order number, recovers the signers and pays.\n\nNothing changes the signers and the pool has no owner or upgrade. The money is the operator's own: the pool advances it to users and takes the repayment back. So the operator moving it to a new pool is the fix, MEDIUM.",
 src('recover',a,F,180,'address signer = ECDSA.recover(operationHash, signatures[index]);','each signature is recovered with ECDSA','what, evidence-1, justification')
 +old('bdc4dd4d',{'fixed':['evidence-3','what','justification'],'s3':['what'],'fast-pay':['whose','what'],'autoclaim':['whose','what']}),'',whose='operator')
