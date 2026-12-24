---
id: trade-8322c710-entry-by-own-signature-only
format: 2
title: Offers and bids signed by accounts with real code are refused
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the buyer or seller sends and loses the trade, so it calls the wallet first.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0x8322c710130b382bb8ea9224c95185aacc49bde3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0cbf64a8b9562688e262245e1ba7ec4502b8d058'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before making this contract the operator again, warn users that offers and bids signed by accounts with
  real code fail.
evidence_level: source
checks:
- id: rec
  source: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  file: contracts/Trade.sol
  line: 98
  has: return ecrecover(
  says: getSigner returns what ecrecover returns, with no other way to check a signer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: seller
  source: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  file: contracts/Trade.sol
  line: 110
  has: require(seller == getSigner(hash, sign), "seller sign verification failed");
  says: the recovered address must be the seller named in the order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer
  source: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  file: contracts/Trade.sol
  line: 123
  has: require(buyer == getSigner(hash, sign), "buyer sign verification failed");
  says: the recovered address must be the buyer named in the order
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buy
  source: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  file: contracts/Trade.sol
  line: 173
  has: verifySellerSignature(order.seller,
  says: buyAsset checks the seller's signature before the trade
  for:
  - evidence-1
  - justification
  - what
- id: buy-caller
  source: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  file: contracts/Trade.sol
  line: 174
  has: order.buyer = msg.sender;
  says: the buyer is whoever calls buyAsset, so the buyer sends the checking call
  for:
  - evidence-1
  - justification
  - what
- id: bid
  source: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  file: contracts/Trade.sol
  lines:
  - 182
  - 190
  has: verifyBuyerSignature(
  says: executeBid checks the buyer's signature before the trade
  for:
  - evidence-2
  - justification
  - what
- id: bid-caller
  source: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  file: contracts/Trade.sol
  line: 191
  has: order.seller = msg.sender;
  says: the seller is whoever calls executeBid, so the seller sends the checking call
  for:
  - evidence-2
  - justification
  - what
- id: nft
  source: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  file: contracts/Trade.sol
  line: 149
  has: transferProxy.erc721safeTransferFrom(order.nftAddress, order.seller, order.buyer, order.tokenId);
  says: the NFT moves from the seller's own wallet, through the transfer proxy
  for:
  - justification
  - notes
- id: pay
  source: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  file: contracts/Trade.sol
  line: 167
  has: transferProxy.erc20safeTransferFrom(order.erc20Address, order.buyer, order.seller, fee.assetFee);
  says: every trade ends with a payment from the buyer's own wallet, through the transfer proxy
  for:
  - justification
  - what
- id: proxy
  call: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  fn: transferProxy()(address)
  is: '0x435015b7202306b64b15795615a6365e7d735b71'
  says: the transfer proxy this contract uses
  for:
  - evidence-3
  - what
- id: gate
  source: '0x435015b7202306b64b15795615a6365e7d735b71'
  file: contracts/TransferProxy.sol
  line: 31
  has: require(operator == msg.sender,
  says: the transfer proxy moves assets only for its operator
  for:
  - what
- id: gate-pay
  source: '0x435015b7202306b64b15795615a6365e7d735b71'
  file: contracts/TransferProxy.sol
  line: 81
  has: ) external override onlyOperator {
  says: the payment function carries the operator check
  for:
  - what
- id: operator
  call: '0x435015b7202306b64b15795615a6365e7d735b71'
  fn: operator()(address)
  is: '0xb01cab69a3d48f3bce7c58b0a14a82d52cf674b5'
  says: the proxy's operator is another contract at the block
  for:
  - action
  - evidence-3
  - what
- id: refused
  call: '0x435015b7202306b64b15795615a6365e7d735b71'
  fn: erc20safeTransferFrom(address,address,address,uint256)
  args:
  - '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  - '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  - '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  - 0
  from: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  reverts_with: 'OperatorRole: caller does not have the Operator role'
  says: the proxy refuses a payment asked for by this contract
  for:
  - evidence-3
  - what
- id: was-operator
  call: '0x435015b7202306b64b15795615a6365e7d735b71'
  fn: operator()(address)
  is: '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  at: 13706088
  says: this contract was the proxy's operator at block 13,706,088
  for:
  - notes
- id: switch
  source: '0x435015b7202306b64b15795615a6365e7d735b71'
  file: contracts/TransferProxy.sol
  lines:
  - 39
  - 44
  has: function changeOperator(address _operator) external onlyOwner
  says: the proxy's owner can name any non-zero operator
  for:
  - action
  - what
- id: proxy-owner
  call: '0x435015b7202306b64b15795615a6365e7d735b71'
  fn: owner()(address)
  is: '0x0cbf64a8b9562688e262245e1ba7ec4502b8d058'
  says: who owns the transfer proxy at the block
  for:
  - what
- id: owner-eoa
  code: '0x0cbf64a8b9562688e262245e1ba7ec4502b8d058'
  is: empty
  says: the proxy's owner is an account without code
  for:
  - notes
- id: owner-live
  nonce: '0x0cbf64a8b9562688e262245e1ba7ec4502b8d058'
  min: 123
  says: the proxy's owner has sent transactions
  for:
  - what
- id: restore
  call: '0x435015b7202306b64b15795615a6365e7d735b71'
  fn: changeOperator(address)(bool)
  args:
  - '0x8322c710130b382bb8ea9224c95185aacc49bde3'
  from: '0x0cbf64a8b9562688e262245e1ba7ec4502b8d058'
  is: true
  says: the owner's call that makes this contract the operator again succeeds at the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8322c710, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-185, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT trade contract; PQ-21, INFORMATIONAL. A seller''s offer and a buyer''s bid need the signer''s
    own ECDSA signature, and the counterparty sends the call. Dormant: the transfer proxy names another operator
    at the block, and its owner can change that. unfixed: no-vouch under the ruling of 2026-12-21 on #209: the signer
    is the one who loses, and someone else sends the checking call. The refuter agreed; no correction.'
- who: "reader-185"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyAsset and executeBid compare ecrecover with the seller or buyer (110, 123) while the other party sends (174, 191); the proxy refuses this contract at the block and its owner can restore it."
  claims: "32397e570938ca0350b64c7bb8120be9e6b83235582ddca448f212ed1e198b8d"
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends buyAsset and the seller executeBid, each losing the trade if the signature fails, so it can call the signer's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-2f92-7672-9f07-5663d8ed09a0, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all claims hold: the buyer sends buyAsset and the seller executeBid, each losing the trade if the signature fails, so it calls the signer's wallet first; checks ok on node"
  claims: "73285bf54089c6abfe1156b06042bc99ea47106afc8b988f52e2c9f4a1037751"
related: []
---

## What happens

Sellers sign offers and buyers sign bids; the other party sends the trade. The buyer sends buyAsset and the seller executeBid, each losing the trade if the signature fails, so it can call the signer's wallet first. Trading is off: the proxy serves another contract until its owner restores this one.

## Evidence

- [buyAsset](https://etherscan.io/address/0x8322c710130b382bb8ea9224c95185aacc49bde3#code) requires the recovered signer to be the seller, and its caller is the buyer.
- [executeBid](https://etherscan.io/address/0x8322c710130b382bb8ea9224c95185aacc49bde3#code) requires the recovered signer to be the buyer, and its caller is the seller.
- [The transfer proxy](https://etherscan.io/address/0x435015b7202306b64b15795615a6365e7d735b71#readContract) names another contract as its operator and refuses this one.

## Reviewer notes

### Mechanism

buyAsset (Trade.sol 170-178) checks the seller's signature (173, 110) and sets the buyer to the caller (174). executeBid (180-195) checks the buyer's signature (182-190, 123) and sets the seller to the caller (191). Both recover through getSigner, a plain ecrecover (98). The signer loses its offer or bid; the buyer sends buyAsset and the seller executeBid, each losing the trade if the signature fails (checks buy-caller, bid-caller, pay), so under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. tradeAsset (147-168) then moves the NFT and the payment between the two wallets through the transfer proxy fixed at deployment (66). At the block that proxy's operator is 0xB01Cab69, so each trade reverts at the proxy. The proxy's owner, an account without code that has sent transactions, can call changeOperator to restore this contract, so the path is dormant and not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: getSigner has none (line 98).
- Ruled out: a direct call that places an offer or a bid: none in Trade.sol. An account with real code can still take the other side directly: sell into a signed bid with executeBid, or buy a signed offer with buyAsset.
- Covered by the amended text: the buyer sends buyAsset and the seller executeBid, each losing the trade if the signature fails (checks buy-caller, bid-caller, pay).
- Ruled out: a path closed for good: the proxy's owner can restore this contract with one call (check restore).
- Ruled out: a retired copy of code in use elsewhere: the dossier lists no copies; the operator at the block, 0xB01Cab69, is a proxy that runs a different market contract.
- Ruled out: locked funds: the NFT and the payment stay in the parties' wallets until the trade (lines 149, 167).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged under the owner's sender ruling: the buyer or seller sends and loses the trade; covered by the amended text, moves to fixed/.
