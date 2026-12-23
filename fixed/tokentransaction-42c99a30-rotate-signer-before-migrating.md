---
id: tokentransaction-42c99a30-rotate-signer-before-migrating
format: 2
title: 'TokenTransaction: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42c99a30d49bc560359493bf417d95b54bdb1b76'
  name: TokenTransaction
  code: verified
  code_url: https://etherscan.io/address/0x42c99a30d49bc560359493bf417d95b54bdb1b76#code
  copies: 2
  family: fabbc799c8a221cd70cb8cc44be2aec5
  upgradeable: 'no'
  admin: '0x8d65d8b8d2bb115edfd2ec56fbef4989a0ce2de9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x42c99a30d49bc560359493bf417d95b54bdb1b76'
  file: contracts/TokenTransaction.sol
  line: 235
  has: return signerAddress == recoverSigner(hash, signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x42c99a30d49bc560359493bf417d95b54bdb1b76'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x42c99a30d49bc560359493bf417d95b54bdb1b76'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x42c99a30d49bc560359493bf417d95b54bdb1b76'
  file: contracts/TokenTransaction.sol
  line: 48
  has: function setSignerAddress
  says: setSignerAddress changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddressSigner (line 235) checks ecrecover against stored signerAddress (slot 2, set); no 1271 selector; owner-only setSignerAddress (line 48) and live EOA owner allow rotation"
  claims: "8e7b6f708ff8932dd9dad9793040c349540ceb5c3f5d9188715ee31fb30350af"
related: []
---

## What happens

TokenTransaction checks an ECDSA signature in matchAddressSigner and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerAddress changes the signer.

## Evidence

- [matchAddressSigner](https://etherscan.io/address/0x42c99a30d49bc560359493bf417d95b54bdb1b76#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x42c99a30d49bc560359493bf417d95b54bdb1b76#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/TokenTransaction.sol, line 234) recovers a signer on line 235 and tests it on line 235 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/TokenTransaction.sol, line 48) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
