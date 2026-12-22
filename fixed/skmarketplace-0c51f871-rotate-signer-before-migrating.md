---
id: skmarketplace-0c51f871-rotate-signer-before-migrating
format: 2
title: 'SKMarketPlace: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c51f87182c3ab3f02b6d848e46cbe64be4c2edf'
  name: SKMarketPlace
  code: verified
  code_url: https://etherscan.io/address/0x0c51f87182c3ab3f02b6d848e46cbe64be4c2edf#code
  copies: 1
  upgradeable: 'no'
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
  source: '0x0c51f87182c3ab3f02b6d848e46cbe64be4c2edf'
  file: contracts/SKMarketPlace.sol
  line: 1141
  has: ECDSA.recover(ethSignedMessageHash, _signature) == signer,
  says: addItem recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0c51f87182c3ab3f02b6d848e46cbe64be4c2edf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0c51f87182c3ab3f02b6d848e46cbe64be4c2edf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0c51f87182c3ab3f02b6d848e46cbe64be4c2edf'
  file: contracts/SKMarketPlace.sol
  line: 1696
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0c51f87182c3ab3f02b6d848e46cbe64be4c2edf'
  fn: getSigner()(address)
  is: '0xd7a28a4a511592d29397819e9b816dec55157eca'
  says: The signer it keeps in storage is 0xd7a28a4a511592d29397819e9b816dec55157eca at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd7a28a4a511592d29397819e9b816dec55157eca'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: addItem (SKMarketPlace.sol:1141) accepts only the stored signer via ECDSA with no 1271 path; the signer 0xd7a2\u20267eca has no code; setSigner (1696) can replace it via a nonzero timelock."
  claims: "6cd79935d6a9c3479b86190c4f2d61e450ceb2c467f30fd541bc74834b54c5c3"
related: []
---

## What happens

SKMarketPlace accepts a call to addItem only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [addItem](https://etherscan.io/address/0x0c51f87182c3ab3f02b6d848e46cbe64be4c2edf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x0c51f87182c3ab3f02b6d848e46cbe64be4c2edf#code) changes the signer.
- The signer at the block is [0xd7a2…7eca](https://etherscan.io/address/0xd7a28a4a511592d29397819e9b816dec55157eca), an account without code.

## Reviewer notes

### Mechanism

addItem (contracts/SKMarketPlace.sol, line 1105) recovers a signer on line 1141 and tests it on line 1141 against the signer it keeps in storage (getSigner() returns 0xd7a28a4a511592d29397819e9b816dec55157eca). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/SKMarketPlace.sol, line 1696) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
