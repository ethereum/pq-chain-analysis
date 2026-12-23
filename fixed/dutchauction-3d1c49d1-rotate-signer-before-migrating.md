---
id: dutchauction-3d1c49d1-rotate-signer-before-migrating
format: 2
title: 'DutchAuction: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The only auction has ended. The owner can create another auction and change the signer."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  name: DutchAuction
  code: verified
  code_url: https://etherscan.io/address/0x3d1c49d14f2338159cce546c15edbce1e607212f#code
  copies: 1
  admin: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSecret before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  file: contracts/DutchAuction.sol
  line: 413
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  file: contracts/DutchAuction.sol
  line: 415
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  file: contracts/DutchAuction.sol
  line: 381
  has: function setSecret
  says: setSecret changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  fn: secret()(address)
  is: '0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f'
  says: The signer it keeps in storage is 0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  file: contracts/DutchAuction.sol
  line: 186
  has: require(auction.isAuction
  says: 'Verified guard or reopening control: require(auction.isAuction'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  file: contracts/DutchAuction.sol
  line: 107
  has: external onlyOwner
  says: 'Verified guard or reopening control: external onlyOwner'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  file: contracts/DutchAuction.sol
  line: 117
  has: auctionIds++
  says: 'Verified guard or reopening control: auctionIds++'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  source: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  file: contracts/DutchAuction.sol
  line: 119
  has: auctions[auctionIds] = Auction
  says: 'Verified guard or reopening control: auctions[auctionIds] = Auction'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  fn: auctionIds()(uint256)
  is: 1
  says: auctionIds at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  fn: auctions(uint256)(uint256,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - 1
  is:
  - 1682528219
  - 3
  - 3000000000000000000
  - 2000000000000000000
  - 2000000000000000000
  - 100000000000000000
  - 7
  - 1
  - false
  says: Auction 1 has seven tickets left but is inactive
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-7
  call: '0x3d1c49d14f2338159cce546c15edbce1e607212f'
  fn: owner()(address)
  is: '0x8426cc3b81cf17e0a1cc54b8d849dd780baac5e3'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verifyHashSignature recovers with ecrecover (line 413), accepts only stored secret (line 415); no 1271 selector; owner-only setSecret rotates it; secret 0xc803\u2026 has no code"
  claims: "b2f153f069d76cf2bf5cd8072dfbe8e3ff03d28973880ed3ca02582b1d608097"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The only auction has ended. The owner can create another auction and change the signer."
  claims: "2dd56deac535ce7a6c0fb86bc8142226f151fae953abe2e016e49da4c8af756d"
related: []
---

## What happens

DutchAuction refuses signed bids. Its only auction has ended, even though seven tickets remain. The owner can create a new auction. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [Bidding](https://etherscan.io/address/0x3d1c49d14f2338159cce546c15edbce1e607212f#code) requires an active auction as well as a signature.
- [setSecret](https://etherscan.io/address/0x3d1c49d14f2338159cce546c15edbce1e607212f#code) changes the signer; only the owner can call it.
- The signer at the block is [0xc803…610f](https://etherscan.io/address/0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f), an account without code.

## Reviewer notes

### Mechanism

_verifyHashSignature (contracts/DutchAuction.sol, line 385) recovers a signer on line 413 and tests it on line 415 against the signer it keeps in storage (secret() returns 0xc8033181079b4a920cf5a3fd1a9f15fccc8c610f). Neither isValidSignature selector is in the code, so that account is never asked. setSecret (contracts/DutchAuction.sol, line 381) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Auction IDs start at one; the sole entry has isAuction set to false.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
