---
id: hinatamarketv2-3c3c307c-entry-by-own-signature-only
format: 2
title: Signed listings and bids stop filling for traders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the other trader sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c3c307cd048fbfcdbfb1b12a6bababc59544e2b'
  name: HinataMarketV2
  code: verified
  code_url: https://etherscan.io/address/0x0306dce65dd684fc92f33419f4f2892cfb4abc1c#code
  proxy_of: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers and bidders that once their account has real code, they cannot list or bid here; an EIP-7702
  delegation still works.
evidence_level: source
checks:
- id: listing-sig
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: contracts/core/HinataMarketV2.sol
  line: 359
  has: _hashTypedDataV4(structHash).recover(signature) == listing.seller,
  says: a listing counts only if its signature recovers to the seller named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offer-sig
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: contracts/core/HinataMarketV2.sol
  line: 206
  has: _hashTypedDataV4(structHash).recover(signature) == offer.bidder,
  says: an offer counts only if its signature recovers to the bidder named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bid-sig
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: contracts/core/HinataMarketV2.sol
  line: 260
  has: _hashTypedDataV4(structHash).recover(signatureForBid) == bidding.bidder,
  says: an auction bid counts only if its signature recovers to the bidder
  for:
  - action
  - what
- id: purchase-check
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: contracts/core/HinataMarketV2.sol
  line: 164
  has: _checkListingSignature(listing, signature);
  says: purchaseListing checks the seller's signature before any transfer
  for:
  - what
- id: not-seller
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: contracts/core/HinataMarketV2.sol
  line: 149
  has: 'require(listing.seller != msg.sender, "MarketV2: IS_SELLER");'
  says: the seller cannot fill its own listing
  for:
  - what
- id: not-bidder
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: contracts/core/HinataMarketV2.sol
  line: 189
  has: 'require(offer.bidder != msg.sender, "MarketV2: IS_BIDDER");'
  says: the bidder cannot accept its own offer
  for:
  - what
- id: ecrecover
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls the ecrecover precompile with all gas
  for:
  - what
- id: nft-move
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: contracts/core/HinataMarketV2.sol
  line: 383
  has: IERC721Upgradeable(collections[i]).safeTransferFrom(from, to, tokenIds[i]);
  says: NFTs move straight from the seller's account to the buyer
  for:
  - evidence-2
  - justification
- id: pay
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: contracts/core/HinataMarketV2.sol
  line: 423
  has: IERC20Upgradeable(payToken).safeTransferFrom(buyer, seller, price - royalty - fee);
  says: the payment moves straight from the buyer's account to the seller
  for:
  - evidence-2
  - justification
