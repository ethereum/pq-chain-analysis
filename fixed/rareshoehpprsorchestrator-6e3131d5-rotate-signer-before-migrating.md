---
id: rareshoehpprsorchestrator-6e3131d5-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The mint start is set to 2060 at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  name: RareShoeHpprsOrchestrator
  code: verified
  code_url: https://etherscan.io/address/0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0dc32097292f37962a653b2aed4e92ba370ce7c6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSettings before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  file: contracts/RareShoeHpprsOrchestrator.sol
  line: 98
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  file: contracts/RareShoeHpprsOrchestrator.sol
  line: 100
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  file: contracts/RareShoeHpprsOrchestrator.sol
  line: 19
  has: function setSettings
  says: setSettings changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  fn: secret()(address)
  is: '0x9c17e0f19f6480747436876cee672150d39426a5'
  says: The signer it keeps in storage is 0x9c17e0f19f6480747436876cee672150d39426a5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9c17e0f19f6480747436876cee672150d39426a5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  file: 'RareShoeHpprsOrchestrator.sol'
  line: 46
  has: 'require(block.timestamp > startAt, "Mint is closed");'
  says: 'mintItems reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  fn: 'startAt()(uint256)'
  is: 2849171133
  says: 'startAt at the block: mintItems is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  file: 'RareShoeHpprsOrchestrator.sol'
  lines: [33, 34]
  has: 'function setStartAt(uint _startAt) external onlyOwner { startAt = _startAt;'
  says: 'the owner can set an earlier start with setStartAt'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9'
  fn: 'owner()(address)'
  is: '0x0dc32097292f37962a653b2aed4e92ba370ce7c6'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyHashSignature (lines 98-100) accepts only the stored secret 0x9c17\u202626a5, a codeless account; no 1271 selector; the owner can replace it via setSettings (line 19)."
  claims: "c5f4874a0abacae0cd2251f85c4f57334b6eb1616e794eaf21f892cb007e2ca5"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintItems is shut at the block (startAt() read; RareShoeHpprsOrchestrator.sol:46); the owner can reopen it with setStartAt (line 33); recovery against the signer, no 1271 selector."
  claims: "76db8d895d4bcca580c60152d96d04793773ae5d540fd8f9b5000390d79528fd"
related: []
---

## What happens

RareShoeHpprsOrchestrator's mintItems checks the stored signer's ECDSA signature and is shut at the block: the start time is set to 2060. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSettings and setStartAt](https://etherscan.io/address/0x6e3131d5aa11fcc5e75426ef0d124c6f0e6039d9#code) change the signer and reopen mintItems, which is shut at the block.
- The signer at the block is [0x9c17…26a5](https://etherscan.io/address/0x9c17e0f19f6480747436876cee672150d39426a5), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/RareShoeHpprsOrchestrator.sol, line 73) recovers a signer on line 98 and tests it on line 100 against the signer it keeps in storage (secret() returns 0x9c17e0f19f6480747436876cee672150d39426a5). Neither isValidSignature selector is in the code, so that account is never asked. setSettings (contracts/RareShoeHpprsOrchestrator.sol, line 19) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: startAt() is 2849171133 (2060), so mintItems reverts at line 46. The owner, an account without code that has sent transactions, can set an earlier start with setStartAt (line 33); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
