---
id: ordinallands-5b9e0c26-rotate-signer-before-migrating
format: 2
title: 'OrdinalLands: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is locked. If the owner sets the access-list phase, a signer with real code breaks plot claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  name: OrdinalLands
  code: verified
  code_url: https://etherscan.io/address/0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f7993fdfbef06b594926da672df795eed5ecd26'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setLandLord before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  file: contracts/OrdinalLands.sol
  line: 52
  has: address signer = ecrecover(digest, sig.v, sig.r, sig.s);
  says: verifyTitleDeed recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  file: contracts/OrdinalLands.sol
  line: 53
  has: require(signer != address(0), "zero address");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  file: contracts/OrdinalLands.sol
  line: 46
  has: function setLandLord
  says: setLandLord changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  fn: landlord()(address)
  is: '0x045ab4c1652e97deaf8fc8236c3cbfd7b66449f3'
  says: The signer it keeps in storage is 0x045ab4c1652e97deaf8fc8236c3cbfd7b66449f3 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x045ab4c1652e97deaf8fc8236c3cbfd7b66449f3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  file: 'contracts/OrdinalLands.sol'
  line: 59
  has: 'require(phase == SalePhase.AccessList, "sale not started");'
  says: 'claimPlots, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  fn: 'phase()(uint8)'
  is: 0
  says: 'At the block phase() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  file: 'contracts/OrdinalLands.sol'
  lines:
  - 86
  - 87
  has: 'function setSalePhase(SalePhase _phase) external onlyOwner {'
  says: 'The owner can set the access-list phase with setSalePhase'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970'
  fn: 'owner()(address)'
  is: '0x4f7993fdfbef06b594926da672df795eed5ecd26'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(phase == SalePhase.AccessList, \"sale not started\");') that fails at the block ( fn: 'phase()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function setSalePhase(SalePhase _phase) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "0e3c00f389ba8ffe78a85c4b26b3143cdab068be8ceaa7c791a6c70cdc58bc2c"
related: []
---

## What happens

OrdinalLands checks the signer's ECDSA signature for plot claims, but the sale is locked. The owner can set the access-list phase; then a signer that takes real code breaks plot claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyTitleDeed](https://etherscan.io/address/0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setLandLord and setSalePhase](https://etherscan.io/address/0x5b9e0c264cf40ea550fc2da4ea5fa6db59bcc970#code) change the signer and set the access-list phase, which is locked; only the owner can call them.
- The signer at the block is [0x045a…49f3](https://etherscan.io/address/0x045ab4c1652e97deaf8fc8236c3cbfd7b66449f3), an account without code.

## Reviewer notes

### Mechanism

verifyTitleDeed (contracts/OrdinalLands.sol, line 50) recovers a signer on line 52 and tests it on line 53 against the signer it keeps in storage (landlord() returns 0x045ab4c1652e97deaf8fc8236c3cbfd7b66449f3). Neither isValidSignature selector is in the code, so that account is never asked. setLandLord (contracts/OrdinalLands.sol, line 46) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase() is 0, Locked, so claimPlots, the signed entry, reverts at line 59. The owner, an account without code that has sent transactions, can set the access-list phase with setSalePhase (line 86); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
