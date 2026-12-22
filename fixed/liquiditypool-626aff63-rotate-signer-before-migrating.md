---
id: liquiditypool-626aff63-rotate-signer-before-migrating
format: 2
title: LiquidityPool borrow key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The borrow functions accept only the stored key's ECDSA signature; moving that key's account to real
  code stops it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x626aff63118191b6202636848711c0645afed94d'
  name: LiquidityPool
  code: verified
  code_url: https://etherscan.io/address/0x626aff63118191b6202636848711c0645afed94d#code
  copies: 2
  family: dcf9a8e1f661ba6c0bd5bbe09220886f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setMPCAddress with a new key before the stored key's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: contract LiquidityPool is
  says: the contract is named LiquidityPool
  line: 27
  for:
  - name
- id: recover
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: address signer = digest.recover(signature);
  says: the signed path recovers the signer with ECDSA
  line: 460
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: require(signer == mpcAddress, InvalidSignature());
  says: the recovered address must equal the stored mpcAddress
  line: 461
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: function setMPCAddress(address mpcAddress_) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: setMPCAddress replaces the stored key and is restricted to the admin role
  line: 320
  for:
  - action
- id: ctor
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: _grantRole(DEFAULT_ADMIN_ROLE, admin);
  says: the constructor grants the admin role to its admin argument
  line: 127
  for:
  - action
- id: pm
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: require(!paused, EnforcedPause());
  says: whenNotPaused reverts while paused is set
  line: 103
  for:
  - what
- id: unp
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: function unpause() external override onlyRole(PAUSER_ROLE) whenPaused()
  says: a holder of the pauser role can unpause
  line: 348
  for:
  - what
- id: paused
  call: '0x626aff63118191b6202636848711c0645afed94d'
  fn: paused()(bool)
  is: true
  says: the pool is paused at the block
  for:
  - what
- id: mpc
  call: '0x626aff63118191b6202636848711c0645afed94d'
  fn: mpcAddress()(address)
  is: '0x6adaf8c96151962198a9b73132c16e99f4682eb5'
  says: the stored key at the block
  for:
  - action
  - what
- id: mpccode
  code: '0x6adaf8c96151962198a9b73132c16e99f4682eb5'
  is: empty
  says: the stored key's account has no code
  for:
  - what
- id: mpcnonce
  nonce: '0x6adaf8c96151962198a9b73132c16e99f4682eb5'
  is: 0
  says: the stored key has sent no transaction
  for:
  - what
- id: m-borrow
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: whenNotPaused()
  says: borrow carries the whenNotPaused modifier
  line: 173
  for:
  - justification
  - what
- id: v-borrow
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: _validateMPCSignatureWithCaller(
  says: borrow calls the signature validation
  line: 175
  for:
  - justification
  - what
- id: m-borrowmany
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: whenNotPaused()
  says: borrowMany carries the whenNotPaused modifier
  line: 194
  for:
  - justification
  - what
- id: v-borrowmany
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: _validateMPCSignatureWithCaller(
  says: borrowMany calls the signature validation
  line: 196
  for:
  - justification
  - what
- id: m-borrowandswap
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: whenNotPaused()
  says: borrowAndSwap carries the whenNotPaused modifier
  line: 241
  for:
  - justification
  - what
- id: v-borrowandswap
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: _validateMPCSignatureWithCaller(
  says: borrowAndSwap calls the signature validation
  line: 242
  for:
  - justification
  - what
- id: m-borrowandswapmany
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: whenNotPaused()
  says: borrowAndSwapMany carries the whenNotPaused modifier
  line: 267
  for:
  - justification
  - what
- id: v-borrowandswapmany
  source: '0x626aff63118191b6202636848711c0645afed94d'
  file: contracts/LiquidityPool.sol
  has: _validateMPCSignatureWithCaller(
  says: borrowAndSwapMany calls the signature validation
  line: 268
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x626aff63, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: a stored signer checked by bare ecrecover (no ERC-1271 branch) that its
    owner or admin can replace; the signer''s account state and the live/dormant/closed state are stated from checks;
    refuter agreed, no objections (808e27b5: the refuter was unsure only because the authorised-signer list cannot
    be enumerated through the gateway).'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four borrow functions call _validateSig (LiquidityPool.sol:460-461), which requires recover == mpcAddress; paused()=true and unpause is PAUSER_ROLE, so the state read is stated."
  claims: "0c33e4e4d12bb7b698d8acfd40155cc5fe3431b313895a4a31ec8c9d29a3ed5d"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All eighteen checks re-ran clean at block 26438999. The signature path is real and every entry to it is covered: borrow, borrowMany, borrowAndSwap and borrowAndSwapMany each carry whenNotPaused (103) and call _validateMPCSignatureWithCaller, which recovers with bare ecrecover (460) and requires the stored mpcAddress (461), no ERC-1271 branch. The stored key 0x6ada...2eb5 holds no code and has sent no transactions, so the notice is forward-looking. The pool is paused at the block (paused() true) and only a PAUSER_ROLE holder can unpause (348). setMPCAddress is DEFAULT_ADMIN_ROLE-only (320). The card is honestly a candidate: the open question about who holds admin and pauser at the block is disclosed, and the PQ-17 substance holds either way - the action presumes an admin can act, and if none could, the card would need re-rating, which the question guards. As it stands the card is sound: impact liveness, INFORMATIONAL migration-notice."
  claims: "0c33e4e4d12bb7b698d8acfd40155cc5fe3431b313895a4a31ec8c9d29a3ed5d"
related: []
---

## What happens

The borrow functions need a signature that recovers to the stored mpcAddress. If that key's account takes real code, its signatures stop counting. The pool is paused, so they revert; a pauser can unpause. The key has no code and sent no transactions.

## Evidence

- [_validateSig](https://etherscan.io/address/0x626aff63118191b6202636848711c0645afed94d#code) recovers with ECDSA and requires the stored mpcAddress.

## Reviewer notes

### Mechanism

recover and cmp show the signature check; v-* show each borrow function reaches it; setter shows the admin-only replacement.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: paused and m-* show the signed path is closed while paused; unp shows a pauser can reopen it.

### Questions

- Who holds the admin role and the pauser role at the block is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
