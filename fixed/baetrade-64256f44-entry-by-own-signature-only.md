---
id: baetrade-64256f44-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer list or make offers
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its account to real code; no direct call lists or offers, and nothing
  held is affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  name: BAETrade
  code: verified
  code_url: https://etherscan.io/address/0x64256f44ee027bc405a56291a13ee91c90fd11c5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x486082148bc8dc9dee8c9e53649ea148291ff292'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers to settle open listings and offers before moving their account to real code; an EIP-7702 delegation
  keeps signing.
evidence_level: source
checks:
- id: rec-eth
  source: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  file: browser/BAETrade.sol
  line: 383
  has: v, rs[0], rs[1]) == tradeAddresses[1], "Invalid Order");
  says: buyArtworkETH requires the recovered address to equal the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-buy
  source: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  file: browser/BAETrade.sol
  line: 339
  has: v, rs[0], rs[1]) == tradeAddresses[1], "Invalid Order");
  says: buyArtwork requires the recovered address to equal the maker
  for:
  - what
- id: rec-bae
  source: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  file: browser/BAETrade.sol
  line: 407
  has: v, rs[0], rs[1]) == tradeAddresses[1], "Invalid Order");
  says: payWithBae requires the recovered address to equal the maker
  for:
  - what
- id: rec-offer
  source: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  file: browser/BAETrade.sol
  line: 434
  has: v, rs[0], rs[1]) == tradeAddresses[1], "Invalid Order");
  says: acceptOfferRequest requires the recovered address to equal the offer's maker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buy-direct
  source: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  file: browser/BAETrade.sol
  line: 389
  has: IERC1155(baeContract).safeTransferFrom(tradeAddresses[1], msg.sender, tradeValues[0], tradeValues[5],"");
  says: a buyer acts by calling buyArtworkETH directly and receives the artwork as msg.sender
  for:
  - notes
- id: accept-direct
  source: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  file: browser/BAETrade.sol
  line: 440
  has: IERC1155(baeContract).safeTransferFrom(msg.sender, tradeAddresses[1], tradeValues[0], tradeValues[5],"");
  says: a seller acts by calling acceptOfferRequest directly and sends its own artwork as msg.sender
  for:
  - evidence-2
