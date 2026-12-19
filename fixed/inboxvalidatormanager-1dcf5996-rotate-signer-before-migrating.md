---
id: inboxvalidatormanager-1dcf5996-rotate-signer-before-migrating
format: 2
title: 'InboxValidatorManager: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dcf599693707f41375695488589f4c6af3845e8'
  name: InboxValidatorManager
  code: verified
  code_url: https://etherscan.io/address/0x1dcf599693707f41375695488589f4c6af3845e8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x12c5ab61fe17df9c65739dba73df294708f78d23'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use enrollValidator so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x1dcf599693707f41375695488589f4c6af3845e8'
  file: InboxValidatorManager.sol
  line: 5240
  has: address _signer = _recoverCheckpointSigner(
  says: isQuorum recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1dcf599693707f41375695488589f4c6af3845e8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1dcf599693707f41375695488589f4c6af3845e8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1dcf599693707f41375695488589f4c6af3845e8'
  file: InboxValidatorManager.sol
  line: 5243
  has: _signatures[i]
  says: the recovered address must be an address in the signer set it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1dcf599693707f41375695488589f4c6af3845e8'
  file: InboxValidatorManager.sol
  line: 5173
  has: function enrollValidator
  says: enrollValidator changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Node checks confirm ECDSA recovery in isQuorum (line 5240), a match against the validator set (5243), no ERC-1271 selector, and an owner-only enrollValidator (5173) to rotate signers."
  claims: "d4b38b5e81a95269f8aeba58fd9b1f43052f9a5d60641a55681a763f03530685"
related: []
---

## What happens

InboxValidatorManager checks an ECDSA signature in isQuorum and accepts only an address in the signer set it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. enrollValidator changes who may sign.

## Evidence

- [isQuorum](https://etherscan.io/address/0x1dcf599693707f41375695488589f4c6af3845e8#code) recovers the signature with ECDSA and accepts only an address in the signer set it keeps; the code never asks that account.
- [enrollValidator](https://etherscan.io/address/0x1dcf599693707f41375695488589f4c6af3845e8#code) changes who may sign (through _enrollValidator); only the owner can call it.

## Reviewer notes

### Mechanism

isQuorum (InboxValidatorManager.sol, line 5223) recovers a signer on line 5240 and tests it on line 5243 against an address in the signer set it keeps. Neither isValidSignature selector is in the code, so that account is never asked. _enrollValidator (InboxValidatorManager.sol, line 5298) writes it, called by enrollValidator. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
