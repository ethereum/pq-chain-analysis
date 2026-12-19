---
id: polyonecore-e7593bf5-rotate-signer-before-migrating
format: 2
title: 'PolyOneCore: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7593bf5982d8b28d0344b10d6cb842822013dc3'
  name: PolyOneCore
  code: verified
  code_url: https://etherscan.io/address/0xe7593bf5982d8b28d0344b10d6cb842822013dc3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setRequestSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe7593bf5982d8b28d0344b10d6cb842822013dc3'
  file: contracts/implementations/PolyOneCore.sol
  line: 549
  has: if (message.recover(_signedRequest.signature) != requestSigner) {
  says: _validateRegisterCollectionRequest recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe7593bf5982d8b28d0344b10d6cb842822013dc3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe7593bf5982d8b28d0344b10d6cb842822013dc3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe7593bf5982d8b28d0344b10d6cb842822013dc3'
  file: contracts/implementations/PolyOneCore.sol
  line: 289
  has: function setRequestSigner
  says: setRequestSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe7593bf5982d8b28d0344b10d6cb842822013dc3'
  fn: requestSigner()(address)
  is: '0xa298795a4b9fbc8c089f8191af48a948d3c64bbc'
  says: The signer it keeps in storage is 0xa298795a4b9fbc8c089f8191af48a948d3c64bbc at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa298795a4b9fbc8c089f8191af48a948d3c64bbc'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _validateRegisterCollectionRequest (PolyOneCore.sol:549) compares ECDSA recovery with stored requestSigner 0xa298\u20264bbc (no code); no 1271 selector; setRequestSigner (line 289) replaces it."
  claims: "5456ffe365c342588a41ea772980a4191deee60ecbbfa6a7e40fab7477a0fd4e"
related: []
---

## What happens

PolyOneCore checks an ECDSA signature in _validateRegisterCollectionRequest and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setRequestSigner changes the signer.

## Evidence

- [_validateRegisterCollectionRequest](https://etherscan.io/address/0xe7593bf5982d8b28d0344b10d6cb842822013dc3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setRequestSigner](https://etherscan.io/address/0xe7593bf5982d8b28d0344b10d6cb842822013dc3#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xa298…4bbc](https://etherscan.io/address/0xa298795a4b9fbc8c089f8191af48a948d3c64bbc), an account without code.

## Reviewer notes

### Mechanism

_validateRegisterCollectionRequest (contracts/implementations/PolyOneCore.sol, line 544) recovers a signer on line 549 and tests it on line 549 against the signer it keeps in storage (requestSigner() returns 0xa298795a4b9fbc8c089f8191af48a948d3c64bbc). Neither isValidSignature selector is in the code, so that account is never asked. setRequestSigner (contracts/implementations/PolyOneCore.sol, line 289) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
