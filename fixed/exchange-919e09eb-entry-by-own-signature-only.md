---
id: exchange-919e09eb-entry-by-own-signature-only
format: 2
title: Signed NFT orders fail once the trader who made them has real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the other side loses the trade, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  name: Exchange
  project: mintyswap
  code: verified
  code_url: https://etherscan.io/address/0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65e45efbb8f8b89320d401addeb7bee7d62db5cf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell traders whose accounts will take real code to fill others' sale and purchase orders instead of signing
  their own.
evidence_level: source
checks:
- id: types
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  line: 682
  has: uint256 orderType; // 1.sell , 2.buy, 3.bid
  says: orders are sales, purchase offers or auction bids
  for:
  - what
- id: recover
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  line: 616
  has: return ecrecover(fullMessage, v, r, s);
  says: the signer is recovered with plain ecrecover and nothing else is asked
  for:
  - evidence-1
  - justification
  - what
- id: order-sig
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  lines:
  - 750
  - 754
  has: order.key.owner,
  says: the recovered address must be the order's owner, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bidder-sig
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  lines:
  - 785
  - 792
  has: ) == bidder,
  says: the recovered address must be the bidder, or the call reverts
  for:
  - evidence-3
  - justification
  - what
- id: sell-sender
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  line: 1020
  has: require(order.key.owner != msg.sender, "Invalid owner");
  says: 'sell refuses the signer of the order as sender: the buyer sends it'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buy-sender
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  line: 1042
  has: require(order.key.owner != msg.sender, "Invalid owner");
  says: 'buy refuses the signer of the offer as sender: the NFT''s holder sends it'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bid-sender
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  line: 1178
  has: require(order.key.owner == msg.sender, "Not owner");
  says: bid can be sent by the seller, not by the bidder
  for:
  - evidence-3
  - justification
  - what
- id: sell-check
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  line: 1022
  has: validateOrderSignature(order, sig);
  says: sell checks the order owner's signature
  for:
  - evidence-2
- id: buy-check
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  line: 1044
  has: validateOrderSignature(order, sig);
  says: buy checks the order owner's signature
  for:
  - evidence-2
- id: bid-check
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  line: 1181
  has: validateBidOrderSignature(order, buyerSig, buyer, buyingAmount);
  says: bid checks the bidder's signature
  for:
  - evidence-3
- id: sell-taker
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  lines:
  - 1022
  - 1027
  has: transferToken(order, msg.sender, isStore, storeParams);
  says: the sender of sell gets the NFT and gives no signature of its own
  for:
  - action
  - justification
- id: sell-pays
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  lines:
  - 1020
  - 1025
  has: transferSellFee(order, royaltyReceipt, royaltyFee, msg.sender);
  says: sell refuses the seller as sender and charges the buyer the price paid to the seller
  for:
  - what
  - justification
- id: buy-taker
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  lines:
  - 1044
  - 1049
  has: transferToken(order, msg.sender, isStore, storeParams);
  says: the sender of buy hands over the NFT and gives no signature of its own
  for:
  - action
  - justification
- id: buy-pays
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  lines:
  - 1042
  - 1047
  has: transferBuyFee(order, royaltyReceipt, royaltyFee, msg.sender);
  says: buy refuses the buyer as sender and pays the NFT holder from the buyer's offer
  for:
  - what
  - justification
