---
id: rappearsnft-5975083c-rotate-signer-before-migrating
format: 2
title: RapPearsNft whitelist mint owner key must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop only if the owner's account takes real code; the owner can hand ownership over
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  name: RapPearsNft
  code: verified
  code_url: https://etherscan.io/address/0x5975083cdf301cf999e0e64e95166144495ae14f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to a fresh key before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  file: contracts/NFTVault.sol
  line: 9
  has: contract RapPearsNft is ERC721, Owner {
  says: the contract is named RapPearsNft
  for:
  - name
  - what
- id: fn
  source: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  file: contracts/NFTVault.sol
  line: 292
  has: function whitelistMint(
  says: the function is whitelistMint
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  file: contracts/NFTVault.sol
  lines:
  - 311
  - 320
  has: require(owner == signer, "Access denied");
  says: the ecrecover result must equal owner
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  file: contracts/utils/owner.sol
  line: 41
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: ownership can be handed over by the owner
  for:
  - action
  - justification
- id: guard
  source: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  file: contracts/utils/owner.sol
  lines:
  - 21
  - 24
  has: require (msg.sender == owner, "NOT_OWNER");
  says: onlyOwner requires the caller to be owner
  for:
  - action
  - justification
- id: owner
  call: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  fn: owner()(address)
  is: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  says: owner reads this address
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: ownernonce
  nonce: '0xb75a08e82a1bf0fcceb89bbdaf9aae00be8ca29a'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: cur
  call: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  fn: currentId()(uint256)
  is: '1478'
  says: currentId reads 1478
  for:
  - what
- id: cap
  call: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  fn: totalSupply()(uint256)
  is: '3000'
  says: totalSupply reads 3000
  for:
  - what
- id: capget
  source: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  file: contracts/NFTVault.sol
  lines:
  - 404
  - 406
  has: return supplyCap;
  says: totalSupply returns the supply cap
  for:
  - what
- id: capsrc
  source: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  file: contracts/NFTVault.sol
  lines:
  - 203
  - 206
  has: require(currentId <= supplyCap);
  says: each mint requires currentId not above the cap
  for:
  - what
- id: guards
  source: '0x5975083cdf301cf999e0e64e95166144495ae14f'
  file: contracts/NFTVault.sol
  lines:
  - 300
  - 304
  has: Already claimed!
  says: whitelistMint also requires the value paid and an unclaimed nonce for the sender
  for:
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
- who: r-0x5975083c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording: card does not say the mint path is currently open (1478 of 3000), optional (the card was
    edited after this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: whitelistMint requires an ECDSA signature that recovers to the owner, and
    transferOwnership is owner-only; the refuter agreed; a reviewer rejected the first card (the mint''s supply
    guard unread) and the author added the reads of currentId and the supply cap and states only those values, so
    no new refuter was run.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint requires owner == ecrecover signer (NFTVault.sol:311-320); transferOwnership is onlyOwner; owner has no code; currentId 1478 of cap 3000 read."
  claims: "a56d1116ed10b0ea0d6f43c150777b599fb9b72ea3a2a64878750c8aadfd7c51"
related: []
---

## What happens

RapPearsNft's whitelistMint accepts a mint when an ECDSA signature recovers to the owner address. The owner holds no code and has sent transactions. If it takes real code, its signature stops being recovered. currentId reads 1478; the supply cap reads 3000.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x5975083cdf301cf999e0e64e95166144495ae14f#code) requires the recovered signer to equal owner.

## Reviewer notes

### Mechanism

ecdsa shows the recovery compared with owner; transfer and guard show the owner-only handover; owner, ownercode and ownernonce read the owner account. cur, cap, capget and capsrc read the mint counter against the cap; guards shows the other requires of whitelistMint.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
