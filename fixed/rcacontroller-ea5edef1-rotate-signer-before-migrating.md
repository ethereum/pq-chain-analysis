---
id: rcacontroller-ea5edef1-rotate-signer-before-migrating
format: 2
title: 'RcaController: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea5edef1a7106d9e2024240299df3d00c7d94767'
  name: RcaController
  code: verified
  code_url: https://etherscan.io/address/0xea5edef1a7106d9e2024240299df3d00c7d94767#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setCapOracle before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xea5edef1a7106d9e2024240299df3d00c7d94767'
  file: contracts/core/RcaController.sol
  line: 341
  has: address signatory = ecrecover(message, _v, _r, _s);
  says: verifyCapacitySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xea5edef1a7106d9e2024240299df3d00c7d94767'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xea5edef1a7106d9e2024240299df3d00c7d94767'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xea5edef1a7106d9e2024240299df3d00c7d94767'
  file: contracts/core/RcaController.sol
  line: 343
  has: require(signatory == capOracle, "Invalid capacity oracle signature.");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xea5edef1a7106d9e2024240299df3d00c7d94767'
  file: contracts/general/RcaGovernable.sol
  line: 71
  has: function setCapOracle
  says: setCapOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xea5edef1a7106d9e2024240299df3d00c7d94767'
  fn: capOracle()(address)
  is: '0x954531a5115822b966f8d05ad2d70026e2319f55'
  says: The signer it keeps in storage is 0x954531a5115822b966f8d05ad2d70026e2319f55 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x954531a5115822b966f8d05ad2d70026e2319f55'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: RcaController.sol:341-343 compares ecrecover output with the stored capOracle (0x9545\u20269f55, no code), with no 1271 path. The governor can replace it with setCapOracle (RcaGovernable.sol:71)."
  claims: "b0dccb6e7dad3f7a1aeb6551261ce08ab9fca43dbe09c11cabbf3215718c9a54"
related: []
---

## What happens

RcaController checks an ECDSA signature in verifyCapacitySig and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setCapOracle changes the signer.

## Evidence

- [verifyCapacitySig](https://etherscan.io/address/0xea5edef1a7106d9e2024240299df3d00c7d94767#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCapOracle](https://etherscan.io/address/0xea5edef1a7106d9e2024240299df3d00c7d94767#code) changes the signer.
- The signer at the block is [0x9545…9f55](https://etherscan.io/address/0x954531a5115822b966f8d05ad2d70026e2319f55), an account without code.

## Reviewer notes

### Mechanism

verifyCapacitySig (contracts/core/RcaController.sol, line 320) recovers a signer on line 341 and tests it on line 343 against the signer it keeps in storage (capOracle() returns 0x954531a5115822b966f8d05ad2d70026e2319f55). Neither isValidSignature selector is in the code, so that account is never asked. setCapOracle (contracts/general/RcaGovernable.sol, line 71) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
