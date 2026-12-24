---
id: humblgalleryupgradeable-1ac62035-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code can no longer sell NFTs at a fixed price
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the sender loses or earns the sale, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ac620358c19ea7ee3744cb48864a82aa3d58ac8'
  name: HumblGalleryUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed#code
  proxy_of: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6f23c8b9726e779328cd6aa0f2c0ba3748e19be5'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Upgrade the contract to ask sellers and bidders with real code through ERC-1271, before they move their
  accounts.
evidence_level: source
checks:
- id: impl
  storage: '0x1ac620358c19ea7ee3744cb48864a82aa3d58ac8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  says: the proxy runs the HumblGalleryUpgradeable code at this implementation
  for:
  - what
- id: open
  call: '0x1ac620358c19ea7ee3744cb48864a82aa3d58ac8'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: buy-sig
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  line: 267
  has: require(validateSignature(payload.seller, hash, sig), "H107");
  says: a purchase of a listed NFT needs the named seller's signature
  for:
  - evidence-1
  - justification
  - what
- id: buy-sender
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  lines:
  - 265
  - 275
  has: address buyer = _msgSender();
  says: the sender of the purchase is the buyer, who receives the NFT
  for:
  - evidence-1
  - justification
  - what
- id: lazy-sig
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  line: 216
  has: require(validateSignature(seller, hash, sig), "H107");
  says: a purchase that mints the NFT also needs the named seller's signature
  for:
  - what
- id: lazy-sender
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  lines:
  - 215
  - 218
  has: address buyer = _msgSender();
  says: the sender of the minting purchase is the buyer
  for:
  - what
- id: match
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  line: 311
  has: return _hash.recover(sig.v, sig.r, sig.s) == seller;
  says: the recovered address must equal the named seller or bidder; nothing else is asked
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ECDSA precompile
  for:
  - evidence-2
  - justification
  - what
- id: empty
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 170
  - 171
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature
  for:
  - justification
  - what
- id: empty-reverts
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 181
  - 190
  has: _throwError(error);
  says: recover raises that error, so the call reverts
  for:
  - justification
  - what
- id: bid-sig
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  line: 127
  has: require(validateSignature(buyerPayload.buyer, buyerHash, buyerSig), "H155");
  says: an auction sale needs the winning bidder's signature
  for:
  - evidence-3
  - justification
  - what
- id: bid-sender
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  line: 128
  has: require(_msgSender() == sellerPayload.seller || admin == _msgSender(), "H156");
  says: the seller or the stored admin sends the auction sale
  for:
  - evidence-3
  - justification
  - what
- id: direct-list
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  lines:
  - 279
  - 286
  has: _addOnSale(tokenId, account, unitPrice, saleQuantity);
  says: a seller can list by a direct call, which records a price and a quantity and sells nothing
  for:
  - notes
- id: pay-seller
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  lines:
  - 608
  - 612
  has: payable(_data.seller).transfer(_transferAbleAmount);
  says: the buyer's payment goes to the seller in the same transaction
  for:
  - whose
  - justification

- id: cancel
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  line: 318
  has: require(validateSignature(_msgSender(), hash, sig), "H107");
  says: a signer cancels its own unused signature by its own call
  for:
  - notes
- id: buyer-buys
  call: '0x1ac620358c19ea7ee3744cb48864a82aa3d58ac8'
  data: '0x822ecd8b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001ac62035feed0001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f5a1737e454a9b968b439689c0cd1d98b6e863d3000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c29661f3f9d91ea1ce8587a20f5d332429104c32f094860fa8c94f870aaed112e7783e1c0e609627c907b1934d9c83ffa4a65242a22e9c4594f4d3bd89837bc7c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: '0x0000000000000000000000000000000000000000000000001ac62035feed0001'
  says: a simulated zero-price purchase that mints the NFT, with a test seller's signature and sent by another account,
    succeeds
  for:
  - what
- id: wrong-seller
  call: '0x1ac620358c19ea7ee3744cb48864a82aa3d58ac8'
  data: '0x822ecd8b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001ac62035feed0001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c29661f3f9d91ea1ce8587a20f5d332429104c32f094860fa8c94f870aaed112e7783e1c0e609627c907b1934d9c83ffa4a65242a22e9c4594f4d3bd89837bc7c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: H107
  says: the same purchase naming a seller who did not sign is refused with H107
  for:
  - what
- id: sales
  call: '0x1ac620358c19ea7ee3744cb48864a82aa3d58ac8'
  fn: getCommissionBalance(address)(uint256)
  args:
  - '0x24183515f684aed3a5f9d7131ad2cd4c6990b5fe'
  from: '0x243054189418de2ba60fd6f0b18cd2a2e30b2428'
  is: 136918000000000000
  says: the contract has recorded about 0.1369 ETH of commission from past sales
  for:
  - notes
