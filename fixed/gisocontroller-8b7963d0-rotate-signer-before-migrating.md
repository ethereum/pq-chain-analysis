---
id: gisocontroller-8b7963d0-rotate-signer-before-migrating
format: 2
title: 'GIsoController: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8b7963d0f9fe44bb3cccc1d832399f24a07d781b'
  name: GIsoController
  code: verified
  code_url: https://etherscan.io/address/0x8b7963d0f9fe44bb3cccc1d832399f24a07d781b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x51609dc51ee0b7c8ede96c13b3006e1d92336f83'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8b7963d0f9fe44bb3cccc1d832399f24a07d781b'
  file: contracts/GIsoController.sol
  line: 49
  has: address recoveredSigner = ecrecover(prefixedHashMessage, _v, _r, _s);
  says: withdrawIso recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8b7963d0f9fe44bb3cccc1d832399f24a07d781b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8b7963d0f9fe44bb3cccc1d832399f24a07d781b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8b7963d0f9fe44bb3cccc1d832399f24a07d781b'
  file: contracts/GIsoController.sol
  line: 50
  has: require(signer == recoveredSigner, "Not correct signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8b7963d0f9fe44bb3cccc1d832399f24a07d781b'
  file: contracts/GIsoController.sol
  line: 21
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8b7963d0f9fe44bb3cccc1d832399f24a07d781b'
  fn: signer()(address)
  is: '0x8168e7d3a63b08f8e4609ca74547e911809140d7'
  says: The signer it keeps in storage is 0x8168e7d3a63b08f8e4609ca74547e911809140d7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8168e7d3a63b08f8e4609ca74547e911809140d7'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: withdrawIso ecrecovers (GIsoController.sol:49) against stored signer (:50), no 1271 selector; owner-only updateSigner (:21) rotates it; signer 0x8168\u202640d7 has no code at the block"
  claims: "4df457580c10de586791ef97fc717b2d5b0024b57ce4f95e80dedc7ba7e0e1e3"
related: []
---

## What happens

GIsoController accepts a call to withdrawIso only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [withdrawIso](https://etherscan.io/address/0x8b7963d0f9fe44bb3cccc1d832399f24a07d781b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0x8b7963d0f9fe44bb3cccc1d832399f24a07d781b#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8168…40d7](https://etherscan.io/address/0x8168e7d3a63b08f8e4609ca74547e911809140d7), an account without code.

## Reviewer notes

### Mechanism

withdrawIso (contracts/GIsoController.sol, line 35) recovers a signer on line 49 and tests it on line 50 against the signer it keeps in storage (signer() returns 0x8168e7d3a63b08f8e4609ca74547e911809140d7). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/GIsoController.sol, line 21) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
