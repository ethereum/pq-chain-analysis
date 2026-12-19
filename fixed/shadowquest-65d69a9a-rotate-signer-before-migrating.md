---
id: shadowquest-65d69a9a-rotate-signer-before-migrating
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
  address: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
  name: ShadowQuest
  code: verified
  code_url: https://etherscan.io/address/0x65d69a9a63bf3781de296aec55f0f3acc1b4d945#code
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
  source: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
  file: contracts/ShadowQuest.sol
  line: 307
  has: _verifier == _recoverSigner(hash, sig),
  says: _mintBase recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
  file: contracts/ShadowQuest.sol
  line: 657
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
  file: 'ShadowQuest.sol'
  line: 319
  has: 'require(SALE_PRIVATE_STARTED_AT > 0, ''SQ: sale should be active'');'
  says: 'mintPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
  fn: 'SALE_PRIVATE_STARTED_AT()(uint256)'
  is: 0
  says: 'SALE_PRIVATE_STARTED_AT at the block: mintPresale is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
  file: 'ShadowQuest.sol'
  lines: [665, 672]
  has: 'function setState('
  says: 'the owner can turn one on with setState'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
  fn: 'owner()(address)'
  is: '0x2daacdf738ff54138c942333bc7e00c9d24de4ba'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-also-1
  source: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
  file: 'ShadowQuest.sol'
  line: 339
  has: 'require(SALE_PUBLIC_STARTED_AT > 0, ''SQ: sale should be active'');'
  says: 'mint, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0x65d69a9a63bf3781de296aec55f0f3acc1b4d945'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _mintBase checks the recovered signer against stored _verifier (ShadowQuest.sol:307) with no ERC-1271 selector; the owner (a live account with no code) can replace it via setVerifier (line 657)."
  claims: "307d29ae726c982b02d9a2960bc2d3fce83247aef0172edff5d8e40aa576a1f3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPresale is shut at the block (SALE_PRIVATE_STARTED_AT() read; ShadowQuest.sol:319); the owner can reopen it with setState (line 665); recovery against the signer, no 1271 selector."
  claims: "b53c309a8acf4e20ab71e372086f14ff804648383448d0e3eb674e4623447dec"
related: []
---

## What happens

ShadowQuest's mintPresale checks the stored signer's ECDSA signature, and at the block mintPresale is shut: both sales are off. The owner can turn one on; then a signer that takes real code breaks mintPresale. The signer can be replaced first. Its other signed function, mint, is shut too.

## Evidence

- [_mintBase](https://etherscan.io/address/0x65d69a9a63bf3781de296aec55f0f3acc1b4d945#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier](https://etherscan.io/address/0x65d69a9a63bf3781de296aec55f0f3acc1b4d945#code) changes the signer; only the owner can call it.
- At the block both sales are off; the owner can turn one on with [setState](https://etherscan.io/address/0x65d69a9a63bf3781de296aec55f0f3acc1b4d945#code).

## Reviewer notes

### Mechanism

_mintBase (contracts/ShadowQuest.sol, line 289) recovers a signer on line 307 and tests it on line 307 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/ShadowQuest.sol, line 657) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: SALE_PRIVATE_STARTED_AT() and SALE_PUBLIC_STARTED_AT() are 0, so mintPresale reverts at line 319 and mint at line 339. The owner, an account without code that has sent transactions, can turn either on with setState (line 665); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
