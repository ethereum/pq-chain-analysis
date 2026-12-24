---
id: ownedupgradeabilityproxy-09732ea4-entry-by-own-signature-only
format: 2
title: Fanverse sellers lose sales if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for sellers with real code; the buyer sends and loses the NFT, so it calls the seller''s wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09732ea4c6a532ba7fe6b59920e51866ec9354f4'
  name: OwnedUpgradeabilityProxy
  code: verified
  code_url: https://etherscan.io/address/0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac#code
  proxy_of: '0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac'
  copies: 1
  upgradeable: 'yes'
  admin: '0xebbc374ea485907883785f432cfd833149667553'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to finish their sales before their account takes real code; the buyer sends each purchase.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x09732ea4c6a532ba7fe6b59920e51866ec9354f4'
  slot: '0x0947af9966e215145cd2f6abce322749ad6f76381bc0a356fcbb2f1b73059f73'
  is: '0x0000000000000000000000000ddadcc6288f6c7560010f92a238d9b55d0c0cac'
  says: the implementation slot holds 0x0ddadcc6 (Fanverse)
  for:
  - evidence-2
  - proxy_of
- id: owner-slot
  storage: '0x09732ea4c6a532ba7fe6b59920e51866ec9354f4'
  slot: '0x45e8ba22ca4654c937c365202102b9ad1cabfaed34d9ca8cd47dd1d46f4d8a64'
  is: '0x000000000000000000000000ebbc374ea485907883785f432cfd833149667553'
  says: the proxy owner slot holds 0xebbc374e
  for:
  - upgradeable
- id: upgrade-fn
  source: '0x09732ea4c6a532ba7fe6b59920e51866ec9354f4'
  file: contracts/mockZeppelin/OwnedUpgradeabilityProxy.sol
  line: 94
  has: function upgradeTo(address newImplementation) public onlyProxyOwner
  says: the proxy owner can replace the implementation with upgradeTo
  for:
  - upgradeable
- id: rec-minter
  source: '0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac'
  file: contracts/PrimaryMarketplace.sol
  line: 322
  has: return ECDSAUpgradeable.recover(digest, voucher.signature);
  says: verifyMinter recovers the minter with ECDSA
  for:
  - evidence-1
  - evidence-3
  - what
- id: cmp-minter
  source: '0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac'
  file: contracts/PrimaryMarketplace.sol
  line: 174
  has: require(minter == mintVoucher.nftOwner, "IM");
  says: the recovered minter must equal the voucher's nftOwner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-lister
  source: '0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac'
  file: contracts/PrimaryMarketplace.sol
  line: 366
  has: return ECDSAUpgradeable.recover(digest, voucher.signature);
  says: verifyLister recovers the lister with ECDSA
  for:
  - what
- id: cmp-lister
  source: '0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac'
  file: contracts/PrimaryMarketplace.sol
  line: 178
  has: require(lister == address(primaryListingvoucher.nftOwner), "IL");
  says: the recovered lister must equal the voucher's nftOwner
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover directly
  for:
  - evidence-3
  - what
- id: buyer-pays
  source: '0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac'
  file: contracts/PrimaryMarketplace.sol
  line: 211
  has: distributeAmountInEth(lister, msg.value);
  says: the buyer's payment goes to the lister (the seller) when the purchase passes
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auction-seller
  source: '0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac'
  file: contracts/PrimaryMarketplace.sol
  line: 547
  has: require(signer == seller.owner, "IS");
  says: the auction path also requires the seller signature to recover to seller.owner
  for:
  - notes
- id: auction-buyer
  source: '0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac'
  file: contracts/PrimaryMarketplace.sol
  line: 550
  has: require(Buyer == address(buyer.buyer) && Buyer == msg.sender, "IB");
  says: the auction buyer signature must equal the caller, so the buyer can vouch
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x09732ea4c6a532ba7fe6b59920e51866ec9354f4'
  is: '0'
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: all-minted-0
  storage: '0x09732ea4c6a532ba7fe6b59920e51866ec9354f4'
  slot: '0x982a45c0d657ffdc04d7f0ba3fddd3312473ad5e129c54434a0935688d2bb231'
  is: '0x0'
  says: allMinted[0] is 0
  for:
  - notes
- id: auctioned-0
  storage: '0x09732ea4c6a532ba7fe6b59920e51866ec9354f4'
  slot: '0x323947e965fafc5a11fbcfc7a37a72d1b12094b96c7e62e08b97c054e8e6b0a7'
  is: '0x0'
  says: auctionedNFT[0] is false
  for:
  - notes