- id: fee-setters
  source: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  file: browser/BAETrade.sol
  lines:
  - 284
  - 290
  has: function changeCreatorFee(uint256 _amount) public onlyAdmin{
  says: changeFee and changeCreatorFee set the two fees, owner only
  for:
  - evidence-3
- id: fee-math
  source: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  file: browser/BAETrade.sol
  line: 393
  has: tradeAddresses[1].transfer(amount.mul(1000 - fee - creatorFee - 10).div(1000));
  says: an ETH sale pays the seller 1000 - fee - creatorFee - 10 per mille, which reverts if the fees exceed 990
  for:
  - evidence-3
  - what
- id: no1271
  bytecode: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271-shifted
  bytecode: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  has: 0b135d3f
  absent: true
  says: nor the selector's shifted form
  for:
  - what
- id: owner-read
  call: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  fn: owner()(address)
  args: []
  is: '0x486082148bc8dc9dee8c9e53649ea148291ff292'
  says: the owner who can change the fees
  for:
  - evidence-3
- id: fee-read
  call: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  fn: fee()(uint256)
  args: []
  is: '40'
  says: the owner's fee is 40 per mille
  for:
  - evidence-3
  - what
- id: cfee-read
  call: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  fn: creatorFee()(uint256)
  args: []
  is: '100'
  says: the creator fee is 100 per mille, so the fees total under 990
  for:
  - evidence-3
  - what
- id: bae-read
  call: '0x64256f44ee027bc405a56291a13ee91c90fd11c5'
  fn: baeContract()(address)
  args: []
  is: '0x3edf71a31b80ff6a45fdb0858ec54de98df047aa'
  says: the ERC-1155 contract the artworks are traded in
  for:
  - what
- id: bae-code
  code: '0x3edf71a31b80ff6a45fdb0858ec54de98df047aa'
  is: contract
  says: the ERC-1155 contract has code at the block
  for:
  - what
- id: creators-read
  call: '0x3edf71a31b80ff6a45fdb0858ec54de98df047aa'
  fn: creators(uint256)(address)
  args:
  - 1
  is: '0x728fe008491998e528ab34a6ab5818a1651ca586'
  says: the ERC-1155 contract answers creators(), which ETH sales and offers pay
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-64256f44, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: listings and offers signed before the move are re-checked at execution and also stop
    counting, so ''list or offer before moving'' is wrong; say instead that a maker''s open listings and offers
    die once its account takes real code (settle them first) and that an EIP-7702 delegation keeps signing; what-2:
    ''it can still buy'' holds only if the migrated account''s code accepts an ERC-1155 safe transfer and, for ETH
    purchases, a 2,300-gas refund (lines 389, 394) (the card was edited after this answer)'
- who: reader-119, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost (LOW) to entry-by-own-signature-only, INFORMATIONAL PQ-21 (confirmed):
    BAETrade accepts listings and offers only with the maker''s own ECDSA signature and never asks ERC-1271; no
    direct call lists or offers. Live: ETH sales and offers run at the block. Reader correction after the refuter
    disagreed: the action now says to settle open listings and offers before moving (fills re-check the maker''s
    signature), and the conditional "can still buy" line was dropped. The card check accepted the corrected card.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lines 294/339/383/407/434 require ecrecover == maker with no ERC-1271 (bytecode lacks 1626ba7e) and no direct list/offer call; fees 40+100 and baeContract reads show ETH sales and offers live"
  claims: "a1f33d1ca1396a0f70304484fd760bfdc387e0b122b9c84360ae0905738cd5d2"
related: []
---

## What happens

This marketplace sells ERC-1155 artworks on listings and offers the maker signs with ECDSA; it never asks ERC-1271. No direct call lists or offers, so a maker whose account takes real code can do neither, and its open listings and offers stop filling. ETH sales and offers are live.

## Evidence

- [buyArtworkETH](https://etherscan.io/address/0x64256f44ee027bc405a56291a13ee91c90fd11c5#code) recovers the listing's signer with ecrecover and requires the maker named in the call (line 383).
- [acceptOfferRequest](https://etherscan.io/address/0x64256f44ee027bc405a56291a13ee91c90fd11c5#code) lets the caller sell its own artwork against a signed offer by a direct call (lines 434-440).
- [changeFee and changeCreatorFee](https://etherscan.io/address/0x64256f44ee027bc405a56291a13ee91c90fd11c5#code) let the owner set fees, 40 and 100 per mille at the block; ETH sales need at most 990.

## Reviewer notes

### Mechanism

Every trade function (buyArtwork line 339, buyArtworkETH 383, payWithBae 407, acceptOfferRequest 434) hashes the order with this address, prefixes the eth_sign header and requires ecrecover to equal tradeAddresses[1], the maker named in the call; invalidateOrder (294) cancels with the same check. On a listing the maker's ERC-1155 goes to the caller (389); on an offer the caller's ERC-1155 goes to the offerer (440) and the offerer's tokens move by transferFrom. No function lists or offers by a plain call, so a maker with real code can no longer enter an order; as a caller it can still buy listings or accept offers. Guards: per-order expiry and fill amount (arguments), and the fee split 1000 - fee - creatorFee - 10 (393), which reverts through SafeMath if the fees exceed 990 per mille; the owner sets both fees (284, 288). baeContract is set in the constructor (271).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature and the runtime code holds neither 0x1626ba7e nor 0x0b135d3f.
- Ruled out: a stored signer to rotate: the recovered address is compared only with the maker argument, so this is not a trusted-key notice.
- Ruled out: locked funds: the contract escrows nothing for makers; their artworks and tokens stay in their own accounts until a trade.
- Ruled out: a proxy: the address runs its own verified code, so this address is the one in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
