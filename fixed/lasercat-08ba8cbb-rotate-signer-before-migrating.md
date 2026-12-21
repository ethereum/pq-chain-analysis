---
id: lasercat-08ba8cbb-rotate-signer-before-migrating
format: 2
title: 'LaserCat: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The auction supply is used up at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74'
  name: LaserCat
  code: verified
  code_url: https://etherscan.io/address/0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe5f61908c90530f596a56b501df6c42c33436c3f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 68
impact: liveness
action: Replace the signer with setSinger before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74'
  file: contracts/LaserCat.sol
  line: 180
  has: .recover(signature) == singer;
  says: _auctionVerify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74'
  file: contracts/LaserCat.sol
  line: 229
  has: function setSinger
  says: setSinger changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xdb4d0270d108eea8fd55b2ab800f71ca4fb896b3'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74'
  file: 'LaserCat.sol'
  lines: [109, 110]
  has: 'require( totalSupply() + 1 <= AuctionEpochSupply,'
  says: 'auctionMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74'
  fn: 'AuctionEpochSupply()(uint256)'
  is: 500
  says: 'AuctionEpochSupply at the block: auctionMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74'
  file: 'LaserCat.sol'
  lines: [233, 240]
  has: 'function setAuctionConfig('
  says: 'the owner can configure a new epoch with setAuctionConfig'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74'
  fn: 'owner()(address)'
  is: '0xe5f61908c90530f596a56b501df6c42c33436c3f'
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
  note: "tools/verify_card.py, another model, from --prepare: auctionMint is shut at the block (AuctionEpochSupply() read; LaserCat.sol:109); the owner can reopen it with setAuctionConfig (line 233); recovery against the signer, no 1271 selector."
  claims: "9718e0d798973d29d9c9057ca1c01494058ce603865fbd220bc77e4d28991134"
related: []
---

## What happens

LaserCat's auctionMint checks the stored signer's ECDSA signature, and at the block auctionMint is shut: the auction epoch supply is used up. The owner can configure a new epoch; then a signer that takes real code breaks auctionMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_auctionVerify](https://etherscan.io/address/0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSinger and setAuctionConfig](https://etherscan.io/address/0x08ba8cbbefa64aaf9df25e57fe3f15ecc277af74#code) change the signer and reopen auctionMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xdb4d…96b3](https://etherscan.io/address/0xdb4d0270d108eea8fd55b2ab800f71ca4fb896b3), an account without code.

## Reviewer notes

### Mechanism

_auctionVerify (contracts/LaserCat.sol, line 172) recovers a signer on line 180 and tests it on line 180 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSinger (contracts/LaserCat.sol, line 229) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() is 520, above AuctionEpochSupply() of 500, so auctionMint reverts at line 109. The owner, an account without code that has sent transactions, can configure a new epoch with setAuctionConfig (line 233, which sets AuctionEpochSupply at line 262); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
