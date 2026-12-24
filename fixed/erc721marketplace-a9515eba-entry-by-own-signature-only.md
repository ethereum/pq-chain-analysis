---
id: erc721marketplace-a9515eba-entry-by-own-signature-only
format: 2
title: Adors buyers with real code make signed offers only through a vouching wallet
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the seller sends and receives the payment, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  name: ERC721Marketplace
  project: adors
  code: verified
  code_url: https://etherscan.io/address/0xa9515ebae4eae0ef8f63951283868614b7645027#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4906e4f95ad546ce865916f65c825e00630bffa8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call a buyer's wallet to vouch before sending its signed offer; the buyer can still buy listed NFTs itself.
evidence_level: source
checks:
- id: recover
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 918
  - 925
  has: (address signer, ) = ECDSA.tryRecover(hash, signature);
  says: the offer signature is recovered with ECDSA and nothing else
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 918
  - 925
  has: return signer == account;
  says: the recovered address must equal the account the check is given
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offer-sender
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1693
  - 1702
  has: require(order.seller == sender, "You must be the seller of the token");
  says: executeOfferERC20 can be sent only by the seller named in the call
  for:
  - evidence-2
  - justification
  - what
- id: offer-signer
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1704
  - 1716
  has: order.buyer
  says: executeOfferERC20 checks the signature against the buyer and reverts when it does not match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offer-pay
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1719
  - 1724
  has: order.buyer,
  says: after the signature check, the payment is taken from the buyer
  for:
  - evidence-2
  - justification
- id: offerp-sender
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1738
  - 1749
  has: require(order.seller == sender, "You must be the seller of the token");
  says: executeOfferWithPermitERC20 has the same sender rule
  for:
  - evidence-2
  - what
- id: offerp-signer
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1751
  - 1763
  has: order.buyer
  says: executeOfferWithPermitERC20 checks the signature against the buyer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offer-unlisted
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1847
  - 1857
  has: token.transferFrom(item.seller, sale.bidder, tokenId);
  says: an accepted offer moves the NFT from the seller's own account, not out of a listing
  for:
  - what
- id: seller-paid
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1868
  - 1873
  has: item.seller
  says: the sale pays the seller the buyer's price less the marketplace fee and royalty
  for:
  - justification
  - what
- id: fee-rate
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: fee()(uint256)
  args: []
  is: '128'
  says: the marketplace fee is 128 basis points (1.28%) at the block
  for:
  - justification
  - what
- id: fee-receiver
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: feeReceiver()(address)
  args: []
  is: '0xb5333b7088cb8b9bcb46e38b8649adad91df66ec'
  says: the marketplace fee goes to feeReceiver, not the seller
  for:
  - justification
  - notes
- id: list-escrow
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1143
  - 1168
  has: address(this),
  says: a listed NFT is held by the marketplace, put there by its seller
  for:
  - what
- id: buy-eth
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1239
  - 1261
  has: payable(sender),
  says: buyWithETH sells a listed NFT to the caller, with no signature
  for:
  - action
  - what
- id: buy-price
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1246
  - 1250
  has: require(incomingBidPrice == item.buyNowPrice, "Incorrect price");
  says: buyWithETH takes the price from the stored listing
  for:
  - justification
  - what
- id: buy-erc
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1263
  - 1287
  has: item.buyNowPrice
  says: buyWithERC20 buys for the caller at the stored listing's price, with no signature
  for:
  - action
  - what
- id: bid-eth
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1408
  - 1418
  has: require(item.deadline > block.timestamp, "Auction has ended");
  says: createBidETH needs an auction its seller has opened
  for:
  - evidence-3
  - justification
  - what
- id: bid-erc
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1455
  - 1464
  has: require(item.deadline > block.timestamp, "Auction ended");
  says: createBidERC20 needs an auction its seller has opened
  for:
  - evidence-3
  - justification
  - what
- id: unlisted
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: getListing(address,uint256)((uint8,address,address,address,uint256,uint256,uint256,uint256))
  args:
  - '0xd0ad8e0b975f59e67709134986b984d917bcf3a9'
  - 5
  is:
  - 0
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  - 0
  - 0
  says: the NFT used in the next check has no listing at the block
  for:
  - what
