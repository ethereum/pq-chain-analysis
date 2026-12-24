---
id: pichimarketplace-fe8e4a6d-entry-by-own-signature-only
format: 2
title: Signed listings and offers stop working for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer or seller loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe8e4a6dbab35359c70781aa6279c0082ecef4f7'
  name: PichiMarketplace
  project: pichi-finance
  code: verified
  code_url: https://etherscan.io/address/0xf366d4c422b226a496feeb5a93e39fe08597ef12#code
  proxy_of: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  copies: 1
  upgradeable: 'yes'
  admin: '0x824dc12d117d473c5373397034e75ad6aece8cd0'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell traders that a signed listing or offer from an account with real code fills only if the filler's call
  runs that wallet first.
evidence_level: source
checks:
- id: listing-sig
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/libraries/SignatureAuthentication.sol
  line: 9
  has: return _verifySignature(listing.seller, domainSeparator, listingHash, listing.v, listing.r, listing.s);
  says: a listing counts only if its signature recovers to the seller named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offer-sig
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/libraries/SignatureAuthentication.sol
  line: 14
  has: return _verifySignature(offer.buyer, domainSeparator, offerHash, offer.v, offer.r, offer.s);
  says: an offer counts only if its signature recovers to the buyer named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/libraries/SignatureAuthentication.sol
  line: 56
  has: return ecrecover(digest, v, r, s) == signer;
  says: the signature is checked by ecrecover alone, with all gas
  for:
  - action
  - evidence-1
  - what
- id: not-seller
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/marketplace/PichiMarketplace.sol
  line: 113
  has: if (msg.sender == listing.seller) revert OrderCreatorCannotExecute();
  says: the seller cannot fill its own listing
  for:
  - what
- id: not-buyer
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/marketplace/PichiMarketplace.sol
  line: 143
  has: if (msg.sender == offer.buyer) revert OrderCreatorCannotExecute();
  says: the buyer cannot accept its own offer
  for:
  - what
- id: buyer-sends
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/marketplace/PichiMarketplace.sol
  line: 121
  has: _transferWalletForPayment(listing.order, listing.seller, msg.sender, true);
  says: the buyer of a listing is whoever calls executeListing; its own signature is not checked
  for:
  - what
  - justification

- id: seller-sends
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/marketplace/PichiMarketplace.sol
  line: 149
  has: _transferWalletForPayment(offer.order, msg.sender, offer.buyer, false);
  says: the seller who accepts an offer is whoever calls acceptOffer; its own signature is not checked
  for:
  - what
  - justification

- id: nft-move
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/marketplace/PichiMarketplace.sol
  line: 293
  has: IERC721(order.collection).safeTransferFrom(seller, buyer, order.tokenId);
  says: the NFT moves straight from the seller's account to the buyer
  for:
  - evidence-2
  - justification
  - whose
- id: pay
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/marketplace/PichiMarketplace.sol
  line: 290
  has: IERC20(order.currency).safeTransferFrom(buyer, seller, order.amount - marketplaceFeeAmount);
  says: the payment moves straight from the buyer's account to the seller
  for:
  - evidence-2
  - justification
  - whose
