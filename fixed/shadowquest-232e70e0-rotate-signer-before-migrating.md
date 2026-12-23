---
id: shadowquest-232e70e0-rotate-signer-before-migrating
format: 2
title: 'ShadowQuest: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Both sales are off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  name: ShadowQuest
  code: verified
  code_url: https://etherscan.io/address/0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2daacdf738ff54138c942333bc7e00c9d24de4ba'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  file: contracts/ShadowQuest.sol
  line: 309
  has: _verifier == _recoverSigner(hash, sig),
  says: _mintBase recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  file: contracts/ShadowQuest.sol
  line: 730
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  file: 'ShadowQuest.sol'
  line: 321
  has: 'require(SALE_PRIVATE_STARTED_AT > 0, ''SQ: sale should be active'');'
  says: 'mintPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  fn: 'SALE_PRIVATE_STARTED_AT()(uint256)'
  is: 0
  says: 'SALE_PRIVATE_STARTED_AT at the block: mintPresale is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  file: 'ShadowQuest.sol'
  lines: [738, 745]
  has: 'function setState('
  says: 'the owner can turn one on with setState'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  fn: 'owner()(address)'
  is: '0x2daacdf738ff54138c942333bc7e00c9d24de4ba'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-also-1
  source: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  file: 'ShadowQuest.sol'
  line: 341
  has: 'require(SALE_PUBLIC_STARTED_AT > 0, ''SQ: sale should be active'');'
  says: 'mint, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e'
  fn: 'SALE_PUBLIC_STARTED_AT()(uint256)'
  is: 0
  says: 'the switch mint needs is off at the block'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _mintBase (ShadowQuest.sol:309) compares the ECDSA-recovered signer with the stored _verifier and has no ERC-1271 path; owner-only setVerifier (line 730) rotates it, and the owner is a live EOA."
  claims: "a9d00f21ebbf9a6d576c3eb0e0b5b7d313e69e88176a8e1644ee164269a93059"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale is shut at the block (SALE_PRIVATE_STARTED_AT() read; ShadowQuest.sol:321); the owner can reopen it with setState (line 738); recovery against the signer, no 1271 selector."
  claims: "949c436e476c8926770d61ee29a4c9925fb66e21ed8944bc66d48e7247dac0af"
related: []
---

## What happens

ShadowQuest's mintPresale checks the stored signer's ECDSA signature, and at the block mintPresale is shut: both sales are off. The owner can turn one on; then a signer that takes real code breaks mintPresale. The signer can be replaced first. Its other signed function, mint, is shut too.

## Evidence

- [_mintBase](https://etherscan.io/address/0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier](https://etherscan.io/address/0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e#code) changes the signer; only the owner can call it.
- At the block both sales are off; the owner can turn one on with [setState](https://etherscan.io/address/0x232e70e0c60a83eb3e51d64965dd0601c99d7f3e#code).

## Reviewer notes

### Mechanism

_mintBase (contracts/ShadowQuest.sol, line 291) recovers a signer on line 309 and tests it on line 309 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/ShadowQuest.sol, line 730) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: SALE_PRIVATE_STARTED_AT() and SALE_PUBLIC_STARTED_AT() are 0, so mintPresale reverts at line 321 and mint at line 341. The owner, an account without code that has sent transactions, can turn either on with setState (line 738); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
