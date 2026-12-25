---
id: trade-450750f5-entry-by-own-signature-only
format: 2
title: Sellers and buyers lose signed trades if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the counterparty sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0x450750f5fa00129b275651ebbe187dd7557d3022#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b690134d883bfad3e246d958804cc483a9ec946'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers and buyers to settle their signed trades before their account takes real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: getsigner
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 272
  has: return ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v, sign.r, sign.s);
  says: getSigner recovers with ecrecover over the eth-signed hash
  for:
  - evidence-3
  - what
- id: seller
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 277
  has: require(seller == getSigner(hash, sign), "seller sign verification failed");
  says: verifySellerSign requires the recovered signer to equal the seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 282
  has: require(buyer == getSigner(hash, sign), "buyer sign verification failed");
  says: verifyBuyerSign requires the recovered signer to equal the buyer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-sign
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 289
  has: require(_owner == getSigner(hash, sign), "Owner sign verification failed");
  says: verifyOwnerSign requires the collection owner's signature
  for:
  - evidence-3
  - justification
- id: buy
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 384
  has: verifySellerSign(order.seller, order.tokenId, order.unitPrice, order.erc20Address, order.nftAddress, sign);
  says: buyAsset checks the seller's signature
  for:
  - evidence-1
  - what
- id: buy-caller
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 385
  has: order.buyer = msg.sender;
  says: buyAsset sets the caller as the buyer, so the buyer sends the fill
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bid
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 395
  has: verifyBuyerSign(order.buyer, order.tokenId, order.amount, order.erc20Address, order.nftAddress, order.qty,
    sign);
  says: executeBid checks the buyer's signature
  for:
  - evidence-2
  - what
- id: bid-caller
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 396
  has: order.seller = msg.sender;
  says: executeBid sets the caller as the seller, so the seller sends the fill
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-buy-owner
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 355
  has: verifyOwnerSign(order.nftAddress, order.seller, order.tokenURI, ownerSign);
  says: mintAndBuyAsset checks the collection owner's signature
  for:
  - evidence-3
  - what
- id: mint-buy-seller
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 356
  has: verifySellerSign(order.seller, order.tokenId, order.unitPrice, order.erc20Address, order.nftAddress, sign);
  says: mintAndBuyAsset checks the seller's signature
  for:
  - notes
- id: mint-buy-caller
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 357
  has: order.buyer = msg.sender;
  says: mintAndBuyAsset sets the caller as the buyer, so the buyer sends the fill
  for:
  - what
- id: mint-bid-owner
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 370
  has: verifyOwnerSign(order.nftAddress,order.seller, order.tokenURI, ownerSign);
  says: mintAndExecuteBid checks the collection owner's signature
  for:
  - evidence-3
  - what
- id: mint-bid-buyer
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 371
  has: verifyBuyerSign(order.buyer, order.tokenId, order.amount, order.erc20Address, order.nftAddress, order.qty,sign);
  says: mintAndExecuteBid checks the buyer's signature
  for:
  - notes
- id: mint-bid-caller
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 372
  has: order.seller = msg.sender;
  says: mintAndExecuteBid sets the caller as the seller, so the seller sends the fill
  for:
  - what
- id: trade-nft
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 327
  has: transferProxy.erc721safeTransferFrom(IERC721(order.nftAddress), order.seller, order.buyer, order.tokenId);
  says: tradeAsset moves the NFT from the seller to the buyer
  for:
  - notes
- id: trade-pay
  source: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  file: Trade.sol
  line: 344
  has: transferProxy.erc20safeTransferFrom(IERC20(order.erc20Address), order.buyer, order.seller, fee.assetFee);
  says: tradeAsset moves the payment from the buyer to the seller
  for:
  - notes
- id: no-1271
  selector: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  selector: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - what
- id: code
  code: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  is: contract
  bytes: 7027
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x450750f5fa00129b275651ebbe187dd7557d3022'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: proxy-operator
  call: '0x0f93e740334c0d4c9784ddc0f7d36d3ddf6eaca5'
  fn: operator()(address)
  is: '0x450750f5fa00129b275651ebbe187dd7557d3022'
  says: the transfer proxy's operator is this contract at the block
  for:
  - notes
