---
id: aragoneagle-09af4b83-rotate-signer-before-migrating
format: 2
title: 'AragonEagle: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09af4b83a9a7ea682a2eb61d1d0b9e89103b1a06'
  name: AragonEagle
  code: verified
  code_url: https://etherscan.io/address/0x09af4b83a9a7ea682a2eb61d1d0b9e89103b1a06#code
  copies: 1
  upgradeable: 'no'
  admin: '0x124cc44b7119fb592a774f466823f31885b60440'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignatureAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x09af4b83a9a7ea682a2eb61d1d0b9e89103b1a06'
  file: contracts/src/AragonEagle.sol
  line: 177
  has: ) = signedMessageHash.tryRecover(signature);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x09af4b83a9a7ea682a2eb61d1d0b9e89103b1a06'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x09af4b83a9a7ea682a2eb61d1d0b9e89103b1a06'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x09af4b83a9a7ea682a2eb61d1d0b9e89103b1a06'
  file: contracts/src/AragonEagle.sol
  line: 179
  has: if (error == ECDSA.RecoverError.NoError) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x09af4b83a9a7ea682a2eb61d1d0b9e89103b1a06'
  file: contracts/src/AragonEagle.sol
  line: 156
  has: function updateSignatureAddress
  says: updateSignatureAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x09af4b83a9a7ea682a2eb61d1d0b9e89103b1a06'
  fn: signatureAddress()(address)
  is: '0x9e13e4e0d8a078694938c77dd3da17809916f0c8'
  says: The signer it keeps in storage is 0x9e13e4e0d8a078694938c77dd3da17809916f0c8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x9e13e4e0d8a078694938c77dd3da17809916f0c8'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySignature (AragonEagle.sol:177-180) matches tryRecover against stored signatureAddress, no 1271 selector; onlyOwner updateSignatureAddress (l.156) rotates; signer 0x9e13\u2026 has no code."
  claims: "e8b2627048e97fa59acd7eada2853d871a47ef4106f407c2726c331b68e47697"
related: []
---

## What happens

AragonEagle checks an ECDSA signature in _verifySignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSignatureAddress changes the signer.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x09af4b83a9a7ea682a2eb61d1d0b9e89103b1a06#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignatureAddress](https://etherscan.io/address/0x09af4b83a9a7ea682a2eb61d1d0b9e89103b1a06#code) changes the signer; only the owner can call it.
- The signer at the block is [0x9e13…f0c8](https://etherscan.io/address/0x9e13e4e0d8a078694938c77dd3da17809916f0c8), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/src/AragonEagle.sol, line 168) recovers a signer on line 177 and tests it on line 179 against the signer it keeps in storage (signatureAddress() returns 0x9e13e4e0d8a078694938c77dd3da17809916f0c8). Neither isValidSignature selector is in the code, so that account is never asked. updateSignatureAddress (contracts/src/AragonEagle.sol, line 156) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
