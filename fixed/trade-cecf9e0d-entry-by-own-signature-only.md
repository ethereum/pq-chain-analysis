---
id: trade-cecf9e0d-entry-by-own-signature-only
format: 2
title: NFT listings and bids stop counting once a maker's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer or seller loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1aa88705f543f0fc7303974d73a7dee22d6adaae'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Warn makers that signed listings and bids from accounts with real code fail; accept ERC-1271 in a new deployment.
evidence_level: source
checks:
- id: buyasset
  source: '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  file: contracts/Trade.sol
  lines:
  - 172
  - 197
  has: function buyAsset(Order calldata order, Sign calldata sign)
  says: buyAsset verifies the seller's signature and runs the trade
  for:
  - evidence-1
  - what
- id: executebid
  source: '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  file: contracts/Trade.sol
  lines:
  - 208
  - 230
  has: function executeBid(Order calldata order, Sign calldata sign)
  says: executeBid verifies the buyer's signature and runs the trade
  for:
  - evidence-2
  - what
- id: recover
  source: '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  file: contracts/Trade.sol
  lines:
  - 243
  - 251
  has: ecrecover(
  says: the signer is recovered with ecrecover only
  for:
  - action
  - justification
  - what
- id: sellercmp
  source: '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  file: contracts/Trade.sol
  line: 272
  has: seller == getSigner(hash, sign),
  says: the listing must recover to order.seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyercmp
  source: '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  file: contracts/Trade.sol
  line: 297
  has: buyer == getSigner(hash, sign),
  says: the bid must recover to order.buyer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buyersender
  source: '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  file: contracts/Trade.sol
  line: 196
  has: address buyer = msg.sender;
  says: in buyAsset the buyer sends the call that checks the seller's signature
  for:
  - evidence-1
  - what
  - justification

- id: sellersender
  source: '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  file: contracts/Trade.sol
  line: 229
  has: address seller = msg.sender;
  says: in executeBid the seller sends the call that checks the buyer's signature
  for:
  - evidence-2
  - what
  - justification

- id: pull
  source: '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  file: contracts/Trade.sol
  lines:
  - 344
  - 383
  has: transferProxy.erc20safeTransferFrom(
  says: the NFT and the payment move between the parties' own wallets through the transfer proxy
  for:
  - justification
  - what
  - whose
- id: operator
  call: '0x9f8c84eabb7d6b3e204b55cb6d17ce68ad13fa95'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4f50455241544f525f524f4c4500000000000000000000000000000000000000'
  - '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  is: true
  says: the transfer proxy lets this contract move assets at the block, so trades can run
  for:
  - what
- id: proxy
  call: '0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd'
  fn: transferProxy()(address)
  is: '0x9f8c84eabb7d6b3e204b55cb6d17ce68ad13fa95'
  says: the transfer proxy this contract uses
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cecf9e0d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trade marketplace: a listing or bid counts only when plain ecrecover returns its maker (Trade.sol
    272, 297; no ERC-1271), and the other party sends the call that checks it (lines 196, 229); a maker sending
    its own order would trade with itself; the transfer proxy still gives this contract OPERATOR_ROLE; 0 ETH held.
    PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead''s interim rule (15:00 UTC on #209):
    the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673).
    Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Trade marketplace: a listing or bid counts only when plain ecrecover returns its maker (Trade.sol 272, 297; no ERC-1271), and the other party sends the call that checks it (lines 196, 229); a maker sending its own order would trade with itself; the transfer proxy still gives this contract OPERATOR_ROLE; 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209): the signer loses and someone else sends the checking call, so it stays in findings/ until the owner rules (#3673). Refuter agrees; no corrections."
  claims: "36ae64d1b350d3acb8780bc11dfe25b7ffbbccfdffc7cfea86037fdd74c9c9ff"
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
  claims: "4dc0535c2f050605d112aba904f9262a64f9955b17f2bd862ae0a2c6ef828cfc"

related: []
---

## What happens

This marketplace trades an NFT when a buyer fills a seller's signed listing or a seller fills a buyer's signed bid. The buyer or seller who sends the trade loses it if the signer's signature fails, so it can call the signer's wallet first. An order counts only if its signature recovers to its maker.

## Evidence

- [buyAsset](https://etherscan.io/address/0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd#code) checks the seller's signature and makes the caller the buyer.
- [executeBid](https://etherscan.io/address/0xcecf9e0d042458ffea3b8e0757cdc17892dfb8dd#code) checks the buyer's signature and makes the caller the seller.

## Reviewer notes

### Mechanism

buyAsset (Trade.sol 172-200) marks the nonce used, computes fees, and calls verifySellerSign, which hashes (nftAddress, tokenId, erc20Address, unitPrice, nonce), recovers it with ecrecover over the eth_sign prefix (getSigner, 238-252) and requires the result to equal order.seller (271-274); the buyer is msg.sender (196). executeBid (208-233) does the same with verifyBuyerSign (296-299) against order.buyer, and the seller is msg.sender (229). tradeAsset (338-384) then moves the NFT from the seller and the payment token from the buyer through the transfer proxy 0x9f8c84eabb7d6b3e204b55cb6d17ce68ad13fa95, which grants this contract OPERATOR_ROLE at the block, so the path is live. There is no ERC-1271 branch and no function that places a listing or bid without a signature. The buyer or seller sends the call and loses by it (the trade fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: an account with real code can still trade as the taker (it calls buyAsset as buyer or executeBid as seller, lines 196 and 229, with no signature of its own), but nothing lets it place a listing or a bid itself.
- Ruled out: path closed: the contract still holds OPERATOR_ROLE on its transfer proxy at the block, and the fee setters and owner are live (owner 0x1aa8...adae holds ADMIN_ROLE), so trades can run.
- Ruled out: ERC-1271: verifySellerSign and verifyBuyerSign compare the ecrecover result only (lines 271-274, 296-299).
- Ruled out: a rated issue: no fixed gas to the precompile (Solidity's ecrecover forwards all gas) and no signature rechecked after another party acted on it; the signature is checked in the call that uses it.
- Ruled out: funds locked: the contract pulls assets from the parties' own wallets during the trade (lines 345-383) and keeps none.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