- id: proxy-source
  source: '0x0f93e740334c0d4c9784ddc0f7d36d3ddf6eaca5'
  file: TransferProxy.sol
  line: 120
  has: function erc721safeTransferFrom(IERC721 token, address from, address to, uint256 tokenId) external onlyOperator
    {
  says: the transfer proxy accepts transfers only from its operator
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 2 recoveries on this code, the last at block 14,995,446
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
- who: r-450750f5, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-183, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trade contract: buyAsset and executeBid settle signed orders by ecrecover against the order''s seller
    or buyer (and the mint variants also check the collection owner); the counterparty sends, so a signer whose
    account takes real code cannot vouch; no ERC-1271 path; the contract holds 0 ETH and the path is open at the
    block (not a proxy; census records 2 recoveries, last block 14,995,446). PQ-21, INFORMATIONAL, liveness. Kept
    in findings/ with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and
    another party (the counterparty) sends the checking call, which the card''s check names; until the owner rules,
    such rows do not move to fixed/. The refuter agreed with no objection.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Trade.sol 271-289, 379-395: buyAsset and executeBid verify ECDSA recovery against the order's seller or buyer (lines 277, 282, 289), set the caller as the counterparty (lines 385, 396) and have no ERC-1271 path; contract holds 0 ETH and is not a proxy; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (counterparty sends, signer cannot vouch)."
  claims: "fbdae45dc3e00bc785827b50a57e96dc5895aa615a9f2992c4a539c030927ffb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the counterparty sends the call and loses the trade when the signer's signature fails, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The counterparty sends the call and loses the trade if the signer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "822035788e4cc7390aae9c77bbc8d881bd7c504f9408095b956e39bf2edc4f20"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy-caller and bid-caller show the counterparty sends each fill and loses the trade when the other's signature fails, so it calls that wallet first: covered"
  claims: "822035788e4cc7390aae9c77bbc8d881bd7c504f9408095b956e39bf2edc4f20"
related: []
---

## What happens

buyAsset and executeBid settle signed orders; the mint variants also check the collection owner. Each requires ecrecover to return the order's seller or buyer. The counterparty sends and loses the trade if that fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [buyAsset](https://etherscan.io/address/0x450750f5fa00129b275651ebbe187dd7557d3022#code) calls verifySellerSign, which requires the recovered signer to equal order.seller, and sets the caller as the buyer.
- [executeBid](https://etherscan.io/address/0x450750f5fa00129b275651ebbe187dd7557d3022#code) calls verifyBuyerSign, which requires the recovered signer to equal order.buyer, and sets the caller as the seller.
- [getSigner](https://etherscan.io/address/0x450750f5fa00129b275651ebbe187dd7557d3022#code) returns ecrecover's result; the mint variants also check the collection owner's signature.

## Reviewer notes

### Mechanism

buyAsset (Trade.sol 379-389) is sent by the buyer: it calls verifySellerSign(order.seller, ...) (384; 275-278), which requires seller == getSigner(hash, sign) (277), where getSigner (271-273) calls ecrecover over the eth-signed hash (272). executeBid (391-400) is sent by the seller: it calls verifyBuyerSign(order.buyer, ...) (395; 280-283), which requires buyer == getSigner(hash, sign) (282). mintAndBuyAsset (349-362) and mintAndExecuteBid (364-377) add verifyOwnerSign (355, 370; 286-290), which requires the collection's contractOwner() signature (289). buyAsset and mintAndBuyAsset set order.buyer = msg.sender (385, 357); executeBid and mintAndExecuteBid set order.seller = msg.sender (396, 372). tradeAsset (324-347) then moves the NFT (327-336) and the payment (344) through the transfer proxy. Neither ERC-1271 selector is in the runtime code, so an empty recovery for a signer with real code does not equal the order's seller or buyer and the require reverts. The counterparty sends the call and loses the trade when the signer's signature fails, so it can call the signer's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: getSigner calls ecrecover directly (line 272), and neither isValidSignature selector is in the runtime code (checks no-1271, no-1271-legacy).
- Ruled out: a direct call for the same trade: all four functions that settle an order check a signature (buyAsset 384, executeBid 395, mintAndBuyAsset 356, mintAndExecuteBid 371).
- Ruled out: the signer is the caller: buyAsset and mintAndBuyAsset set the caller as the buyer (385, 357), and executeBid and mintAndExecuteBid set the caller as the seller (396, 372).
- Ruled out: the signer is called first: the functions check the signatures before tradeAsset (384-386, 395-397) and never call the signer's account.
- Ruled out: a closed path: the contract is not a proxy (code check: 7,027 bytes), the transfer proxy 0x0f93e740334C0D4C9784ddc0f7D36D3dDf6eAca5 returns this contract as its operator at the block (check proxy-operator), and the census records 2 recoveries on this code, the last at block 14,995,446 (check census).
- Ruled out: signer funds locked: the assets stay in the signer's wallet and move by transferFrom in the same call (tradeAsset, lines 327-344).
- Ruled out: an EIP-7702 delegation still recovers (the precompile exempts delegation indicators), and warming changes only the gas price, not the empty recovery for an account with real code.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents; the card is about this address alone.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
