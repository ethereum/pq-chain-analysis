---
id: caiminer-9b62c1f9-rotate-signer-before-migrating
format: 2
title: 'cAIMiner: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b62c1f9236781e5049af69817e033508f461274'
  name: cAIMiner
  code: verified
  code_url: https://etherscan.io/address/0x9b62c1f9236781e5049af69817e033508f461274#code
  copies: 2
  family: f57578ca3db3d7cb92432193abe0b8b7
  upgradeable: 'no'
  admin: '0x817b2ea94edc3e21d40be70805dad4a11c6d55ff'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9b62c1f9236781e5049af69817e033508f461274'
  file: cAIMiner.sol
  line: 607
  has: address recoveredSigner = ECDSA.recover(digest, v, r, s);
  says: _verifyRegisterFlexUserSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9b62c1f9236781e5049af69817e033508f461274'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9b62c1f9236781e5049af69817e033508f461274'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9b62c1f9236781e5049af69817e033508f461274'
  file: cAIMiner.sol
  line: 608
  has: return recoveredSigner == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9b62c1f9236781e5049af69817e033508f461274'
  file: cAIMiner.sol
  line: 454
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9b62c1f9236781e5049af69817e033508f461274'
  fn: signer()(address)
  is: '0x078f581348dbe94ef35469b914b754f9aaa9ea59'
  says: The signer it keeps in storage is 0x078f581348dbe94ef35469b914b754f9aaa9ea59 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x078f581348dbe94ef35469b914b754f9aaa9ea59'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: cAIMiner.sol:607-608 checks the recovered address against the stored signer (0x078f\u2026, no code); no 1271 selector; the owner-only updateSigner (line 454) can replace it."
  claims: "8839605672ffca5b8c7196490a47ee697d2635af0349f80da210bc5092eed914"
related: []
---

## What happens

cAIMiner checks an ECDSA signature in _verifyRegisterFlexUserSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [_verifyRegisterFlexUserSignature](https://etherscan.io/address/0x9b62c1f9236781e5049af69817e033508f461274#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0x9b62c1f9236781e5049af69817e033508f461274#code) changes the signer; only the owner can call it.
- The signer at the block is [0x078f…ea59](https://etherscan.io/address/0x078f581348dbe94ef35469b914b754f9aaa9ea59), an account without code.

## Reviewer notes

### Mechanism

_verifyRegisterFlexUserSignature (cAIMiner.sol, line 582) recovers a signer on line 607 and tests it on line 608 against the signer it keeps in storage (signer() returns 0x078f581348dbe94ef35469b914b754f9aaa9ea59). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (cAIMiner.sol, line 454) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
