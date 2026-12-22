---
id: coolmonkebanana-c6db556f-fixed-signer
format: 2
title: Users cannot mint CMB if its fixed enforcer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only breaks if the enforcer key takes real code; users submit its vouchers and minting then stops.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  name: CoolMonkeBanana
  code: verified
  code_url: https://etherscan.io/address/0xc6db556fd9ec09bab6dfea320e52d8476f61d424#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have users redeem outstanding vouchers before the enforcer takes real code, then deploy a new token with
  a replaceable enforcer key.
evidence_level: source
checks:
- id: const
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  line: 54
  has: address public constant enforcerAddress = 0xD8A7fd1887cf690119FFed888924056aF7f299CE;
  says: the enforcer address is a constant in the code
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: verify
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  lines:
  - 89
  - 93
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: verify compares the recovered signer with the enforcer address
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  line: 97
  has: return ecrecover(_ethSignedMessageHash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: mint-require
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  line: 149
  has: require(verify(enforcerAddress, _msgSender(), amount, nounce, signature) == true, "CMB must be minted from
    our website!");
  says: mint requires the enforcer's signature and reverts otherwise
  for:
  - evidence-1
  - justification
  - what
- id: mint-caller
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  line: 147
  has: require(to == _msgSender(), 'Not your earnings!');
  says: the caller mints to itself
  for:
  - action
  - justification
  - what
- id: mint-mint
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  line: 158
  has: _mint(to, amount);
  says: a valid voucher mints tokens to the caller
  for:
  - what
- id: mint-paused
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  line: 146
  has: public whenNotPaused
  says: mint runs only while the token is not paused
  for:
  - what
- id: pause
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  line: 121
  has: function pause() public onlyOwner {
  says: pause is owner-only
  for:
  - evidence-3
- id: unpause
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  line: 125
  has: function unpause() public onlyOwner {
  says: unpause is owner-only
  for:
  - evidence-3
- id: owner-fns
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  lines:
  - 121
  - 144
  has: function setTax(uint256 rate, address wallet) public onlyOwner {
  says: owner functions pause, unpause, set the cap, approved spenders and tax
  for:
  - action
  - evidence-3
- id: set-limit
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  lines:
  - 129
  - 133
  has: maxCMBLimit = amount;
  says: setMaxLimit writes the mint cap
  for:
  - notes
- id: owner
  call: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  fn: owner()(address)
  is: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
  says: the owner at the block is 0xBbaEF1CF314755f3182fB8388061dA3Cf8724fEE
  for:
  - evidence-3
- id: paused
  call: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  fn: paused()(bool)
  is: 'false'
  says: minting is not paused at the block
  for:
  - evidence-2
  - what
- id: enforcer
  call: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  fn: enforcerAddress()(address)
  is: '0xd8a7fd1887cf690119ffed888924056af7f299ce'
  says: the contract returns 0xD8A7fd1887cf690119FFed888924056aF7f299CE as the enforcer address
  for:
  - evidence-2
- id: max-limit
  call: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  fn: maxCMBLimit()(uint256)
  is: '0'
  says: no mint cap is set at the block
  for:
  - what
- id: supply
  call: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  fn: totalSupply()(uint256)
  is: '999026936000000001000593525'
  says: the token has a non-zero supply at the block
  for:
  - notes
- id: enforcer-code
  code: '0xd8a7fd1887cf690119ffed888924056af7f299ce'
  is: empty
  says: the enforcer account has no code at the block
  for:
  - evidence-2
  - what
- id: enforcer-nonce
  nonce: '0xd8a7fd1887cf690119ffed888924056af7f299ce'
  is: 0
  says: the enforcer account has sent no transaction
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xbbaef1cf314755f3182fb8388061da3cf8724fee'
  is: 151
  says: the owner account has sent 151 transactions
  for:
  - notes
- id: no-erc1271
  selector: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check
  for:
  - notes
- id: no-erc1271-legacy
  selector: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 check
  for:
  - notes
- id: no-upgrade
  selector: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: an account with real code gets no ecrecover result unless its own code vouches
  for:
  - action
  - justification
  - what
- id: permit-sig
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: draft-ERC20Permit.sol
  line: 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the token's permit recovers the owner's own signature
  for:
  - notes
- id: approve
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: ERC20.sol
  line: 132
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: a holder can approve directly, so permit is a separate signed shortcut
  for:
  - notes
- id: ownable
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: Ownable.sol
  lines:
  - 54
  - 65
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can renounce or transfer ownership, which changes who may pause
  for:
  - notes
- id: constructor
  source: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  file: CoolMonkeBanana.sol
  line: 74
  has: constructor() ERC20("Cool Monke Banana", "CMB") ERC20Permit("Cool Monke Banana") {}
  says: the constructor mints nothing
  for:
  - notes
- id: mint-reverts
  call: '0xc6db556fd9ec09bab6dfea320e52d8476f61d424'
  from: '0x000000000000000000000000000000000000beef'
  data: '0x731133e9000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: CMB must be minted from our website!
  says: a mint call with a signature not from the enforcer reverts
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c6db556f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-200, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CoolMonkeBanana (CMB) token 0xc6db556f: mint requires ecrecover to recover the constant enforcerAddress,
    which no function replaces; the path is live at the block (not paused, cap 0, enforcer has no code and nonce
    0). Migration notice (PQ-17, INFORMATIONAL, impact liveness, unfixed third-party): if the enforcer''s account
    takes real code, users who submit its vouchers cannot mint, and the enforcer loses nothing; the token''s permit
    is a separate signed-shortcut path noted in ruled_out. Fix: have users redeem outstanding vouchers before the
    enforcer takes real code, then deploy a new token with a replaceable enforcer key. Author and refuter agree;
    no correction.'
- who: "reader-200"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks pass: mint recovers ecrecover to the constant enforcerAddress, no setter or ERC-1271, minting live at the block; users lose, third-party"
  claims: "19977a7efcdcdfcb82118ab027be2bdd655865ba8c5956204f2d408c94b528c6"
related: []
---

## What happens

This token mints CMB to the caller on an ECDSA signature from its fixed enforcer key. If that key takes real code, recovery returns nothing and minting reverts; users cannot redeem their vouchers. Users send the mint call themselves, so the enforcer cannot vouch; minting is live at the block.

## Evidence

- [Verified source](https://etherscan.io/address/0xc6db556fd9ec09bab6dfea320e52d8476f61d424#code): mint requires a signature recovered with ecrecover to equal the constant enforcer address.
- The [enforcer account](https://etherscan.io/address/0xd8a7fd1887cf690119ffed888924056af7f299ce) has no code and has sent no transaction at the block; minting is not paused.
- The [owner](https://etherscan.io/address/0xbbaef1cf314755f3182fb8388061da3cf8724fee) can pause or unpause minting but no function replaces the enforcer key.

## Reviewer notes

### Mechanism

CoolMonkeBanana is an ERC-20 token. mint(to, amount, nounce, signature) (CoolMonkeBanana.sol 146-159) is whenNotPaused (146), requires to == _msgSender() (147), nounceTracker[caller] < nounce (148), and verify(enforcerAddress, _msgSender(), amount, nounce, signature) == true (149). verify (89-93) hashes (to, amount, nounce) with the Ethereum signed-message prefix and compares recoverSigner (95-98) with _signer; recoverSigner splits the 65-byte signature and calls ecrecover directly (97), forwarding all gas. enforcerAddress is the constant 0xD8A7fd1887cf690119FFed888924056aF7f299CE (54); no function writes it, and the contract is not a proxy or upgradeable. If the enforcer account takes real code, ecrecover returns nothing, verify returns false, and mint reverts. Users call mint themselves (to == _msgSender()), so the enforcer's account does not run first and cannot vouch. The path is live at the block: paused() is false, maxCMBLimit() is 0 (no cap), the enforcer account has no code and nonce 0. pause() and unpause() are onlyOwner (121-127); owner() 0xBbaEF1CF314755f3182fB8388061dA3Cf8724fEE (no code, nonce 151) can close and reopen minting but cannot replace the enforcer key. totalSupply() is non-zero; the constructor mints nothing (74) and only mint calls _mint (158), so mint has been used.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the enforcer with real code: both isValidSignature selectors are absent; verify compares only the ecrecover result (89-98).
- Ruled out: a way to replace the enforcer key: enforcerAddress is a constant (54); owner functions (121-144) only pause/unpause, set the cap, spenders and tax; no upgrade or proxy.
- Ruled out: a fixed gas amount to the precompile: recoverSigner calls Solidity's ecrecover builtin (97), which forwards all gas; no replay is listed.
- Ruled out: a closed path: paused() is false, maxCMBLimit() is 0, the enforcer account has no code and nonce 0; pause()/unpause() are onlyOwner, and owner() 0xBbaE...4fEE (no code, nonce 151) can reopen it.
- Ruled out: ownership as a key replacement: renounceOwnership and transferOwnership (Ownable.sol 54-65) change who may pause, not enforcerAddress.
- Ruled out: users making the enforcer vouch: mint requires to == _msgSender() (147), so users call mint themselves and the enforcer's account does not run first (EIP-8151).
- Ruled out: the token's permit (draft-ERC20Permit.sol 56-57, signer == owner) as this issue: approve stays open (ERC20.sol 132); a separate signed-shortcut notice.
- Ruled out: a token never minted: the constructor mints nothing (74) and totalSupply() is non-zero, so mint has been used.
- Ruled out: other copies: copies = 1, so no other address runs this code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
