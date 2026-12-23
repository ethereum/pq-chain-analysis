---
id: kftothemoon-71143baf-rotate-signer-before-migrating
format: 2
title: 'KFToTheMoon: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintAllowList is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71143baf70f356afcbd6c0d4ba9537647b891e9b'
  name: KFToTheMoon
  code: verified
  code_url: https://etherscan.io/address/0x71143baf70f356afcbd6c0d4ba9537647b891e9b#code
  copies: 2
  family: 43a38c9a39e1a356e0855e18f7dd620e
  upgradeable: 'no'
  admin: '0x84a2163bd0afce0fcb85dc11b9a55c0e75cd88c0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x71143baf70f356afcbd6c0d4ba9537647b891e9b'
  file: contracts/prod/KFToTheMoon.sol
  line: 84
  has: require(recoverSigner(hash, signature) == _signer, "Address is not in allowlist");
  says: mintAllowList recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x71143baf70f356afcbd6c0d4ba9537647b891e9b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x71143baf70f356afcbd6c0d4ba9537647b891e9b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x71143baf70f356afcbd6c0d4ba9537647b891e9b'
  file: contracts/prod/KFToTheMoon.sol
  line: 65
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x71143baf70f356afcbd6c0d4ba9537647b891e9b'
  file: 'KFToTheMoon.sol'
  line: 78
  has: 'require(_stage == Stage.PreSale, "PreSale is not started");'
  says: 'mintAllowList reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x71143baf70f356afcbd6c0d4ba9537647b891e9b'
  fn: '_stage()(uint8)'
  is: 2
  says: '_stage at the block: mintAllowList is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x71143baf70f356afcbd6c0d4ba9537647b891e9b'
  file: 'KFToTheMoon.sol'
  lines: [42, 43]
  has: 'function setStage(Stage stage) external onlyOwner { _stage = stage;'
  says: 'the owner can set the state it needs with setStage'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x71143baf70f356afcbd6c0d4ba9537647b891e9b'
  fn: 'owner()(address)'
  is: '0x84a2163bd0afce0fcb85dc11b9a55c0e75cd88c0'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mintAllowList compares ECDSA recovery with stored _signer (KFToTheMoon.sol:84), no 1271 selectors in code, and onlyOwner setSigner (line 65) rotates it; owner is a live EOA."
  claims: "937fa585996d4ae362e92d5b59fe4c86bc8f302ee2d716081e2e484adf6eb501"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintAllowList is shut at the block (_stage() read; KFToTheMoon.sol:78); the owner can reopen it with setStage (line 42); recovery against the signer, no 1271 selector."
  claims: "996aae28bcba0819ec797771de7f6d75d303a8cc769e86d68fbaf5fa0c45c8e9"
related: []
---

## What happens

KFToTheMoon's mintAllowList checks the stored signer's ECDSA signature and is shut at the block: _stage is not in the state mintAllowList needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [mintAllowList](https://etherscan.io/address/0x71143baf70f356afcbd6c0d4ba9537647b891e9b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x71143baf70f356afcbd6c0d4ba9537647b891e9b#code) changes the signer; only the owner can call it.
- At the block _stage is not in the state mintAllowList needs; the owner can set the state it needs with [setStage](https://etherscan.io/address/0x71143baf70f356afcbd6c0d4ba9537647b891e9b#code).

## Reviewer notes

### Mechanism

mintAllowList (contracts/prod/KFToTheMoon.sol, line 77) recovers a signer on line 84 and tests it on line 84 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/prod/KFToTheMoon.sol, line 65) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _stage() is 2 at the block, so mintAllowList reverts (line 78). The owner, an account without code that has sent transactions, can set the state it needs with setStage (line 42); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
