---
id: interstellarknightclub-10cbc5b7-rotate-signer-before-migrating
format: 2
title: 'InterstellarKnightClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  name: InterstellarKnightClub
  code: verified
  code_url: https://etherscan.io/address/0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8819a194919f73ca3137b39198b5b98fbe11e946'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setWhiteListSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  file: contracts/InterstellarKnightClub.sol
  line: 135
  has: address signer = digest.recover(signature);
  says: whitelistBuy recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  file: contracts/InterstellarKnightClub.sol
  line: 137
  has: require(signer != address(0) && signer == whitelistSigner, "Invalid signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  file: contracts/InterstellarKnightClub.sol
  line: 94
  has: function setWhiteListSigner
  says: setWhiteListSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  fn: whitelistSigner()(address)
  is: '0xe3be995fe8cf7273b3da1e4b3ad3f9ea8b36f9c1'
  says: The signer it keeps in storage is 0xe3be995fe8cf7273b3da1e4b3ad3f9ea8b36f9c1 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe3be995fe8cf7273b3da1e4b3ad3f9ea8b36f9c1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: presale-condition
  source: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  file: InterstellarKnightClub.sol
  line: 128
  has: require(block.timestamp >= _saleConfig.preSaleStartTime && block.timestamp < _saleConfig.publicSaleStartTime, "Presale is not active");
  says: whitelistBuy runs only before the public sale start time
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: presale-ended
  call: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  fn: saleConfig()(uint32,uint32,uint32,uint32)
  is:
  - 1638937800
  - 1639110600
  - 20
  - 7777
  says: The public sale started at 1639110600 (December 2021), so the presale has ended at the block
  for:
  - what
  - evidence-3
  - notes
- id: sale-setter
  source: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  file: InterstellarKnightClub.sol
  lines:
  - 103
  - 108
  has: ) external onlyOwner {
  says: The owner can set new sale times with configureSales
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  fn: owner()(address)
  is: '0x8819a194919f73ca3137b39198b5b98fbe11e946'
  says: The owner is an account without code
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: shut-condition
  source: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  file: 'InterstellarKnightClub.sol'
  line: 128
  has: 'require(block.timestamp >= _saleConfig.preSaleStartTime && block.timestamp < _saleConfig.publicSaleStartTime, "Presale is not active");'
  says: 'whitelistBuy reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  fn: 'saleConfig()(uint32,uint32,uint32,uint32)'
  is: [1638937800, 1639110600, 20, 7777]
  says: 'saleConfig at the block: whitelistBuy is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  file: 'InterstellarKnightClub.sol'
  lines: [103, 117]
  has: 'function configureSales('
  says: 'the owner can set new times with configureSales'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99'
  fn: 'owner()(address)'
  is: '0x8819a194919f73ca3137b39198b5b98fbe11e946'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: whitelistBuy recovers via ECDSA and compares to stored whitelistSigner (lines 135,137), no 1271 selector, owner-only setWhiteListSigner (line 94); signer 0xe3be\u2026f9c1 has no code."
  claims: "73d639c0d42c90c553166275eb0ff2d02d28656b7c1cfb8adc4a32090a0526f7"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistBuy needs the presale window (InterstellarKnightClub.sol:128), which ended at 1639110600; the owner can set new times with configureSales (line 103)."
  claims: "50ed50beec87b3314d0d7fb72b7de6c94c4e224b2ae2238f70b9c5a3ab8828d1"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistBuy is shut at the block (saleConfig() read; InterstellarKnightClub.sol:128); the owner can reopen it with configureSales (line 103); recovery against the signer, no 1271 selector."
  claims: "3658793cee3f2b5cd1f0e3e1b6d0ee3576c43feffdfff2d67d25c81ae1cb5ccc"
related: []
---

## What happens

InterstellarKnightClub's whitelistBuy checks the stored signer's ECDSA signature and is shut at the block: the presale window closed in December 2021. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [whitelistBuy](https://etherscan.io/address/0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99#code) runs only between the presale and public sale start times, then recovers the signature with ECDSA against the stored signer.
- [configureSales and configureSales](https://etherscan.io/address/0x10cbc5b70370c5ff27f7aacda0c1df835d2a9f99#code) change the signer and reopen whitelistBuy, which is shut at the block.
- The public sale started in December 2021; the owner is [0x8819…e946](https://etherscan.io/address/0x8819a194919f73ca3137b39198b5b98fbe11e946), an account without code.

## Reviewer notes

### Mechanism

whitelistBuy (contracts/InterstellarKnightClub.sol, line 125) recovers a signer on line 135 and tests it on line 137 against the signer it keeps in storage (whitelistSigner() returns 0xe3be995fe8cf7273b3da1e4b3ad3f9ea8b36f9c1). Neither isValidSignature selector is in the code, so that account is never asked. setWhiteListSigner (contracts/InterstellarKnightClub.sol, line 94) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleConfig() puts the public sale start at 1639110600, before the block, so line 128 fails. The owner, an account without code that has sent transactions, can set new times with configureSales (line 103); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

- The signature path is dormant: saleConfig() has the presale window 1638937800 to 1639110600 (December 2021), so whitelistBuy reverts at line 128. The owner, an account without code that has sent transactions, can set new times with configureSales (line 103); the path is not closed for good.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the ended presale and the owner's way to set new times; migration notice and rating stand.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