- id: bid-refused
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: createBidERC20(address,uint256,uint256)()
  args:
  - '0xd0ad8e0b975f59e67709134986b984d917bcf3a9'
  - 5
  - 1000000000000000
  from: '0x5f1d658f86a1473f04e2a588dda1b6a566b869fc'
  reverts_with: Auction ended
  says: a direct bid on an NFT that is not listed is refused at the block
  for:
  - evidence-3
  - justification
  - what
- id: listed
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: getListing(address,uint256)((uint8,address,address,address,uint256,uint256,uint256,uint256))
  args:
  - '0xfdf03360a6739b2fbd6da97fc04a1f10b19bf8cb'
  - 71
  is:
  - 1
  - '0x4906e4f95ad546ce865916f65c825e00630bffa8'
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 10000000000000000
  - 0
  - 0
  says: an NFT is listed for a fixed price in ETH at the block
  for:
  - action
  - what
- id: open
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  data: '0x360db4ec000000000000000000000000d0ad8e0b975f59e67709134986b984d917bcf3a9000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000004906e4f95ad546ce865916f65c825e00630bffa8000000000000000000000000244b84ed1150d994774be96f71cdeca7bb16d4bc000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000070dbd88000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041747cdd3ac899c8b955fd2621a0cffb7812c0d90708044de1fa6c969bd095d6c7530ad85db022c815e9b01a4e8939870ac6aa63425c91ae189e9096da2e1f9c8c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4906e4f95ad546ce865916f65c825e00630bffa8'
  reverts_with: Invalid order signature
  says: at the block a seller's call reaches the signature check, which refuses an offer whose named buyer is not
    the signer
  for:
  - what
- id: buyer-refused
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  data: '0x360db4ec000000000000000000000000d0ad8e0b975f59e67709134986b984d917bcf3a9000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000004906e4f95ad546ce865916f65c825e00630bffa80000000000000000000000005f1d658f86a1473f04e2a588dda1b6a566b869fc000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000070dbd88000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041747cdd3ac899c8b955fd2621a0cffb7812c0d90708044de1fa6c969bd095d6c7530ad85db022c815e9b01a4e8939870ac6aa63425c91ae189e9096da2e1f9c8c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5f1d658f86a1473f04e2a588dda1b6a566b869fc'
  reverts_with: You must be the seller of the token
  says: 'an offer sent by the buyer who signed it is refused: the sender must be the seller'
  for:
  - evidence-2
  - what
- id: offer-signed
  call: '0x0000000000000000000000000000000000000001'
  data: '0x6ece55b99db918e995047356352a06dd700f13c92268e2a6a51329ecdc847a9a000000000000000000000000000000000000000000000000000000000000001b747cdd3ac899c8b955fd2621a0cffb7812c0d90708044de1fa6c969bd095d6c7530ad85db022c815e9b01a4e8939870ac6aa63425c91ae189e9096da2e1f9c8c'
  is: '0x0000000000000000000000005f1d658f86a1473f04e2a588dda1b6a566b869fc'
  says: the signature in that offer recovers to the buyer it names, over the offer's EIP-712 hash for this contract
  for:
  - evidence-2
- id: offer-signed-seller
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  data: '0x360db4ec000000000000000000000000d0ad8e0b975f59e67709134986b984d917bcf3a9000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000010000000000000000000000004906e4f95ad546ce865916f65c825e00630bffa80000000000000000000000005f1d658f86a1473f04e2a588dda1b6a566b869fc000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000070dbd88000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041747cdd3ac899c8b955fd2621a0cffb7812c0d90708044de1fa6c969bd095d6c7530ad85db022c815e9b01a4e8939870ac6aa63425c91ae189e9096da2e1f9c8c1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x4906e4f95ad546ce865916f65c825e00630bffa8'
  reverts: true
  says: sent by the seller, the same offer reverts with no reason text, so not with Invalid order signature
  for:
  - evidence-2
