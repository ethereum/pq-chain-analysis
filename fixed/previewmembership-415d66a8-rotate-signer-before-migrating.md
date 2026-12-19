---
id: previewmembership-415d66a8-rotate-signer-before-migrating
format: 2
title: 'PreviewMembership: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  name: PreviewMembership
  code: verified
  code_url: https://etherscan.io/address/0x415d66a89497ce04eb40e647ea937689859ad8d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa36e1159815689e914d42a21bf991b855fa70742'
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
  source: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  file: contracts/PreviewMembership.sol
  line: 324
  has: recoverySigner = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  file: contracts/PreviewMembership.sol
  line: 326
  has: return signer == recoverySigner;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  file: contracts/PreviewMembership.sol
  line: 167
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  fn: signer()(address)
  is: '0x720c6a7ec5e9050a0de2bf58a87846b99bc6df34'
  says: The signer it keeps in storage is 0x720c6a7ec5e9050a0de2bf58a87846b99bc6df34 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x720c6a7ec5e9050a0de2bf58a87846b99bc6df34'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  file: 'PreviewMembership.sol'
  line: 199
  has: 'require(open, "Contract closed");'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  fn: 'open()(bool)'
  is: false
  says: 'open at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  file: 'PreviewMembership.sol'
  lines: [266, 267]
  has: 'function setOpen(bool _open) external onlyOwner { open = _open;'
  says: 'the owner can turn it on with setOpen'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x415d66a89497ce04eb40e647ea937689859ad8d6'
  fn: 'owner()(address)'
  is: '0xa36e1159815689e914d42a21bf991b855fa70742'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 324/326 compare ecrecover with stored signer 0x720c\u2026df34 (no code), no 1271 selector; owner-only setSigner (line 167), held by a live EOA owner, can rotate it."
  claims: "0fd153e8ea83c53e623cf3fe6bc63293627b28ffda352a67c35e13de3bdcb23f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (open() read; PreviewMembership.sol:199); the owner can reopen it with setOpen (line 266); recovery against the signer, no 1271 selector."
  claims: "e0cd5c6ec99efb56be71b1290b47a396c0f1c5572d78d63e1cde58e3a4c45531"
related: []
---

## What happens

PreviewMembership's mint checks the stored signer's ECDSA signature, and at the block mint is shut: open is off. The owner can turn it on; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifyHashSignature](https://etherscan.io/address/0x415d66a89497ce04eb40e647ea937689859ad8d6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setOpen](https://etherscan.io/address/0x415d66a89497ce04eb40e647ea937689859ad8d6#code) change the signer and turn on mint, which is shut at the block; only the owner can call them.
- The signer at the block is [0x720c…df34](https://etherscan.io/address/0x720c6a7ec5e9050a0de2bf58a87846b99bc6df34), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/PreviewMembership.sol, line 298) recovers a signer on line 324 and tests it on line 326 against the signer it keeps in storage (signer() returns 0x720c6a7ec5e9050a0de2bf58a87846b99bc6df34). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/PreviewMembership.sol, line 167) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: open() is false at the block, so mint reverts (line 199). The owner, an account without code that has sent transactions, can turn it on with setOpen (line 266); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
