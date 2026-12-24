---
id: trade-6712365e-entry-by-own-signature-only
format: 2
title: Sellers and bidders whose accounts take real code lose their signed orders
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer or seller loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6712365e0e2734e55a4114b1d9f14289ac2d7892'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0x6712365e0e2734e55a4114b1d9f14289ac2d7892#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d04a27b0893c6f3c7d805a39fa268b9822c627a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sellers and bidders that their signed orders fail once their account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x6712365e0e2734e55a4114b1d9f14289ac2d7892'
  file: Trade.sol
  lines:
  - 271
  - 273
  has: return ecrecover(
  says: getSigner returns what ecrecover returns, with no other path
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seller-sig
  source: '0x6712365e0e2734e55a4114b1d9f14289ac2d7892'
  file: Trade.sol
  line: 277
  has: require(seller == getSigner(hash, sign), "seller sign verification failed");
  says: a listing needs a signature that recovers to the seller, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer-sig
  source: '0x6712365e0e2734e55a4114b1d9f14289ac2d7892'
  file: Trade.sol
  line: 282
  has: require(buyer == getSigner(hash, sign), "buyer sign verification failed");
  says: a bid needs a signature that recovers to the buyer, or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sale-caller
  source: '0x6712365e0e2734e55a4114b1d9f14289ac2d7892'
  file: Trade.sol
  lines:
  - 391
  - 401
  has: order.buyer = msg.sender;
  says: 'buyAsset checks the seller''s signature and makes the caller the buyer: the buyer sends the call'
  for:
  - evidence-2
  - justification
  - what
- id: bid-caller
  source: '0x6712365e0e2734e55a4114b1d9f14289ac2d7892'
  file: Trade.sol
  lines:
  - 403
  - 412
  has: order.seller = msg.sender;
  says: 'executeBid checks the buyer''s signature and makes the caller the seller: the seller sends the call'
  for:
  - evidence-2
  - justification
  - what
- id: pay
  source: '0x6712365e0e2734e55a4114b1d9f14289ac2d7892'
  file: Trade.sol
  line: 356
  has: order.buyer, order.seller, fee.assetFee
  says: 'the payment goes from the buyer to the seller: the money handled is the traders'''
  for:
  - whose
- id: no-1271
  selector: '0x6712365e0e2734e55a4114b1d9f14289ac2d7892'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  selector: '0x6712365e0e2734e55a4114b1d9f14289ac2d7892'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 2 recoveries on this code, the last at block 15,489,373
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6712365e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trade: sellers and bidders sign orders, the other side sends the call that recovers the signature,
    and there is no signed path to submit one''s own order. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s
    2026-12-21 interim). The lazy-mint functions also need the collection owner''s signature, a key each collection
    reports; not part of this card. Refuter agreed; correction by the reader: the action told signers to settle
    their own orders, which they cannot send.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Trade: sellers and bidders sign orders, the other side sends the call that recovers the signature, and there is no signed path to submit one's own orde"
  claims: "db512ea5ffb2ce5032e16ddadbb31a9be64cf00adaecfa32f5bb3a0c711bf354"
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
  claims: "54834767300ae23cfdfea38c75cf835a50f8d52da550f2495bbfcc79a68800ad"

related: []
---

## What happens

Sellers list NFTs and buyers bid by signing, and the contract checks the signature with ECDSA only. The buyer or seller who sends the trade loses it if the signer's signature fails, so it can call the signer's wallet first. That account can still buy a listing or accept a bid directly.

## Evidence

- [verifySellerSign and verifyBuyerSign](https://etherscan.io/address/0x6712365e0e2734e55a4114b1d9f14289ac2d7892#code) require the recovered address to be the seller or buyer named in the order.
- [buyAsset](https://etherscan.io/address/0x6712365e0e2734e55a4114b1d9f14289ac2d7892#code) makes its caller the buyer, and executeBid makes its caller the seller; the caller signs nothing.

## Reviewer notes

### Mechanism

buyAsset (lines 391-401) and mintAndBuyAsset (359-373) call verifySellerSign (275-278) with order.seller, then set order.buyer = msg.sender. executeBid (403-412) and mintAndExecuteBid (375-389) call verifyBuyerSign (280-283) with order.buyer, then set order.seller = msg.sender. Both checks compare the named party with getSigner (271-273), a plain ecrecover. The buyer or seller sends the call and loses by it (the trade fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The contract itself does not call the named party's account. tradeAsset (337-357) then moves the NFT from seller to buyer and the payment from buyer to seller. State at the block: the four trade functions are open to everyone; their own guards are an unused nonce, the price test and the signatures. There is no pause, sale window or cap; the owner can set only the two fees and the owner. The last recovery the census records for this code is at block 15,489,373 (2 in all), so the path is open but shows little use. The two mint functions also need a signature of the NFT collection's contractOwner() (296-300), a key read from the collection named in the order, not stored here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: neither isValidSignature selector is in the runtime code, and getSigner is a plain ecrecover (271-273).
- Ruled out: a direct call that lists or bids: the four external trade functions (359-412) each need the maker's signature; the maker who calls one becomes the other side of the trade.
- Covered by the amended text: the sender loses or earns by the call.
- Ruled out: a signature another party already acted on: the order is checked and settled in one call, and a maker can stop it without migrating by moving the NFT or withdrawing the token approval.
- Ruled out: a closed path: no pause, window or cap in the source; each nonce is used once and signers choose new ones.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity with all remaining gas (272).
- Ruled out: the collection owner's signature on the mint functions: contractOwner() is a key of each NFT collection, which this card does not judge; no collection was read, so whether a buyer there depends on a key that cannot be replaced is not established.
- Ruled out: assets held here: value reads 0 ETH and 0 priced tokens; unpriced tokens were not listed, so the card does not say the contract holds nothing.
- Ruled out: copies: the dossier lists no copies, proxies or dependents.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
