---
id: bridgeeth-bfb9edb6-rotate-signer-before-migrating
format: 2
title: 'BridgeEth: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  name: BridgeEth
  code: verified
  code_url: https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x04661f3a34414e9ff6d935b365fd751747581364'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 81
  has: require(recoverSigner(message, signature) == admin , 'wrong signature');
  says: unFreeze recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 39
  has: function changeAdmin
  says: changeAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  fn: admin()(address)
  is: '0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd'
  says: The signer it keeps in storage is 0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: unFreeze accepts only ecrecover == stored admin (BridgeBase.sol:81, 114); no 1271 selector; onlyOwner changeAdmin (line 39) rotates it; admin 0xa7ac\u2026fcbd has no code"
  claims: "7cb8f18ee1e2c2ac7efe57bf85744d3e6ad1fa26b5b2c15e7b057e2ff00cdef2"
related: []
---

## What happens

BridgeEth accepts a call to unFreeze only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. changeAdmin changes the signer.

## Evidence

- [unFreeze](https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeAdmin](https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code) changes the signer; only the owner can call it.
- The signer at the block is [0xa7ac…fcbd](https://etherscan.io/address/0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd), an account without code.

## Reviewer notes

### Mechanism

unFreeze (contracts/BridgeBase.sol, line 68) recovers a signer on line 81 and tests it on line 81 against the signer it keeps in storage (admin() returns 0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd). Neither isValidSignature selector is in the code, so that account is never asked. changeAdmin (contracts/BridgeBase.sol, line 39) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
