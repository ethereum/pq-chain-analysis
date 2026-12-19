---
id: gateway-1c596e09-rotate-signer-before-migrating
format: 2
title: 'Gateway: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74#code
  copies: 1
  upgradeable: 'no'
  admin: '0x52fce231de2e94bbc5f0f7e4e75e916b27939fc3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addValidator so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  file: Gateway.sol
  line: 492
  has: address signer = ecrecover(hash, v[i], r[i], s[i]);
  says: checkThreshold recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74'
  file: Gateway.sol
  line: 441
  has: function addValidator
  says: addValidator changes who may sign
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: checkThreshold line 492-493 recovers and requires validators[signer]; no 1271 selector; addValidator writes the set and with threshold 3/4 of 1 validator one signature suffices to rotate"
  claims: "9d4ddfe3c4005120fa9764a3b2feca6f7ce4640937204b87137571afe3a64764"
related: []
---

## What happens

Gateway checks an ECDSA signature in checkThreshold and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addValidator changes who may sign.

## Evidence

- [checkThreshold](https://etherscan.io/address/0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addValidator](https://etherscan.io/address/0x1c596e094b6789688c92d0d0bfa84b1efb5e8f74#code) changes who may sign.

## Reviewer notes

### Mechanism

checkThreshold (Gateway.sol, line 476) recovers a signer on line 492 and tests it on line 492 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addValidator (Gateway.sol, line 441) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
