---
id: feemanagerv3-v2-522eb7a9-rotate-signer-before-migrating
format: 2
title: 'FeeManagerV3_v2: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0'
  name: FeeManagerV3_v2
  code: verified
  code_url: https://etherscan.io/address/0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7aadd330a64088a85e500874dcdcfb7f253feb4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateLitPublicKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0'
  file: src/FeeManagerV3_v2.sol
  line: 120
  has: address recovered = ECDSA.recover(keccak256(abi.encode(inputData, timestamp)), signature);
  says: updateFee recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0'
  file: src/FeeManagerV3_v2.sol
  line: 123
  has: if (recovered != litPublicKey) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0'
  file: src/FeeManagerV3_v2.sol
  line: 79
  has: function updateLitPublicKey
  says: updateLitPublicKey changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0'
  fn: litPublicKey()(address)
  is: '0x30fe0fd65e89fc2bfb8a4b4a06cfcba0070ff0b7'
  says: The signer it keeps in storage is 0x30fe0fd65e89fc2bfb8a4b4a06cfcba0070ff0b7 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x30fe0fd65e89fc2bfb8a4b4a06cfcba0070ff0b7'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: updateFee (line 120/123) accepts only an ECDSA signature from stored litPublicKey, has no 1271 path; onlyOwner updateLitPublicKey (line 79) rotates it; signer 0x30fe\u2026f0b7 has no code."
  claims: "07b23f56b0e015a4d45cdf41e1bcd859e39d87c83fcdcac14fb034e3bfae9a71"
related: []
---

## What happens

FeeManagerV3_v2 accepts a call to updateFee only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateLitPublicKey changes the signer.

## Evidence

- [updateFee](https://etherscan.io/address/0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateLitPublicKey](https://etherscan.io/address/0x522eb7a9b94fc016e98e35e8562c79ddda8aefc0#code) changes the signer; only the owner can call it.
- The signer at the block is [0x30fe…f0b7](https://etherscan.io/address/0x30fe0fd65e89fc2bfb8a4b4a06cfcba0070ff0b7), an account without code.

## Reviewer notes

### Mechanism

updateFee (src/FeeManagerV3_v2.sol, line 104) recovers a signer on line 120 and tests it on line 123 against the signer it keeps in storage (litPublicKey() returns 0x30fe0fd65e89fc2bfb8a4b4a06cfcba0070ff0b7). Neither isValidSignature selector is in the code, so that account is never asked. updateLitPublicKey (src/FeeManagerV3_v2.sol, line 79) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
