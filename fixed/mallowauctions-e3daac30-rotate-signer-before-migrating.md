---
id: mallowauctions-e3daac30-rotate-signer-before-migrating
format: 2
title: 'MallowAuctions: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No auction is open at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3daac306b4e557eafc2c698426368984b1b75c5'
  name: MallowAuctions
  code: verified
  code_url: https://etherscan.io/address/0xe3daac306b4e557eafc2c698426368984b1b75c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x941942e6ac3799944d67b86306401f4e8c863f81'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe3daac306b4e557eafc2c698426368984b1b75c5'
  file: MallowAuctions.sol
  line: 63
  has: require(ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(msg.sender, _tokenIds, _auctionI
  says: enterAuction recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe3daac306b4e557eafc2c698426368984b1b75c5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe3daac306b4e557eafc2c698426368984b1b75c5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe3daac306b4e557eafc2c698426368984b1b75c5'
  file: MallowAuctions.sol
  line: 344
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xe3daac306b4e557eafc2c698426368984b1b75c5'
  file: 'MallowAuctions.sol'
  line: 64
  has: 'require(getAuctionState(_auctionId) == State.OPEN, "Auction not open");'
  says: 'enterAuction reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe3daac306b4e557eafc2c698426368984b1b75c5'
  data: '0xa4218779'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'getAuctionsOpened() returns no auction: enterAuction is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xe3daac306b4e557eafc2c698426368984b1b75c5'
  file: 'MallowAuctions.sol'
  lines: [74, 75]
  has: 'function createDutch ('
  says: 'the owner can create an auction with createDutch'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xe3daac306b4e557eafc2c698426368984b1b75c5'
  fn: 'owner()(address)'
  is: '0x941942e6ac3799944d67b86306401f4e8c863f81'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: shut-owner-approved
  call: '0xe3daac306b4e557eafc2c698426368984b1b75c5'
  fn: 'isApprovedAddress(address)(bool)'
  args: ['0x941942e6ac3799944d67b86306401f4e8c863f81']
  is: true
  says: 'the owner is an approved address'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: enterAuction (MallowAuctions.sol:63) checks ECDSA.recover against the stored signer, no 1271 selector; updateSigner (line 344) is onlyOwner and the owner is a live EOA (nonce 98)."
  claims: "528cadd16c0a9e74b0d9ac824503646873cc4757423aba8242b0ec024ff9d7ba"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: enterAuction is shut at the block (totalAuctions() read; MallowAuctions.sol:64); the owner can reopen it with createDutch (line 74); recovery against the signer, no 1271 selector."
  claims: "ec36db638697eb75f2735abb26a0198f0c821f928fc8439ceaa047935d51d5eb"
related: []
---

## What happens

MallowAuctions's enterAuction checks the stored signer's ECDSA signature and is shut at the block: none of its 9 auctions is open or upcoming. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [enterAuction](https://etherscan.io/address/0xe3daac306b4e557eafc2c698426368984b1b75c5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSigner](https://etherscan.io/address/0xe3daac306b4e557eafc2c698426368984b1b75c5#code) changes the signer; only the owner can call it.
- At the block none of its 9 auctions is open or upcoming; the owner can create an auction with [createDutch](https://etherscan.io/address/0xe3daac306b4e557eafc2c698426368984b1b75c5#code).

## Reviewer notes

### Mechanism

enterAuction (MallowAuctions.sol, line 61) recovers a signer on line 63 and tests it on line 63 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (MallowAuctions.sol, line 344) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: none of the 9 auctions is open or upcoming (getAuctionsOpened() and getAuctionsUpcoming() are empty), so enterAuction reverts at line 62 or 64. The owner, an account without code that has sent transactions and an approved address, can create one with createDutch (line 74); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
