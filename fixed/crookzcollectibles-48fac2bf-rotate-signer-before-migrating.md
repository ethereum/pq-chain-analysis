---
id: crookzcollectibles-48fac2bf-rotate-signer-before-migrating
format: 2
title: 'CrookzCollectibles: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48fac2bf57540e902e4d52469aedad45cd59772b'
  name: CrookzCollectibles
  code: verified
  code_url: https://etherscan.io/address/0x48fac2bf57540e902e4d52469aedad45cd59772b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x80580d6c8950956fd624322664cbd5ee36171f50'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x48fac2bf57540e902e4d52469aedad45cd59772b'
  file: contracts/CrookzCollectibles.sol
  line: 66
  has: return (ecrecover(hash, v, r, s) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x48fac2bf57540e902e4d52469aedad45cd59772b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x48fac2bf57540e902e4d52469aedad45cd59772b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x48fac2bf57540e902e4d52469aedad45cd59772b'
  file: contracts/CrookzCollectibles.sol
  line: 53
  has: function updateSigner
  says: updateSigner changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (line 66) checks ecrecover against stored _signer (slot 10, set to 0x094c\u20265999); updateSigner (line 53) lets the live EOA owner replace it; claimEnabled is true."
  claims: "8ef157a58d9437c01f71e762cc15c808196f7dbd1fd2019b31dfc1452f05c37f"
related: []
---

## What happens

CrookzCollectibles checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. updateSigner changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0x48fac2bf57540e902e4d52469aedad45cd59772b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0x48fac2bf57540e902e4d52469aedad45cd59772b#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_verify (contracts/CrookzCollectibles.sol, line 65) recovers a signer on line 66 and tests it on line 66 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/CrookzCollectibles.sol, line 53) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
