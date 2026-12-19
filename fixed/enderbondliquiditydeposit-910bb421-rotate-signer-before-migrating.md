---
id: enderbondliquiditydeposit-910bb421-rotate-signer-before-migrating
format: 2
title: Bond deposits stop if the whitelist signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x910bb421bb7b01818085dc57ebf5a38071110043'
  name: EnderBondLiquidityDeposit
  code: verified
  code_url: https://etherscan.io/address/0x74afffc16032b10708cc0195d9223e7ceb03ee35#code
  proxy_of: '0x74afffc16032b10708cc0195d9223e7ceb03ee35'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9dd36007ff2d875f5dd890585164a5fbb85a63e0'
value:
  usd: 4
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setsigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: verify
  source: '0x74afffc16032b10708cc0195d9223e7ceb03ee35'
  file: contracts/EnderBondLiquidityDeposit.sol
  line: 244
  has: return ECDSAUpgradeable.recover(digest, userSign.signature);
  says: the whitelist signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x74afffc16032b10708cc0195d9223e7ceb03ee35'
  file: contracts/EnderBondLiquidityDeposit.sol
  line: 164
  has: require(signAddress == signer && userSign.user == msg.sender, "user is not whitelisted");
  says: deposit requires the recovered address to be the stored signer and the user to be the caller
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x74afffc16032b10708cc0195d9223e7ceb03ee35'
  file: contracts/EnderBondLiquidityDeposit.sol
  lines:
  - 90
  - 94
  has: function setsigner(address _signer) external onlyOwner{ require(_signer != address(0), "Address can't be
    zero"); signer = _signer;
  says: the owner can replace the signer with any non-zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enable
  call: '0x910bb421bb7b01818085dc57ebf5a38071110043'
  fn: depositEnable()(bool)
  is: true
  says: deposits are enabled at the block
  for:
  - what
- id: bondable
  call: '0x910bb421bb7b01818085dc57ebf5a38071110043'
  fn: bondableTokens(address)(bool)
  args:
  - '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  is: true
  says: stETH is a bondable token at the block
  for:
  - what
- id: owner
  call: '0x910bb421bb7b01818085dc57ebf5a38071110043'
  fn: owner()(address)
  is: '0xee7ca89760a3425bc06d8afa201e80c22e5b94e9'
  says: the owner that can call setsigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x910bb421bb7b01818085dc57ebf5a38071110043'
  fn: signer()(address)
  is: '0xee7ca89760a3425bc06d8afa201e80c22e5b94e9'
  says: the stored signer is the same account as the owner
  for:
  - action
  - evidence-2
  - what
- id: signer-code
  code: '0xee7ca89760a3425bc06d8afa201e80c22e5b94e9'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: bond1
  call: '0x910bb421bb7b01818085dc57ebf5a38071110043'
  fn: bonds(uint256)(address,uint256,uint256,uint256,uint256)
  args:
  - 1
  is:
  - '0xda13e5d0d3e300b0af9e5994fb411a5d231de4dc'
  - 867756211885550
  - 867756211885550
  - 5
  - 40
  says: bond 1 is recorded for a depositor other than the owner
  for:
  - whose
- id: bond2
  call: '0x910bb421bb7b01818085dc57ebf5a38071110043'
  fn: bonds(uint256)(address,uint256,uint256,uint256,uint256)
  args:
  - 2
  is:
  - '0xda13e5d0d3e300b0af9e5994fb411a5d231de4dc'
  - 867756211885550
  - 867756211885550
  - 5
  - 50
  says: bond 2 is recorded for the same depositor
  for:
  - whose
- id: steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0x910bb421bb7b01818085dc57ebf5a38071110043'
  is: 2168452551090015
  says: the stETH the proxy holds from those deposits
  for:
  - whose
- id: signer-nonce
  nonce: '0xee7ca89760a3425bc06d8afa201e80c22e5b94e9'
  is: 3
  says: the signer and owner account has sent 3 transactions by the block
  for:
  - notes
- id: pa-owner
  call: '0x9dd36007ff2d875f5dd890585164a5fbb85a63e0'
  fn: owner()(address)
  is: '0x4cc47ca77aceccc87d4fbc4f3e902047303498ac'
  says: the owner of the ProxyAdmin that can upgrade this proxy
  for:
  - notes
- id: pa-owner-code
  code: '0x4cc47ca77aceccc87d4fbc4f3e902047303498ac'
  is: empty
  says: the ProxyAdmin's owner is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-910bb421, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EnderBondLiquidityDeposit proxy (verified implementation 0x74afffc1): bond deposits need an ECDSA
    whitelist signature from the stored signer (line 164 path), no ERC-1271; the owner (same no-code account) replaces
    it with setsigner. Deposits open; two bonds of one user. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed;
    whose = users. Refuter agrees. Sibling proxy 0x97fd1036… runs the same code.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit requires ECDSA-recovered signer (EnderBondLiquidityDeposit.sol:164, 244); setsigner (90-94, onlyOwner) replaces it; owner, signer and admin() are 0xEe7C\u202694E9 at the block"
  claims: "338f39991f7a00ef86a182f693b9d0dc2506662a5a8e97d25aee83f714d970d2"
related: []
---

## What happens

Deposits into bonds need a whitelist signature that ECDSA recovers to the stored signer; deposits are open at the block. If the signer's account takes real code, deposits fail until the owner, the same key, sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- [deposit](https://etherscan.io/address/0x74afffc16032b10708cc0195d9223e7ceb03ee35#code) requires the ECDSA-recovered address to equal the stored signer and the user to be the caller.
- [setsigner](https://etherscan.io/address/0x74afffc16032b10708cc0195d9223e7ceb03ee35#code) lets the owner replace the signer; owner and signer are both [0xEe7C…94E9](https://etherscan.io/address/0xee7ca89760a3425bc06d8afa201e80c22e5b94e9), an account without code.

## Reviewer notes

### Mechanism

deposit (EnderBondLiquidityDeposit.sol, lines 152-185) is guarded by depositEnabled (true at the block), a minimum amount, a bondable-token check (stETH is bondable) and a fee range. It calls _verify (line 244), which recovers an EIP-712 digest of (user, key) with OpenZeppelin's ECDSA, and line 164 requires the result to equal the stored signer and userSign.user to be msg.sender. ETH goes to Lido's submit, tokens by transferFrom; the bond is recorded under an index (2 at the block). setsigner (lines 90-94, onlyOwner) replaces the signer with any non-zero address. The owner, the signer and the admin are the same account, 0xEe7C…94E9, which has no code and nonce 3; owner functions are direct calls, so the owner can still call setsigner after its own account takes code. The proxy is a TransparentUpgradeableProxy; its ProxyAdmin 0x9dd3…3e0 is owned by 0x4Cc4…98AC, an account without code (nonce 20), which can also upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verify calls ECDSAUpgradeable.recover only (line 244), and deposit has no other branch (line 164).
- Ruled out: a closed path: depositEnable is true, stETH is bondable and minDepositAmount is 1e14 at the block; ETH deposits need only depositEnabled and the signature. setDepositEnable (line 125, onlyOwner) could close or reopen it.
- Ruled out: a direct path: no function records a bond without the signature check; the owner has no deposit-for-user function.
- Ruled out: a signature another party holds and acts on later: the signature is a whitelist pass checked at the moment of deposit, so this is a notice, not a rated finding.
- Ruled out: the sibling proxy 0x97fd1036b0edaa986ecf240104ed22da3753a253 runs the same implementation; its state is not judged here and it is its own row.
- Ruled out: nothing breaks without migration: no fixed gas amount; OpenZeppelin's recover forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
