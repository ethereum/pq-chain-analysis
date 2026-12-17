---
id: dailyaction-ee6bd04c-rotate-signer-before-migrating
format: 2
title: DailyAction stops recording actions if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6'
  name: DailyAction
  code: verified
  code_url: https://etherscan.io/address/0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6#code
  copies: 2
  family: fb562d3963c582b57bf3259455a62832
  upgradeable: 'no'
  admin: '0xe7af11370c3bab51230d8307454350bdf6d68f4a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setValidater before the current signer's account moves to real code.
evidence_level: source
checks:
- id: request
  source: '0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6'
  file: DailyAction.sol
  lines:
  - 373
  - 384
  has: require(validateSig(_signature, count), "invalid signature");
  says: requestDailyActionReward records an action only when validateSig passes
  for:
  - what
- id: recover
  source: '0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6'
  file: DailyAction.sol
  line: 409
  has: address signer = ECDSA.recover(ECDSA.toEthSignedMessageHash(bytes32(hash)), _signature);
  says: validateSig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6'
  file: DailyAction.sol
  line: 410
  has: return (signer == validater);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6'
  file: DailyAction.sol
  lines:
  - 365
  - 367
  has: function setValidater(address _varidater) external onlyOwner() {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6'
  fn: owner()(address)
  is: '0xe7af11370c3bab51230d8307454350bdf6d68f4a'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xe7af11370c3bab51230d8307454350bdf6d68f4a'
  min: 771
  says: the owner has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6'
  fn: validater()(address)
  is: '0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06'
  says: the stored signer at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-eoa
  code: '0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06'
  is: empty
  says: the signer has no code at the block, so its signatures recover today
  for:
  - action
  - evidence-3
  - what
- id: paused
  call: '0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: no-1271
  selector: '0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: gas-all
  bytecode: '0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6'
  has: 5afa
  says: the code's STATICCALL takes the remaining gas (GAS, STATICCALL)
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
- who: r-ee6bd04c, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: DailyAction records actions signed by the stored validater; the delegated owner
    can setValidater. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "65de158ee8ca3928a4d18fd05e8d52ba5c08b8099934c1941b4104da97ad7931"
related: []
---

## What happens

DailyAction records a user's daily action only with a signature that ECDSA recovers to the one signer it stores. It is not paused at the block. If the signer's account moves to real code, every request fails; an EIP-7702 delegation keeps working.

## Evidence

- [validateSig](https://etherscan.io/address/0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6#code) recovers the signature with ECDSA and accepts it only when it matches the stored signer.
- [setValidater](https://etherscan.io/address/0xee6bd04c6164d7f0fa1cb03277c855639d99a7f6#code) lets the owner, an account that has sent transactions, replace the signer.
- The signer at the block is [0x984e…7c06](https://etherscan.io/address/0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06), an account without code.

## Reviewer notes

### Mechanism

requestDailyActionReward (lines 373-384) is whenNotPaused, requires the sender to be outside its term, and requires validateSig. validateSig (lines 406-411) requires a non-zero validater, recovers the signature over the eth-signed hash of msg.sender times the sender's count with OpenZeppelin 2.1.1 ECDSA (line 409), and returns true only when the recovered address equals validater (line 410). On success it emits Action and updates the counter and the latest action time. There is no ERC-1271 branch. Under EIP-8151 a validater with real code recovers to nothing, so every request reverts with invalid signature; a delegated account still recovers. setValidater (lines 365-367) is onlyOwner. At the block validater is 0x984e7b0f2cb06b847dd465eec65a3a41c1e27c06 (no code, nonce 497), the owner is 0xe7af11370c3bab51230d8307454350bdf6d68f4a (an EIP-7702 delegated account, nonce 771, also a pauser), and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: validateSig has none (lines 406-411) and the code has no isValidSignature selector.
- Ruled out: a fixed gas amount: the only STATICCALL in the code takes GAS directly, so the recovery forwards all gas and nothing breaks with nobody migrating.
- Ruled out: path closed: the contract is not paused and the signer is set at the block.
- Ruled out: a direct path: requestDailyActionReward is the only function that records an action, and it always checks the signature.
- Ruled out: a signature held and relied on later: the signature is used in the same call by its own sender, bound to that sender and its count.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
