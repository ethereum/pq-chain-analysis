---
id: presale-9a33cf30-rotate-signer-before-migrating
format: 2
title: 'Presale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'BuyWhitelist is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  name: Presale
  code: verified
  code_url: https://etherscan.io/address/0x9a33cf30241750ec0208fe122f8f4dac87e0725e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x253d3e3c9657cd5f6d4ff08447d0df234935b47e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setCouponSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  file: contracts/Presale.sol
  line: 75
  has: address signer = ecrecover(digest_, coupon_.v, coupon_.r, coupon_.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  file: contracts/Presale.sol
  line: 76
  has: require(signer != address(0), "Zero Address");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  file: contracts/Presale.sol
  line: 67
  has: function setCouponSigner
  says: setCouponSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  fn: couponSigner()(address)
  is: '0x06662affd29c057363f9cbea2e44910642ad3baf'
  says: The signer it keeps in storage is 0x06662affd29c057363f9cbea2e44910642ad3baf at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x06662affd29c057363f9cbea2e44910642ad3baf'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  file: 'Presale.sol'
  line: 83
  has: 'if (phase != SalePhase.Whitelist) revert WhitelistSaleNotStarted();'
  says: 'buyWhitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  fn: 'phase()(uint8)'
  is: 0
  says: 'phase at the block: buyWhitelist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  file: 'Presale.sol'
  lines: [98, 99]
  has: 'function setSalePhase(SalePhase newPhase) external onlyOwner { phase = newPhase;'
  says: 'the owner can set the state it needs with setSalePhase'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x9a33cf30241750ec0208fe122f8f4dac87e0725e'
  fn: 'owner()(address)'
  is: '0x253d3e3c9657cd5f6d4ff08447d0df234935b47e'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _isVerifiedCoupon recovers with ecrecover (Presale.sol:75), compares to stored couponSigner (:77), no 1271 selector; owner-only setCouponSigner (:67) rotates; signer 0x0666\u20263baf has no code"
  claims: "97634aae6cfdd06ca5a011263cc72d5bd67f051801092c4bd45c32b3795f145a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyWhitelist is shut at the block (phase() read; Presale.sol:83); the owner can reopen it with setSalePhase (line 98); recovery against the signer, no 1271 selector."
  claims: "99594ca5cac26a3ac281991295fce7c8280d9a8c9ce53214b111c5b884e606aa"
related: []
---

## What happens

Presale's buyWhitelist checks the stored signer's ECDSA signature and is shut at the block: phase is not in the state buyWhitelist needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0x9a33cf30241750ec0208fe122f8f4dac87e0725e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCouponSigner and setSalePhase](https://etherscan.io/address/0x9a33cf30241750ec0208fe122f8f4dac87e0725e#code) change the signer and reopen buyWhitelist, which is shut at the block.
- The signer at the block is [0x0666…3baf](https://etherscan.io/address/0x06662affd29c057363f9cbea2e44910642ad3baf), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (contracts/Presale.sol, line 71) recovers a signer on line 75 and tests it on line 76 against the signer it keeps in storage (couponSigner() returns 0x06662affd29c057363f9cbea2e44910642ad3baf). Neither isValidSignature selector is in the code, so that account is never asked. setCouponSigner (contracts/Presale.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase() is 0 at the block, so buyWhitelist reverts (line 83). The owner, an account without code that has sent transactions, can set the state it needs with setSalePhase (line 98); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
