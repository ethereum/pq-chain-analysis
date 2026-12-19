---
id: earthmetamarketplace-e15c4cba-entry-by-own-signature-only
format: 2
title: EarthMeta marketplace users whose accounts take real code cannot list or bid
status: confirmed
severity: INFORMATIONAL
justification: Listings and offers exist only as the maker's ECDSA signature; a maker with real code can no longer
  place one.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  name: EarthmetaMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e#code
  proxy_of: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 921
  basis: held
activity: {}
impact: liveness
action: Add a direct or ERC-1271 way to place listings and offers before makers move their accounts to real code.
evidence_level: source
checks:
- id: recover
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  line: 562
  has: if (ECDSA.recover(_hashTypedDataV4(h), sig) != maker) revert BadSignature();
  says: an order counts only if ECDSA recovers its maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fill
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  lines:
  - 145
  - 146
  has: bytes32 h = _verifyListing(order, sig);
  says: a buyer fills a signed listing by a direct call
  for:
  - action
  - justification
  - what
- id: accept
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  lines:
  - 218
  - 219
  has: bytes32 h = _verifyOffer(order, sig);
  says: a token owner accepts a signed offer by a direct call
  for:
  - action
  - justification
  - what
- id: offertaker
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  line: 548
  has: _checkOrder(order.taker, order.start, order.expiry, order.nonce, h, sig);
  says: an offer must be signed by its bidder
  for:
  - what
- id: cancel
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  line: 373
  has: if (order.maker != msg.sender) revert NotAuthorized();
  says: a maker cancels a listing by a direct call
  for:
  - what
- id: withdraw
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: project/contracts/marketplace/EarthmetaMarketplace.sol
  lines:
  - 353
  - 358
  has: emt.safeTransfer(msg.sender, amount);
  says: credits are withdrawn by the account itself, without a signature
  for:
  - what
- id: lib
  source: '0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e'
  file: npm/@openzeppelin/contracts@5.6.1/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the precompile with all gas
  for:
  - what
- id: paused
  call: '0xe15c4cba3374c90c9df13f34cfac960f4568f681'
  fn: paused()(bool)
  is: 'false'
  says: the marketplace is not paused at the block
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
- who: r-e15c4cba-entr, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: fill, fillWithEmt and fillFor call _verifyListing and acceptOffer calls _verifyOffer; both reach
    _checkOrder (lines 551-563), which requires ECDSA.recover(_hashTypedDataV4(h), sig) == maker (the listing''s
    maker or the offer''s taker). OpenZeppelin ECDSA calls ecrecover with all gas. No function places a listing
    or an offer by a direct call. The contract is not paused at the block. INFORMATIONAL PQ-21 (was LOW), as the
    author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Orders count only when ECDSA.recover equals the maker (line 562), and no function places a listing or offer by a direct call; a maker with real code can no longer place one, which is a PQ-21 migration notice rated INFORMATIONAL with liveness impact. Every claim is backed by a check that passed on the node."
  claims: "729a91affcf27a54b9728805bc4e50c18a4f4e3ef3182354bc045e5560b981a3"
related: []
---

## What happens

EarthMeta's marketplace trades NFTs only on listings and offers their makers sign with ECDSA. A maker whose account takes real code can no longer list or bid; an EIP-7702 delegation keeps working. Buying a listing, accepting an offer, cancelling and withdrawing credits stay direct calls.

## Evidence

- [_checkOrder](https://etherscan.io/address/0x74149f6d0dbdbe356fd8035a83dbc0ab7c4c1a8e#code) requires ECDSA.recover of the order's digest to equal its maker, with no ERC-1271 path.

## Reviewer notes

### Mechanism

fill, fillWithEmt and fillFor call _verifyListing and acceptOffer calls _verifyOffer; both reach _checkOrder (lines 551-563), which requires ECDSA.recover(_hashTypedDataV4(h), sig) == maker (the listing's maker or the offer's taker). OpenZeppelin ECDSA calls ecrecover with all gas. No function places a listing or an offer by a direct call. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _checkOrder uses ECDSA.recover only (line 562)
- Ruled out: a fixed gas amount: the library calls ecrecover forwarding all gas (ECDSA.sol line 190)
- Ruled out: a pause: paused() is false at the block

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
