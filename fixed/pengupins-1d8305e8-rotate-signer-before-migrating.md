---
id: pengupins-1d8305e8-rotate-signer-before-migrating
format: 2
title: 'penguPins: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claims are paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f'
  name: penguPins
  code: verified
  code_url: https://etherscan.io/address/0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe834323771eac96447d0aaa62843cef35679c100'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Replace the signer with updateSignerWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f'
  file: contracts/VerifySignature.sol
  line: 62
  has: .recover(signature) == _signerWallet;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f'
  file: contracts/VerifySignature.sol
  line: 41
  has: function updateSignerWallet
  says: updateSignerWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f'
  file: 'penguPins.sol'
  line: 77
  has: 'if(claimPaused) revert ClaimNotOpen();'
  says: 'claimPenguPinToWallet reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f'
  fn: 'claimPaused()(bool)'
  is: true
  says: 'claimPaused at the block: claimPenguPinToWallet is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f'
  file: 'penguPins.sol'
  lines: [106, 107]
  has: 'function unpause() external onlyOwner { claimPaused = false;'
  says: 'the owner can unpause claims with unpause'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f'
  fn: 'owner()(address)'
  is: '0xe834323771eac96447d0aaa62843cef35679c100'
  says: 'the owner is an Intermediary contract whose own owner, an account without code that has sent transactions, can call unpause through it'
  for: [what, evidence-3, notes]
- id: shut-owner-intermediary-owner
  call: '0xe834323771eac96447d0aaa62843cef35679c100'
  fn: 'owner()(address)'
  is: '0xf54c9a0e44a5f5afd27c7ac8a176a843b9114f1d'
  says: 'the Intermediary''s own owner'
  for: [what, notes]
- id: shut-owner-unpause
  call: '0xe834323771eac96447d0aaa62843cef35679c100'
  data: '0x3f4ba83a'
  from: '0xf54c9a0e44a5f5afd27c7ac8a176a843b9114f1d'
  is: '0x'
  says: 'the Intermediary''s owner can unpause claims through it'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: claimPenguPinToWallet is shut at the block (claimPaused() read; penguPins.sol:77); the owner can reopen it with unpause (line 106); recovery against the signer, no 1271 selector."
  claims: "f5f58382985edb17489d3a33c7db19a2f370652586194a70690f7137ac91c0d1"
related: []
---

## What happens

penguPins's claimPenguPinToWallet checks the stored signer's ECDSA signature and is shut at the block: claims are paused. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verify](https://etherscan.io/address/0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerWallet](https://etherscan.io/address/0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f#code) changes the signer; only the owner can call it.
- At the block claims are paused; the owner can unpause claims with [unpause](https://etherscan.io/address/0x1d8305e851182e3ca4df42d2ca8f3e441141aa8f#code).

## Reviewer notes

### Mechanism

_verify (contracts/VerifySignature.sol, line 54) recovers a signer on line 62 and tests it on line 62 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignerWallet (contracts/VerifySignature.sol, line 41) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: claimPaused() is true, so claimPenguPinToWallet reverts at line 77. The owner is an Intermediary contract; its own owner, an account without code that has sent transactions, can call unpause through it (line 106); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
