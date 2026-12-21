---
id: atmospace-89b21538-rotate-signer-before-migrating
format: 2
title: 'Atmospace: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist phase is not on. If the owner sets the whitelist phase, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  name: Atmospace
  code: verified
  code_url: https://etherscan.io/address/0x89b215381cec720b0f01e1479a77f3dffea59f36#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e5b50a66eb4bfc4ecdf121d916ff5c7f363b609'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Replace the signer with setCouponSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  file: contracts/Atmospace.sol
  line: 186
  has: address signer = ecrecover(_digest, _coupon.v, _coupon.r, _coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  file: contracts/Atmospace.sol
  line: 187
  has: require(signer != address(0), 'Zero Address');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  file: contracts/Atmospace.sol
  line: 140
  has: function setCouponSigner
  says: setCouponSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  fn: couponSigner()(address)
  is: '0x08d8e1a0e3263a251dbf36455d6134bd30abd230'
  says: The signer it keeps in storage is 0x08d8e1a0e3263a251dbf36455d6134bd30abd230 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x08d8e1a0e3263a251dbf36455d6134bd30abd230'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  file: 'contracts/Atmospace.sol'
  line: 258
  has: 'require(phase == SalePhase.Whitelist, "Whitelist Not Active");'
  says: mintWhitelist, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  fn: 'phase()(uint8)'
  is: 1
  says: At the block phase() is 1, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  file: 'contracts/Atmospace.sol'
  lines:
  - 86
  - 87
  has: 'function setSalePhase(SalePhase _phase) external onlyOwner {'
  says: The owner can set the whitelist phase with setSalePhase
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x89b215381cec720b0f01e1479a77f3dffea59f36'
  fn: 'owner()(address)'
  is: '0x4e5b50a66eb4bfc4ecdf121d916ff5c7f363b609'
  says: The owner is an account without code that can reopen it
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(phase == SalePhase.Whitelist, \"Whitelist Not Active\");') that fails at the block ( fn: 'phase()(uint8)'  is: 1 ); the owner, an account without code, can reopen it ('function setSalePhase(SalePhase _phase) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "fba04bcb2d0d767a59e78e17575a7c3bd217ba34a908265cd3c3d933165423f2"
related: []
---

## What happens

Atmospace checks the signer's ECDSA signature for whitelist mints, but the sale is in its reserve phase. The owner can set the whitelist phase; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0x89b215381cec720b0f01e1479a77f3dffea59f36#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCouponSigner and setSalePhase](https://etherscan.io/address/0x89b215381cec720b0f01e1479a77f3dffea59f36#code) change the signer and set the whitelist phase, which is not on; only the owner can call them.
- The signer at the block is [0x08d8…d230](https://etherscan.io/address/0x08d8e1a0e3263a251dbf36455d6134bd30abd230), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (contracts/Atmospace.sol, line 185) recovers a signer on line 186 and tests it on line 187 against the signer it keeps in storage (couponSigner() returns 0x08d8e1a0e3263a251dbf36455d6134bd30abd230). Neither isValidSignature selector is in the code, so that account is never asked. setCouponSigner (contracts/Atmospace.sol, line 140) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase() is 1, Reserve, so mintWhitelist, the signed entry, reverts at line 258. The owner, an account without code that has sent transactions, can set the whitelist phase with setSalePhase (line 86); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
