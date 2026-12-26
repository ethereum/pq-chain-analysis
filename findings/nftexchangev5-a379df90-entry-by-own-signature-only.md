---
id: nftexchangev5-a379df90-entry-by-own-signature-only
format: 2
title: NFT sellers and bidders with real code need a vouching wallet for signed orders
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner's auction path earns 0 at the block, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa379df90722bfb813c956839d334077a85261bf5'
  name: NftExchangeV5
  code: verified
  code_url: https://etherscan.io/address/0xafa384c15d07fb662f75fe528c44bca05cf019a5#code
  proxy_of: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd044df07effe583a50909e104468cebcad2ad2b8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users with real code to buy listings or accept signed offers themselves; their own signed listings and bids fail.
evidence_level: source
checks:
- id: ecr
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  line: 1495
  has: address signer = ecrecover(hash, v, r, s);
  says: every signature is recovered with plain ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  lines:
  - 1496
  - 1498
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, which recover turns into a revert
  for:
  - what
- id: seller-verify
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  lines:
  - 2625
  - 2628
  has: return ECDSAUpgradeable.recover(digest, voucher.signature);
  says: the seller voucher is checked by ECDSA recovery alone
  for:
  - notes
- id: buyer-verify
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  lines:
  - 2612
  - 2615
  has: return ECDSAUpgradeable.recover(digest, voucher.signature);
  says: the buyer voucher is checked by ECDSA recovery alone
  for:
  - notes
- id: seller-match
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  lines:
  - 2385
  - 2386
  has: require(seller == extractedSellerAddress, VOUCHER_SELLER_ADDRESS_MISMATCH);
  says: a direct purchase requires the listing's signature to recover to the seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer-sends
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  line: 2394
  has: require(msg.sender == buyer, ORDER_MUST_BE_PLACED_BY_BUYER);
  says: only the buyer can send a direct purchase, and it needs no buyer signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offer-match
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  lines:
  - 2443
  - 2444
  has: require(buyer == extractedBuyerAddress, VOUCHER_BUYER_ADDRESS_MISMATCH);
  says: an accepted offer requires the signature to recover to the buyer
  for:
  - evidence-2
  - what
- id: seller-sends-offer
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  line: 2452
  has: require(msg.sender == seller, ORDER_MUST_BE_PLACED_BY_SELLER);
  says: only the seller can send the acceptance of an offer, and it needs no seller signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buyer-match
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  lines:
  - 2505
  - 2506
  has: require(buyer == extractedBuyerAddress, VOUCHER_BUYER_ADDRESS_MISMATCH);
  says: an auction's end requires the bid's signature to recover to the buyer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auction-seller
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  line: 2515
  has: require(msg.sender == seller, ORDER_MUST_BE_PLACED_BY_SELLER);
  says: the seller can send the call that ends an auction
  for:
  - evidence-2
  - justification
  - what
- id: auction-owner
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  line: 2517
  has: require(msg.sender == owner(), ORDER_MUST_BE_PLACED_BY_EXCHANGE);
  says: otherwise the exchange owner sends it
  for:
  - evidence-2
  - justification
  - what
- id: exchange-match
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  lines:
  - 2372
  - 2373
  has: require(extractedExchangeAddress == owner(), EXCHANGE_VOUCHER_SIGNATURE_INVALID);
  says: each order also needs a voucher signed by the owner
  for:
  - notes
- id: transfer-owner
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  line: 1820
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner replaces its key by a direct call
  for:
  - notes
- id: seller-paid
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  line: 2966
  has: payable(params.seller).transfer(weiToSeller);
  says: a direct purchase pays the seller in the same call
  for:
  - notes
- id: buyer-pays
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  line: 2836
  has: require(msg.value >= totalPriceWei, INSUFFICIENT_ETH_BALANCE);
  says: the buyer who sends a direct purchase pays the price in the call
  for:
  - justification
  - what
- id: offer-pays-seller
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  lines:
  - 3248
  - 3254
  has: params.seller
  says: the seller who sends an accepted offer or auction end receives the buyer's WETH
  for:
  - justification
  - what
- id: exchange-rate
  call: '0xa379df90722bfb813c956839d334077a85261bf5'
  fn: exchangeRateNumerator()(uint16)
  args: []
  is: '0'
  says: the exchange fee rate is 0 at the block, so the owner who sends an auction end earns nothing
  for:
  - justification
  - what
- id: exchange-fee
  source: '0xafa384c15d07fb662f75fe528c44bca05cf019a5'
  file: NftExchangeV5.sol
  line: 3225
  has: uint256 weiToExchange = (totalPriceWei * exchangeRateNumerator) / EXCHANGE_RATE_DENOMINATOR;
  says: the owner's exchange fee is the price times exchangeRateNumerator / 1000
  for:
  - justification
  - what
- id: owner
  call: '0xa379df90722bfb813c956839d334077a85261bf5'
  fn: owner()(address)
  args: []
  is: '0xaae64b715760814f7df4d7a02071c2547897c511'
  says: the exchange owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0xaae64b715760814f7df4d7a02071c2547897c511'
  is: empty
  says: the owner is a plain account with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xaae64b715760814f7df4d7a02071c2547897c511'
  is: 232
  says: the owner has sent 232 transactions
  for:
  - notes