- id: bid-pays
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  lines:
  - 1178
  - 1194
  has: transferBidFee(
  says: bid is sent by the seller and pays the seller from the bidder's signed bid
  for:
  - what
  - justification
- id: direct-cancel
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  lines:
  - 1424
  - 1426
  has: function cancel(Order calldata order) external {
  says: the owner of an order cancels it by a direct call
  for:
  - notes
- id: fee-setter
  source: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  file: Exchange.sol
  lines:
  - 1479
  - 1481
  has: buyerFeeSigner = newBuyerFeeSigner;
  says: the contract's owner can replace the fee signer by a direct call
  for:
  - notes
- id: owner
  call: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  fn: owner()(address)
  is: '0x65e45efbb8f8b89320d401addeb7bee7d62db5cf'
  says: the exchange's owner at the block
  for:
  - project
- id: owner-code
  code: '0x65e45efbb8f8b89320d401addeb7bee7d62db5cf'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: fee-signer
  call: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  fn: buyerFeeSigner()(address)
  is: '0x9940d1cb841092fe9203694d7041491338ff3090'
  says: the fee signer is set at the block
  for:
  - notes
- id: fee-signer-code
  code: '0x9940d1cb841092fe9203694d7041491338ff3090'
  is: empty
  says: the fee signer has no code at the block
  for:
  - notes
- id: nft
  call: '0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b'
  fn: NFT()(address)
  is: '0x4c88fc2a06eee34b915000531c62eec676f4f538'
  says: the exchange's own mintable NFT store
  for:
  - project
- id: nft-name
  call: '0x4c88fc2a06eee34b915000531c62eec676f4f538'
  fn: name()(string)
  is: MintySwapNFT
  says: that NFT store names itself MintySwapNFT
  for:
  - project
- id: nft-owner
  call: '0x4c88fc2a06eee34b915000531c62eec676f4f538'
  fn: owner()(address)
  is: '0x65e45efbb8f8b89320d401addeb7bee7d62db5cf'
  says: the NFT store has the same owner as the exchange
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-919e09eb, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Fails only if a trader''s account takes real code'' is false, since sell, buy
    and bid also require the platform fee signer''s signature, so real code on that account stops every trade until
    the owner calls setBuyerFeeSigner; drop ''only'' (for example: ''A trader whose account takes real code loses
    its signed trades; the other side sends them, so it cannot vouch.'') (the card was edited after this answer)'
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MintySwap NFT exchange; PQ-21, INFORMATIONAL. Sales, purchase offers and auction bids need the signer''s
    own ECDSA signature, and the other side sends the call. unfixed: no-vouch under the ruling of 2026-12-21 on
    #209: the signer is the one who loses, and someone else sends the checking call. Reader''s correction after
    the refuter: the justification no longer says that nothing else can stop trades, because every fill also needs
    the replaceable fee signer''s signature.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sell and buy refuse the order's owner as sender (1020, 1042) and compare ecrecover with it (750-754); bid checks the bidder but the seller sends it (1178-1181); no function stores an order."
  claims: "680b248e25756cbe69a11b3ddf216474ad48ee12a185d66e64ffb19718ea55d2"
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends a sale, the holder a buy and the seller a bid, and each loses the trade if the signer's signature fails (checks sell-pays, buy-pays, bid-pays), so it can call the signer's wallet first and the wallet vouches for the signature."
- who: "skylenet:T-01a2a614-a12c-70ee-b0bf-f97cb2d9384f, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the other side loses the trade, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "5de40c19a9d5ddfc2f3c5bb0f0560636573cfe7212141cfbc76f664ed3c6c884"
related: []
---

## What happens

Traders on this NFT exchange sign sales, offers and auction bids off-chain. The buyer sends a sale, the holder sends a buy and the seller sends a bid; each loses the trade if the signer's signature fails, so it can call the signer's wallet first. An EIP-7702 delegation keeps working.

## Evidence

- [validateOrderSignature](https://etherscan.io/address/0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b#code) requires the recovered address to be the order's owner.
- [sell and buy](https://etherscan.io/address/0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b#code) check that signature and refuse the order's owner as the sender.
- [bid](https://etherscan.io/address/0x919e09eb0ee7bcb0a062f2b249719492d81a0e5b#code) can be sent by the seller alone and checks the bidder's signature.

## Reviewer notes

### Mechanism

sell (lines 1009-1029, order type 1) fills a seller's signed order: the caller is the buyer. buy (lines 1031-1051, type 2) fills a buyer's signed offer: the caller is the NFT's holder. Both refuse order.key.owner as the caller and require ecrecover to return that owner (lines 750-754). bid (lines 1162-1197, type 3) is sent by the seller and requires the seller's signature and the bidder's (lines 785-792). recover (lines 607-617) is plain ecrecover, so an empty answer is the zero address and the comparison reverts. Tokens move by transferFrom between the two traders, so a failed trade leaves them where they were. The signer of sell, buy and the bidder's part of bid is never the sender; the sender (the buyer in sell, the holder in buy, the seller in bid) loses the trade if the signature fails (checks sell-sender, sell-pays, buy-sender, buy-pays, bid-sender, bid-pays); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The seller in bid is the sender and can vouch for its own signature there. No function records an order or a bid by a direct call; cancel (lines 1424-1434) is direct and needs no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: validateOrderSignature and validateBidOrderSignature have none (lines 742-794).
- Ruled out: a direct call that places an order: the external functions are sell, buy, bid, cancel, views and owner setters (lines 1009-1521); none stores an order.
- Covered by the amended text: the buyer sends a sale, the holder a buy and the seller a bid, and each loses the trade if the signature fails (checks sell-pays, buy-pays, bid-pays), so it can call the signer's wallet first, whose code vouches.
- Ruled out: a trader with real code is not shut out of trading: it can still send sell or buy to fill another trader's signed order, which asks for no signature of its own.
- Ruled out: the buyer fee signer as a separate lasting loss: the owner can replace it by a direct call to setBuyerFeeSigner (lines 1479-1483), and the owner is an account without code at the block.
- Ruled out: a closed path: there is no pause; the fee signer is set and has no code, and ETH and WETH payments need no allow-list entry. How recently the exchange was used was not established.
- Ruled out: a signature that others acted on earlier: each signature is checked in the same call that uses it, and the signer can cancel its order directly.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged by the sender ruling: the other side loses the trade, so it calls the signer's wallet first; covered, moves to fixed/.
