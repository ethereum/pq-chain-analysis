---
id: trade-c0384cda-entry-by-own-signature-only
format: 2
title: Sellers and buyers whose accounts take real code cannot settle trades here
status: confirmed
severity: INFORMATIONAL
justification: Works until a trader moves its account to real code; the counterparty sends buyAsset or executeBid,
  so it cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdc179e3750641e2be2f95382a30e9d8a3d2becee'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell traders to finish signed trades here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: getsigner
  source: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  file: Trade.sol
  line: 427
  has: return ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v, sign.r, sign.s);
  says: getSigner recovers with ecrecover over the eth-signed hash
  for:
  - action
  - evidence-1
  - what
- id: seller
  source: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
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
  source: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  file: Trade.sol
  line: 437
  has: require(buyer == getSigner(hash, sign), "buyer sign verification failed");
  says: verifyBuyerSign requires the recovered signer to equal the buyer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buy
  source: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  file: Trade.sol
  line: 479
  has: function buyAsset(Order memory order, Sign memory sign) public returns(bool) {
  says: buyAsset is public and the buyer sends it
  for:
  - evidence-2
  - justification
  - what
- id: buy-seller
  source: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  file: Trade.sol
  line: 482
  has: verifySellerSign(order.seller, order.tokenId, order.unitPrice, order.erc20Address, order.nftAddress, sign);
  says: buyAsset checks the seller's signature
  for:
  - what
- id: buy-caller
  source: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  file: Trade.sol
  line: 483
  has: order.buyer = msg.sender;
  says: buyAsset sets the caller as the buyer
  for:
  - evidence-2
  - what
- id: bid
  source: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  file: Trade.sol
  line: 489
  has: function executeBid(Order memory order, Sign memory sign) public returns(bool) {
  says: executeBid is public and the seller sends it
  for:
  - evidence-2
  - justification
  - what
- id: bid-buyer
  source: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  file: Trade.sol
  line: 491
  has: verifyBuyerSign(order.buyer, order.tokenId, order.amount, order.erc20Address, order.nftAddress, order.qty,
    sign);
  says: executeBid checks the buyer's signature
  for:
  - what
- id: bid-caller
  source: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  file: Trade.sol
  line: 492
  has: order.seller = msg.sender;
  says: executeBid sets the caller as the seller
  for:
  - evidence-2
  - what
- id: trade
  source: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  file: Trade.sol
  line: 465
  has: transferProxy.erc721safeTransferFrom(IERC721(order.nftAddress), order.seller, order.buyer, order.tokenId);
  says: tradeAsset moves the NFT from the seller to the buyer
  for:
  - evidence-3
- id: no-1271
  selector: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
- id: no-1271-legacy
  selector: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
- id: code
  code: '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  is: contract
  bytes: 4936
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 2 recoveries on this code, the last at block 12,887,859
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0384cda, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trade 0xc0384cda: buyAsset (Trade.sol 479-487) is public and the buyer sends it; it checks verifySellerSign(order.seller,
    ...) (482, 430-433) which requires seller == getSigner(hash, sign) (432), with getSigner calling ecrecover (426-428);
    it sets order.buyer = msg.sender (483). executeBid (489-496) is public and the seller sends it; it checks verifyBuyerSign(order.buyer,
    ...) (491, 435-438, 437) and sets order.seller = msg.sender (492). tradeAsset (463-477) moves the NFT and payment
    through the transfer proxy. PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness: a
    seller or buyer whose account takes real code cannot settle a trade; the counterparty sends the call and the
    signer''s account is never called before the check, so the signer cannot vouch; unfixed: no-vouch (lead ruling
    #4197). No ERC-1271 path; contract holds 0 ETH. Refuter r-c0384cda agreed; draft and refute written in the reader
    session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks at the block: buyAsset and executeBid recover the seller or buyer with ecrecover and require the order's trader, set the caller as the counterparty, move the NFT and payment, and there is no ERC-1271 path."
  claims: "b70875fdc26eb5d342129f592ace02c48f224f4153276f064b5e6910621dac48"
related: []
---

## What happens

buyAsset settles a seller's signed order when the buyer sends it; executeBid settles a buyer's signed bid when the seller sends it. Each recovers the signer with ecrecover and requires it to equal the seller or buyer, so a signer with real code cannot vouch. An EIP-7702 delegation works.

## Evidence

- [Trade.sol](https://etherscan.io/address/0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710#code) recovers the seller in buyAsset and the buyer in executeBid with ecrecover and requires it to equal the order's trader; no ERC-1271 path.
- [buyAsset](https://etherscan.io/address/0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710#code) and executeBid are public and set the caller as the counterparty, so the signer is not the caller.
- [tradeAsset](https://etherscan.io/address/0xc0384cda6bb2128d8c77e1aa39d0eb75347c1710#code) moves the NFT and payment between the two parties through the transfer proxy.

## Reviewer notes

### Mechanism

Trade.sol: buyAsset (479-487) is public; the buyer sends it and it checks verifySellerSign(order.seller, ...) (482, 430-433), which requires seller == getSigner(hash, sign) (432); getSigner (426-428) calls ecrecover over the eth-signed hash (427). executeBid (489-496) is public; the seller sends it and checks verifyBuyerSign(order.buyer, ...) (491, 435-438), which requires buyer == getSigner(hash, sign) (437). buyAsset sets order.buyer = msg.sender (483) and executeBid sets order.seller = msg.sender (492); tradeAsset (463-477) then moves the NFT (465, 468) and the payment (470-476) through the transfer proxy. Neither ERC-1271 selector is in the runtime code, so an empty recovery does not equal a nonzero trader and the require reverts. The counterparty sends the call and the signer's account is never called before the check, so a seller or buyer whose account has real code cannot vouch. The contract holds 0 ETH at the block. The census records 2 recoveries on this code, the last at block 12,887,859.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for traders with real code: the runtime code has neither isValidSignature selector and getSigner recovers with ecrecover only.
- Ruled out: a direct call for the signed trade: buyAsset and executeBid are the only functions that settle an order and both need the signer's signature (482, 491).
- Ruled out: the signer is the caller: buyAsset sets msg.sender as the buyer (483) and executeBid sets msg.sender as the seller (492), so the signer is the other party.
- Ruled out: the signer is called first: both functions check the signature before tradeAsset (465-476) and never call the signer's account.
- Ruled out: a fixed or tight gas amount: ecrecover is called with all remaining gas (427).
- Ruled out: a closed path: the contract is not a proxy and the census records 2 recoveries, the last at block 12,887,859.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
