---
id: exchange-79b00c4b-entry-by-own-signature-only
format: 2
title: NFT traders whose accounts take real code can no longer place signed orders
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a maker with real code; the other trader sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x79b00c4b7c73519c8ae319bd98c16109531570ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb822fc581cae695a6112f24d753f6884e45f57ad'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers who move to real code to fill others' orders through sell or buy, where the caller signs nothing.
evidence_level: source
checks:
- id: ecr
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  line: 612
  has: return ecrecover(fullMessage, v, r, s);
  says: every signature here is recovered with plain ecrecover, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  lines:
  - 746
  - 750
  has: order.key.owner,
  says: the address recovered from the order signature must equal the order's owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sell-check
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  line: 1019
  has: validateOrderSignature(order, sig);
  says: sell checks the maker's signature before it moves anything
  for:
  - evidence-1
  - what
- id: buy-check
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  line: 1041
  has: validateOrderSignature(order, sig);
  says: buy checks the maker's signature before it moves anything
  for:
  - evidence-1
  - what
- id: bid-check
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  lines:
  - 1177
  - 1178
  has: validateBidOrderSignature(order, buyerSig, buyer, buyingAmount);
  says: bid checks the owner's order signature and the bidder's signature
  for:
  - evidence-2
  - what
- id: bid-match
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  lines:
  - 781
  - 788
  has: ) == bidder,
  says: the address recovered from the bid signature must equal the bidder
  for:
  - evidence-2
  - justification
  - what
- id: sell-sender
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  line: 1017
  has: require(order.key.owner != msg.sender, "Invalid owner");
  says: the maker of a sale order cannot send sell
  for:
  - evidence-1
  - what
- id: buy-sender
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  line: 1039
  has: require(order.key.owner != msg.sender, "Invalid owner");
  says: the maker of a purchase offer cannot send buy
  for:
  - evidence-1
  - what
- id: bid-sender
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  line: 1175
  has: require(order.key.owner == msg.sender, "Not owner");
  says: only the NFT's owner, not the bidder, sends bid
  for:
  - evidence-2
  - what
- id: sell-taker
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  line: 1024
  has: transferToken(order, msg.sender, isStore, storeParams);
  says: in sell the caller is the counterparty and gets the NFT; no signature of the caller is an input
  for:
  - action
  - justification
- id: buy-taker
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  line: 1046
  has: transferToken(order, msg.sender, isStore, storeParams);
  says: in buy the caller is the counterparty and delivers the NFT; no signature of the caller is an input
  for:
  - action
  - justification
- id: nft
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  lines:
  - 1059
  - 1064
  has: IERC721(order.key.sellAsset.token),
  says: a filled sale order moves the NFT from the maker to the buyer
  for:
  - what
- id: fee-sig
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  lines:
  - 1439
  - 1446
  has: ) == buyerFeeSigner,
  says: each fill also needs a fee signature by the stored buyerFeeSigner
  for:
  - notes
- id: fee-set
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  lines:
  - 1476
  - 1480
  has: buyerFeeSigner = newBuyerFeeSigner;
  says: the owner replaces the fee signer by a direct call
  for:
  - notes
- id: eth-pay
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  line: 1302
  has: _seller.transfer(remaining);
  says: an ETH sale pays the maker with a 2,300-gas transfer inside the sale itself
  for:
  - notes
- id: cancel
  source: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  file: Exchange.sol
  lines:
  - 1421
  - 1423
  has: require(order.key.owner == msg.sender, "Not an owner");
  says: a maker cancels its order by a direct call
  for:
  - notes
- id: fee-now
  call: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  fn: buyerFeeSigner()(address)
  args: []
  is: '0xcfe7036ca7896c23b0DF2446252407e885ad44fD'
  says: a fee signer is set at the block
  for:
  - notes
- id: fee-eoa
  code: '0xcfe7036ca7896c23b0df2446252407e885ad44fd'
  is: empty
  says: the fee signer is an account without code
  for:
  - notes