- id: cancel
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/marketplace/PichiMarketplace.sol
  lines:
  - 87
  - 105
  has: function cancelAllOrdersForCaller(uint256 minNonce) external override {
  says: any account can cancel its own orders by a direct call
  for:
  - notes
- id: no-1271
  selector: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the marketplace's code never asks a signer through ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: no-1271-magic
  bytecode: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value does not appear in the marketplace's code
  for:
  - notes
- id: impl
  storage: '0xfe8e4a6dbab35359c70781aa6279c0082ecef4f7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  says: the proxy runs the PichiMarketplace implementation at the block
  for:
  - evidence-2
- id: version
  call: '0xfe8e4a6dbab35359c70781aa6279c0082ecef4f7'
  fn: version()(uint8)
  is: '1'
  says: 'the proxy is initialized: version is 1'
  for:
  - notes
- id: owner
  call: '0xfe8e4a6dbab35359c70781aa6279c0082ecef4f7'
  fn: owner()(address)
  is: '0xc5a8d644288bd23d6cc8bbb82c65836cb858998d'
  says: the marketplace has a live owner that sets currencies, collections and fees
  for:
  - notes
- id: owner-eoa
  code: '0xc5a8d644288bd23d6cc8bbb82c65836cb858998d'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: collection
  call: '0xfe8e4a6dbab35359c70781aa6279c0082ecef4f7'
  fn: listAcceptedCollections(uint256)(address)
  args:
  - '0'
  is: '0xd022977a22f9a681df8f3c51ed9ad144bdc5bb38'
  says: one collection is accepted for trading at the block
  for:
  - notes
- id: team
  source: '0xf366d4c422b226a496feeb5a93e39fe08597ef12'
  file: src/marketplace/PichiMarketplace.sol
  line: 14
  has: NFT Marketplace for trading of ERC-6551 Accounts from Pichi Finance
  says: the verified source names Pichi Finance as its team
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe8e4a6d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: no-vouch is wrong; the check runs in an ordinary call that the counterparty''s transaction
    can precede with a call to the signer''s wallet, so the signer''s vouch can be in place; the card is covered
    by the amended text and belongs in fixed/ without unfixed; pattern: PQ-21 is Fixed by vouch and the card''s
    own sentences show the loser is the signer (whose wallet can vouch) or the sending counterparty (who can call
    it first); nothing is locked; what-2: ''cannot vouch in the other trader''s cal (the card was edited after this
    answer)'
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pichi marketplace proxy (initialized, payment tokens set): a listing or offer fills only when ecrecover
    of the EIP-712 order (chain id, nonce, expiry) returns the seller or buyer named in it, never on that party''s
    own call; the trader can still buy or accept directly. PQ-21, INFORMATIONAL, liveness; the lead''s 2026-12-21
    15:00 interim on #209 keeps it in findings/ with unfixed: no-vouch, since the signer loses and another party
    sends the checking call, which the card''s check names. The refuter argued the vouch covers it; the ruling answers
    that. Corrected after the refuter: what-2 and action now say a signed listing or offer from an account with
    real code fills only if the filler''s call runs that wallet first, instead of saying it cannot vouch.'
- who: "reader-189"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: proxy runs PichiMarketplace; listing/offer need ecrecover == the named trader and the counterparty sends; no 1271; checks ok: PQ-21 no-vouch"
  claims: "63c223e0f93c717a06a4fa94ca2630c2c2e1b990bb85bfc887c8599a0d42a96d"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer or seller sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the buyer or seller loses by the call, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "ce1f7d22f2fe3176133f049f16c11bebfa6e09dc8c2dc03b43ca5347e598d094"

related: []
---

## What happens

Pichi's NFT market fills a listing or offer only when ecrecover returns the seller or buyer named in it, never on that party's own call. The buyer or seller who sends the trade loses it if the signature fails, so it can call the signer's wallet first.

## Evidence

- [executeListing and acceptOffer](https://etherscan.io/address/0xf366d4c422b226a496feeb5a93e39fe08597ef12#code) require the recovered signer to be the seller or buyer; there is no ERC-1271 path.
- [The marketplace](https://etherscan.io/address/0xfe8e4a6dbab35359c70781aa6279c0082ecef4f7#code) moves the NFT and the payment straight between the two traders' accounts.

## Reviewer notes

### Mechanism

The address is a TransparentUpgradeableProxy for PichiMarketplace, initialized (version 1, owner set) at the block. executeListing (lines 110-135) reverts when the sender is the seller (line 113), then _validateListing (lines 247-266) requires SignatureAuthentication.verifyListingSignature, which hashes the EIP-712 listing and returns ecrecover(digest, v, r, s) == listing.seller (SignatureAuthentication lines 9, 56). acceptOffer (lines 140-160) reverts when the sender is the buyer (line 143) and requires the offer to recover to offer.buyer (line 279; library line 14). _transferWalletForPayment (lines 282-294) then moves the payment from the buyer to the fee recipient and seller (ERC-20 transferFrom, or ETH by transfer for WETH-priced listings paid in ETH) and the NFT from the seller to the buyer; the contract escrows nothing. There is no isValidSignature and no function that places a listing or an offer by direct call. cancelAllOrdersForCaller and cancelOrdersForCaller (lines 87-105) let any account cancel its own orders by a direct call. The ecrecover call forwards all gas. The proxy admin can upgrade the code. The buyer or seller sends the call and loses by it (the trade fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector and no 0x1626ba7e magic value.
- Ruled out: a direct way to list or make an offer: the only fill functions are executeListing and acceptOffer, and each checks the signer's signature (lines 265, 279).
- Ruled out: a signature others relied on and checked later: nothing is escrowed, and the signer can already cancel its orders by a direct call (lines 87-105), so migrating adds nothing.
- Ruled out: a fixed gas amount: Solidity's ecrecover builtin forwards all gas to the precompile (library line 56).
- Ruled out: an unused address: this is the proxy, initialized (version() is 1, owner() is set) and trading WETH, USDT and USDC for one accepted collection at the block.
- Ruled out: a 2,300-gas lock: the ETH transfer to the seller (line 287) runs inside the buyer's purchase; a failure reverts the purchase and leaves nothing in the contract.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
