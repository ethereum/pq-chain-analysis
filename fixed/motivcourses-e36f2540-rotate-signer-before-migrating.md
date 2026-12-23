---
id: motivcourses-e36f2540-rotate-signer-before-migrating
format: 2
title: Motiv course sales and rewards stop if the operator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the operator account takes real code; the owner can replace the operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe36f2540de6035a3d718fc903b0f47f0715201ef'
  name: MotivCourses
  code: verified
  code_url: https://etherscan.io/address/0x10db3c6d76bce37f105a0f3a82868f2db361acd2#code
  proxy_of: '0x10db3c6d76bce37f105a0f3a82868f2db361acd2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6db414bfa116b07607889e85abc526de667b4a34'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the operator with setOperator before moving the operator's account to real code.
evidence_level: source
checks:
- id: buy-sig
  source: '0x10db3c6d76bce37f105a0f3a82868f2db361acd2'
  file: contracts/MotivCourses.sol
  lines:
  - 161
  - 165
  has: ECDSAUpgradeable.recover(ethSignedMessageHash, _signature)
  says: purchaseCourse requires the ECDSA signer to be the stored operator
  for:
  - evidence-1
  - justification
  - what
- id: claim-sig
  source: '0x10db3c6d76bce37f105a0f3a82868f2db361acd2'
  file: contracts/MotivCourses.sol
  lines:
  - 229
  - 236
  has: _mint(msg.sender, _tokenId);
  says: claimReward requires the operator's ECDSA signature before it mints the reward NFT
  for:
  - evidence-1
  - justification
  - what
- id: setop
  source: '0x10db3c6d76bce37f105a0f3a82868f2db361acd2'
  file: contracts/MotivCourses.sol
  lines:
  - 92
  - 96
  has: function setOperator(address _operator) external onlyOwner {
  says: the owner can replace the operator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xe36f2540de6035a3d718fc903b0f47f0715201ef'
  fn: owner()(address)
  is: '0x8d9e33a1a5d790066606e0d6018d58f4a98bb63e'
  says: the owner that can call setOperator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x8d9e33a1a5d790066606e0d6018d58f4a98bb63e'
  is: 8
  says: the owner account has sent 8 transactions, so it is live
  for:
  - evidence-2
- id: owner-code
  code: '0x8d9e33a1a5d790066606e0d6018d58f4a98bb63e'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: operator
  call: '0xe36f2540de6035a3d718fc903b0f47f0715201ef'
  fn: operator()(address)
  is: '0xb735ffc311088e59a7a0b8be0c9b75b9e14e6eea'
  says: the operator whose signature both functions require
  for:
  - action
  - what
- id: operator-code
  code: '0xb735ffc311088e59a7a0b8be0c9b75b9e14e6eea'
  is: empty
  says: the operator has no code at the block, so its signatures count today
  for:
  - notes
- id: paused
  call: '0xe36f2540de6035a3d718fc903b0f47f0715201ef'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: items
  call: '0xe36f2540de6035a3d718fc903b0f47f0715201ef'
  fn: totalItems()(uint256)
  is: 176
  says: 176 rewards have been claimed through the signed path
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e36f2540, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MotivCourses proxy (added from implementation 0x10db3c6d): purchaseCourse and claimReward need a
    plain-ecrecover signature of the stored operator (no code, nonce 0, presumed live), no ERC-1271; the live owner
    can replace it with setOperator. Not paused, 176 rewards claimed. Migration notice, PQ-17, INFORMATIONAL. Refuter
    agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchaseCourse/claimReward require ECDSA signer == operator (MotivCourses.sol:161-165, 229-233); owner, a live EOA, can call setOperator (92-96); not paused"
  claims: "7cf11d6e8aa5c47dcea6c9f5949d85b371a5b41eee217f42185a24f57469a1b0"
related: []
---

## What happens

This contract sells courses and mints reward NFTs when a buyer or learner presents a message signed with ECDSA by the stored operator. If the operator's account takes real code, both stop; an EIP-7702 delegation keeps working. The owner can set a new operator.

## Evidence

- [purchaseCourse and claimReward](https://etherscan.io/address/0x10db3c6d76bce37f105a0f3a82868f2db361acd2#code) require the recovered signer to equal the stored operator.
- [setOperator](https://etherscan.io/address/0x10db3c6d76bce37f105a0f3a82868f2db361acd2#code) lets the owner, a live account, replace the operator; 176 rewards have been claimed.

## Reviewer notes

### Mechanism

The proxy runs MotivCourses. purchaseCourse (lines 129-215) hashes the order with the stored operator, recovers the signer with ECDSAUpgradeable.recover and requires it to equal operator (lines 161-165), then forwards the ETH or tokens to the receiver and the treasury. claimReward (lines 217-239) does the same check (lines 229-233) before minting an NFT to the caller. Both are whenNotPaused; paused() is false at the block. setOperator (lines 92-96) is onlyOwner; the owner is an account without code that has sent 8 transactions. The operator at the block has no code and nonce 0 (never sent; it only signs off-chain, presumed live).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for an operator with code: both functions only compare the ECDSA result with operator (lines 161-165, 229-233).
- Ruled out: a direct path: no other function mints (claimReward is the only caller of _mint in MotivCourses.sol) or records a purchase.
- Ruled out: paused or closed: paused() is false at the block, and 176 items have been claimed.
- Ruled out: a fixed gas amount: the recovery goes through the OpenZeppelin library with all gas, so nothing breaks without a migration.
- Ruled out: value: the address holds no ETH or priced tokens; payments are forwarded within purchaseCourse, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
