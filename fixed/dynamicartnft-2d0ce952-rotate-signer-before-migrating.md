---
id: dynamicartnft-2d0ce952-rotate-signer-before-migrating
format: 2
title: 'DynamicArtNFT: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d0ce952e22254a494a3188451d8034acaef61d6'
  name: DynamicArtNFT
  code: verified
  code_url: https://etherscan.io/address/0x2d0ce952e22254a494a3188451d8034acaef61d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x87e1a60ed336b88eac005da16077600ae487a4b5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use grantRole so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x2d0ce952e22254a494a3188451d8034acaef61d6'
  file: contracts/BaseArtNFT.sol
  line: 629
  has: address signer = ethSignedMessage.recover(signature);
  says: _verifyMigrationProof recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2d0ce952e22254a494a3188451d8034acaef61d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2d0ce952e22254a494a3188451d8034acaef61d6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2d0ce952e22254a494a3188451d8034acaef61d6'
  file: contracts/BaseArtNFT.sol
  line: 630
  has: return hasRole(BRIDGE_ADMIN_ROLE, signer);
  says: the recovered address must be a holder of its signing role
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x2d0ce952e22254a494a3188451d8034acaef61d6'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - evidence-2
  - justification
  - what
- id: entry
  selector: '0x2d0ce952e22254a494a3188451d8034acaef61d6'
  fn: completeMigration(uint256,bytes32,uint64,bytes)
  says: the code has completeMigration, the function the signed path enters through
  for:
  - notes
- id: guard-none
  source: '0x2d0ce952e22254a494a3188451d8034acaef61d6'
  file: contracts/BaseArtNFT.sol
  lines:
  - 509
  - 530
  has: function completeMigration
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "04a852813ee36e9d2a46b68112d204f01029ab4f89d8560594f913d7c4223b32"
related: []
---

## What happens

DynamicArtNFT checks an ECDSA signature in _verifyMigrationProof and accepts only a holder of its signing role. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. grantRole changes who may sign.

## Evidence

- [_verifyMigrationProof](https://etherscan.io/address/0x2d0ce952e22254a494a3188451d8034acaef61d6#code) recovers the signature with ECDSA and accepts only a holder of its signing role; the code never asks that account.
- [grantRole](https://etherscan.io/address/0x2d0ce952e22254a494a3188451d8034acaef61d6#code) changes who may sign.

## Reviewer notes

### Mechanism

_verifyMigrationProof (contracts/BaseArtNFT.sol, line 617) recovers a signer on line 629 and tests it on line 630 against a holder of its signing role. Neither isValidSignature selector is in the code, so that account is never asked. grantRole is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through completeMigration is open at the block: no guard on stored state stands between it and the recovery. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