- id: weth-ok
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: isSupportedERC20(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: WETH is an accepted payment token at the block
  for:
  - what
- id: no-1271
  bytecode: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - justification
  - what
- id: name
  call: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  fn: name()(string)
  is: Adors Marketplace
  says: the contract calls itself Adors Marketplace
  for:
  - what
- id: project-line
  source: '0xa9515ebae4eae0ef8f63951283868614b7645027'
  file: ERC721Marketplace.sol
  lines:
  - 1086
  - 1086
  has: string public name = "Adors Marketplace";
  says: the verified source names the project Adors
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: s-a9515eba, the row's refuter
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-205, the reader who settled the row
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Adors: a buyer''s signed offer on an unlisted NFT can be sent only by the seller and has no direct
    call: PQ-21, no-vouch. The refuter agreed.'
- who: "reader-205"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Adors: a buyer's signed offer on an unlisted NFT can be sent only by the seller and has no direct call: PQ-21, no-vouch. The refuter agreed."
  claims: "c9f4919b5e3568ab14b2eb4f979a78c5e402313ab964108ad19ce49e573c3977"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the seller sends executeOfferERC20 and receives the buyer's payment, so it can call the buyer's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the seller sends executeOfferERC20 and receives the buyer's payment, so it calls the buyer's wallet first.; checks re-ran on the node at the block"
  claims: "a26a3ad953bb85edac71dabe7396ba4bab2220208ace17fb37ed85ffecb0c6c5"
related: [erc721marketplace-a9515eba-signed-shortcut-lost]
---

## What happens

On this open NFT market, a buyer can sign an offer for an unlisted NFT, and only the seller can send it. The seller sends and receives the buyer's payment, so it can call the buyer's wallet first and the wallet vouches. No direct call makes an offer; the buyer can still buy listed NFTs itself.

## Evidence

- [executeOfferERC20 and executeOfferWithPermitERC20](https://etherscan.io/address/0xa9515ebae4eae0ef8f63951283868614b7645027#code) accept an offer when its ECDSA signature recovers to the buyer.
- [Both functions](https://etherscan.io/address/0xa9515ebae4eae0ef8f63951283868614b7645027#code) require the sender to be the seller; an offer sent by the buyer who signed it is refused.
- [createBidETH and createBidERC20](https://etherscan.io/address/0xa9515ebae4eae0ef8f63951283868614b7645027#code) take no signature, but need an auction that the seller has opened.

## Reviewer notes

### Mechanism

executeOfferERC20 (1693-1736) and executeOfferWithPermitERC20 (1738-1791) are sent by the seller and check the buyer's order signature through _isValidSignature (918-925: ECDSA.tryRecover, then equality with the buyer). Payment is then taken from the buyer's allowance and the NFT moves from the seller's own account to the buyer (1857), so an offer is for an NFT that is not held in a listing. With real code at the buyer the recovery is empty and the call reverts with Invalid order signature. The seller sends the call and receives the buyer's payment less the marketplace fee and royalty (checks offer-sender, seller-paid, fee-rate); the buyer loses the offer and the seller, which loses the sale if the signature fails, can call the buyer's wallet first; covered by the amended EIP-8151. Direct calls for a buyer: buyWithETH and buyWithERC20 (fixed listings), createBidETH and createBidERC20 (open auctions). Each needs the seller to have listed the NFT first and none records an offer on an unlisted one. A buyer can also send atomicBuyETH or atomicBuyERC20, which need the seller's signature, not its own. State at the block: the offer functions have no pause; WETH is accepted. The offer used in the checks was signed for this review by a fresh key; it shows who can send, not real use. No transaction in which a seller accepted an offer was looked up, so real use of the offers is not established.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call for the same act: bids need an auction opened by the seller, purchases a listing or the seller's signature.
- Ruled out: a buyer that sends the checking call itself: both functions require the sender to be the seller, and a validly signed offer sent by its buyer is refused.
- Ruled out: an ERC-1271 path: _isValidSignature has none and the selector is not in the code.
- Ruled out: funds locked: a signed offer moves nothing until it is accepted, and payment and signature check are in the same call.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA, which forwards the remaining gas.
- Ruled out: a closed path: at the block a seller's call reaches the signature check, and WETH is accepted.
- Covered by the amended text: the seller sends and receives the buyer's payment (checks offer-sender, seller-paid, fee-rate).
- Ruled out: sellers' signed sale orders: another issue with its own card, because a seller can list by a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-23: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the seller sends and receives the buyer's payment, so it calls the buyer's wallet first; covered by the amended text, moves to fixed/.
