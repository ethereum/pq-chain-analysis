---
id: wisdomatic-7c7cc89e-rotate-signer-before-migrating
format: 2
title: 'Wisdomatic: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is paused and off. If an admin reopens it, a signer with real code stops it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  name: Wisdomatic
  code: verified
  code_url: https://etherscan.io/address/0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373#code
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
  source: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  file: contracts/Wisdomatic.sol
  line: 406
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  file: contracts/Wisdomatic.sol
  line: 407
  has: require(signer != address(0), "Zero Address");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  file: contracts/Wisdomatic.sol
  line: 351
  has: function setCouponSigner
  says: setCouponSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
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
- id: guard
  source: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  file: 'contracts/Wisdomatic.sol'
  line: 100
  has: 'require(!_paused, "The contract is paused");'
  says: 'The isNotPaused modifier on presaleMint needs the contract unpaused before the coupon is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  fn: '_paused()(bool)'
  is: 'true'
  says: 'The contract is paused at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  file: 'contracts/Wisdomatic.sol'
  line: 337
  has: 'function setPaused(bool paused) external onlyAdmin {'
  says: 'An admin can unpause'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  fn: 'hasRole(bytes32,address)(bool)'
  is: 'true'
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x6783cd9b725931014a848fac08c123344ea88036'
  says: 'This account holds the role that reopens the path and replaces the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x6783cd9b725931014a848fac08c123344ea88036'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x6783cd9b725931014a848fac08c123344ea88036'
  min: 23
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: presale-flag
  call: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  fn: '_presaleMintActive()(bool)'
  is: 'false'
  says: 'The presale phase is off at the block'
  for:
  - what
  - evidence-3
  - notes
- id: presale-guard
  source: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  file: 'contracts/Wisdomatic.sol'
  line: 157
  has: 'require(_presaleMintActive, "Presale mint phase is not active");'
  says: 'presaleMint needs the presale phase on'
  for:
  - what
  - evidence-1
  - notes
- id: presale-setter
  source: '0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373'
  file: 'contracts/Wisdomatic.sol'
  line: 313
  has: 'function setPresaleMintActive(bool active) external onlyAdmin {'
  says: 'An admin can turn the presale phase on'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _isVerifiedCoupon recovers with ecrecover (line 406) and compares to stored _couponSigner (line 408), no 1271 selector; setCouponSigner (line 351) replaces it; signer 0xf9bf\u20263899 has no code."
  claims: "e622211aec4d392aae74e9b5b98d2fd8e4c37c5b5730770d3a5fe577d70e3640"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: paused and presale off at the block; admin 0x6783 (EOA, role held) can setPaused/setPresaleMintActive/setCouponSigner; ecrecover vs stored signer, no 1271"
  claims: "e9eda626acacfbaf552f6d5a2615c6df187aba055884148bdf9bb7bdf36f9d89"
related: []
---

## What happens

Wisdomatic's presaleMint is dormant: the contract is paused and the presale phase is off. An admin can reopen both; then mints need the coupon signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. An admin can replace the signer first.

## Evidence

- [presaleMint](https://etherscan.io/address/0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373#code) needs the contract unpaused and the presale on, then checks a coupon signed by the stored signer.
- [setPaused, setPresaleMintActive and setCouponSigner](https://etherscan.io/address/0x7c7cc89eac50d7a6ad9c36b0d098d34b2f6ec373#code) reopen the presale and replace the signer; only an admin can call them.
- It is paused and the presale is off; an admin is [0x6783…8036](https://etherscan.io/address/0x6783cd9b725931014a848fac08c123344ea88036), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (contracts/Wisdomatic.sol, line 402) recovers a signer on line 406 and tests it on line 407 against the signer it keeps in storage (_couponSigner() returns 0xf9bfa3d8055673df8c2827cdb49868c3a58a3899). Neither isValidSignature selector is in the code, so that account is never asked. setCouponSigner (contracts/Wisdomatic.sol, line 351) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _paused is true and _presaleMintActive false; presaleMint needs both (lines 100, 157). One admin read, an account without code that has sent transactions, can call setPaused (line 337) and setPresaleMintActive (line 313); other role holders were not listed.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused contract and closed presale phase and an admin's setPaused and setPresaleMintActive that reopen them; migration notice and rating stand.
