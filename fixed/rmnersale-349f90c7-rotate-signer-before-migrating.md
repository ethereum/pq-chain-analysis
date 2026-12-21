---
id: rmnersale-349f90c7-rotate-signer-before-migrating
format: 2
title: 'RMNERSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x349f90c77cf7edb1a9d566311d21ce94238b59d9'
  name: RMNERSale
  code: verified
  code_url: https://etherscan.io/address/0x349f90c77cf7edb1a9d566311d21ce94238b59d9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xffda4f634120e0f9e56228db99475d61b5238a20'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateManager before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x349f90c77cf7edb1a9d566311d21ce94238b59d9'
  file: contracts/RMNERSale.sol
  line: 279
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: verifySign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x349f90c77cf7edb1a9d566311d21ce94238b59d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x349f90c77cf7edb1a9d566311d21ce94238b59d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x349f90c77cf7edb1a9d566311d21ce94238b59d9'
  file: contracts/RMNERSale.sol
  line: 281
  has: return recoveredAddress != address(0) && recoveredAddress == _signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x349f90c77cf7edb1a9d566311d21ce94238b59d9'
  file: contracts/RMNERSale.sol
  line: 256
  has: function updateManager
  says: updateManager changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x349f90c77cf7edb1a9d566311d21ce94238b59d9'
  fn: signer()(address)
  is: '0xbb8a2424fa8cda22c92103d649460df0ef818cf3'
  says: The signer it keeps in storage is 0xbb8a2424fa8cda22c92103d649460df0ef818cf3 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xbb8a2424fa8cda22c92103d649460df0ef818cf3'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySign compares the ecrecover result with stored _signer (RMNERSale.sol:279-281) and has no 1271 path; onlyOwner updateManager (l.256) sets it; signer 0xbb8a\u2026 has no code."
  claims: "89d9da55b3b7dfc32c7ab9525ec8c51e861df25714a02efd608a665f8759a842"
related: []
---

## What happens

RMNERSale checks an ECDSA signature in verifySign and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateManager changes the signer.

## Evidence

- [verifySign](https://etherscan.io/address/0x349f90c77cf7edb1a9d566311d21ce94238b59d9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateManager](https://etherscan.io/address/0x349f90c77cf7edb1a9d566311d21ce94238b59d9#code) changes the signer; only the owner can call it.
- The signer at the block is [0xbb8a…8cf3](https://etherscan.io/address/0xbb8a2424fa8cda22c92103d649460df0ef818cf3), an account without code.

## Reviewer notes

### Mechanism

verifySign (contracts/RMNERSale.sol, line 264) recovers a signer on line 279 and tests it on line 281 against the signer it keeps in storage (signer() returns 0xbb8a2424fa8cda22c92103d649460df0ef818cf3). Neither isValidSignature selector is in the code, so that account is never asked. updateManager (contracts/RMNERSale.sol, line 256) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