- id: last-order
  logs: '0xa379df90722bfb813c956839d334077a85261bf5'
  topic: '0x6f5667263c672e8fbef6f15bcdd5c34d5df9eeb5a05bd39b9679b09396de28d5'
  from: 19695355
  to: 19695355
  count: 1
  says: an order was placed at block 19,695,355 (2024-04-20)
  for:
  - what
- id: census-last
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: 'line 1507: 163 recoveries by this address, the last at block 19,695,355'
  for:
  - what
- id: owner-idle-from
  nonce: '0xaae64b715760814f7df4d7a02071c2547897c511'
  is: 232
  at: 19887444
  says: the owner had sent 232 transactions by block 19,887,444 (2024-05-17)
  for:
  - notes
- id: owner-idle-to
  nonce: '0xaae64b715760814f7df4d7a02071c2547897c511'
  is: 232
  says: it has still sent 232 at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a379df90, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: it speaks of a running exchange, but the path is dormant: last signature check at block
    19,695,355 (20 April 2024), and the owner, whose signed voucher every order needs, has sent nothing since 17
    May 2024. Say it is dormant since April 2024 and that orders can resume with the owner''s signature. (the card
    was edited after this answer)'
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT exchange; PQ-21, INFORMATIONAL. Listings and bids need their signer''s own ECDSA signature, and
    the counterparty or the exchange owner sends the call. unfixed: no-vouch under the ruling of 2026-12-21 on #209:
    the signer is the one who loses, and someone else sends the checking call. Reader''s correction after the refuter:
    the card now says that the last order found is from April 2024 and, in the notes, that every order also needs
    the owner''s voucher.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Listings and bids must recover to their signer (2385-2386, 2443-2444, 2505-2506) while the other party or the owner sends (2394, 2452, 2515-2517); no function lists or bids directly."
  claims: "6f100f974bc7331d83aa39b1205205fcf43db8f8c64a4498199060578560ba49"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner's auction-end path earns 0 at the block (exchangeRateNumerator 0), so no-vouch stays.; checks re-ran on the node at the block"
  claims: "8455ab66cd6a3c8b31202ca6764ff5a5a4acbccaf1e9749a732b62bec7730665"
related: []
---

## What happens

This NFT exchange fills a signed listing when the buyer sends the order, and a signed bid when the seller sends. The buyer pays, the seller receives the payment, and the owner may also end an auction but earns 0 at the block, so no-vouch stays for that path. The last order found is from April 2024.

## Evidence

- [placeOrderV3](https://etherscan.io/address/0xafa384c15d07fb662f75fe528c44bca05cf019a5#code) requires a listing's signature to recover to the seller, and the buyer to send the call.
- [Offers and bids](https://etherscan.io/address/0xafa384c15d07fb662f75fe528c44bca05cf019a5#code) must recover to the buyer; the seller, or for auctions the owner, sends.

## Reviewer notes

### Mechanism

placeOrderV3 (lines 2356-2570) first requires an exchange voucher that recovers to owner() (2372-2373). BUY_NOW recovers the seller voucher, compares it with the named seller (2385-2386) and requires msg.sender == buyer (2394). ACCEPT_BUY_NOW_OFFER recovers the buyer voucher (2443-2444) and requires msg.sender == seller (2452). CONCLUDE_AUCTION recovers the buyer voucher (2505-2506); the seller sends (2515), or the owner sends and the seller voucher is recovered too (2517-2520). All recoveries go through ECDSAUpgradeable.recover, which reverts on an empty answer (1495-1497, 1428-1432). No function lists a token or places a bid by a direct call. A user with real code loses its own signed listing or bid, and keeps the side it sends itself: buying a listed token or accepting a signed offer. The buyer who sends BUY_NOW pays the price (line 2836) and receives the token; the seller who sends ACCEPT_BUY_NOW_OFFER or CONCLUDE_AUCTION receives the buyer's WETH (lines 3248-3254); so either loses the deal or earns by the call and can call the signer's wallet first. The owner may also send CONCLUDE_AUCTION (line 2517) and receives the exchange fee weiToExchange, but exchangeRateNumerator is 0 at the block (check exchange-rate), so that sender earns 0 and no-vouch stays for that path. Dormant, not closed: every order also needs a voucher signed by the owner, who has sent nothing since May 2024 but can sign again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the three _verify functions (lines 2612-2641) call only ECDSA recover.
- Ruled out: a closed path: placeOrderV3 has no pause; the owner whose voucher each order needs has no code and 232 transactions at the block.
- Ruled out: the owner's key as this card's issue: each order also needs the owner's signature, but transferOwnership (line 1820) replaces it by a direct call: a separate notice.
- Ruled out: locked funds: listed tokens are not escrowed; a sale moves them from the seller at the fill (2870, 2893, 2914).
- Ruled out: a 2,300-gas lock: a direct purchase pays the seller with transfer (line 2966) in the same call, so a seller that cannot take it reverts the purchase.
- Covered paths: the buyer of BUY_NOW pays (check buyer-pays); the seller of an accepted offer receives WETH (check offer-pays-seller).
- Stays no-vouch: the owner may send CONCLUDE_AUCTION but the exchange fee rate is 0 at the block (checks auction-owner, exchange-rate, exchange-fee).
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with the remaining gas (line 1495).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the buyer pays and the seller receives the payment, but the owner's auction-end path earns 0 at the block (exchangeRateNumerator 0), so no-vouch stays.
