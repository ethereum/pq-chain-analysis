---
id: mongrelbreedingprogram-d027ef4d-rotate-signer-before-migrating
format: 2
title: 'MongrelBreedingProgram: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allowlist window has ended. If the owner sets a new window, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  name: MongrelBreedingProgram
  code: verified
  code_url: https://etherscan.io/address/0xd027ef4d00d04758c866475c566ad10bfdc6bdcd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8a966ae13626211c10b731c44b2d7d8271cf6397'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  file: contracts/MongrelBreedingProgram.sol
  line: 118
  has: address signer = digest.recover(signature);
  says: allowlistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  file: contracts/MongrelBreedingProgram.sol
  line: 120
  has: if (signer == address(0) || signer != mintSigner) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  file: contracts/MongrelBreedingProgram.sol
  line: 153
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  fn: mintSigner()(address)
  is: '0x4c3bc1c2e2eb977a44440a10fe21135c8b283b5d'
  says: The signer it keeps in storage is 0x4c3bc1c2e2eb977a44440a10fe21135c8b283b5d at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4c3bc1c2e2eb977a44440a10fe21135c8b283b5d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  file: 'contracts/MongrelBreedingProgram.sol'
  line: 106
  has: 'if (block.timestamp < _saleConfig.startTime || block.timestamp > _saleConfig.endTime) revert SaleNotActive();'
  says: 'allowlistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  fn: 'allowlistConfig()(uint32,uint32,uint32,uint128)'
  is:
  - 1667224800
  - 1672495200
  - 4714
  - 6900000000000000
  says: 'At the block the allowlist window ended at 1672495200, in December 2022, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  file: 'contracts/MongrelBreedingProgram.sol'
  lines:
  - 165
  - 174
  has: 'function configureAllowlist('
  says: 'The owner can set a new window with configureAllowlist'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xd027ef4d00d04758c866475c566ad10bfdc6bdcd'
  fn: 'owner()(address)'
  is: '0x8a966ae13626211c10b731c44b2d7d8271cf6397'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (block.timestamp < _saleConfig.startTime || block.timestamp > _saleConfig.endTi) that fails at the block ( fn: 'allowlistConfig()(uint32,uint32,uint32,uint128)'  is: ); the owner, an account without code, can reopen it ('function configureAllowlist('). Every claim is backed by a check that passed on the node."
  claims: "2eb928f84a4ee52fa981b4a1e68a0dad80dc7deb47926d78a48e9b904cac84f7"
related: []
---

## What happens

MongrelBreedingProgram checks the signer's ECDSA signature for allowlist mints, but the allowlist window ended in December 2022. The owner can set a new window; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [allowlistMint](https://etherscan.io/address/0xd027ef4d00d04758c866475c566ad10bfdc6bdcd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner and configureAllowlist](https://etherscan.io/address/0xd027ef4d00d04758c866475c566ad10bfdc6bdcd#code) change the signer and set a new allowlist window, which ended in December 2022; only the owner can call them.
- The signer at the block is [0x4c3b…3b5d](https://etherscan.io/address/0x4c3bc1c2e2eb977a44440a10fe21135c8b283b5d), an account without code.

## Reviewer notes

### Mechanism

allowlistMint (contracts/MongrelBreedingProgram.sol, line 99) recovers a signer on line 118 and tests it on line 120 against the signer it keeps in storage (mintSigner() returns 0x4c3bc1c2e2eb977a44440a10fe21135c8b283b5d). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (contracts/MongrelBreedingProgram.sol, line 153) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowlistConfig() ends the window at 1672495200, in December 2022, so allowlistMint, the signed entry, reverts at line 106. The owner, an account without code that has sent transactions, can set a new window with configureAllowlist (line 165); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
