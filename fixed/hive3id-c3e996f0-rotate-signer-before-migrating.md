---
id: hive3id-c3e996f0-rotate-signer-before-migrating
format: 2
title: 'Hive3ID: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3e996f0f8314732d04222b1f339da0f6d259e3a'
  name: Hive3ID
  code: verified
  code_url: https://etherscan.io/address/0xc3e996f0f8314732d04222b1f339da0f6d259e3a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x649e1f6cfccb5927a29be31bfe4627d9c3a5b2be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setManager before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc3e996f0f8314732d04222b1f339da0f6d259e3a'
  file: contracts/Hive3ID.sol
  line: 45
  has: address recoveredSigner = ECDSA.recover(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc3e996f0f8314732d04222b1f339da0f6d259e3a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc3e996f0f8314732d04222b1f339da0f6d259e3a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc3e996f0f8314732d04222b1f339da0f6d259e3a'
  file: contracts/Hive3ID.sol
  line: 50
  has: require(recoveredSigner == _manager, "WHITELIST_NEEDS_VALID_SIGNATURE");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc3e996f0f8314732d04222b1f339da0f6d259e3a'
  file: contracts/Hive3ID.sol
  line: 31
  has: function setManager
  says: setManager changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint recovers ECDSA and requires it to equal stored _manager (Hive3ID.sol:45,50), no 1271 selector; onlyOwner setManager (:31) rotates it and the owner has no code and nonce 3."
  claims: "aa861758a9fbe595629e9bb409d54306c81d574ef5ef70a3bdfada35055d8ca3"
related: []
---

## What happens

Hive3ID accepts a call to mint only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setManager changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xc3e996f0f8314732d04222b1f339da0f6d259e3a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setManager](https://etherscan.io/address/0xc3e996f0f8314732d04222b1f339da0f6d259e3a#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

mint (contracts/Hive3ID.sol, line 39) recovers a signer on line 45 and tests it on line 50 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setManager (contracts/Hive3ID.sol, line 31) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
