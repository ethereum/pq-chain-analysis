---
id: kultgang-b3887fb0-rotate-signer-before-migrating
format: 2
title: 'KultGang: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "All 106 tokens are minted. If the owner raises the size, an owner key with real code breaks the list sales."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  name: KultGang
  code: verified
  code_url: https://etherscan.io/address/0xb3887fb09d183038b0ea0b3cf364bd4e3c647687#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad500eb0538264e5f2d375f585eac80f47bb3487'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  file: contracts/NFT.sol
  line: 64
  has: ECDSA.recover(messageHash, signature) == owner(),
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  fn: owner()(address)
  is: '0xad500eb0538264e5f2d375f585eac80f47bb3487'
  says: Its owner is 0xad500eb0538264e5f2d375f585eac80f47bb3487 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xad500eb0538264e5f2d375f585eac80f47bb3487'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: size-cap
  source: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  file: contracts/NFT.sol
  line: 119
  has: mintAmount = collectionSize - totalSupply();
  says: A list mint is cut to what is left of the collection size
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: zero-mint
  source: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  file: contracts/NFT.sol
  line: 105
  has: "require(mintAmount > 0, 'Mint: Can not mint 0 fren.');"
  says: A mint of nothing reverts
  for:
  - what
  - evidence-1
  - notes
- id: private-recover
  source: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  file: contracts/NFT.sol
  line: 83
  has: ECDSA.recover(messageHash, signature) == owner(),
  says: privateMint also recovers the owner's signature, and also mints through listMint
  for:
  - what
  - notes
- id: supply
  call: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  fn: totalSupply()(uint256)
  is: '106'
  says: 106 tokens exist at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: size
  call: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  fn: getCollectionSize()(uint256)
  is: '106'
  says: The collection size is 106 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: size-setter
  source: '0xb3887fb09d183038b0ea0b3cf364bd4e3c647687'
  file: contracts/NFT.sol
  line: 180
  has: function setCollectionSize(uint256 size) external onlyOwner {
  says: The owner can raise the collection size
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0xad500eb0538264e5f2d375f585eac80f47bb3487'
  min: 1
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint and privateMint (NFT.sol:64,83) recover the owner; supply 106 equals the collection size 106, so mintAmount 0 reverts; setCollectionSize is onlyOwner"
  claims: "a3a07d5f73e18cbdf3a1bf5e1df0f94341083482171c8d74be6a4e4593ec685b"
related: []
---

## What happens

KultGang's list sales, whitelistMint and privateMint, are dormant: all 106 tokens are minted. The owner can raise the collection size; then each mint needs the owner's ECDSA signature, and fails if that account takes real code. EIP-7702 delegations still work. The owner can be replaced first.

## Evidence

- [whitelistMint and privateMint](https://etherscan.io/address/0xb3887fb09d183038b0ea0b3cf364bd4e3c647687#code) check the owner's ECDSA signature, then mint only what is left of the collection size.
- [setCollectionSize and transferOwnership](https://etherscan.io/address/0xb3887fb09d183038b0ea0b3cf364bd4e3c647687#code) raise the size and replace the signer; only the owner can call them.
- 106 of 106 tokens exist; the owner and signer is [0xad50…3487](https://etherscan.io/address/0xad500eb0538264e5f2d375f585eac80f47bb3487), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/NFT.sol, line 57) recovers a signer on line 64 and tests it on line 64 against its owner (owner() returns 0xad500eb0538264e5f2d375f585eac80f47bb3487). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply and the collection size are both 106, so getMintAmount (line 119) cuts every list mint to 0 and listMint (line 105) reverts. The owner, an account without code that has sent transactions, can raise the size with setCollectionSize (line 180); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sold-out collection (106 of 106) and the owner's setCollectionSize that reopens it; migration notice and rating stand.
