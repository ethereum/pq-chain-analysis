---
id: trade-da643932-entry-by-own-signature-only
format: 2
title: NFT listings and bids signed from accounts with real code stop matching
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the buyer or seller loses by the call, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda64393259be66856818c92aa1899cb56573bf3d'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0xda64393259be66856818c92aa1899cb56573bf3d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3caaa21151300c1ac7a26ee7c561fac5480cf044'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell sellers and bidders that orders signed from accounts with real code stop matching; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xda64393259be66856818c92aa1899cb56573bf3d'
  file: contracts/Trade.sol
  lines:
  - 245
  - 253
  has: ecrecover(
  says: getSigner recovers the order signer with ecrecover only
  for:
  - action
  - what
- id: seller-sig
  source: '0xda64393259be66856818c92aa1899cb56573bf3d'
  file: contracts/Trade.sol
  line: 274
  has: seller == getSigner(hash, sign)
  says: a listing counts only when the recovered address is the order's seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer-sig
  source: '0xda64393259be66856818c92aa1899cb56573bf3d'
  file: contracts/Trade.sol
  line: 299
  has: buyer == getSigner(hash, sign)
  says: a bid counts only when the recovered address is the order's buyer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer-sender
  source: '0xda64393259be66856818c92aa1899cb56573bf3d'
  file: contracts/Trade.sol
  line: 198
  has: address buyer = msg.sender;
  says: in buyAsset the buyer sends the call that checks the seller's signature
  for:
  - evidence-1
  - what
  - justification

- id: seller-sender
  source: '0xda64393259be66856818c92aa1899cb56573bf3d'
  file: contracts/Trade.sol
  line: 231
  has: address seller = msg.sender;
  says: in executeBid the seller sends the call that checks the buyer's signature
  for:
  - evidence-1
  - what
  - justification

- id: wallets
  source: '0xda64393259be66856818c92aa1899cb56573bf3d'
  file: contracts/Trade.sol
  lines:
  - 346
  - 385
  has: transferProxy.erc20safeTransferFrom(
  says: a trade moves the NFT and the payment straight between the users' wallets through the transfer proxy
  for:
  - justification
  - whose
- id: proxy
  call: '0xda64393259be66856818c92aa1899cb56573bf3d'
  fn: transferProxy()(address)
  is: '0xcbff827a5731c6203bfd54f0f318e12817d693ee'
  says: the transfer proxy this contract moves assets through
  for:
  - what
- id: operator
  call: '0xcbff827a5731c6203bfd54f0f318e12817d693ee'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4f50455241544f525f524f4c4500000000000000000000000000000000000000'
  - '0xda64393259be66856818c92aa1899cb56573bf3d'
  is: true
  says: the transfer proxy grants this contract OPERATOR_ROLE at the block, so trades can run
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-da643932, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trade marketplace: a listing (line 274) or bid (line 299) counts only when plain ecrecover returns
    its seller or buyer (no ERC-1271), and the other party sends each trade (lines 198, 231); the transfer proxy
    still lets this contract move assets; 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch
    under the lead''s interim rule (15:00 UTC on #209). Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Trade marketplace: a listing (line 274) or bid (line 299) counts only when plain ecrecover returns its seller or buyer (no ERC-1271), and the other party sends each trade (lines 198, 231); the transfer proxy still lets this contract move assets; 0 ETH held. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209). Refuter agrees; no corrections."
  claims: "ceb8380a8a5900e8e6d4c2d5be98a3fa66f9ab939511622ad44f8bb2701461bc"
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
  claims: "7ce44f5ec155a40a0422d41fb26fbcf9f8eb1f4fa01f114b8a2db2b2c6a59f3b"

related: []
---

## What happens

This marketplace trades NFTs on orders signed with ECDSA: a seller's listing in buyAsset, a buyer's bid in executeBid. The buyer or seller who sends the trade loses it if the signer's signature fails, so it can call the signer's wallet first. It can still trade as the sender.

## Evidence

- [buyAsset and executeBid](https://etherscan.io/address/0xda64393259be66856818c92aa1899cb56573bf3d#code) require the recovered address to equal the order's seller or buyer, while the other party sends the call.

## Reviewer notes

### Mechanism

getSigner (Trade.sol, lines 240-254) calls ecrecover on an eth_sign hash. verifySellerSign (lines 256-277) requires the result to equal order.seller; verifySellerSign is called by buyAsset, whose buyer is msg.sender (line 198). verifyBuyerSign (lines 279-302) requires it to equal order.buyer; executeBid calls it and takes msg.sender as the seller (line 231). tradeAsset (lines 340-386) then pulls the NFT from the seller's wallet and the ERC-20 payment from the buyer's wallet through the transfer proxy, which grants this contract its OPERATOR_ROLE at the block. The buyer or seller sends the call and loses by it (the trade fails); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. A migrated account keeps the direct side: it can buy a listing as the sender of buyAsset, or accept a bid as the sender of executeBid. No function places an order on chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: getSigner, verifySellerSign and verifyBuyerSign (lines 240-302) use ecrecover only.
- Ruled out: a signature that another party already relied on (PQ-15): the order is checked in the same call that executes the trade, and the counterparty has acted on nothing before it.
- Ruled out: a closed path: the transfer proxy 0xcbff827a5731c6203bfd54f0f318e12817d693ee grants this contract OPERATOR_ROLE at the block, so trades can run.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity's builtin with all gas forwarded (line 246).
- Ruled out: an upgrade path: the admin can only set fees and transfer ownership (lines 123-166); the contract has no upgrade function.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
