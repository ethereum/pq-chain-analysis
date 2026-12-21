---
id: wisdomatic-ed7ac223-rotate-signer-before-migrating
format: 2
title: 'Wisdomatic: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed7ac2237352396732724a8a28d8d6ba6a214f40'
  name: Wisdomatic
  code: verified
  code_url: https://etherscan.io/address/0xed7ac2237352396732724a8a28d8d6ba6a214f40#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setCouponSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xed7ac2237352396732724a8a28d8d6ba6a214f40'
  file: contracts/Wisdomatic.sol
  line: 359
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xed7ac2237352396732724a8a28d8d6ba6a214f40'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xed7ac2237352396732724a8a28d8d6ba6a214f40'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xed7ac2237352396732724a8a28d8d6ba6a214f40'
  file: contracts/Wisdomatic.sol
  line: 360
  has: require(signer != address(0), "Zero Address");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xed7ac2237352396732724a8a28d8d6ba6a214f40'
  file: contracts/Wisdomatic.sol
  line: 304
  has: function setCouponSigner
  says: setCouponSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xed7ac2237352396732724a8a28d8d6ba6a214f40'
  fn: _couponSigner()(address)
  is: '0xf9bfa3d8055673df8c2827cdb49868c3a58a3899'
  says: The signer it keeps in storage is 0xf9bfa3d8055673df8c2827cdb49868c3a58a3899 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf9bfa3d8055673df8c2827cdb49868c3a58a3899'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _isVerifiedCoupon recovers via ecrecover and compares to stored _couponSigner (lines 359-361), no 1271; signer 0xf9bf\u20263899 has no code; setCouponSigner (line 304) lets an admin replace it."
  claims: "416fefd307424112265ad8ba5fda40e6340de6d8ca91599bcd99700823827b78"
related: []
---

## What happens

Wisdomatic checks an ECDSA signature in _isVerifiedCoupon and accepts only the signer it keeps in storage. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setCouponSigner changes the signer.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0xed7ac2237352396732724a8a28d8d6ba6a214f40#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCouponSigner](https://etherscan.io/address/0xed7ac2237352396732724a8a28d8d6ba6a214f40#code) changes the signer; only a role holder can call it.
- The signer at the block is [0xf9bf…3899](https://etherscan.io/address/0xf9bfa3d8055673df8c2827cdb49868c3a58a3899), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (contracts/Wisdomatic.sol, line 355) recovers a signer on line 359 and tests it on line 360 against the signer it keeps in storage (_couponSigner() returns 0xf9bfa3d8055673df8c2827cdb49868c3a58a3899). Neither isValidSignature selector is in the code, so that account is never asked. setCouponSigner (contracts/Wisdomatic.sol, line 304) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
