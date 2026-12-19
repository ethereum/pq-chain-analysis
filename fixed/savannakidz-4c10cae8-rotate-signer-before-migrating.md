---
id: savannakidz-4c10cae8-rotate-signer-before-migrating
format: 2
title: 'SavannaKidz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16'
  name: SavannaKidz
  code: verified
  code_url: https://etherscan.io/address/0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98714debf8c3114cffbdf04bb49c2e24c899c932'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16'
  file: src/contracts/SavannaKidz.sol
  line: 166
  has: return recoverSigner(ethSignedMessageHash, signature) == owner();
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16'
  fn: owner()(address)
  is: '0x98714debf8c3114cffbdf04bb49c2e24c899c932'
  says: Its owner is 0x98714debf8c3114cffbdf04bb49c2e24c899c932 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x98714debf8c3114cffbdf04bb49c2e24c899c932'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16'
  file: 'SavannaKidz.sol'
  line: 109
  has: 'require(isPresaleActive, "Presale is not active.");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: 'isPresaleActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16'
  file: 'SavannaKidz.sol'
  lines: [97, 98]
  has: 'function togglePresale() external onlyOwner { isPresaleActive = !isPresaleActive;'
  says: 'the owner can turn it on with togglePresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16'
  fn: 'owner()(address)'
  is: '0x98714debf8c3114cffbdf04bb49c2e24c899c932'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (SavannaKidz.sol:166) compares ecrecover with owner(); transferOwnership replaces it; the owner 0x9871\u2026c932 has no code at the block; no 1271 selector."
  claims: "d0fa478b146460f3211f30c16b2a439a467683cb6d33d3691ee0a4a150736507"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (isPresaleActive() read; SavannaKidz.sol:109); the owner can reopen it with togglePresale (line 97); recovery against the signer, no 1271 selector."
  claims: "48cf9bfa1e16ac526715b673c5741b0f410b636d93cef6ee1d42f45aa1dcac31"
related: []
---

## What happens

SavannaKidz's presaleMint checks its owner's ECDSA signature, and at the block presaleMint is shut: isPresaleActive is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. Ownership can move first.

## Evidence

- [verify](https://etherscan.io/address/0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and togglePresale](https://etherscan.io/address/0x4c10cae88afb3bd6d8f4b7490d0013eaad69cb16#code) change the signer and reopen presaleMint, which is shut at the block.
- The signer at the block is [0x9871…c932](https://etherscan.io/address/0x98714debf8c3114cffbdf04bb49c2e24c899c932), an account without code.

## Reviewer notes

### Mechanism

verify (src/contracts/SavannaKidz.sol, line 158) recovers a signer on line 166 and tests it on line 166 against its owner (owner() returns 0x98714debf8c3114cffbdf04bb49c2e24c899c932). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false at the block, so presaleMint reverts (line 109). The owner, an account without code that has sent transactions, can turn it on with togglePresale (line 97); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
