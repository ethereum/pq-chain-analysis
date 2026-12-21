---
id: nerdzclaim-ba6d2de0-rotate-signer-before-migrating
format: 2
title: 'NerdzClaim: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba6d2de055d5d0db86e40edc8dd29e0b991d59cf'
  name: NerdzClaim
  code: verified
  code_url: https://etherscan.io/address/0xba6d2de055d5d0db86e40edc8dd29e0b991d59cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f51a63ceac3027934b59814789725b99ebac0ec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xba6d2de055d5d0db86e40edc8dd29e0b991d59cf'
  file: contracts/NerdzClaim.sol
  line: 89
  has: address sig = ecrecover(message, _v, _r, _s);
  says: isValidClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xba6d2de055d5d0db86e40edc8dd29e0b991d59cf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xba6d2de055d5d0db86e40edc8dd29e0b991d59cf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xba6d2de055d5d0db86e40edc8dd29e0b991d59cf'
  file: contracts/NerdzClaim.sol
  line: 90
  has: return signerAddress == sig;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xba6d2de055d5d0db86e40edc8dd29e0b991d59cf'
  file: contracts/NerdzClaim.sol
  line: 68
  has: function setSignerWallet
  says: setSignerWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xba6d2de055d5d0db86e40edc8dd29e0b991d59cf'
  fn: signerAddress()(address)
  is: '0x8f51a63ceac3027934b59814789725b99ebac0ec'
  says: The signer it keeps in storage is 0x8f51a63ceac3027934b59814789725b99ebac0ec at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8f51a63ceac3027934b59814789725b99ebac0ec'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidClaim recovers with ecrecover (line 89) and accepts only stored signerAddress (line 90), no 1271 selector; owner-only setSignerWallet (line 68) rotates it; signer 0x8f51\u2026c0ec has no code."
  claims: "d0dd799417793bee8196d4ea292df3de0e14d9aa6d816df9116915862f67dff2"
related: []
---

## What happens

NerdzClaim checks an ECDSA signature in isValidClaim and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSignerWallet changes the signer.

## Evidence

- [isValidClaim](https://etherscan.io/address/0xba6d2de055d5d0db86e40edc8dd29e0b991d59cf#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerWallet](https://etherscan.io/address/0xba6d2de055d5d0db86e40edc8dd29e0b991d59cf#code) changes the signer; only the owner can call it.
- The signer at the block is [0x8f51…c0ec](https://etherscan.io/address/0x8f51a63ceac3027934b59814789725b99ebac0ec), an account without code.

## Reviewer notes

### Mechanism

isValidClaim (contracts/NerdzClaim.sol, line 86) recovers a signer on line 89 and tests it on line 90 against the signer it keeps in storage (signerAddress() returns 0x8f51a63ceac3027934b59814789725b99ebac0ec). Neither isValidSignature selector is in the code, so that account is never asked. setSignerWallet (contracts/NerdzClaim.sol, line 68) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
