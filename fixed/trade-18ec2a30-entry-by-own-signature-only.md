---
id: trade-18ec2a30-entry-by-own-signature-only
format: 2
title: Zomta sellers and buyers lose trades if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the other trader sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0x18ec2a30ecaaec7a77953ae4dc57d80626a86825#code
  copies: 1
  upgradeable: 'no'
  admin: '0x85bdbdbdbeffb365c97f03b328fd4f68a0fc1581'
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
  source: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  file: contracts/Zomta721.sol
  line: 375
  has: return ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v, sign.r, sign.s);
  says: getSigner recovers with ecrecover directly
  for:
  - evidence-3
  - what
- id: seller
  source: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  file: contracts/Zomta721.sol
  line: 380
  has: require(seller == getSigner(hash, sign), "seller sign verification failed");
  says: verifySellerSign requires the recovered signer to equal the seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer
  source: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  file: contracts/Zomta721.sol
  line: 385
  has: require(buyer == getSigner(hash, sign), "buyer sign verification failed");
  says: verifyBuyerSign requires the recovered signer to equal the buyer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  source: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  file: contracts/Zomta721.sol
  line: 391
  has: require(_owner == getSigner(hash, sign), "Owner sign verification failed");
  says: a lazy mint also requires the NFT contractOwner's signature
  for:
  - notes
- id: buy
  source: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  file: contracts/Zomta721.sol
  line: 510
  has: verifySellerSign(order.seller, order.tokenId, order.unitPrice, order.erc20Address, order.nftAddress, sign);
  says: buyAsset verifies the seller's signature
  for:
  - evidence-1
  - what
- id: bid
  source: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  file: contracts/Zomta721.sol
  line: 521
  has: verifyBuyerSign(order.buyer, order.tokenId, order.amount, order.erc20Address, order.nftAddress, order.qty,
    sign);
  says: executeBid verifies the buyer's signature
  for:
  - evidence-2
  - what
- id: nft
  source: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  file: contracts/Zomta721.sol
  line: 430
  has: transferProxy.erc721safeTransferFrom(IERC721(order.nftAddress), order.seller, order.buyer, order.tokenId);
  says: tradeAsset transfers the NFT from the seller's wallet to the buyer
  for:
  - evidence-3
- id: pay
  source: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  file: contracts/Zomta721.sol
  line: 448
  has: payable(order.seller).transfer(fee.assetFee);
  says: tradeAsset pays the seller from the buyer's payment
  for:
  - evidence-3
- id: buyer-caller
  source: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  file: contracts/Zomta721.sol
  line: 511
  has: order.buyer = msg.sender;
  says: buyAsset takes the buyer as the caller, who sends the fill
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seller-caller
  source: '0x18ec2a30ecaaec7a77953ae4dc57d80626a86825'
  file: contracts/Zomta721.sol
  line: 522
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
- who: r-18ec2a30, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trade (Zomta721), verified source: sellers sign offers filled by buyAsset and buyers sign bids filled
    by executeBid; each recovers the signer with ecrecover and requires it to equal the seller or buyer named in
    the order, and the counterparty is the caller (order.buyer or order.seller set to msg.sender). PQ-21 INFORMATIONAL,
    impact liveness, unfixed no-vouch: the counterparty sends the trade, so a signer whose account takes real code
    cannot vouch; assets stay in its wallet. Sender checks buyer-caller and seller-caller added; refuter agreed.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyAsset and executeBid recover the seller/buyer with ecrecover and require the order party; the counterparty is the caller; checks pass."
  claims: "00b4a0fb85bdb0b83e309d83fadc6b083e61bd572fe18daab5b2efa7a1aa53da"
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
  claims: "819af273a7758db2fb2f1f8500f7b09d2e54544123137cd41bd3ab2ed847cd89"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy and executeBid take the caller as the counterparty, who loses the trade when the other's signature fails: covered"
  claims: "819af273a7758db2fb2f1f8500f7b09d2e54544123137cd41bd3ab2ed847cd89"
related: []
---

## What happens

Sellers sign offers filled by buyAsset; buyers sign bids filled by executeBid. ecrecover must return the signer named in the order. The other trader sends the call and loses the trade if that signature fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [buyAsset](https://etherscan.io/address/0x18ec2a30ecaaec7a77953ae4dc57d80626a86825#code) calls verifySellerSign, which requires the recovered signer to equal order.seller.
- [executeBid](https://etherscan.io/address/0x18ec2a30ecaaec7a77953ae4dc57d80626a86825#code) calls verifyBuyerSign, which requires the recovered signer to equal order.buyer.
- [getSigner](https://etherscan.io/address/0x18ec2a30ecaaec7a77953ae4dc57d80626a86825#code) returns ecrecover; tradeAsset moves the seller's NFT and the buyer's payment between their wallets.

## Reviewer notes

### Mechanism

buyAsset checks the nonce and fee, calls verifySellerSign(order.seller, tokenId, unitPrice, erc20Address, nftAddress, sign), sets order.buyer = msg.sender and runs tradeAsset. executeBid calls verifyBuyerSign(order.buyer, ...), sets order.seller = msg.sender and runs tradeAssetByBid. getSigner returns ecrecover over the eth-signed hash; verifySellerSign requires seller == getSigner and verifyBuyerSign requires buyer == getSigner. mintAndBuyAsset and mintAndExecuteBid also require verifyOwnerSign, the NFT contractOwner's signature, beside the seller or buyer signature. The other trader sends the call and loses the trade when the signer's signature fails, so it can call the signer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: getSigner calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call to list or bid without a signature: none; buyAsset and executeBid verify the counterparty's signature.
- Ruled out: Signer funds locked: assets stay in the signer's wallet and move by transferFrom in the same call.
- Ruled out: State at the block: the contract has no pause; a fresh order with an unused nonce is open to a counterparty.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
