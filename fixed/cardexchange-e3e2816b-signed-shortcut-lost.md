---
id: cardexchange-e3e2816b-signed-shortcut-lost
format: 2
title: Card sellers lose signed off-chain listings once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a seller that moves its account to real code loses signed listings; it can still list by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  name: CardExchange
  code: verified
  code_url: https://etherscan.io/address/0xe3e2816b588053c7cab81dfaac034d4743f49aba#code
  copies: 2
  family: 84ced0288c1de7104927eecf00c56e7e
  upgradeable: 'no'
  admin: '0x4ad374e0836c26bec213a19d3e030f8b3a8acde4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Sellers moving to real code should list with createSellOrdersForTokenIds and make sure their account accepts
  a 2,300-gas ETH transfer.
evidence_level: source
checks:
- id: domain
  source: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  file: CardExchange.sol
  line: 155
  has: Sell Gods Unchained cards on gu.cards
  says: the signed orders' domain names Gods Unchained card sales
  for:
  - what
- id: recover-tid
  source: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  file: CardExchange.sol
  line: 625
  has: return ecrecover(hashSellOrdersForTokenIds(ids, tokenIds, prices), v, r, s);
  says: a signed sell order is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: seller-tid
  source: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  file: CardExchange.sol
  line: 551
  has: address seller = _recoverForTokenIds(sellOrderIds, sellOrderTokenIds, sellOrderPrices, v, r, s);
  says: the recovered address becomes the seller of the order
  for:
  - evidence-1
  - justification
  - what
- id: approval
  source: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  file: CardExchange.sol
  line: 504
  has: require(godsUnchainedCards.isApprovedForAll(payableSeller, address(this)), "Operator approval missing!");
  says: an order is created only if the seller approved the exchange for its cards
  for:
  - evidence-1
  - what
- id: zero-approval
  call: '0x629cdec6acc980ebeebea9e5003bcd44db9fc5ce'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  is: 'false'
  says: the zero address that a failed recovery yields has not approved the exchange, so the signed order reverts
  for:
  - what
- id: direct-tid
  source: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  file: CardExchange.sol
  lines:
  - 440
  - 441
  has: _createSellOrdersForTokenIds(ids, prices, tokenIds, msg.sender);
  says: createSellOrdersForTokenIds lists cards for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-pq
  source: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  file: CardExchange.sol
  line: 469
  has: function createSellOrdersForProtosAndQualities(
  says: a second direct listing function exists for protos and qualities
  for:
  - action
- id: paused
  call: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  fn: paused()(bool)
  is: 'false'
  says: the exchange is not paused at the block
  for:
  - what
- id: locked
  call: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  fn: lockedInFunds()(uint256)
  is: '102500000000000'
  says: 0.0001025 ETH is locked for unsettled buy orders
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  is: '102500000000000'
  says: the whole ETH balance is the buyers' locked funds
  for:
  - whose
- id: no-1271
  selector: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is nowhere in the exchange's code
  for:
  - notes
- id: payout-2300
  source: '0xe3e2816b588053c7cab81dfaac034d4743f49aba'
  file: CardExchange.sol
  line: 734
  has: sellOrder.seller.transfer(sellOrder.price);
  says: every sale pays the seller with a 2,300-gas transfer
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e3e2816b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: listing directly is not enough for a seller with code: every sale pays the seller by
    a 2,300-gas transfer (line 734), so the action should also tell sellers to make sure their account accepts such
    a transfer, else every settlement reverts (the card was edited after this answer)'
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gods Unchained card exchange: signed off-chain sell orders recover with plain ECDSA, no ERC-1271;
    sellers can still list directly with createSellOrdersForTokenIds/ProtosAndQualities. PQ-19, INFORMATIONAL (re-rated
    from LOW). Refuter''s objection resolved: sellers are paid with a 2,300-gas transfer (line 734), so the action
    now also tells a migrating seller to make sure its account accepts such a transfer, backed by the refuter''s
    payout-2300 check.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed orders take seller from plain ecrecover (CardExchange.sol:551,625) and need its approval (504, false for 0x0); createSellOrdersForTokenIds (440-441) lists msg.sender's cards; not paused"
  claims: "08ffb85d344dc22daa25d36c7c513eb889c346f76e0e5317114ae76275fafea3"
related: []
---

## What happens

This Gods Unchained card exchange lists a seller's cards from a sell order the seller signed with ECDSA, or from the seller's own call. If the seller's account takes real code, its signed orders fail; direct listing and an EIP-7702 delegation still work. The exchange is not paused.

## Evidence

- [Signed sell orders](https://etherscan.io/address/0xe3e2816b588053c7cab81dfaac034d4743f49aba#code) are recovered with ecrecover and listed for the recovered address, which must have approved the exchange.
- [createSellOrdersForTokenIds](https://etherscan.io/address/0xe3e2816b588053c7cab81dfaac034d4743f49aba#code) lists the caller's own cards with no signature.

## Reviewer notes

### Mechanism

createOffChainSignedSellOrdersForTokenIds and ...ForProtosAndQualities (and the two createBuyOrderAndSettleWithOffChainSellOrder... functions that call the same private paths) recover the seller with ecrecover over an EIP-712 hash (lines 551, 597, 625, 652) and create the order under sellOrdersById[seller]. _createSellOrder (line 504) requires the Gods Unchained Cards contract to report the seller as having approved the exchange for all its cards. Under EIP-8151 a seller whose account has real code recovers to nothing, Solidity yields address(0), and isApprovedForAll(0, exchange) is false at the block, so the call reverts with 'Operator approval missing!'. The same seller can list directly with createSellOrdersForTokenIds or createSellOrdersForProtosAndQualities (lines 440-441, 469), which use msg.sender. At the block the exchange is not paused, the owner is 0x4ad374e0...cde4, and lockedInFunds equals the ETH balance (one or more unsettled buy orders, users' money).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for sellers with code: the bytecode does not hold the ERC-1271 selector 0x1626ba7e, and the seller is taken from ecrecover alone (line 551).
- Ruled out: a rated issue for a signature another party already holds (PQ-15): the signed order is checked in the same call that uses it, and the seller can void an off-chain order without a signature through cancelSellOrders (lines 673-677).
- Ruled out: a fixed gas amount for the recovery: the source calls ecrecover with no gas constant; the study's scan found no gas constant.
- Ruled out: a seller's proceeds are paid with a 2,300-gas transfer (line 734); a seller whose new code needs more gas to receive ETH would make settlement revert, but that is not an effect of the recovery change and is not this card.
- Ruled out: another address runs the same code (0x641eb054e97e9079c5fd6da0eadcbfbe214c93e7 per the study's family table); it is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
