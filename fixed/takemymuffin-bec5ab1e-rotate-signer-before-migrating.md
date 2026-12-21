---
id: takemymuffin-bec5ab1e-rotate-signer-before-migrating
format: 2
title: 'TakeMyMuffin: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbec5ab1e4a0fc65f4f70d0adab5ae7d772c03f34'
  name: TakeMyMuffin
  code: verified
  code_url: https://etherscan.io/address/0xbec5ab1e4a0fc65f4f70d0adab5ae7d772c03f34#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa998dc971066afa8777d040f1ecf25c636e4e993'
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
  source: '0xbec5ab1e4a0fc65f4f70d0adab5ae7d772c03f34'
  file: TakeMyMuffin005.sol
  line: 87
  has: return signer == ecrecover(digest, v, r, s);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbec5ab1e4a0fc65f4f70d0adab5ae7d772c03f34'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbec5ab1e4a0fc65f4f70d0adab5ae7d772c03f34'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbec5ab1e4a0fc65f4f70d0adab5ae7d772c03f34'
  file: TakeMyMuffin005.sol
  line: 42
  has: function setSigner
  says: setSigner changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (TakeMyMuffin005.sol:87) compares ecrecover with the stored signer and has no 1271 path; onlyOwner setSigner (line 42) rotates it; the owner is a live EOA (nonce 3307)."
  claims: "db552db61fdd949bcc2ed48603653b56f39367a66ae019c67f18f50b454965de"
related: []
---

## What happens

TakeMyMuffin checks an ECDSA signature in _verify and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [_verify](https://etherscan.io/address/0xbec5ab1e4a0fc65f4f70d0adab5ae7d772c03f34#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xbec5ab1e4a0fc65f4f70d0adab5ae7d772c03f34#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_verify (TakeMyMuffin005.sol, line 85) recovers a signer on line 87 and tests it on line 87 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (TakeMyMuffin005.sol, line 42) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
