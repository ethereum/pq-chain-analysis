---
id: simplenonceminter-933eb50f-rotate-signer-before-migrating
format: 2
title: 'SimpleNonceMinter: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x933eb50fcfe663d6b7e11535360d77ecbbd84665'
  name: SimpleNonceMinter
  code: verified
  code_url: https://etherscan.io/address/0x933eb50fcfe663d6b7e11535360d77ecbbd84665#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e6f10ed3b919cbbd872807f866ded9acdf7eede'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setCanSign so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x933eb50fcfe663d6b7e11535360d77ecbbd84665'
  file: SimpleNonceMinter.sol
  line: 57
  has: require(signers[getSigner(message, sig, add27)], "must be signed by approved signer");
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x933eb50fcfe663d6b7e11535360d77ecbbd84665'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x933eb50fcfe663d6b7e11535360d77ecbbd84665'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x933eb50fcfe663d6b7e11535360d77ecbbd84665'
  file: SimpleNonceMinter.sol
  line: 50
  has: function setCanSign
  says: setCanSign changes who may sign
  for:
  - action
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint accepts only a signer on the stored list, recovered by ecrecover with no ERC-1271 path (line 57); the owner, an EOA with nonce 660, can replace signers with setCanSign (line 50)."
  claims: "fd396b3690d16d1c6f7996032da365d502e0cb41ccbbb8acca76f8e1957df060"
related: []
---

## What happens

SimpleNonceMinter accepts a call to mint only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setCanSign changes who may sign.

## Evidence

- [mint](https://etherscan.io/address/0x933eb50fcfe663d6b7e11535360d77ecbbd84665#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setCanSign](https://etherscan.io/address/0x933eb50fcfe663d6b7e11535360d77ecbbd84665#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

mint (SimpleNonceMinter.sol, line 54) recovers a signer on line 57 and tests it on line 57 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setCanSign (SimpleNonceMinter.sol, line 50) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
