---
id: killerwhaless1-de3d00e1-rotate-signer-before-migrating
format: 2
title: 'KillerWhalesS1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde3d00e12131b277de6790c53495617fb3a6988b'
  name: KillerWhalesS1
  code: verified
  code_url: https://etherscan.io/address/0xde3d00e12131b277de6790c53495617fb3a6988b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9bb13882ef5879d0fdb031262844b4e25f40fdb1'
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
  source: '0xde3d00e12131b277de6790c53495617fb3a6988b'
  file: src/KillerWhalesS1.sol
  line: 331
  has: if (hash.toEthSignedMessageHash().recover(signature) != signer) {
  says: _checkDiscountSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xde3d00e12131b277de6790c53495617fb3a6988b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xde3d00e12131b277de6790c53495617fb3a6988b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xde3d00e12131b277de6790c53495617fb3a6988b'
  file: src/KillerWhalesS1.sol
  line: 197
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xde3d00e12131b277de6790c53495617fb3a6988b'
  fn: signer()(address)
  is: '0xb2f8c66fa3589167d1601b97b6ebce245155140d'
  says: The signer it keeps in storage is 0xb2f8c66fa3589167d1601b97b6ebce245155140d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb2f8c66fa3589167d1601b97b6ebce245155140d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 331 compares the ECDSA-recovered address with the stored signer and the code has no 1271 path. Owner-only setSigner (line 197) can replace the signer, which is 0xb2f8\u2026140d and has no code."
  claims: "3cbeb13fcbdf715dff4cad23a4501af94f3a3b89c350abcffa5d4b6808232f35"
related: []
---

## What happens

KillerWhalesS1 checks an ECDSA signature in _checkDiscountSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_checkDiscountSignature](https://etherscan.io/address/0xde3d00e12131b277de6790c53495617fb3a6988b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xde3d00e12131b277de6790c53495617fb3a6988b#code) changes the signer; only the owner can call it.
- The signer at the block is [0xb2f8…140d](https://etherscan.io/address/0xb2f8c66fa3589167d1601b97b6ebce245155140d), an account without code.

## Reviewer notes

### Mechanism

_checkDiscountSignature (src/KillerWhalesS1.sol, line 316) recovers a signer on line 331 and tests it on line 331 against the signer it keeps in storage (signer() returns 0xb2f8c66fa3589167d1601b97b6ebce245155140d). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/KillerWhalesS1.sol, line 197) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
