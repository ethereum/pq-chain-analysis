---
id: ogcats-65e7b6cd-rotate-signer-before-migrating
format: 2
title: 'OGCats: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Minting is paused. If the owner unpauses it, a signer with real code breaks whitelist mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  name: OGCats
  code: verified
  code_url: https://etherscan.io/address/0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67#code
  copies: 1
  upgradeable: 'no'
  admin: '0xceaec97df672fa60d5b38c3120af88716ec5d552'
value:
  usd: 866
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setCouponSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  file: OGCats.sol
  line: 2549
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: buyCatWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  file: OGCats.sol
  line: 2550
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  file: OGCats.sol
  line: 2422
  has: function setCouponSignerAddress
  says: setCouponSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xda3fc1d657fbb1705ebb7ffe6e4fef4e8c4929bd'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  file: 'OGCats.sol'
  line: 2540
  has: 'require(!_mintPaused, "Minting is paused");'
  says: 'buyCatWhitelist, the only signed function, needs minting unpaused'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: paused
  storage: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  slot: '0xf'
  is: '0x000000000000000000f59daf48badf88be32172c1d171ad6621c93d154000001'
  says: 'The lowest byte of the slot, the mint pause flag, is 1: minting is paused at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pause-layout
  source: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  file: 'OGCats.sol'
  lines:
  - 2391
  - 2395
  has: 'bool private _mintPaused = false;'
  says: 'The pause flag is the first of three flags packed before the CatGems address'
  for:
  - notes
- id: pause-setter
  source: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  file: 'OGCats.sol'
  lines:
  - 2434
  - 2435
  has: 'function setMintPaused(bool newValue) external onlyOwner { _mintPaused = newValue;'
  says: 'The owner can unpause minting'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67'
  fn: 'owner()(address)'
  is: '0xceaec97df672fa60d5b38c3120af88716ec5d552'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0xceaec97df672fa60d5b38c3120af88716ec5d552'
  is: 'empty'
  says: 'The owner is an account without code'
  for:
  - what
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xceaec97df672fa60d5b38c3120af88716ec5d552'
  min: 1
  says: 'The owner has sent transactions'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyCatWhitelist ecrecovers vs _couponSignerAddress (OGCats.sol:2549-2551), _mintPaused=1 at block, owner EOA can setMintPaused/setCouponSignerAddress"
  claims: "0a9d3cb2f70859d4a7ae3ae40c32b22adc753014c1bc441d9caba1ca68ac03c8"
related: []
---

## What happens

OGCats' whitelist mint, its only signed function, is shut: minting is paused. The owner can unpause it; then whitelist mints need the stored coupon signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [buyCatWhitelist](https://etherscan.io/address/0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67#code) needs minting unpaused and recovers the coupon with ecrecover against the stored signer.
- [setCouponSignerAddress and setMintPaused](https://etherscan.io/address/0x65e7b6cd46de7b0a83bbf8af745ba9eef9e66d67#code) replace the signer and unpause minting; only the owner can call them.
- Minting is paused; the owner is [0xceae…d552](https://etherscan.io/address/0xceaec97df672fa60d5b38c3120af88716ec5d552), an account without code.

## Reviewer notes

### Mechanism

buyCatWhitelist (OGCats.sol, line 2539) recovers a signer on line 2549 and tests it on line 2550 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setCouponSignerAddress (OGCats.sol, line 2422) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the mint pause flag (lowest byte of slot 15, packed before the CatGems address) is 1 and buyCatWhitelist needs it clear (line 2540). The owner, an account without code that has sent transactions, can unpause with setMintPaused (line 2434); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused mint and the owner's setMintPaused that reopens it; migration notice and rating stand.
