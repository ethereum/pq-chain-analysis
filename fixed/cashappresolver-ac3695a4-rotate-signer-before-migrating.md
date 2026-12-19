---
id: cashappresolver-ac3695a4-rotate-signer-before-migrating
format: 2
title: 'CashAppResolver: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac3695a40a8ba99abf892066e6089081b327f03c'
  name: CashAppResolver
  code: verified
  code_url: https://etherscan.io/address/0xac3695a40a8ba99abf892066e6089081b327f03c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f11a48230f7cdab91a2361576239091e4b1165b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xac3695a40a8ba99abf892066e6089081b327f03c'
  file: contracts/CashAppResolver.sol
  line: 77
  has: address recovered = ECDSA.recover(digest, sig);
  says: resolveWithProof recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xac3695a40a8ba99abf892066e6089081b327f03c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xac3695a40a8ba99abf892066e6089081b327f03c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xac3695a40a8ba99abf892066e6089081b327f03c'
  file: contracts/CashAppResolver.sol
  line: 78
  has: require(signers[recovered], "Invalid signer");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xac3695a40a8ba99abf892066e6089081b327f03c'
  file: contracts/CashAppResolver.sol
  line: 37
  has: function setSigner
  says: setSigner changes who may sign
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: The source shows resolveWithProof checks ECDSA.recover against signers[] (lines 77-78) with no isValidSignature, and the live owner can rotate keys with setSigner (line 37)."
  claims: "f79705048cc39c396a90f4e446c4bba673aca33f48772d2cf5a8d524ff4cc574"
related: []
---

## What happens

CashAppResolver checks an ECDSA signature in resolveWithProof and accepts only an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes who may sign.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xac3695a40a8ba99abf892066e6089081b327f03c#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xac3695a40a8ba99abf892066e6089081b327f03c#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

resolveWithProof (contracts/CashAppResolver.sol, line 59) recovers a signer on line 77 and tests it on line 78 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/CashAppResolver.sol, line 37) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
