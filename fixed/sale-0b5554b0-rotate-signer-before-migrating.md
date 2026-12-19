---
id: sale-0b5554b0-rotate-signer-before-migrating
format: 2
title: 'Sale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'It may not mint heroes or fighters at the block. If their admin allows it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b5554b0db95ad833a36f6802e1e74f1490d810d'
  name: Sale
  code: verified
  code_url: https://etherscan.io/address/0x0b5554b0db95ad833a36f6802e1e74f1490d810d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0b5554b0db95ad833a36f6802e1e74f1490d810d'
  file: contracts/sale/Sale.sol
  line: 246
  has: signer == ECDSA.recover(hash, signature),
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0b5554b0db95ad833a36f6802e1e74f1490d810d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0b5554b0db95ad833a36f6802e1e74f1490d810d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0b5554b0db95ad833a36f6802e1e74f1490d810d'
  file: contracts/sale/Sale.sol
  line: 121
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0b5554b0db95ad833a36f6802e1e74f1490d810d'
  fn: signer()(address)
  is: '0x167d74102f655a9b2cc9b17399891b5e3b6154f8'
  says: The signer it keeps in storage is 0x167d74102f655a9b2cc9b17399891b5e3b6154f8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x167d74102f655a9b2cc9b17399891b5e3b6154f8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x0b5554b0db95ad833a36f6802e1e74f1490d810d'
  file: 'contracts/sale/Sale.sol'
  lines: [177, 178]
  has: 'hero.mint(msg.sender, heroes); fighter.mint(msg.sender, fighters);'
  says: 'purchase mints on the Hero and Fighter contracts'
  for: [what, justification, notes]
- id: shut-condition-minter
  source: '0x966731dfd9b9925dd105ff465687f5aa8f54ee9f'
  file: 'contracts/hero/Hero.sol'
  line: 44
  has: 'function mint(address to, uint256 count) external onlyRole(MINTER_ROLE) {'
  says: 'Hero mints only for a holder of MINTER_ROLE'
  for: [what, justification, notes]
- id: shut-condition-minter-fighter
  source: '0x87e738a3d5e5345d6212d8982205a564289e6324'
  file: 'contracts/fighter/Fighter.sol'
  line: 44
  has: 'function mint(address to, uint256 count) external onlyRole(MINTER_ROLE) {'
  says: 'Fighter mints only for a holder of MINTER_ROLE'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x966731dfd9b9925dd105ff465687f5aa8f54ee9f'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6', '0x0b5554b0db95ad833a36f6802e1e74f1490d810d']
  is: false
  says: 'the sale does not hold MINTER_ROLE on Hero at the block: purchase is shut'
  for: [what, justification, evidence-2, notes]
- id: shut-flag-fighter
  call: '0x87e738a3d5e5345d6212d8982205a564289e6324'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6', '0x0b5554b0db95ad833a36f6802e1e74f1490d810d']
  is: false
  says: 'nor on Fighter'
  for: [what, justification, evidence-2, notes]
- id: shut-sale-flags
  call: '0x0b5554b0db95ad833a36f6802e1e74f1490d810d'
  fn: 'isSaleActive()(bool)'
  is: true
  says: 'the sale flag itself is on'
  for: [what, notes]
- id: shut-stock
  call: '0x0b5554b0db95ad833a36f6802e1e74f1490d810d'
  fn: 'stock(uint8)(uint256)'
  args: [0]
  is: 10
  says: 'ten Gathering packs are left, so stock does not close it'
  for: [what, notes]
- id: shut-setter
  source: '0x966731dfd9b9925dd105ff465687f5aa8f54ee9f'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 130
  has: 'function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {'
  says: 'the role admin can grant MINTER_ROLE with grantRole'
  for: [what, evidence-2, notes]
- id: shut-setter-admin
  call: '0x966731dfd9b9925dd105ff465687f5aa8f54ee9f'
  fn: 'getRoleAdmin(bytes32)(bytes32)'
  args: ['0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6']
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'MINTER_ROLE is administered by DEFAULT_ADMIN_ROLE'
  for: [what, notes]
- id: shut-setter-run
  call: '0x966731dfd9b9925dd105ff465687f5aa8f54ee9f'
  from: '0xcf2d2da4c2f9b0675a197febc6708704834f9c24'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000000b5554b0db95ad833a36f6802e1e74f1490d810d'
  is: '0x'
  says: 'the Safe can grant the sale MINTER_ROLE on Hero (simulated grantRole succeeds)'
  for: [what, evidence-2, notes]
