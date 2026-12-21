---
id: erc721secondarymarketplace-74ae9c0f-rotate-signer-before-migrating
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
  address: '0x74ae9c0ff4adf15d48e1d05900af1ec4a73183b4'
  name: ERC721SecondaryMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x74ae9c0ff4adf15d48e1d05900af1ec4a73183b4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x74ae9c0ff4adf15d48e1d05900af1ec4a73183b4'
  file: contracts/common/Marketplace.sol
  line: 369
  has: _getSigner(message, signature) == _validator,
  says: _validateTransaction recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x74ae9c0ff4adf15d48e1d05900af1ec4a73183b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x74ae9c0ff4adf15d48e1d05900af1ec4a73183b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x74ae9c0ff4adf15d48e1d05900af1ec4a73183b4'
  file: contracts/common/Marketplace.sol
  line: 199
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x74ae9c0ff4adf15d48e1d05900af1ec4a73183b4'
  fn: validator()(address)
  is: '0x66271a41fcd4801363cb0d2378da1fb0be990c0d'
  says: The signer it keeps in storage is 0x66271a41fcd4801363cb0d2378da1fb0be990c0d at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x66271a41fcd4801363cb0d2378da1fb0be990c0d'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Marketplace.sol:369 compares ECDSA.recover with stored _validator, no 1271 selector in code; setValidator (line 199, admin role) rotates it; validator() is a codeless account."
  claims: "67c6af34525624217c2d83e918b284d91b20fae81a3ca98d0a7c37c8468a72ef"
related: []
---

## What happens

This contract checks an ECDSA signature in _validateTransaction and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setValidator changes the signer.

## Evidence

- [_validateTransaction](https://etherscan.io/address/0x74ae9c0ff4adf15d48e1d05900af1ec4a73183b4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setValidator](https://etherscan.io/address/0x74ae9c0ff4adf15d48e1d05900af1ec4a73183b4#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x6627…0c0d](https://etherscan.io/address/0x66271a41fcd4801363cb0d2378da1fb0be990c0d), an account without code.

## Reviewer notes

### Mechanism

_validateTransaction (contracts/common/Marketplace.sol, line 360) recovers a signer on line 369 and tests it on line 369 against the signer it keeps in storage (validator() returns 0x66271a41fcd4801363cb0d2378da1fb0be990c0d). Neither isValidSignature selector is in the code, so that account is never asked. setValidator (contracts/common/Marketplace.sol, line 199) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
