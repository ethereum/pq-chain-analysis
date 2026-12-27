---
id: erc721marketplace-a9515eba-signed-shortcut-lost
format: 2
title: Adors sellers whose accounts take real code lose their signed sale orders
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the other trader sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  name: ERC721Marketplace
  project: adors
  code: verified
  code_url: https://etherscan.io/address/0xa9515ebae4eae0ef8f63951283868614b7645027#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4906e4f95ad546ce865916f65c825e00630bffa8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers, before their accounts take real code, to list NFTs with createFixedListing instead of signing
  sale orders.
evidence_level: source
checks:
- id: recover
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 918
  - 925
  has: (address signer, ) = ECDSA.tryRecover(hash, signature);
  says: the order signature is recovered with ECDSA and nothing else
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 918
  - 925
  has: return signer == account;
  says: the recovered address must equal the account the order names
  for:
  - evidence-1
  - justification
  - what
- id: eth-sender
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1592
  - 1618
  has: require(order.buyer == sender, "You must be the buyer of the token");
  says: atomicBuyETH is sent by the buyer the order names
  for:
  - evidence-1
  - justification
  - what
- id: eth-signer
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1606
  - 1616
  has: order.seller
  says: atomicBuyETH checks the signature against the order's seller
  for:
  - evidence-1
  - justification
  - what
- id: erc-sender
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1640
  - 1664
  has: require(order.buyer == sender, "You must be the buyer of the token");
  says: atomicBuyERC20 is sent by the buyer the order names
  for:
  - evidence-1
  - justification
  - what
- id: erc-signer
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1652
  - 1662
  has: order.seller
  says: atomicBuyERC20 checks the signature against the order's seller
  for:
  - evidence-1
  - justification
  - what
- id: offer-sender
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1693
  - 1716
  has: require(order.seller == sender, "You must be the seller of the token");
  says: executeOfferERC20 is sent by the seller
  for:
  - notes
- id: offer-signer
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1704
  - 1714
  has: order.buyer
  says: executeOfferERC20 checks the signature against the order's buyer
  for:
  - notes
- id: offerp-sender
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1738
  - 1763
  has: require(order.seller == sender, "You must be the seller of the token");
  says: executeOfferWithPermitERC20 is sent by the seller
  for:
  - notes
- id: offerp-signer
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1751
  - 1761
  has: order.buyer
  says: executeOfferWithPermitERC20 checks the signature against the order's buyer
  for:
  - notes
- id: list
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1143
  - 1178
  has: 'seller: payable(sender),'
  says: createFixedListing lists the caller's NFT at a fixed price, with no signature argument
  for:
  - action
  - evidence-3
  - justification
  - what
- id: list-escrow
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1153
  - 1157
  has: address(this),
  says: createFixedListing moves the NFT from the caller into the marketplace
  for:
  - notes
- id: buy-eth
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1239
  - 1261
  has: payable(sender),
  says: buyWithETH sells a listed NFT to the caller, with no signature
  for:
  - notes
- id: buy-listed
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1246
  - 1250
  has: require(incomingBidPrice == item.buyNowPrice, "Incorrect price");
  says: buyWithETH takes the price from the stored listing
  for:
  - notes
- id: buy-erc
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1263
  - 1288
  has: item.buyNowPrice
  says: buyWithERC20 buys a listed NFT for the caller at the stored price, with no signature
  for:
  - notes
- id: bid-eth
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1408
  - 1453
  has: 'bidder: payable(sender),'
  says: createBidETH records the caller's bid, with no signature
  for:
  - notes
- id: bid-listed
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1414
  - 1418
  has: require(item.deadline > block.timestamp, "Auction has ended");
  says: a direct bid needs an auction the seller has opened
  for:
  - notes
- id: bid-erc
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1455
  - 1511
  has: require(item.deadline > block.timestamp, "Auction ended");
  says: createBidERC20 bids for the caller on an open auction, with no signature
  for:
  - notes
- id: cancel
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1559
  - 1585
  has: require(item.seller == sender, "not seller");
  says: cancelListing gives a listed NFT back to its seller, on a caller check
  for:
  - notes
- id: accept
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1514
  - 1531
  has: require(item.seller == _msgSender(), "not seller");
  says: acceptBid is the seller's own call, with no signature
  for:
  - notes
- id: permit-list
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1180
  - 1204
  has: address sender = _msgSender();
  says: createFixedListingWithPermit is sent by the seller itself, and the NFT contract checks the permit
  for:
  - notes
