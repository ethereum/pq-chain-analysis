---
id: trading-bee5eb1f-rotate-signer-before-migrating
format: 2
title: 'Trading: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbee5eb1f0f596383aec3907ca9722f665011f8b4'
  name: Trading
  code: verified
  code_url: https://etherscan.io/address/0xbee5eb1f0f596383aec3907ca9722f665011f8b4#code
  copies: 2
  family: 78ed9a954d734828efe4060acd745b33
  upgradeable: 'no'
  admin: '0x5baa39204292f844fd6d76b2c199611446687906'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbee5eb1f0f596383aec3907ca9722f665011f8b4'
  file: Trading.sol
  line: 61
  has: 'require(ecrecover(keccak256(abi.encodePacked(uint8(action), expiration, getting, giving, token)), v, r,
    s) == '
  says: trade recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbee5eb1f0f596383aec3907ca9722f665011f8b4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbee5eb1f0f596383aec3907ca9722f665011f8b4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbee5eb1f0f596383aec3907ca9722f665011f8b4'
  file: Trading.sol
  line: 128
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbee5eb1f0f596383aec3907ca9722f665011f8b4'
  fn: signer()(address)
  is: '0x47e3ea40d4f39a8c3a819b90f03fce162e2fdbe4'
  says: The signer it keeps in storage is 0x47e3ea40d4f39a8c3a819b90f03fce162e2fdbe4 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x47e3ea40d4f39a8c3a819b90f03fce162e2fdbe4'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: At Trading.sol:61, trade accepts only an ecrecover result equal to the stored signer. The owner can rotate it with setSigner (line 128), and the signer 0x47e3\u2026dbe4 has no code at the block."
  claims: "73ecb82cb3c6aa807fafcf63735ca9a7ddcea84fdb1c6ccc5973edb4f492ce42"
related: []
---

## What happens

Trading accepts a call to trade only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setSigner changes the signer.

## Evidence

- [trade](https://etherscan.io/address/0xbee5eb1f0f596383aec3907ca9722f665011f8b4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xbee5eb1f0f596383aec3907ca9722f665011f8b4#code) changes the signer.
- The signer at the block is [0x47e3…dbe4](https://etherscan.io/address/0x47e3ea40d4f39a8c3a819b90f03fce162e2fdbe4), an account without code.

## Reviewer notes

### Mechanism

trade (Trading.sol, line 58) recovers a signer on line 61 and tests it on line 61 against the signer it keeps in storage (signer() returns 0x47e3ea40d4f39a8c3a819b90f03fce162e2fdbe4). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Trading.sol, line 128) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