- id: shut-setter-run-fighter
  call: '0x87e738a3d5e5345d6212d8982205a564289e6324'
  from: '0xcf2d2da4c2f9b0675a197febc6708704834f9c24'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000000b5554b0db95ad833a36f6802e1e74f1490d810d'
  is: '0x'
  says: 'and on Fighter (simulated grantRole succeeds)'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x966731dfd9b9925dd105ff465687f5aa8f54ee9f'
  fn: 'getRoleMember(bytes32,uint256)(address)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', 0]
  is: '0xcf2d2da4c2f9b0675a197febc6708704834f9c24'
  says: 'the DEFAULT_ADMIN_ROLE holder on Hero is a Safe'
  for: [what, evidence-2, notes]
- id: shut-owner-fighter
  call: '0x87e738a3d5e5345d6212d8982205a564289e6324'
  fn: 'getRoleMember(bytes32,uint256)(address)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', 0]
  is: '0xcf2d2da4c2f9b0675a197febc6708704834f9c24'
  says: 'the same Safe holds DEFAULT_ADMIN_ROLE on Fighter'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0xcf2d2da4c2f9b0675a197febc6708704834f9c24'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'the Safe needs two signatures'
  for: [what, notes]
- id: shut-owner-owners
  call: '0xcf2d2da4c2f9b0675a197febc6708704834f9c24'
  fn: 'getOwners()(address[])'
  is: ['0x5eb583b39a636bd3fb5b50e50afe085309f6e90e', '0xe5e4b1ea7cc9e9e8529cebf0c51db30748584785', '0x50a38a390265a2bc4b78032905226d524d847a42']
  says: 'the Safe has three owners'
  for: [what, notes]
- id: shut-owner-1
  nonce: '0xe5e4b1ea7cc9e9e8529cebf0c51db30748584785'
  min: 1
  says: 'one Safe owner has sent transactions'
  for: [what, notes]
- id: shut-owner-1-code
  code: '0xe5e4b1ea7cc9e9e8529cebf0c51db30748584785'
  is: empty
  says: 'and has no code'
  for: [what, notes]
- id: shut-owner-2
  nonce: '0x50a38a390265a2bc4b78032905226d524d847a42'
  min: 1
  says: 'a second Safe owner has sent transactions'
  for: [what, notes]
- id: shut-owner-2-code
  code: '0x50a38a390265a2bc4b78032905226d524d847a42'
  is: empty
  says: 'and has no code'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Sale.sol:246 compares ECDSA.recover with the stored signer (0x167d\u202654f8, no code), with no 1271 path; setSigner (line 121) is DEFAULT_ADMIN_ROLE-gated, and that role is held."
  claims: "823dd5b679b5ce62809532d5e4332a37a4943d6101ee6d1d13912882760b0329"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sale.sol:246 compares ECDSA.recover with the stored code-less signer, no 1271 path; shut purchase reopens by grantRole from a 2-of-3 Safe with two live code-less owners"
  claims: "b132861c314e007cd52342c86e7f37ceef19076019287faec8462e94451c7fc7"
related: []
---

## What happens

Sale's purchase checks the stored signer's ECDSA signature; at the block it is shut: the sale may not mint on Hero or Fighter. Their admin, a Safe, can grant it the minter role; then a signer with real code breaks purchase. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x0b5554b0db95ad833a36f6802e1e74f1490d810d#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x0b5554b0db95ad833a36f6802e1e74f1490d810d#code) changes the signer; only a role holder can call it. Purchases are shut at the block: the sale lacks the minter role on Hero and Fighter until their admin calls [grantRole](https://etherscan.io/address/0x966731dfd9b9925dd105ff465687f5aa8f54ee9f#code).
- The signer at the block is [0x167d…54f8](https://etherscan.io/address/0x167d74102f655a9b2cc9b17399891b5e3b6154f8), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/sale/Sale.sol, line 231) recovers a signer on line 246 and tests it on line 246 against the signer it keeps in storage (signer() returns 0x167d74102f655a9b2cc9b17399891b5e3b6154f8). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/sale/Sale.sol, line 121) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: purchase mints on Hero and Fighter (lines 177-178), whose mint needs MINTER_ROLE (Hero.sol line 44), and hasRole is false for the sale on both at the block. Their DEFAULT_ADMIN_ROLE holder, a 2-of-3 Safe whose owners have no code and have sent transactions, can grant it with grantRole (AccessControl.sol line 130; simulated, it succeeds). isSaleActive() is true and 10 Gathering packs are left; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#513) states the shut signed path and how it reopens; migration notice and rating stand.
