---
id: shikibuworld-32edd2f7-rotate-signer-before-migrating
format: 2
title: 'ShikibuWorld: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is locked at the block. If the owner or an admin reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32edd2f7437665af088347791521f454831aaa29'
  name: ShikibuWorld
  code: verified
  code_url: https://etherscan.io/address/0x32edd2f7437665af088347791521f454831aaa29#code
  copies: 1
  upgradeable: 'no'
  admin: '0x456bdd3c836042abb2320942e928a4b840e63a63'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 56
impact: liveness
action: Replace the signer with setAdminSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x32edd2f7437665af088347791521f454831aaa29'
  file: contracts/ShikibuWorld.sol
  line: 107
  has: .recover(_signature) == adminSigner,
  says: pri1Mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x32edd2f7437665af088347791521f454831aaa29'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x32edd2f7437665af088347791521f454831aaa29'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x32edd2f7437665af088347791521f454831aaa29'
  file: contracts/ShikibuWorld.sol
  line: 364
  has: function setAdminSigner
  says: setAdminSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x32edd2f7437665af088347791521f454831aaa29'
  fn: adminSigner()(address)
  is: '0xa1f043f0abfa7f0979524d910b87b3c780e0cd31'
  says: The signer it keeps in storage is 0xa1f043f0abfa7f0979524d910b87b3c780e0cd31 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xa1f043f0abfa7f0979524d910b87b3c780e0cd31'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x32edd2f7437665af088347791521f454831aaa29'
  file: 'ShikibuWorld.sol'
  line: 98
  has: 'require(phase == SalePhase.Pri1Sale, "Pri1Sale is disabled");'
  says: 'pri1Mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x32edd2f7437665af088347791521f454831aaa29'
  fn: 'phase()(uint8)'
  is: 0
  says: 'phase at the block: pri1Mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x32edd2f7437665af088347791521f454831aaa29'
  file: 'ShikibuWorld.sol'
  lines: [369, 370]
  has: 'function setPhase(SalePhase _phase) external onlyAdminOrOwner { phase = _phase;'
  says: 'the owner or an admin can set a sale phase with setPhase'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x32edd2f7437665af088347791521f454831aaa29'
  fn: 'owner()(address)'
  is: '0x456bdd3c836042abb2320942e928a4b840e63a63'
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
  note: "tools/verify_card.py, another model, from --prepare: pri1Mint is shut at the block (phase() read; ShikibuWorld.sol:98); the owner or an admin can reopen it with setPhase (line 369); recovery against the signer, no 1271 selector."
  claims: "cf6f414a46202aa5a000e6b7dbe353bcfedbbed5735b2e13b03f16638c746ff8"
related: []
---

## What happens

ShikibuWorld's pri1Mint checks the stored signer's ECDSA signature, and at the block pri1Mint is shut: the sale phase is Locked. The owner or an admin can set a sale phase; then a signer that takes real code breaks pri1Mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [pri1Mint](https://etherscan.io/address/0x32edd2f7437665af088347791521f454831aaa29#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAdminSigner and setPhase](https://etherscan.io/address/0x32edd2f7437665af088347791521f454831aaa29#code) change the signer and reopen pri1Mint, which is shut at the block.
- The signer at the block is [0xa1f0…cd31](https://etherscan.io/address/0xa1f043f0abfa7f0979524d910b87b3c780e0cd31), an account without code.

## Reviewer notes

### Mechanism

pri1Mint (contracts/ShikibuWorld.sol, line 89) recovers a signer on line 107 and tests it on line 107 against the signer it keeps in storage (adminSigner() returns 0xa1f043f0abfa7f0979524d910b87b3c780e0cd31). Neither isValidSignature selector is in the code, so that account is never asked. setAdminSigner (contracts/ShikibuWorld.sol, line 364) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: phase() is 0, Locked, so pri1Mint reverts at line 98. The owner, an account without code that has sent transactions, or an admin can set the phase with setPhase (line 369); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
