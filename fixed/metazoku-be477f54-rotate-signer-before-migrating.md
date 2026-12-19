---
id: metazoku-be477f54-rotate-signer-before-migrating
format: 2
title: 'Metazoku: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The private sale is off. If the owner turns it on, a signer with real code breaks private-sale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe477f544a6d1d4143ce3115be30489c26ee14e2'
  name: Metazoku
  code: verified
  code_url: https://etherscan.io/address/0xbe477f544a6d1d4143ce3115be30489c26ee14e2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x69f9466c0cd24a07a9faa9fa4829b61e4d99e679'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 48
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbe477f544a6d1d4143ce3115be30489c26ee14e2'
  file: contracts/Metazoku.sol
  line: 587
  has: return _recoverSigner(message, signature) == owner();
  says: _checkSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbe477f544a6d1d4143ce3115be30489c26ee14e2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbe477f544a6d1d4143ce3115be30489c26ee14e2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xbe477f544a6d1d4143ce3115be30489c26ee14e2'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbe477f544a6d1d4143ce3115be30489c26ee14e2'
  fn: owner()(address)
  is: '0x69f9466c0cd24a07a9faa9fa4829b61e4d99e679'
  says: Its owner is 0x69f9466c0cd24a07a9faa9fa4829b61e4d99e679 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x69f9466c0cd24a07a9faa9fa4829b61e4d99e679'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xbe477f544a6d1d4143ce3115be30489c26ee14e2'
  file: 'contracts/Metazoku.sol'
  line: 218
  has: 'require(_isPrivateSaleActive, "Metazoku: private sale is not active");'
  says: 'mintPresale, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xbe477f544a6d1d4143ce3115be30489c26ee14e2'
  fn: 'isPrivateSaleActive()(bool)'
  is: false
  says: 'At the block isPrivateSaleActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xbe477f544a6d1d4143ce3115be30489c26ee14e2'
  file: 'contracts/Metazoku.sol'
  lines:
  - 371
  - 374
  has: 'function flipPrivateSaleStatus() external onlyOwner {'
  says: 'The owner can turn it on with flipPrivateSaleStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xbe477f544a6d1d4143ce3115be30489c26ee14e2'
  fn: 'owner()(address)'
  is: '0x69f9466c0cd24a07a9faa9fa4829b61e4d99e679'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(_isPrivateSaleActive, \"Metazoku: private sale is not active\");') that fails at the block ( fn: 'isPrivateSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function flipPrivateSaleStatus() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "29273c724af66deb89c0b89eec3e3649e6357af7497cffdb30bcaf25a2c2c4f1"
related: []
---

## What happens

Metazoku checks the signer's ECDSA signature for private-sale mints, but the private sale is off. The owner can turn it on; then a signer that takes real code breaks private-sale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_checkSignature](https://etherscan.io/address/0xbe477f544a6d1d4143ce3115be30489c26ee14e2#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and flipPrivateSaleStatus](https://etherscan.io/address/0xbe477f544a6d1d4143ce3115be30489c26ee14e2#code) change the signer and turn the private sale on, which is off; only the owner can call them.
- The signer at the block is [0x69f9…e679](https://etherscan.io/address/0x69f9466c0cd24a07a9faa9fa4829b61e4d99e679), an account without code.

## Reviewer notes

### Mechanism

_checkSignature (contracts/Metazoku.sol, line 586) recovers a signer on line 587 and tests it on line 587 against its owner (owner() returns 0x69f9466c0cd24a07a9faa9fa4829b61e4d99e679). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPrivateSaleActive() is false, so mintPresale, the signed entry, reverts at line 218. The owner, an account without code that has sent transactions, can turn it on with flipPrivateSaleStatus (line 371); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
