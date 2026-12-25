---
id: trade-04697bb4-entry-by-own-signature-only
format: 2
title: Trade sellers and buyers lose trades if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the other trader sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0833f35a1bad8480f6379974b82519134916d33b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers and buyers to finish their trades before their account takes real code; the counterparty sends
  the trade.
evidence_level: source
checks:
- id: rec
  source: '0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811'
  file: Trade.sol
  line: 427
  has: return ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v, sign.r, sign.s);
  says: getSigner recovers with ecrecover directly
  for:
  - evidence-3
  - what
- id: seller
  source: '0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811'
  file: Trade.sol
  line: 432
  has: require(seller == getSigner(hash, sign), "seller sign verification failed");
  says: verifySellerSign requires the recovered signer to equal the seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer
  source: '0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811'
  file: Trade.sol
  line: 437
  has: require(buyer == getSigner(hash, sign), "buyer sign verification failed");
  says: verifyBuyerSign requires the recovered signer to equal the buyer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buy
  source: '0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811'
  file: Trade.sol
  line: 482
  has: verifySellerSign(order.seller, order.tokenId, order.unitPrice, order.erc20Address, order.nftAddress, sign);
  says: buyAsset verifies the seller's signature
  for:
  - evidence-1
  - what
- id: bid
  source: '0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811'
  file: Trade.sol
  line: 491
  has: verifyBuyerSign(order.buyer, order.tokenId, order.amount, order.erc20Address, order.nftAddress, order.qty,
    sign);
  says: executeBid verifies the buyer's signature
  for:
  - evidence-2
  - what
- id: nft
  source: '0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811'
  file: Trade.sol
  line: 465
  has: transferProxy.erc721safeTransferFrom(IERC721(order.nftAddress), order.seller, order.buyer, order.tokenId);
  says: tradeAsset transfers the NFT from the seller's wallet to the buyer
  for:
  - evidence-3
- id: pay
  source: '0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811'
  file: Trade.sol
  line: 476
  has: transferProxy.erc20safeTransferFrom(IERC20(order.erc20Address), order.buyer, order.seller, fee.assetFee);
  says: tradeAsset transfers the payment from the buyer's wallet to the seller
  for:
  - evidence-3
- id: buyer-caller
  source: '0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811'
  file: Trade.sol
  line: 483
  has: order.buyer = msg.sender;
  says: buyAsset takes the buyer as the caller, who sends the fill
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seller-caller
  source: '0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811'
  file: Trade.sol
  line: 492
  has: order.seller = msg.sender;
  says: executeBid takes the seller as the caller, who sends the fill
  for:
  - action
  - evidence-2
  - justification
  - what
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
- who: r-04697bb4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trade, verified source: sellers sign offers filled by buyAsset and buyers sign bids filled by executeBid;
    each recovers the signer with ecrecover and requires it to equal the seller or buyer named in the order, and
    the counterparty is the caller (order.buyer or order.seller set to msg.sender). PQ-21 INFORMATIONAL, impact
    liveness, unfixed no-vouch: the counterparty sends the trade, so a signer whose account takes real code cannot
    vouch; assets stay in its wallet. Sender checks buyer-caller and seller-caller added. Refuter agreed.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyAsset and executeBid recover the seller/buyer with ecrecover and require the order party; the counterparty is the caller; checks pass."
  claims: "69b3c5940c8c17be046f2479aa6c6e3f61e26141d8ff21e5074ffdf2e7b52b22"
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
  claims: "1485da037959bc5b1d15d82c083b0b7deda68947b78f455b06733d8d4937a78f"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyer-caller and seller-caller show the counterparty sends each fill and loses the trade when the other's signature fails: covered"
  claims: "1485da037959bc5b1d15d82c083b0b7deda68947b78f455b06733d8d4937a78f"
related: []
---

## What happens

Sellers sign offers filled by buyAsset; buyers sign bids filled by executeBid. ecrecover must return the signer named in the order. The other trader sends the call and loses the trade if that signature fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [buyAsset](https://etherscan.io/address/0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811#code) calls verifySellerSign, which requires the recovered signer to equal order.seller.
- [executeBid](https://etherscan.io/address/0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811#code) calls verifyBuyerSign, which requires the recovered signer to equal order.buyer.
- [getSigner](https://etherscan.io/address/0x04697bb4ae52d03911d6acefbf5d69bbaf2b8811#code) returns ecrecover; tradeAsset moves the seller's NFT and the buyer's payment between their wallets.

## Reviewer notes

### Mechanism

buyAsset computes the fee, calls verifySellerSign(order.seller, tokenId, unitPrice, erc20Address, nftAddress, sign), sets order.buyer = msg.sender and runs tradeAsset. executeBid calls verifyBuyerSign(order.buyer, tokenId, amount, erc20Address, nftAddress, qty, sign), sets order.seller = msg.sender and runs tradeAsset. getSigner returns ecrecover over the eth-signed hash; verifySellerSign requires seller == getSigner and verifyBuyerSign requires buyer == getSigner. The counterparty sends the call and the assets stay in the signer's own wallet, moving by transferFrom inside tradeAsset. The other trader sends the call and loses the trade when the signer's signature fails, so it can call the signer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: getSigner calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call to list or bid without a signature: none; buyAsset and executeBid both verify the counterparty's signature.
- Ruled out: Signer funds locked: assets stay in the signer's wallet and move by transferFrom in the same call.
- Ruled out: State at the block: the contract has no pause; a fresh order with valid fields is open to a counterparty.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
