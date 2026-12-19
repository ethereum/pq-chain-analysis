---
id: freakyfools-f752845c-rotate-signer-before-migrating
format: 2
title: 'FreakyFools: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PrivateMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf752845c737897e98a9d0e4bc18bfa846660b94b'
  name: FreakyFools
  code: verified
  code_url: https://etherscan.io/address/0xf752845c737897e98a9d0e4bc18bfa846660b94b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf77ab99c75636feb8aa0af6f95a0d3fbe39d9399'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setCouponSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf752845c737897e98a9d0e4bc18bfa846660b94b'
  file: contracts/FreakyFools.sol
  line: 130
  has: address signerAddress = msgHash.toEthSignedMessageHash().recover(coupon);
  says: _isValidCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf752845c737897e98a9d0e4bc18bfa846660b94b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf752845c737897e98a9d0e4bc18bfa846660b94b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf752845c737897e98a9d0e4bc18bfa846660b94b'
  file: contracts/FreakyFools.sol
  line: 132
  has: return (signerAddress == _couponSigner);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf752845c737897e98a9d0e4bc18bfa846660b94b'
  file: contracts/FreakyFools.sol
  line: 151
  has: function setCouponSigner
  says: setCouponSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0b3b93e3832a440f455db1841108345c6b82ecc4'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xf752845c737897e98a9d0e4bc18bfa846660b94b'
  file: 'FreakyFools.sol'
  line: 93
  has: 'if (publicSale) revert MintIsPublicOnly();'
  says: 'privateMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xf752845c737897e98a9d0e4bc18bfa846660b94b'
  fn: 'publicSale()(bool)'
  is: true
  says: 'publicSale at the block: privateMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xf752845c737897e98a9d0e4bc18bfa846660b94b'
  file: 'FreakyFools.sol'
  lines: [163, 164]
  has: 'function setPublicSale(bool publicSale_) external onlyOwner { publicSale = publicSale_;'
  says: 'the owner can turn it off with setPublicSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xf752845c737897e98a9d0e4bc18bfa846660b94b'
  fn: 'owner()(address)'
  is: '0xf77ab99c75636feb8aa0af6f95a0d3fbe39d9399'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint is shut at the block (publicSale() read; FreakyFools.sol:93); the owner can reopen it with setPublicSale (line 163); recovery against the signer, no 1271 selector."
  claims: "a933268adacd23d8ef52d4fe11468e0b7d53ff58f0ef33bfb501f485c2d48fd5"
related: []
---

## What happens

FreakyFools's privateMint checks the stored signer's ECDSA signature, and at the block privateMint is shut: publicSale is on. The owner can turn it off; then a signer that takes real code breaks privateMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isValidCoupon](https://etherscan.io/address/0xf752845c737897e98a9d0e4bc18bfa846660b94b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCouponSigner and setPublicSale](https://etherscan.io/address/0xf752845c737897e98a9d0e4bc18bfa846660b94b#code) change the signer and reopen privateMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x0b3b…ecc4](https://etherscan.io/address/0x0b3b93e3832a440f455db1841108345c6b82ecc4), an account without code.

## Reviewer notes

### Mechanism

_isValidCoupon (contracts/FreakyFools.sol, line 127) recovers a signer on line 130 and tests it on line 132 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setCouponSigner (contracts/FreakyFools.sol, line 151) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSale() is true at the block, so privateMint reverts (line 93). The owner, an account without code that has sent transactions, can turn it off with setPublicSale (line 163); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
