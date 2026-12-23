---
id: testspot-bdf342b8-rotate-signer-before-migrating
format: 2
title: 'TestSpot: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Reservations ended in October 2022. If the owner sets a later end, a signer with real code breaks signed reservations.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  name: TestSpot
  code: verified
  code_url: https://etherscan.io/address/0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc#code
  copies: 1
  admin: '0x4afec40f2ef144d6db976066463568ce09f45fea'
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
  source: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  file: contracts/TestSpot.sol
  line: 149
  has: address signer = ECDSA.recover(digest, coupon.v, coupon.r, coupon.s);
  says: _isValidCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  file: contracts/TestSpot.sol
  line: 150
  has: return (signer == _couponOwner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  file: contracts/TestSpot.sol
  line: 208
  has: function setCouponOwner
  says: setCouponOwner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  file: '/contracts/TestSpot.sol'
  line: 73
  has: 'require(!_isReserveStopped(), "Reserve stopped");'
  says: 'reserve, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  fn: 'endTime()(uint256)'
  is: 1665657000
  says: 'At the block endTime() is 1665657000, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  file: '/contracts/TestSpot.sol'
  lines:
  - 199
  - 201
  has: 'function setEndTime(uint256 _time) public onlyOwner {'
  says: 'The owner can set a later end with setEndTime'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  fn: 'owner()(address)'
  is: '0x4afec40f2ef144d6db976066463568ce09f45fea'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: stopped-rule
  source: '0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc'
  file: '/contracts/TestSpot.sol'
  line: 97
  has: 'return block.timestamp > endTime;'
  says: 'The reservation is stopped once the time passes endTime'
  for:
  - what
  - evidence-2
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _isValidCoupon recovers with ECDSA (line 149) and accepts only the stored _couponOwner (line 150); no 1271 selector; owner-only setCouponOwner (line 208) rotates it."
  claims: "6f67d4a5bc6fa3e2c71b6348a206b242ce489a0db49a468a0f3ec3d67fd34230"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: reserve, the signed entry, reverts unless this guard holds; At the block endTime() is 1665657000, so the guard fails; The owner can set a later end with setEndTime; The owner is an account without code that can reopen it. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "00a553949dbbfedd2f3db4b914c07a22b519fcb6bcf97abc1220c1af1545be7e"
related: []
---

## What happens

TestSpot checks the signer's ECDSA signature for signed reservations, but the reservation window ended in October 2022. The owner can set a later end; then a signer that takes real code breaks signed reservations. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isValidCoupon](https://etherscan.io/address/0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCouponOwner and setEndTime](https://etherscan.io/address/0xbdf342b8abba526185ac1e1a0e51f7cafaa9f9dc#code) change the signer and set a later end for reservations, which ended in October 2022; only the owner can call them.

## Reviewer notes

### Mechanism

_isValidCoupon (contracts/TestSpot.sol, line 141) recovers a signer on line 149 and tests it on line 150 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setCouponOwner (contracts/TestSpot.sol, line 208) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: endTime() is 1665657000, in October 2022, so _isReserveStopped (lines 96-97) is true and reserve, the signed entry, reverts at line 73. The owner, an account without code that has sent transactions, can set a later end with setEndTime (line 199); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
