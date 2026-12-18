---
id: marrer-d879149c-rotate-signer-before-migrating
format: 2
title: 'Marrer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signed sale phases are over. If the owner reopens it, a signer with real code breaks whitelist and allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd879149c8079442392b144aed4b2a024bf42a156'
  name: Marrer
  code: verified
  code_url: https://etherscan.io/address/0xd879149c8079442392b144aed4b2a024bf42a156#code
  copies: 1
  upgradeable: 'no'
  admin: '0x20a9dadcf5a3d8d80ca5d8dc0927a2372f65ae73'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 33
impact: liveness
action: Replace the signer with setCouponSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd879149c8079442392b144aed4b2a024bf42a156'
  file: contracts/Marrer.sol
  line: 57
  has: address signer = ecrecover(digest_, coupon_.v, coupon_.r, coupon_.s);
  says: isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd879149c8079442392b144aed4b2a024bf42a156'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd879149c8079442392b144aed4b2a024bf42a156'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd879149c8079442392b144aed4b2a024bf42a156'
  file: contracts/Marrer.sol
  line: 58
  has: require(signer != address(0), 'Zero Address');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd879149c8079442392b144aed4b2a024bf42a156'
  file: contracts/Marrer.sol
  line: 52
  has: function setCouponSigner
  says: setCouponSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd879149c8079442392b144aed4b2a024bf42a156'
  fn: couponSigner()(address)
  is: '0x80f33b75f5b9ede51fdea3104fa0df7b469b962a'
  says: The signer it keeps in storage is 0x80f33b75f5b9ede51fdea3104fa0df7b469b962a at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x80f33b75f5b9ede51fdea3104fa0df7b469b962a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xd879149c8079442392b144aed4b2a024bf42a156'
  file: 'contracts/Marrer.sol'
  line: 64
  has: 'require(phase == SalePhase.Whitelist, "SALE NOT OPEN");'
  says: 'whitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xd879149c8079442392b144aed4b2a024bf42a156'
  fn: 'phase()(uint8)'
  is: 3
  says: 'At the block phase() is 3, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xd879149c8079442392b144aed4b2a024bf42a156'
  file: 'contracts/Marrer.sol'
  lines:
  - 113
  - 114
  has: 'function setSalePhase(SalePhase _phase) external onlyOwner {'
  says: 'The owner can set a signed phase with setSalePhase'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xd879149c8079442392b144aed4b2a024bf42a156'
  fn: 'owner()(address)'
  is: '0x20a9dadcf5a3d8d80ca5d8dc0927a2372f65ae73'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(phase == SalePhase.Whitelist, \"SALE NOT OPEN\");') that fails at the block ( fn: 'phase()(uint8)'  is: 3 ); the owner, an account without code, can reopen it ('function setSalePhase(SalePhase _phase) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "d874d5de513a3f7331f24bd25b5b89a7583013a7f85653a46ba6485fe19c24b5"
related: []
---

## What happens

Marrer checks the signer's ECDSA signature for whitelist and allowlist mints, but the sale is in its public phase. The owner can set a signed phase; then a signer that takes real code breaks whitelist and allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isVerifiedCoupon](https://etherscan.io/address/0xd879149c8079442392b144aed4b2a024bf42a156#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCouponSigner and setSalePhase](https://etherscan.io/address/0xd879149c8079442392b144aed4b2a024bf42a156#code) change the signer and set a signed sale phase, which is over; only the owner can call them.
- The signer at the block is [0x80f3…962a](https://etherscan.io/address/0x80f33b75f5b9ede51fdea3104fa0df7b469b962a), an account without code.

## Reviewer notes

### Mechanism

isVerifiedCoupon (contracts/Marrer.sol, line 56) recovers a signer on line 57 and tests it on line 58 against the signer it keeps in storage (couponSigner() returns 0x80f33b75f5b9ede51fdea3104fa0df7b469b962a). Neither isValidSignature selector is in the code, so that account is never asked. setCouponSigner (contracts/Marrer.sol, line 52) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase() is 3, Public, so whitelistMint, the signed entry, reverts at line 64. The owner, an account without code that has sent transactions, can set a signed phase with setSalePhase (line 113); the path is not closed for good. allowlistMint, the other signed entry, needs the Allowlist phase (line 75).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
