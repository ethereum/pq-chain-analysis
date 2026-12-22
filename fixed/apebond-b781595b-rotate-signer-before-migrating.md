---
id: apebond-b781595b-rotate-signer-before-migrating
format: 2
title: ApeBond's discount signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the discount signer moves to real code; the owner Safe or an operator can replace
  that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb781595ba4dd7ae937a7b7890fae10662be653ee'
  name: ApeBond
  code: verified
  code_url: https://etherscan.io/address/0x57eedb9fdc1f875079f15129cdc533966de5a090#code
  proxy_of: '0x57eedb9fdc1f875079f15129cdc533966de5a090'
  copies: 14
  family: 62e00230ce3b42556e4e898725306094
  upgradeable: 'no'
  admin: '0x76e010758d2ae3b81973e2047ce70168ccae2abf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the discount signer with setTierBoostedDiscountExtensionData before that key's account moves to
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x57eedb9fdc1f875079f15129cdc533966de5a090'
  file: contracts/ApeBond/extensions/TierProof.sol
  lines:
  - 75
  - 77
  has: address signer = ecrecover(digest, v, r, s); if (signer == address(0)) revert InvalidSignature(); if (signer
    != authorizedSigner) revert UnauthorizedSigner();
  says: the proof is recovered with ecrecover and must equal the stored signer, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: offchain
  source: '0x57eedb9fdc1f875079f15129cdc533966de5a090'
  file: contracts/ApeBond/extensions/TierBoostedDiscountExtension/TierBoostedDiscountExtension.sol
  line: 178
  has: return TierProof.verifySignature(tierBoostedDiscountExtensionData.authorizedSigner, _user, _tierProofSignature);
  says: the discount proof is checked against the stored authorizedSigner
  for:
  - what
