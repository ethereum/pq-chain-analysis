---
id: futurequest-3b774768-rotate-signer-before-migrating
format: 2
title: 'FutureQuest: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The contract is paused. If an admin unpauses it, a signer with real code breaks presale mints; it can be replaced first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  name: FutureQuest
  code: verified
  code_url: https://etherscan.io/address/0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1#code
  copies: 2
  family: 2fb3d06abc82700b693a21ba5cbb12f9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setCouponSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  file: contracts/FutureQuest.sol
  line: 343
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  file: contracts/FutureQuest.sol
  line: 344
  has: require(signer != address(0), "Zero Address");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  file: contracts/FutureQuest.sol
  line: 268
  has: function setCouponSigner
  says: setCouponSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  fn: _couponSigner()(address)
  is: '0x99e54b779dac253da7571c51fccad1f86f56024e'
  says: The signer it keeps in storage is 0x99e54b779dac253da7571c51fccad1f86f56024e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x99e54b779dac253da7571c51fccad1f86f56024e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  file: contracts/FutureQuest.sol
  line: 96
  has: "require(!_paused, \"The contract is paused\");"
  says: isNotPaused, a modifier of presaleMint, refuses every call while the contract is paused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: paused
  call: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  fn: _paused()(bool)
  is: 'true'
  says: The contract is paused at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pause-setter
  source: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  file: contracts/FutureQuest.sol
  lines:
  - 253
  - 254
  has: "function setPaused(bool paused) external onlyAdmin { _paused = paused;"
  says: An admin can unpause it
  for:
  - what
  - action
  - evidence-2
  - notes
- id: admin
  call: '0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xd1cae96c39635068e7066cacd76046b4d953c307'
  is: 'true'
  says: The deployer holds ADMIN_ROLE, so it can unpause and replace the signer
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: admin-code
  code: '0xd1cae96c39635068e7066cacd76046b4d953c307'
  is: empty
  says: The admin is an account without code
  for:
  - evidence-3
  - notes
- id: admin-nonce
  nonce: '0xd1cae96c39635068e7066cacd76046b4d953c307'
  min: 1
  says: The admin has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: presaleMint blocked by _paused=true; ADMIN_ROLE holder (no code, nonce 304) can setPaused and setCouponSigner"
  claims: "6a2f4bc481f1c38117a2d62f9039f2d541fa15a1e217883fa3243acc50004707"
related: []
---

## What happens

FutureQuest's presale mint, its only signed function, is closed: the contract is paused. An admin can unpause it; then presale mints need the stored signer's ECDSA coupon, and fail if that signer takes real code. EIP-7702 delegations still work. An admin can replace the signer first.

## Evidence

- [presaleMint](https://etherscan.io/address/0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1#code) runs only while the contract is not paused and checks an ECDSA coupon against the stored signer.
- [setPaused and setCouponSigner](https://etherscan.io/address/0x3b774768e0733bfaa0e08b7a80d6e7c025307ae1#code) unpause and replace the signer; only an ADMIN_ROLE holder can call them.
- _paused is true; the deployer [0xd1ca…c307](https://etherscan.io/address/0xd1cae96c39635068e7066cacd76046b4d953c307), an account without code, holds ADMIN_ROLE.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (contracts/FutureQuest.sol, line 338) recovers a signer on line 343 and tests it on line 344 against the signer it keeps in storage (_couponSigner() returns 0x99e54b779dac253da7571c51fccad1f86f56024e). Neither isValidSignature selector is in the code, so that account is never asked. setCouponSigner (contracts/FutureQuest.sol, line 268) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _paused() is true and presaleMint carries isNotPaused (FutureQuest.sol, line 96); _presaleMintActive is true. ADMIN_ROLE members cannot be listed (AccessControl without enumeration); the one read is the deployer, which holds it, has no code and has sent transactions. It can unpause with setPaused (lines 253-254); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the pause and how it reopens; migration notice and rating stand.