- id: sales-write
  source: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  file: /contracts/HumblGalleryUpgradeable.sol
  line: 570
  has: _setCommissionBalance(_data.commissionReceiver, _data.commissionAmount);
  says: commission is recorded when a sale is paid in ETH
  for:
  - notes
- id: no-1271
  bytecode: '0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value is not in the code that runs
  for:
  - action
- id: proxy-admin
  storage: '0x1ac620358c19ea7ee3744cb48864a82aa3d58ac8'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x6f23c8b9726e779328cd6aa0f2c0ba3748e19be5'
  says: the proxy's admin is this ProxyAdmin contract
  for:
  - action
- id: upgrade-owner
  call: '0x6f23c8b9726e779328cd6aa0f2c0ba3748e19be5'
  fn: owner()(address)
  is: '0x243054189418de2ba60fd6f0b18cd2a2e30b2428'
  says: a non-zero owner controls the ProxyAdmin
  for:
  - action
- id: owner-live
  nonce: '0x243054189418de2ba60fd6f0b18cd2a2e30b2428'
  min: 1
  says: that owner is an account that has sent transactions
  for:
  - action
- id: upgrade
  source: '0x1ac620358c19ea7ee3744cb48864a82aa3d58ac8'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  line: 91
  has: function upgradeTo(address newImplementation) external ifAdmin {
  says: the proxy's admin can replace the implementation
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1ac62035, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: HumblGalleryUpgradeable (proxy, implementation 0xcc91a9aa): the buyer sends a fixed-price purchase
    that needs the seller''s own ECDSA signature, and the seller or the stored admin sends an auction sale that
    needs the bidder''s; no ERC-1271. The path is open at the block (a simulated lazyMint passes). PQ-21 INFORMATIONAL,
    liveness, unfixed no-vouch under the lead''s interim rule (2026-12-21, 15:00 UTC on #209); the proxy''s admin
    can upgrade. The refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: HumblGalleryUpgradeable (proxy, implementation 0xcc91a9aa): the buyer sends a fixed-price purchase that needs the seller's own ECDSA signature, a"
  claims: "e54bb498bd03759a12939dc6bf77835cefb17c7645c8f8d5eb78640bd1423fab"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends a purchase and the seller can send an auction's sale, and each loses the sale when the other's signature fails, so it can call the signer's wallet first and that wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the sender loses or earns the sale, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "248d59fba365a9ef78b23defa148c28179412af4a48f730c8174f9cd1dc9ffd3"

related: []
---

## What happens

HumblGallery sells an NFT at a fixed price when the buyer submits the seller's ECDSA signature, and an auction when the seller or admin submits the winning bidder's. The buyer or seller who sends it loses or earns the sale, so it can call the signer's wallet first.

## Evidence

- [safeBuyNFT](https://etherscan.io/address/0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed#code) requires the seller's signature and makes the sender the buyer.
- [validateSignature](https://etherscan.io/address/0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed#code) compares the recovered address with the named signer and asks nothing else.
- [safeTransferNFT](https://etherscan.io/address/0xcc91a9aacf23ad9fe961d5c0d46aca887a9b18ed#code) requires the bidder's signature; the seller or the admin sends it.

## Reviewer notes

### Mechanism

The address is a transparent proxy that runs HumblGalleryUpgradeable, an ERC-1155 collection with its own sales. lazyMint and safeBuyNFT (fixed price) hash the listing and require validateSignature(seller, hash, sig), which recovers with ECDSA and compares with the seller named in the call. The sender is the buyer in both, so the signer who loses the sale does not send the transaction. safeTransferNFT (auction) requires the signatures of the seller and the winning bidder; the seller or the stored admin sends it, never the bidder as such. The buyer or seller sends the call and loses or earns the sale (checks buy-sender, bid-sender, pay-seller); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The signed path is live by its guards: not paused, and a simulated purchase signed by a test seller and sent by another account succeeds. An EIP-7702 delegation keeps working. The owner of the ProxyAdmin can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: validateSignature only compares the recovered address, and the magic value is not in the running code.
- Ruled out: a sale without the seller's signature: mint and addOnSale list an NFT by a direct call, but the three functions that execute a sale (lazyMint, safeBuyNFT, safeTransferNFT) all check the seller's signature. The seller can still move its NFT with the token's own transfer, which takes no payment here.
- Ruled out: a signature another party relied on that its signer cannot take back: cancelHash lets a seller or bidder cancel an unused signature by its own call today.
- Ruled out: funds locked in the contract: a sale pays the seller, the royalties and the commission in the same call; the address holds no ETH and no priced token at the block. Unpriced tokens were not read.
- Ruled out: a retired copy: the proxy is initialized, not paused, and has recorded commission from past sales paid in ETH. When the last sale took place was not read.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
