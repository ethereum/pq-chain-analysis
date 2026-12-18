---
id: testnft-cd93c8e2-rotate-signer-before-migrating
format: 2
title: 'TestNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcd93c8e2a723e8cac0c68b094d7414e55796c1ed'
  name: TestNFT
  code: verified
  code_url: https://etherscan.io/address/0xcd93c8e2a723e8cac0c68b094d7414e55796c1ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x304b7533243748dadc320211041d39bbed3e1940'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setCouponOwner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcd93c8e2a723e8cac0c68b094d7414e55796c1ed'
  file: contracts/TestNFT.sol
  line: 153
  has: address signer = ECDSA.recover(digest, coupon.v, coupon.r, coupon.s);
  says: _isValidCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcd93c8e2a723e8cac0c68b094d7414e55796c1ed'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcd93c8e2a723e8cac0c68b094d7414e55796c1ed'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xcd93c8e2a723e8cac0c68b094d7414e55796c1ed'
  file: contracts/TestNFT.sol
  line: 154
  has: return (signer == _couponOwner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcd93c8e2a723e8cac0c68b094d7414e55796c1ed'
  file: contracts/TestNFT.sol
  line: 121
  has: function setCouponOwner
  says: setCouponOwner changes the signer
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: TestNFT.sol:153-154 recovers with ECDSA and compares to stored _couponOwner; no 1271 selector; setCouponOwner (line 121, onlyOwner) rotates it, owner is a live EOA."
  claims: "5e77389cf14635997907777ab9bd32d6b72dabb8ec51d5a239b8f7e7f2b47357"
related: []
---

## What happens

TestNFT checks an ECDSA signature in _isValidCoupon and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setCouponOwner changes the signer.

## Evidence

- [_isValidCoupon](https://etherscan.io/address/0xcd93c8e2a723e8cac0c68b094d7414e55796c1ed#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCouponOwner](https://etherscan.io/address/0xcd93c8e2a723e8cac0c68b094d7414e55796c1ed#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_isValidCoupon (contracts/TestNFT.sol, line 145) recovers a signer on line 153 and tests it on line 154 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setCouponOwner (contracts/TestNFT.sol, line 121) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
