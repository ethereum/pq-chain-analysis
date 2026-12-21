---
id: convictionscrolls-ce8169a6-rotate-signer-before-migrating
format: 2
title: 'ConvictionScrolls: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'AllowlistMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce8169a6fb6770c0c6d411a734dd6d74bb241097'
  name: ConvictionScrolls
  code: verified
  code_url: https://etherscan.io/address/0xce8169a6fb6770c0c6d411a734dd6d74bb241097#code
  copies: 1
  upgradeable: 'no'
  admin: '0x63b487a06cbb5a8049f8bdd748ea13e4ba31fdda'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 73
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xce8169a6fb6770c0c6d411a734dd6d74bb241097'
  file: src/ConvictionScrolls.sol
  line: 110
  has: if (signedHash.recover(signature) != mintSigner) {
  says: allowlistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xce8169a6fb6770c0c6d411a734dd6d74bb241097'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xce8169a6fb6770c0c6d411a734dd6d74bb241097'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xce8169a6fb6770c0c6d411a734dd6d74bb241097'
  file: src/ConvictionScrolls.sol
  line: 205
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xce8169a6fb6770c0c6d411a734dd6d74bb241097'
  fn: mintSigner()(address)
  is: '0x4258809f470b79e909705178a9e7be276d3a4181'
  says: The signer it keeps in storage is 0x4258809f470b79e909705178a9e7be276d3a4181 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4258809f470b79e909705178a9e7be276d3a4181'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xce8169a6fb6770c0c6d411a734dd6d74bb241097'
  file: 'ConvictionScrolls.sol'
  line: 99
  has: 'if (saleState != SaleStates.ALLOWLIST) revert InvalidSaleState();'
  says: 'allowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xce8169a6fb6770c0c6d411a734dd6d74bb241097'
  fn: 'saleState()(uint8)'
  is: 0
  says: 'saleState at the block: allowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xce8169a6fb6770c0c6d411a734dd6d74bb241097'
  file: 'ConvictionScrolls.sol'
  lines: [184, 185]
  has: 'function setSaleState(SaleStates _saleState) external onlyOwner { saleState = _saleState;'
  says: 'the owner can set the state it needs with setSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xce8169a6fb6770c0c6d411a734dd6d74bb241097'
  fn: 'owner()(address)'
  is: '0x63b487a06cbb5a8049f8bdd748ea13e4ba31fdda'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: allowlistMint is shut at the block (saleState() read; ConvictionScrolls.sol:99); the owner can reopen it with setSaleState (line 184); recovery against the signer, no 1271 selector."
  claims: "568e02dafda3a9eeb7ccd036badac15b95a789266728d2d013f628963f32339a"
related: []
---

## What happens

ConvictionScrolls's allowlistMint checks the stored signer's ECDSA signature and is shut at the block: saleState is not in the state allowlistMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [allowlistMint](https://etherscan.io/address/0xce8169a6fb6770c0c6d411a734dd6d74bb241097#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner and setSaleState](https://etherscan.io/address/0xce8169a6fb6770c0c6d411a734dd6d74bb241097#code) change the signer and reopen allowlistMint, which is shut at the block.
- The signer at the block is [0x4258…4181](https://etherscan.io/address/0x4258809f470b79e909705178a9e7be276d3a4181), an account without code.

## Reviewer notes

### Mechanism

allowlistMint (src/ConvictionScrolls.sol, line 94) recovers a signer on line 110 and tests it on line 110 against the signer it keeps in storage (mintSigner() returns 0x4258809f470b79e909705178a9e7be276d3a4181). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (src/ConvictionScrolls.sol, line 205) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 0 at the block, so allowlistMint reverts (line 99). The owner, an account without code that has sent transactions, can set the state it needs with setSaleState (line 184); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
