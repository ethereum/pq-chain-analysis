---
id: baghodlerscommunitycontract-d6cd8913-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd6cd89136de6aa6a6516937a219b6ad77f326c68'
  name: BagHodlersCommunityContract
  code: verified
  code_url: https://etherscan.io/address/0xd6cd89136de6aa6a6516937a219b6ad77f326c68#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1a7774191fdd0b2c9691d02f0eddcfebcbd62b6d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setMaster before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd6cd89136de6aa6a6516937a219b6ad77f326c68'
  file: contracts/BagHodlersCommunityContract.sol
  line: 64
  has: address signer = ecrecover(prefixedHashMessage, _v, _r, _s);
  says: _verifySign recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd6cd89136de6aa6a6516937a219b6ad77f326c68'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd6cd89136de6aa6a6516937a219b6ad77f326c68'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd6cd89136de6aa6a6516937a219b6ad77f326c68'
  file: contracts/BagHodlersCommunityContract.sol
  line: 65
  has: return signer == master;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd6cd89136de6aa6a6516937a219b6ad77f326c68'
  file: contracts/BagHodlersCommunityContract.sol
  line: 93
  has: function setMaster
  says: setMaster changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifySign (line 64-65) accepts only the stored master; slot 0xf holds 0xee8b\u2026edac, no 1271 selector, setMaster is onlyOwner and the owner is a live EOA (nonce 27); mint is open."
  claims: "ec8d3617793524da70be73e0be67bc1c76b5d46fcd93fa57e56c4e136c74bea4"
related: []
---

## What happens

This contract checks an ECDSA signature in _verifySign and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setMaster changes the signer.

## Evidence

- [_verifySign](https://etherscan.io/address/0xd6cd89136de6aa6a6516937a219b6ad77f326c68#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMaster](https://etherscan.io/address/0xd6cd89136de6aa6a6516937a219b6ad77f326c68#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_verifySign (contracts/BagHodlersCommunityContract.sol, line 61) recovers a signer on line 64 and tests it on line 65 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setMaster (contracts/BagHodlersCommunityContract.sol, line 93) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
