---
id: claimsystem-841bc6bc-rotate-signer-before-migrating
format: 2
title: 'ClaimSystem: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x841bc6bcdbff33775e184bf210e2f79ba30728e7'
  name: ClaimSystem
  code: verified
  code_url: https://etherscan.io/address/0x841bc6bcdbff33775e184bf210e2f79ba30728e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3daa5ee9ce52c168d293939e045407915e57dcde'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x841bc6bcdbff33775e184bf210e2f79ba30728e7'
  file: contracts/ClaimSystem.sol
  line: 69
  has: address signer = recoverClaim(
  says: claimToken recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x841bc6bcdbff33775e184bf210e2f79ba30728e7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x841bc6bcdbff33775e184bf210e2f79ba30728e7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x841bc6bcdbff33775e184bf210e2f79ba30728e7'
  file: contracts/ClaimSystem.sol
  line: 77
  has: require(signer == validator, "Validator fail signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x841bc6bcdbff33775e184bf210e2f79ba30728e7'
  file: contracts/ClaimSystem.sol
  line: 44
  has: function changeValidator
  says: changeValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x841bc6bcdbff33775e184bf210e2f79ba30728e7'
  fn: validator()(address)
  is: '0x3daa5ee9ce52c168d293939e045407915e57dcde'
  says: The signer it keeps in storage is 0x3daa5ee9ce52c168d293939e045407915e57dcde at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3daa5ee9ce52c168d293939e045407915e57dcde'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimToken checks the ECDSA recovery against the stored validator (lines 69, 77) and has no 1271 path; changeValidator can be called by MANAGEMENT_ROLE, which 0x3daa\u2026dcde holds; signer has no code"
  claims: "4040e401ac3bcf43568e4f46826108db53db3c5c792ace0dd2f17077afc17b9b"
related: []
---

## What happens

ClaimSystem accepts a call to claimToken only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeValidator changes the signer.

## Evidence

- [claimToken](https://etherscan.io/address/0x841bc6bcdbff33775e184bf210e2f79ba30728e7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeValidator](https://etherscan.io/address/0x841bc6bcdbff33775e184bf210e2f79ba30728e7#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x3daa…dcde](https://etherscan.io/address/0x3daa5ee9ce52c168d293939e045407915e57dcde), an account without code.

## Reviewer notes

### Mechanism

claimToken (contracts/ClaimSystem.sol, line 54) recovers a signer on line 69 and tests it on line 77 against the signer it keeps in storage (validator() returns 0x3daa5ee9ce52c168d293939e045407915e57dcde). Neither isValidSignature selector is in the code, so that account is never asked. changeValidator (contracts/ClaimSystem.sol, line 44) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
