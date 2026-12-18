---
id: sweet-51a7f3db-rotate-signer-before-migrating
format: 2
title: 'Sweet: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51a7f3db7fb1efd3a517e2ad5c88004591e3d6b2'
  name: Sweet
  code: verified
  code_url: https://etherscan.io/address/0x51a7f3db7fb1efd3a517e2ad5c88004591e3d6b2#code
  copies: 2
  family: 4897c19abe60f9dad0723a02823ce90a
  upgradeable: 'no'
  admin: '0xe53ddcaad2e8dd185e031428dab6e684fcbca129'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setOpSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x51a7f3db7fb1efd3a517e2ad5c88004591e3d6b2'
  file: contracts/CandyDAO/BasicCoin.sol
  line: 265
  has: address signer = ECDSA.recover(orderHash, signature);
  says: _verifyBasicSingleData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x51a7f3db7fb1efd3a517e2ad5c88004591e3d6b2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x51a7f3db7fb1efd3a517e2ad5c88004591e3d6b2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x51a7f3db7fb1efd3a517e2ad5c88004591e3d6b2'
  file: contracts/CandyDAO/BasicCoin.sol
  line: 266
  has: return (signer == m_OpSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x51a7f3db7fb1efd3a517e2ad5c88004591e3d6b2'
  file: contracts/CandyDAO/BasicCoin.sol
  line: 306
  has: function setOpSigner
  says: setOpSigner changes the signer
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyBasicSingleData compares ECDSA.recover with stored m_OpSigner (BasicCoin.sol:265-266), no 1271 selector; owner-only setOpSigner (line 306) replaces it; signer is a live owner EOA."
  claims: "3def530e16b85f55228d300bcc70b8f8bcf6f053ea313a4f93adeaa2dbe3ff8b"
related: []
---

## What happens

Sweet checks an ECDSA signature in _verifyBasicSingleData and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setOpSigner changes the signer.

## Evidence

- [_verifyBasicSingleData](https://etherscan.io/address/0x51a7f3db7fb1efd3a517e2ad5c88004591e3d6b2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOpSigner](https://etherscan.io/address/0x51a7f3db7fb1efd3a517e2ad5c88004591e3d6b2#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_verifyBasicSingleData (contracts/CandyDAO/BasicCoin.sol, line 243) recovers a signer on line 265 and tests it on line 266 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setOpSigner (contracts/CandyDAO/BasicCoin.sol, line 306) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
