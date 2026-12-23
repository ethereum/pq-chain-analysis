---
id: meltdown-506433c1-rotate-signer-before-migrating
format: 2
title: 'Meltdown: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signed mint phase is not on. If the owner sets the phase, a signer with real code breaks OG and whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x506433c161f65bea6f488e595d08853a0a9c897f'
  name: Meltdown
  code: verified
  code_url: https://etherscan.io/address/0x506433c161f65bea6f488e595d08853a0a9c897f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd5df4f518a41cf27fe019ec34f7b1b9361b12b66'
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
  source: '0x506433c161f65bea6f488e595d08853a0a9c897f'
  file: Meltdown.sol
  line: 1674
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x506433c161f65bea6f488e595d08853a0a9c897f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x506433c161f65bea6f488e595d08853a0a9c897f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x506433c161f65bea6f488e595d08853a0a9c897f'
  file: Meltdown.sol
  line: 1675
  has: 'require(signer != address(0), "ECDSA: Invalid whitelist signature.");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x506433c161f65bea6f488e595d08853a0a9c897f'
  file: Meltdown.sol
  line: 1803
  has: function setCouponSigner
  says: setCouponSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0x506433c161f65bea6f488e595d08853a0a9c897f'
  file: 'Meltdown.sol'
  line: 1711
  has: 'require(PHASE > 1, "OG and WL mint hasn''t started yet. Please check back later and follow us on Discord or Twitter: @MeltdownNFT");'
  says: 'mint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x506433c161f65bea6f488e595d08853a0a9c897f'
  fn: 'PHASE()(uint8)'
  is: 0
  says: 'At the block PHASE() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x506433c161f65bea6f488e595d08853a0a9c897f'
  file: 'Meltdown.sol'
  lines:
  - 1791
  - 1792
  has: 'function setPhase(uint8 phase) external onlyOwner {'
  says: 'The owner can set the phase with setPhase'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x506433c161f65bea6f488e595d08853a0a9c897f'
  fn: 'owner()(address)'
  is: '0xd5df4f518a41cf27fe019ec34f7b1b9361b12b66'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _isVerifiedCoupon (Meltdown.sol:1674-1676) compares the recovered address with stored COUPON_SIGNER; owner-only setCouponSigner (1803) replaces it; the owner has no code and nonce 118."
  claims: "5d2d1c0b92224a5ccec40fa4b1946d50cd7664b177535ef7dd4001e3440e4d20"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(PHASE > 1, \"OG and WL mint hasn''t started yet. Please check back later an) that fails at the block ( fn: 'PHASE()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function setPhase(uint8 phase) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "ffd0a0ac19a2a2f6ec9f2664991bc702d96c4e8919b7fd2841f8116a7472b137"
related: []
---

## What happens

Meltdown checks the signer's ECDSA signature for OG and whitelist mints, but the mint phase has not started. The owner can set the phase; then a signer that takes real code breaks OG and whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0x506433c161f65bea6f488e595d08853a0a9c897f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCouponSigner and setPhase](https://etherscan.io/address/0x506433c161f65bea6f488e595d08853a0a9c897f#code) change the signer and set the mint phase, which is 0; only the owner can call them.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (Meltdown.sol, line 1673) recovers a signer on line 1674 and tests it on line 1675 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setCouponSigner (Meltdown.sol, line 1803) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: PHASE() is 0, so mint, the signed entry, reverts at line 1711. The owner, an account without code that has sent transactions, can set the phase with setPhase (line 1791); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
