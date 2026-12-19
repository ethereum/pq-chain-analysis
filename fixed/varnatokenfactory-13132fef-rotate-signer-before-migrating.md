---
id: varnatokenfactory-13132fef-rotate-signer-before-migrating
format: 2
title: 'VarnaTokenFactory: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x13132fefa1a23c9aec8adf91d1e58b48a6ce46dd'
  name: VarnaTokenFactory
  code: verified
  code_url: https://etherscan.io/address/0x13132fefa1a23c9aec8adf91d1e58b48a6ce46dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae22381f7d107defaf983af703b9fff257615efd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSponsor before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x13132fefa1a23c9aec8adf91d1e58b48a6ce46dd'
  file: VarnaTokenFactory.sol
  line: 4966
  has: address recoveredSponsor = ECDSA.recover(digest, signature);
  says: addUris recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x13132fefa1a23c9aec8adf91d1e58b48a6ce46dd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x13132fefa1a23c9aec8adf91d1e58b48a6ce46dd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x13132fefa1a23c9aec8adf91d1e58b48a6ce46dd'
  file: VarnaTokenFactory.sol
  line: 4967
  has: 'require(recoveredSponsor == sponsor, "VTF: Invalid sponsor signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x13132fefa1a23c9aec8adf91d1e58b48a6ce46dd'
  file: VarnaTokenFactory.sol
  line: 4897
  has: function setSponsor
  says: setSponsor changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x13132fefa1a23c9aec8adf91d1e58b48a6ce46dd'
  fn: sponsor()(address)
  is: '0x8eb8bf106ebc9834a2586d04f73866c7436ce298'
  says: The signer it keeps in storage is 0x8eb8bf106ebc9834a2586d04f73866c7436ce298 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8eb8bf106ebc9834a2586d04f73866c7436ce298'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The node checks pass: addUris (line 4966-4967) checks ECDSA against the stored sponsor, the code has no 1271 selector, the sponsor account has no code, and owner-only setSponsor (line 4897) replaces it."
  claims: "bef8de1b3fccb484a12723a54f5f70ce14b5e897c3e0eefab108b9eabbb925db"
related: []
---

## What happens

VarnaTokenFactory accepts a call to addUris only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSponsor changes the signer.

## Evidence

- [addUris](https://etherscan.io/address/0x13132fefa1a23c9aec8adf91d1e58b48a6ce46dd#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSponsor](https://etherscan.io/address/0x13132fefa1a23c9aec8adf91d1e58b48a6ce46dd#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8eb8…e298](https://etherscan.io/address/0x8eb8bf106ebc9834a2586d04f73866c7436ce298), an account without code.

## Reviewer notes

### Mechanism

addUris (VarnaTokenFactory.sol, line 4945) recovers a signer on line 4966 and tests it on line 4967 against the signer it keeps in storage (sponsor() returns 0x8eb8bf106ebc9834a2586d04f73866c7436ce298). Neither isValidSignature selector is in the code, so that account is never asked. setSponsor (VarnaTokenFactory.sol, line 4897) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
