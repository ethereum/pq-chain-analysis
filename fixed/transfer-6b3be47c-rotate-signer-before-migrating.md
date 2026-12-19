---
id: transfer-6b3be47c-rotate-signer-before-migrating
format: 2
title: 'Transfer: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b3be47cd901201cb1b285386cde78a4b8bf943b'
  name: Transfer
  code: verified
  code_url: https://etherscan.io/address/0x6b3be47cd901201cb1b285386cde78a4b8bf943b#code
  copies: 1
  admin: '0x9768465cd4607cc9913cf6f39c186422e7a267df'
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
  source: '0x6b3be47cd901201cb1b285386cde78a4b8bf943b'
  file: contracts/asfafasf.sol
  line: 40
  has: keccak256(hash).toEthSignedMessageHash().recover(signature) ==
  says: checkSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6b3be47cd901201cb1b285386cde78a4b8bf943b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6b3be47cd901201cb1b285386cde78a4b8bf943b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6b3be47cd901201cb1b285386cde78a4b8bf943b'
  file: contracts/asfafasf.sol
  line: 30
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6b3be47cd901201cb1b285386cde78a4b8bf943b'
  fn: signer()(address)
  is: '0x3f4a65a8e124e3fdf48a8652c3386863caab3d41'
  says: The signer it keeps in storage is 0x3f4a65a8e124e3fdf48a8652c3386863caab3d41 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3f4a65a8e124e3fdf48a8652c3386863caab3d41'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: 'the signer''s account holds an EIP-7702 delegation: an ECDSA key still controls it'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkSigner (asfafasf.sol:40) compares the ECDSA-recovered address with the stored signer and has no 1271 path; owner-only setSigner (line 30) replaces it; the signer holds a 7702 delegation."
  claims: "236da255cdf8331a8ce5232dbdf3b6d1b2239b29f2eb8a73b72741c1360adf04"
related: []
---

## What happens

Transfer checks an ECDSA signature in checkSigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [checkSigner](https://etherscan.io/address/0x6b3be47cd901201cb1b285386cde78a4b8bf943b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x6b3be47cd901201cb1b285386cde78a4b8bf943b#code) changes the signer; only the owner can call it.
- The signer at the block is [0x3f4a…3d41](https://etherscan.io/address/0x3f4a65a8e124e3fdf48a8652c3386863caab3d41), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

checkSigner (contracts/asfafasf.sol, line 35) recovers a signer on line 40 and tests it on line 40 against the signer it keeps in storage (signer() returns 0x3f4a65a8e124e3fdf48a8652c3386863caab3d41). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/asfafasf.sol, line 30) writes it. The signer's account holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