- id: use-nonce
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: contracts/core/HinataMarketV2.sol
  lines:
  - 284
  - 287
  has: function useNonce(uint256 nonce) external {
  says: any account can cancel its own nonce by a direct call
  for:
  - notes
- id: no-1271
  selector: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the market's code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: no-1271-magic
  bytecode: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the market's code
  for:
  - notes
- id: impl
  storage: '0x3c3c307cd048fbfcdbfb1b12a6bababc59544e2b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  says: the proxy runs the HinataMarketV2 implementation at the block
  for:
  - evidence-2
- id: factory
  call: '0x3c3c307cd048fbfcdbfb1b12a6bababc59544e2b'
  fn: factory()(address)
  is: '0x41a508e15f391b2aa3129c9fe054f9a48226ac4f'
  says: 'the proxy is initialized: its collection factory is set'
  for:
  - notes
- id: limit
  call: '0x3c3c307cd048fbfcdbfb1b12a6bababc59544e2b'
  fn: limitCount()(uint256)
  is: '10'
  says: a listing may hold up to 10 collections at the block
  for:
  - notes
- id: upgrade
  source: '0x0306dce65dd684fc92f33419f4f2892cfb4abc1c'
  file: contracts/core/HinataMarketV2.sol
  line: 142
  has: function _authorizeUpgrade(address) internal override onlyAdmin {}
  says: an account with the default admin role can upgrade the market
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3c3c307c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: ''can no longer trade here'' is false: a seller with code can still sell by acceptOffer
    and a bidder with code can still buy by purchaseListing; the title should say their own signed listings, offers
    and bids can no longer be filled (the card was edited after this answer)'
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HinataMarketV2 proxy, live (WETH accepted): listings, offers and bids fill only on the named seller''s
    or bidder''s EIP-712 ECDSA signature, never on that party''s own call (lines 149, 189). Title corrected after
    the refuter to signed listings and bids. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch,
    by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party sends the checking call,
    which the card''s check names; until the owner rules, such rows do not move to fixed/. Corrected by the reader
    after the refuter: unfixed added and What happens rewritten to say who sends.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: listings, offers and bids fill only when ecrecover returns the named seller or bidder; no 1271; impl slot and checks ok; title fixed to sign; sender gate checked: PQ-21, unfixed no-vouch per lead ruli"
  claims: "b2dbd43f1570e7fa1b0bbdaceace2973416df71f29893a864f569017bdd8099a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the other trader sends the call and loses the trade when the signer's signature fails, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The other trader sends the call and loses the trade if the signer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "1a1fd41b25ec6d0a4e22d4c7b48aa054224e80fd649edc25b46bc30f7e43f28c"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: listing-sig, nft-move and pay show the other trader sends and loses the trade when the signer's signature fails, so it calls that wallet first: covered"
  claims: "1a1fd41b25ec6d0a4e22d4c7b48aa054224e80fd649edc25b46bc30f7e43f28c"
related: []
---

## What happens

This NFT market fills a listing or an offer only when ecrecover returns the seller or bidder it names, never on that party's own call. The other trader sends the call and loses the trade if that signature fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [purchaseListing and acceptOffer](https://etherscan.io/address/0x0306dce65dd684fc92f33419f4f2892cfb4abc1c#code) require the recovered signer to be the seller or bidder; there is no ERC-1271 path.
- [The market](https://etherscan.io/address/0x3c3c307cd048fbfcdbfb1b12a6bababc59544e2b#code) moves NFTs and payment straight between the two parties' accounts.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy for HinataMarketV2, initialized (factory set, limitCount 10, marketFee 0 at the block). purchaseListing (lines 144-183) rejects a sender that is the seller (line 149), then _checkListingSignature (lines 339-363) requires the EIP-712 listing hash to recover, through OpenZeppelin ECDSA (ecrecover, line 169), to listing.seller (line 359). acceptOffer (lines 185-229) rejects a sender that is the bidder (line 189) and requires the offer to recover to offer.bidder (line 206). completeAuction (lines 231-282), sent by the seller, checks the seller's listing signature and the bidder's bid signature (line 260). Each then moves the NFTs from the seller's wallet with safeTransferFrom (line 383) and the payment from the buyer with transferFrom (line 423); the contract escrows nothing. There is no isValidSignature and no function that places a listing or offer by direct call. useNonce (lines 284-287) lets any account cancel its own nonce by a direct call. Upgrades go through UUPS _authorizeUpgrade, restricted to DEFAULT_ADMIN_ROLE (line 142). The other trader sends the call and loses the trade when the signer's signature fails, so it can call the signer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector and no 0x1626ba7e magic value.
- Ruled out: a direct way to list or bid: the only order functions are purchaseListing, acceptOffer and completeAuction, and each checks the signer's signature (lines 164, 206, 248, 260).
- Ruled out: a signature others relied on and checked later: in completeAuction the seller relies on a bidder's signature, but nothing is escrowed and the bidder can already cancel by a direct useNonce (lines 284-287), so migrating adds nothing.
- Ruled out: a fixed gas amount: recovery goes through OpenZeppelin ECDSA, which calls ecrecover with all gas (line 169).
- Ruled out: an unused implementation: this is the proxy, and it is initialized (factory() is set at the block).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