- id: counter-0
  storage: '0x09732ea4c6a532ba7fe6b59920e51866ec9354f4'
  slot: '0x1dca280aa9eafc3e926ff26424c54577fd628573d928c67124fb29eb9d302ca3'
  is: '0x0'
  says: primaryCounterStatus[0] is 0
  for:
  - notes
- id: details-0
  storage: '0x09732ea4c6a532ba7fe6b59920e51866ec9354f4'
  slot: '0xb8607e2a62c9ca25d8e6acf2f12b8faaf864bb6a81dedcf1dd61ecbd170ea7a5'
  is: '0x0'
  says: detailsNFT[0] is unset
  for:
  - notes
- id: "amended"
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
- who: r-09732ea4, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fanverse PrimaryMarketplace behind OwnedUpgradeabilityProxy 0x09732ea4 (implementation 0x0ddadcc6
    in the proxy slot): sellers sign mint and listing vouchers; primaryBuy recovers the minter and lister with ECDSA
    and requires each to equal the voucher''s nftOwner; the buyer sends and pays, so a seller whose account takes
    real code cannot vouch and loses only the sale. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch (corrected
    from third-party: the seller who loses is the signer and the buyer sends, so under the lead''s 00:40 ruling
    on #3673 third-party does not fit). The refuter agreed; the earlier verify accepted the text before the unfixed
    change, so the card is checked again.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy slot holds Fanverse; primaryBuy recovers minter and lister with ecrecover and requires nftOwner; the buyer sends and pays, so the seller cannot vouch; checks pass."
  claims: "48ea3cc563d578d19b4d928ad6f2323ec0de1ccf1af428e49780c57bf7170384"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends the purchase and loses the NFT when the seller's signature fails, so it calls the seller's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The buyer sends and pays for primaryBuy and loses the NFT if the seller's signature fails, so it can call the seller's wallet first: covered."
  claims: "9f853d51cbabddd1ac5855db6b02352fea833dbf7be8d6168c1f4ebf211d8844"
related: []
---

## What happens

Sellers sign vouchers that let a buyer mint and buy their NFTs here. primaryBuy recovers the minter and lister signatures with ECDSA and requires each to equal the voucher's nftOwner. The buyer sends the purchase and loses it if that fails, so it can call the seller's wallet first.

## Evidence

- Fanverse's [primaryBuy](https://etherscan.io/address/0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac#code) recovers the minter and lister signatures with ECDSA and requires each to equal the voucher's nftOwner.
- [The proxy](https://etherscan.io/address/0x09732ea4c6a532ba7fe6b59920e51866ec9354f4#code) stores Fanverse at 0x0ddadcc6 in its implementation slot; the buyer pays the seller in primaryBuy.
- [verifyMinter](https://etherscan.io/address/0x0ddadcc6288f6c7560010f92a238d9b55d0c0cac#code) returns ECDSAUpgradeable.recover, which calls ecrecover; the buyer sends the purchase.

## Reviewer notes

### Mechanism

The proxy 0x09732ea4 reads its implementation from the slot keccak256("com.heftyverse.proxy.implementation"), which holds 0x0ddadcc6 (Fanverse). primaryBuy calls fixBuyFlow, which checks that the token id is unminted and the counter unused, then verifyMinter and verifyLister: each calls ECDSAUpgradeable.recover, an ecrecover call, and requires the result to equal the voucher's nftOwner. The caller is the buyer and pays msg.value to the lister (the seller). A seller whose account has real code recovers no address, so primaryBuy reverts; the buyer loses the purchase, so it can call the seller's wallet first, whose code vouches. primaryAuctionWinner has the same seller check (signer == seller.owner) and requires the buyer signature to equal msg.sender. No function lists or sells an item for a seller without a voucher signature. Token id 0 and counter 0 are unused at the block, so a seller can sign a voucher for that pair.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for the seller: ECDSAUpgradeable.recover calls ecrecover directly; no isValidSignature call is on the path.
- Ruled out: A direct call that sells for the seller: the contract's public entry points are initialize, primaryBuy, primaryAuctionWinner, the owner setters, supportsInterface and getChainID; ERC1155 transfers move tokens the caller holds.
- Ruled out: Seller funds at the block: the proxy holds 0 ETH and the payment moves from the buyer to the seller in the same call.
- Ruled out: Voucher state: token id 0 and counter 0 are unused at the block (allMinted[0], auctionedNFT[0], primaryCounterStatus[0] and detailsNFT[0] all 0), so the signed path is live.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: the buyer sends the purchase and loses the NFT when the seller's signature fails, so it calls the seller's wallet first.
