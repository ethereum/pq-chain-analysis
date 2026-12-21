---
id: pickmint1155-cbcddff3-rotate-signer-before-migrating
format: 2
title: 'PickMint1155: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbcddff30735e431dda6722f40e79bbb1e53b6dd'
  name: PickMint1155
  code: verified
  code_url: https://etherscan.io/address/0xd7b17460f65f74101807c603abbe3429746277f2#code
  proxy_of: '0xd7b17460f65f74101807c603abbe3429746277f2'
  copies: 2
  family: e1bcaa34e256b666466d0cdda0e853ea
  upgradeable: 'no'
  admin: '0x72a04d812494cf3f6880483c6269291ce5751a83'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd7b17460f65f74101807c603abbe3429746277f2'
  file: contracts/libraries/SignatureProtected.sol
  line: 28
  has: ECDSA.recover(generateHash(packedParams), signature) ==
  says: validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd7b17460f65f74101807c603abbe3429746277f2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd7b17460f65f74101807c603abbe3429746277f2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd7b17460f65f74101807c603abbe3429746277f2'
  file: contracts/libraries/SignatureProtected.sol
  line: 19
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcbcddff30735e431dda6722f40e79bbb1e53b6dd'
  fn: signerAddress()(address)
  is: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  says: The signer it keeps in storage is 0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validateSignature (SignatureProtected.sol:28) compares ECDSA.recover with stored signerAddress, owner-only setSignerAddress (line 19) and live owner; signer is a 7702 delegation; no 1271."
  claims: "89c1f1583eec2f55a9eb9de2c1fc0e7ec5548a52df6842139a4a201154eb4fc9"
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run clean at block 26438999: validateSignature recovers vs stored signerAddress (SignatureProtected.sol:28), no 1271, owner-only setSignerAddress (:19), signer is a 7702 delegation."
  claims: "4c23cabd7d2af429384a323c606fc7acaa45897d18af710f92eadfd474a1360c"
related: []
---

## What happens

PickMint1155 checks an ECDSA signature in validateSignature and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [validateSignature](https://etherscan.io/address/0xd7b17460f65f74101807c603abbe3429746277f2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xd7b17460f65f74101807c603abbe3429746277f2#code) changes the signer; only the owner can call it.
- The signer at the block is [0xe16c…e2a2](https://etherscan.io/address/0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

validateSignature (contracts/libraries/SignatureProtected.sol, line 23) recovers a signer on line 28 and tests it on line 28 against the signer it keeps in storage (signerAddress() returns 0xe16c1623c1aa7d919cd2241d8b36d9e79c1be2a2). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/libraries/SignatureProtected.sol, line 19) writes it. The signer's account holds an EIP-7702 delegation to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