- id: owner
  call: '0x79b00c4b7c73519c8ae319bd98c16109531570ca'
  fn: owner()(address)
  args: []
  is: '0xB822fC581CaE695a6112f24D753f6884e45f57ad'
  says: the owner, who can replace the fee signer
  for:
  - notes
- id: owner-eoa
  code: '0xb822fc581cae695a6112f24d753f6884e45f57ad'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xb822fc581cae695a6112f24d753f6884e45f57ad'
  min: 46
  says: the owner key has sent transactions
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
- who: r-79b00c4b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: false for the auction order (type 3), also a signed order to sell an NFT: its maker must
    send bid itself (line 1175) and that call checks the maker''s own order signature (line 1177), so its wallet
    can vouch. The card should limit ''cannot vouch'' to orders filled through sell or buy and to a bidder''s bid,
    and say an auction seller sends bid itself, so its wallet can vouch. (the card was edited after this answer)'
- who: reader-185, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT exchange; PQ-21, INFORMATIONAL. sell, buy and bid need the maker''s or bidder''s own ECDSA signature,
    and no direct call places an order. unfixed: no-vouch under the ruling of 2026-12-21 on #209: the signer is
    the one who loses, and someone else sends the checking call. Reader''s corrections after the refuter and the
    card check: an auction seller sends bid itself and can vouch, so the sentence is limited to sell, buy and a
    bidder''s bid; an ETH sale is paid from the caller''s ETH, not by allowance.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sell and buy refuse the maker as sender (1017, 1039) and compare ecrecover with it (746-750); bid checks the bidder but the NFT owner sends it (1175-1178); no function stores an order."
  claims: "fa29a0894b4ad90226acb40fe742de9e9ac101f296e532d7fcadafad491a96ce"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the other trader sends the call and loses the trade when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The other trader sends the call and loses the trade if the maker's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "fc04b600f51a7e02929fef24c09b78b13f74ab5ddfd051ad905cf754b90cf3f8"
related: []
---

## What happens

This NFT exchange fills a sale order, offer or bid after checking its maker's ECDSA signature. The other party sends the call and loses the trade if that signature fails, so it can call the maker's wallet first, which vouches. An EIP-7702 delegation still works.

## Evidence

- [sell and buy](https://etherscan.io/address/0x79b00c4b7c73519c8ae319bd98c16109531570ca#code) recover the order's signer, require it to be the order's owner, and refuse a call sent by that owner.
- [bid](https://etherscan.io/address/0x79b00c4b7c73519c8ae319bd98c16109531570ca#code) is sent by the NFT's owner and requires the bidder's own signature.

## Reviewer notes

### Mechanism

sell (lines 1006-1026) and buy (1028-1048) require order.key.owner != msg.sender, then validateOrderSignature (738-752) requires ecrecover (line 612) to return order.key.owner. bid (1159-1194) is sent by order.key.owner; it checks that owner's order signature and, in validateBidOrderSignature (767-790), the bidder's. All three also require a fee signature by buyerFeeSigner (1433-1447), then move the NFT by approval and the payment by allowance, or from the caller's ETH in an ETH sale (1302); a payment token other than ETH and WETH must be allowed first. A maker with real code recovers as zero, so the call reverts. The other trader sends the call and loses the trade when the maker's signature fails, so it can call the maker's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a maker with code: validateOrderSignature and validateBidOrderSignature compare the ecrecover result directly.
- Ruled out: a direct call that places an order: no function stores one; the owner's direct call is cancel (lines 1421-1431), which only ends an order.
- Ruled out: the fee signer as the issue: the owner, an account without code that has sent transactions, replaces it directly with setBuyerFeeSigner (lines 1476-1480), so that key is covered.
- Ruled out: a lock through the 2,300-gas ETH payment to the maker (line 1302): it runs inside the sale, so a refusal reverts the sale and the NFT stays with the maker.
- Ruled out: a retired service: every fill also needs a fee signature by a key whose service was not contacted; a key is presumed live, and the owner can replace it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