- id: permit-token
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1620
  - 1626
  has: IERC721Permit(token)
  says: the seller's second signature is a permit that the NFT contract checks
  for:
  - notes
- id: no-1271
  bytecode: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: name
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: name()(string)
  is: Adors Marketplace
  says: the contract calls itself Adors Marketplace
  for:
  - what
- id: project-line
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  line: 1086
  has: string public name = "Adors Marketplace";
  says: the verified source names the project Adors
  for:
  - project
- id: eth-ok
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: isSupportedERC20(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: ETH is an accepted payment token at the block
  for:
  - action
  - what
- id: weth-ok
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: isSupportedERC20(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: WETH is an accepted payment token at the block
  for:
  - action
  - what
- id: usdc-ok
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: isSupportedERC20(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is an accepted payment token at the block
  for:
  - notes
- id: open
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  data: '0xee0ae903000000000000000000000000d0ad8e0b975f59e67709134986b984d917bcf3a90000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000065a28ca451f62ba91898f88037cd5cacb578ae14000000000000000000000000244b84ed1150d994774be96f71cdeca7bb16d4bc000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000066157e4e000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041e5f02c9ddf3608253c92989ba9d2bbdac1696dbbad9742ad3a043eeac694b49c181deca47870a051490abc71c9f4c382b1715dc088a144b091a7e5ea13bff1921c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041099fe18b811cd6a71ae957890e9d703c967fe978b5a11dcfb6280da5b889d10666559d81d310a06639295375537f2e5282f63598c8ffd74476fc0f4467b5ffd31b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x244b84ed1150d994774be96f71cdeca7bb16d4bc'
  reverts_with: Invalid order signature
  says: at the block a signed purchase still reaches the signature check, which refuses an order whose named seller
    is not the signer
  for:
  - what
- id: buyer-passes
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  data: '0xee0ae903000000000000000000000000d0ad8e0b975f59e67709134986b984d917bcf3a9000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000000000000000000000000000004906e4f95ad546ce865916f65c825e00630bffa8000000000000000000000000244b84ed1150d994774be96f71cdeca7bb16d4bc000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000066157e4e000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041e5f02c9ddf3608253c92989ba9d2bbdac1696dbbad9742ad3a043eeac694b49c181deca47870a051490abc71c9f4c382b1715dc088a144b091a7e5ea13bff1921c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041099fe18b811cd6a71ae957890e9d703c967fe978b5a11dcfb6280da5b889d10666559d81d310a06639295375537f2e5282f63598c8ffd74476fc0f4467b5ffd31b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x244b84ed1150d994774be96f71cdeca7bb16d4bc'
  at: 17018207
  is: 0x
  says: the real signed purchase passes one block earlier when its buyer sends it
  for:
  - evidence-2
- id: seller-refused
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  data: '0xee0ae903000000000000000000000000d0ad8e0b975f59e67709134986b984d917bcf3a9000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000000000000000000000000000004906e4f95ad546ce865916f65c825e00630bffa8000000000000000000000000244b84ed1150d994774be96f71cdeca7bb16d4bc000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000066157e4e000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000041e5f02c9ddf3608253c92989ba9d2bbdac1696dbbad9742ad3a043eeac694b49c181deca47870a051490abc71c9f4c382b1715dc088a144b091a7e5ea13bff1921c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041099fe18b811cd6a71ae957890e9d703c967fe978b5a11dcfb6280da5b889d10666559d81d310a06639295375537f2e5282f63598c8ffd74476fc0f4467b5ffd31b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4906e4f95ad546ce865916f65c825e00630bffa8'
  at: 17018207
  reverts_with: You must be the buyer of the token
  says: the same call is refused when the seller who signed the order sends it
  for:
  - evidence-2
  - what
- id: sale
  tx: '0xf8604fba8a862e710452e47c5550341ff04840a0928c14022b04cd127eebbfac'
  to: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  ok: true
  says: a purchase on a seller's signed order, sent by the buyer
  for:
  - evidence-2
- id: direct-tx
  tx: '0xdab3a06705a88620a0885170933524311d02a61849b13b89facf2da10a3df4a1'
  to: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  ok: true
  says: a seller listed an NFT with createFixedListing
  for:
  - notes
- id: escrow
  call: '0xfdf03360a6739b2fbd6da97fc04a1f10b19bf8cb'
  fn: ownerOf(uint256)(address)
  args:
  - 71
  is: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  says: the NFT from that direct listing is still in the marketplace at the block
  for:
  - notes
- id: bid-unlisted-refused
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: createBidERC20(address,uint256,uint256)()
  args:
  - '0xd0ad8e0b975f59e67709134986b984d917bcf3a9'
  - 5
  - 1000000000000000
  from: '0x244b84ed1150d994774be96f71cdeca7bb16d4bc'
  reverts_with: Auction ended
  says: a direct bid on an NFT with no open auction is refused at the block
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
- who: r-a9515eba, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-19 fits the sellers'' signed orders (createFixedListing) but not the buyers'' signed
    offers: an offer for an NFT that is not listed has no direct call, which is PQ-21. Limit this card to sellers
    and name the offers as a second issue, or say plainly that such offers are lost.; justification: it must not
    suggest that every signed path has a direct replacement; for sellers only: ''Breaks only if a seller takes real
    code; it can still list the same NFT by a direct call.''; title: bidders bid (the card was edited after this
    answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Adors, an NFT market: a seller signs a sale order, only the buyer it names can send it, and createFixedListing
    lists the same NFT directly: PQ-19, INFORMATIONAL, liveness, no-vouch. The path is open. Mine after the refuter''s
    objection: the card is about sellers only. Buyers'' signed offers on unlisted NFTs have no direct call (PQ-21);
    I list them on the task as a second issue.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Adors, an NFT market: a seller signs a sale order, only the buyer it names can send it, and createFixedListing lists the same NFT directly: PQ-19, INFO"
  claims: "52c2bac447cb42806dc3ffeaa19b94bb9b876925bcfb2dbf7bd9a5f1e099c3b4"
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
  claims: "6be33f872fa015d37c5edc6633f1e96e4f810bf12b57db3a81fe691dd46ad81c"
related: [erc721marketplace-a9515eba-entry-by-own-signature-only]
---

## What happens

On this open NFT market, sellers sign sale orders that a named buyer sends, and buyers sign offers that the seller sends. Whoever sends loses the trade if the other's signature fails, so it can call that wallet first. A seller can also list the NFT without a signature.

## Evidence

- [atomicBuyETH and atomicBuyERC20](https://etherscan.io/address/0xa9515ebae4eae0ef8f63951283868614b7645027#code) accept an order when its ECDSA signature recovers to the seller it names.
- [This signed purchase](https://etherscan.io/tx/0xf8604fba8a862e710452e47c5550341ff04840a0928c14022b04cd127eebbfac) was sent by the buyer; the same call is refused when the seller sends it.
- [createFixedListing](https://etherscan.io/address/0xa9515ebae4eae0ef8f63951283868614b7645027#code) lists the caller's NFT at a fixed price and takes no signature.

## Reviewer notes

### Mechanism

Four functions check an order signature through _isValidSignature (918-925: ECDSA.tryRecover, then equality with the named account). atomicBuyETH (1592-1637) and atomicBuyERC20 (1640-1690): the seller signs, the named buyer sends. executeOfferERC20 (1693-1736) and executeOfferWithPermitERC20 (1738-1791): the buyer signs an offer, the named seller sends. With real code at the signer the recovery is empty and the call reverts with Invalid order signature; the signer loses that sale or purchase, and so does the sender. Direct calls: a seller lists with createFixedListing (1143-1178), which puts the NFT in the marketplace until it is sold or cancelled; a buyer uses buyWithETH, buyWithERC20, createBidETH or createBidERC20, which need an NFT its seller has listed. A buyer's signed offer on an NFT that is not listed has no direct counterpart: that is an entry by own signature only, a separate issue and not this card's. Separately, both atomicBuy functions, executeOfferWithPermitERC20 and the two WithPermit listing functions pass a seller's permit to the NFT contract, which checks it by its own rules; in the last three the seller is the sender. State at the block: the four functions have no pause; ETH, WETH and USDC are accepted. The other trader sends the call and loses the trade when the signer's signature fails, so it can call the signer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: entry only by own signature, for sellers: a seller has a direct listing for a fixed-price sale. Buyers' signed offers are the separate issue above.
- Ruled out: a signer that sends the checking call itself: each function requires the sender to be the other side of the trade, and the real signed purchase is refused when its seller sends it.
- Ruled out: an ERC-1271 path: _isValidSignature has none and the selector is not in the code.
- Ruled out: funds locked: a listed NFT returns to its seller by cancelListing, and an auction with a bid closes by the seller's own acceptBid; neither needs a signature.
- Ruled out: a signature another party relied on earlier: payment and signature check are in the same call, so a refused order moves nothing.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA, which forwards the remaining gas.
- Ruled out: address not in use: the path is open, and one NFT listed by a direct call is still held here at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
