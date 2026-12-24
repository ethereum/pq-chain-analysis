---
id: hexagonmarketplace-ee4b7c58-entry-by-own-signature-only
format: 2
title: Signed listings and bids stop filling for traders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer or seller loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  name: HexagonMarketplace
  code: verified
  code_url: https://etherscan.io/address/0xee4b7c58fc330a5818c6211658f6b1898d44c9d4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x34d8fbda7a515a0cd7ecf55c84a4407e9439299c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users that a signed listing or bid from an account with real code fills only if the filler's call runs
  that wallet first.
evidence_level: source
checks:
- id: listing-sig
  source: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  file: HexagonMarketplace.sol
  line: 1309
  has: require(recover(signature, listing.v, listing.r, listing.s) == listing.userAddress
  says: AcceptListing requires the recovered ECDSA signer to be the seller named in the listing
  for:
  - evidence-1
  - justification
  - what
- id: listing-fill
  source: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  file: HexagonMarketplace.sol
  line: 1322
  has: IERC721(listing.contractAddress).transferFrom(listing.userAddress, msg.sender, listing.tokenId);
  says: the NFT moves from the seller's wallet to the caller, so the buyer sends AcceptListing
  for:
  - evidence-1
  - justification
  - what
- id: bid-sig
  source: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  file: HexagonMarketplace.sol
  line: 1385
  has: require(recover(signature, bid.v, bid.r, bid.s) == bid.userAddress
  says: AcceptBid requires the recovered ECDSA signer to be the bidder named in the bid
  for:
  - evidence-1
  - justification
  - what
- id: bid-fill
  source: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  file: HexagonMarketplace.sol
  line: 1397
  has: IERC721(bid.contractAddress).safeTransferFrom(msg.sender, bid.userAddress, bid.tokenId);
  says: the NFT moves from the caller to the bidder, so the seller sends AcceptBid
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  file: HexagonMarketplace.sol
  lines:
  - 1706
  - 1707
  has: address signer = ecrecover(hash, v, r, s);
  says: recover is a plain ecrecover call that rejects an empty answer
  for:
  - action
  - evidence-2
  - what
- id: no-1271
  selector: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 call
  for:
  - action
  - evidence-2
  - what
- id: no-1271-legacy
  selector: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 call
  for:
  - action
  - evidence-2
- id: whitelist
  source: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  file: HexagonMarketplace.sol
  line: 1823
  has: function addToWhitelist(address _nft, address _royaltyRecipient, uint _royaltyFee, uint _currencyType, uint
    _minPrice) external onlyOwner {
  says: the owner whitelists collections
  for:
  - notes
- id: owner
  call: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  fn: owner()(address)
  is: '0x34d8fbda7a515a0cd7ecf55c84a4407e9439299c'
  says: the owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x34d8fbda7a515a0cd7ecf55c84a4407e9439299c'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: pay-tokens
  storage: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  slot: '0x3'
  is: 4
  says: four payment tokens are configured
  for:
  - notes
- id: pay-token-0
  call: '0xee4b7c58fc330a5818c6211658f6b1898d44c9d4'
  data: '0xde6608410000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c59900000000000000000000000000000000000000000000000000000000000000c8'
  says: paymentTokens(0) is WBTC with a 200 basis-point fee
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ee4b7c58, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed (no-vouch) is wrong: AcceptListing/AcceptBid are plain external calls where the signer''s
    wallet code can run first in the same transaction, and the losers are the signer and the sender, so PQ-21''s
    vouch fix covers it; the card belongs in fixed/ without unfixed.; what-2/title/action: ''cannot vouch in the
    other party''s call'' is false under the amended text; the card should say a vouching wallet can still have
    its listings and bids filled.; direct-path: placeAuction and placeAuctionBid need (the card was edited after
    this answer)'
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HexagonMarketplace: AcceptListing and AcceptBid fill a fixed-price listing or a bid only when ECDSA
    of the EIP-712 order (chain id, nonce, expiry) recovers to the seller or bidder it names, and the counterparty
    sends the call; auctions take no signature. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed:
    no-vouch under the lead''s 2026-12-21 15:00 interim on #209: the signer loses and another party sends the checking
    call, which the card''s check names. The refuter argued the vouch covers it (the call has no tx.origin gate)
    and the card belongs in fixed/; the ruling keeps such rows unfixed until the owner rules. Corrected after the
    refuter: title, what-2 and action now say a signed listing or bid from an account with real code fills only
    if the filler''s call runs that wallet first, and that auctions take no signature. Stays a candidate with its
    question on whitelisted collections.'
- who: "reader-189"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AcceptListing/AcceptBid recover the named maker by ECDSA; counterparty sends; no 1271; checks ok; candidate with its whitelist question: PQ-21 no-vouch"
  claims: "2fe3f601ce81a908872bbe249eb34f7ac08f0c5de905b677f68bb6c80b0a5926"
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
  claims: "ce88400c1b905926dc906c80307c296badae98b95b345cff8a70ac2442625bc0"

related: []
---

## What happens

This NFT marketplace fills a listing or a bid only if ECDSA recovers it to the seller or bidder it names, and the other party sends that call. The buyer or seller who sends it loses the purchase or sale if the check fails, so it can call the maker's wallet first. Auctions take no signature.

## Evidence

- [AcceptListing and AcceptBid](https://etherscan.io/address/0xee4b7c58fc330a5818c6211658f6b1898d44c9d4#code) require the ECDSA signer to be the order's user, and the caller is the counterparty.
- [recover](https://etherscan.io/address/0xee4b7c58fc330a5818c6211658f6b1898d44c9d4#code) is a plain ecrecover; the code has no ERC-1271 call.

## Reviewer notes

### Mechanism

AcceptListing (lines 1304-1351) hashes the EIP-712 listing and requires recover(...) == listing.userAddress (line 1309); it then moves the NFT from listing.userAddress to msg.sender (1322 or 1325) and pulls payment from msg.sender to the seller (_distributeFunds, 1333-1338). AcceptBid (1380-1426) requires recover(...) == bid.userAddress (1385), moves the NFT from msg.sender to the bidder (1397 or 1400) and pulls payment from the bidder. recover (1692-1710) is a plain ecrecover with a nonzero check; neither ERC-1271 selector is in the runtime code. So the maker of an order (seller of a listing, bidder of a bid) acts only by its ECDSA signature, and the counterparty sends the call. Under EIP-8151 alone a maker whose account has real code recovers no address and its orders fail; an EIP-7702 delegation still recovers. The buyer or seller sends the call and loses by it (the purchase or sale fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. Both paths need a whitelisted collection (onlyWhitelisted, line 1288); the owner, an account without code at the block, adds collections with addToWhitelist (1823), and four payment tokens are configured. Nothing is held for the maker: a listed NFT and a bid's payment stay in the makers' wallets until a fill.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the runtime code.
- Ruled out: a direct call for the same act: no function places a fixed-price listing or a bid by a direct call; the separate auction functions (lines 1515-1602) are a different act.
- Ruled out: a closed path: the owner is an account without code and can whitelist collections (addToWhitelist, line 1823); four payment tokens are set (paymentTokens length 4 at slot 3, the first WBTC with a fee of 200 basis points).
- Ruled out: a fixed gas amount: recover calls ecrecover with all remaining gas (line 1706), so nothing fails with nobody migrating.
- Ruled out: funds locked by a migration: listings and bids hold nothing in the contract; CancelListing and CancelBid (1356-1447) also need the maker's signature, but an order whose signature stops recovering cannot be filled either.

### Questions

- Which collections are whitelisted at block 26,438,999 (CollectionWhitelisted and CollectionRemoved logs of this address)? If none is, the order paths are dormant until the owner whitelists one, and the card should say so.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
