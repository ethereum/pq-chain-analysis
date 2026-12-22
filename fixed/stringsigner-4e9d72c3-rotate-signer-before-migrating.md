---
id: stringsigner-4e9d72c3-rotate-signer-before-migrating
format: 2
title: 'StringSigner: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e9d72c33000403d4f61a6b96ad0c5076a7762be'
  name: StringSigner
  code: verified
  code_url: https://etherscan.io/address/0x4e9d72c33000403d4f61a6b96ad0c5076a7762be#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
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
  source: '0x4e9d72c33000403d4f61a6b96ad0c5076a7762be'
  file: StringSigner.sol
  line: 36
  has: address recoveredSigner = recoverSigner(ethSignedMessageHash, _signature);
  says: signString recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4e9d72c33000403d4f61a6b96ad0c5076a7762be'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4e9d72c33000403d4f61a6b96ad0c5076a7762be'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4e9d72c33000403d4f61a6b96ad0c5076a7762be'
  file: StringSigner.sol
  line: 37
  has: require(recoveredSigner == signer, "Signature invalide");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4e9d72c33000403d4f61a6b96ad0c5076a7762be'
  file: StringSigner.sol
  line: 59
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4e9d72c33000403d4f61a6b96ad0c5076a7762be'
  fn: signer()(address)
  is: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
  says: The signer it keeps in storage is 0x1704823eb2918d81c32fea00eff760d6499e24ff at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1704823eb2918d81c32fea00eff760d6499e24ff'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: signString (StringSigner.sol:36-37) requires ecrecover to equal stored signer 0x1704\u202624ff (no code), no 1271 selector; owner-only updateSigner (line 59) can rotate it first."
  claims: "872827674183de7129e27b4e63da7e47cf35b6aa9834fa2984758e0a60647e29"
related: []
---

## What happens

StringSigner accepts a call to signString only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [signString](https://etherscan.io/address/0x4e9d72c33000403d4f61a6b96ad0c5076a7762be#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0x4e9d72c33000403d4f61a6b96ad0c5076a7762be#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1704…24ff](https://etherscan.io/address/0x1704823eb2918d81c32fea00eff760d6499e24ff), an account without code.

## Reviewer notes

### Mechanism

signString (StringSigner.sol, line 30) recovers a signer on line 36 and tests it on line 37 against the signer it keeps in storage (signer() returns 0x1704823eb2918d81c32fea00eff760d6499e24ff). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (StringSigner.sol, line 59) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