- id: noproof
  source: '0x57eedb9fdc1f875079f15129cdc533966de5a090'
  file: contracts/ApeBond/extensions/TierBoostedDiscountExtension/TierBoostedDiscountExtension.sol
  lines:
  - 150
  - 153
  has: if (_tierProofSignature.length == 0) {
  says: a purchase without a proof gets no discount and checks no signature
  for:
  - what
- id: discount-on
  call: '0xb781595ba4dd7ae937a7b7890fae10662be653ee'
  fn: tierBoostedDiscountExtensionData()(bool,address,address)
  is:
  - true
  - '0x0000000000000000000000000000000000000000'
  - '0xe5571cb2536e7c5b5a2520e0c579e2e9e67b8305'
  says: the discount is active, with no points lens and a stored signer
  for:
  - what
- id: access-off
  call: '0xb781595ba4dd7ae937a7b7890fae10662be653ee'
  fn: tierAccessExtensionData()(bool,address,address,uint256)
  is:
  - false
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0
  says: the tier access gate is inactive, so it checks no signature
  for:
  - what
- id: signer-code
  code: '0xe5571cb2536e7c5b5a2520e0c579e2e9e67b8305'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xe5571cb2536e7c5b5a2520e0c579e2e9e67b8305'
  is: 7447
  says: the signer key has sent 7,447 transactions
  for:
  - notes
- id: setter
  source: '0x57eedb9fdc1f875079f15129cdc533966de5a090'
  file: contracts/ApeBond/extensions/TierBoostedDiscountExtension/TierBoostedDiscountExtension.sol
  lines:
  - 112
  - 122
  has: 'authorizedSigner: _authorizedSigner,'
  says: setTierBoostedDiscountExtensionData stores a new signer
  for:
  - action
  - justification
- id: setter-auth
  source: '0x57eedb9fdc1f875079f15129cdc533966de5a090'
  file: contracts/ApeBond/extensions/TierBoostedDiscountExtension/TierBoostedDiscountExtension.sol
  line: 118
  has: onlyOwnerOrRole(OPERATIONS_ROLE)
  says: the owner or an OPERATIONS_ROLE holder can call the setter
  for:
  - action
  - justification
- id: owner
  call: '0xb781595ba4dd7ae937a7b7890fae10662be653ee'
  fn: owner()(address)
  is: '0x76e010758d2ae3b81973e2047ce70168ccae2abf'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-safe
  call: '0x76e010758d2ae3b81973e2047ce70168ccae2abf'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe needing 3 signatures
  for:
  - justification
- id: ops
  call: '0xb781595ba4dd7ae937a7b7890fae10662be653ee'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe3723f41c074e25ac45636a7cd631386f2e15f8583ade05d0b710b41251f5c7b'
  is: 5
  says: five accounts hold OPERATIONS_ROLE
  for:
  - action
  - justification
- id: payout
  call: '0xb781595ba4dd7ae937a7b7890fae10662be653ee'
  fn: payoutToken()(address)
  is: '0x0eaddcbe240d7eeb1ba21f1eed48e58293969c6e'
  says: the bond pays out this token
  for:
  - what
- id: payout-sym
  call: '0x0eaddcbe240d7eeb1ba21f1eed48e58293969c6e'
  fn: symbol()(string)
  is: SOLI
  says: the payout token is SOLI
  for:
  - what
- id: principal
  call: '0xb781595ba4dd7ae937a7b7890fae10662be653ee'
  fn: principalToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: buyers pay in USDC
  for:
  - what
- id: paused
  call: '0xb781595ba4dd7ae937a7b7890fae10662be653ee'
  fn: paused()(bool)
  is: false
  says: the bond is not paused
  for:
  - what
- id: sold
  call: '0xb781595ba4dd7ae937a7b7890fae10662be653ee'
  fn: totalPayoutGiven()(uint256)
  is: 0
  says: no payout has been given
  for:
  - what
- id: sold-line
  source: '0x57eedb9fdc1f875079f15129cdc533966de5a090'
  file: contracts/ApeBond/ApeBond.sol
  line: 416
  has: totalPayoutGiven += payout + feeInPayoutAmount;
  says: every deposit adds its payout to totalPayoutGiven
  for:
  - what
- id: treasury
  call: '0xb781595ba4dd7ae937a7b7890fae10662be653ee'
  fn: customTreasury()(address)
  is: '0x3992336dc6f9e6c8dcc68da17897cb7ff53a07f0'
  says: the treasury that pays the bonds
  for:
  - what
- id: treasury-bal
  call: '0x0eaddcbe240d7eeb1ba21f1eed48e58293969c6e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3992336dc6f9e6c8dcc68da17897cb7ff53a07f0'
  is: 0
  says: the treasury holds no SOLI
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b781595b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ApeBond clone: discounted purchases need a proof signed by one stored key (ECDSA); the owner
    Safe or an operations-role holder can replace it. Tier gate is off (the old note was wrong about it). Idle but
    restartable. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified implementation source: the discount proof is recovered with ECDSA against one stored signer, no 1271; the owner Safe (3 of 6) or an operations-role holder can replace it. Idle but restartable, stated as such. PQ-17 INFORMATIONAL fits."
  claims: "59904fdf78907dcbab7cec176a90e496ffbfeff639b115c3c9b8eebf043b4341"
related: []
---

## What happens

This bond sells SOLI for USDC and gives a discount to buyers who send a points proof signed by one stored key. If that key's account takes real code, discounted purchases revert; a purchase without a proof checks no signature. It is not paused, but no bond has been sold and its treasury has no SOLI.

## Evidence

- [verifySignature](https://etherscan.io/address/0x57eedb9fdc1f875079f15129cdc533966de5a090#code) recovers the proof with ecrecover and reverts unless it equals the stored signer.

## Reviewer notes

### Mechanism

deposit (ApeBond.sol 388-455) calls hasTierAccess, which returns true because the tier access extension is inactive at the block, then trueBillPrice -> billPrice -> tierBoostedDiscount. The discount extension is active with no points lens and authorizedSigner 0xe5571cb2536e7c5b5a2520e0c579e2e9e67b8305, so a non-empty proof goes to TierProof.verifySignature (lines 39-80): ecrecover of an EIP-712 TierProof digest, revert on address(0) (InvalidSignature) or on a mismatch (UnauthorizedSigner). Under EIP-8151, a signer with real code recovers nothing and every discounted deposit reverts. An empty proof returns discount 0 (TierBoostedDiscountExtension line 150), so the plain deposit(amount,maxPrice,depositor) still works at the undiscounted price. setTierBoostedDiscountExtensionData (lines 112-129) replaces the signer; it is open to the owner, a 3-of-6 Safe, or the five OPERATIONS_ROLE holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: verifySignature has none (TierProof.sol lines 74-77).
- Ruled out: the tier access gate named by the old note: tierAccessExtensionData is inactive at the block, so it lets every buyer in and recovers nothing.
- Ruled out: the signer already having code: its account is empty, with nonce 7447, at the block.
- Ruled out: a path closed for good: the bond is not paused, and the owner Safe can fund or reconfigure it; it is dormant (no payout given, treasury holds no SOLI), not closed.
- Ruled out: other clones of this code: each has its own state and signer settings and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
