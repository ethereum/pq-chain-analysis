---
id: humblgalleryerc721-788ec4ba-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code can no longer offer NFTs at a fixed price
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the sender loses or earns the sale, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x788ec4ba70f8167d24001bb9d1d2d979bc6b7e72'
  name: HumblGalleryERC721
  code: verified
  code_url: https://etherscan.io/address/0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f#code
  proxy_of: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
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
  storage: '0x788ec4ba70f8167d24001bb9d1d2d979bc6b7e72'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  says: the proxy runs the HumblGalleryERC721 code at this implementation
  for:
  - what
- id: name
  call: '0x788ec4ba70f8167d24001bb9d1d2d979bc6b7e72'
  fn: name()(string)
  is: HumblGallery
  says: the proxy is initialized under the name HumblGallery
  for:
  - what
- id: open
  call: '0x788ec4ba70f8167d24001bb9d1d2d979bc6b7e72'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: buy-sig
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  line: 239
  has: require(validateSignature(payload.seller, hash, sig), "H107");
  says: a purchase of a listed NFT needs the named seller's signature
  for:
  - evidence-1
  - justification
  - what
- id: buy-sender
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  lines:
  - 232
  - 237
  has: require(payload.buyer == _msgSender(), "H180");
  says: the sender of the purchase is the buyer
  for:
  - evidence-1
  - justification
  - what
- id: lazy-sig
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  line: 172
  has: require(validateSignature(seller, hash, sig), "H107");
  says: a purchase that mints the NFT also needs the named seller's signature
  for:
  - what
- id: lazy-sender
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  line: 169
  has: payload.buyer = _msgSender();
  says: the sender of the minting purchase becomes the buyer
  for:
  - what
- id: external-sig
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  lines:
  - 477
  - 482
  has: require(validateSignature(payload.seller, hash, sig), "H133");
  says: buying an NFT of another collection needs the seller's signature, and the sender is the buyer
  for:
  - what
- id: match
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  line: 322
  has: return _hash.recover(sig.v, sig.r, sig.s) == seller;
  says: the recovered address must equal the named seller or bidder; nothing else is asked
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with the ECDSA precompile
  for:
  - evidence-2
  - justification
  - what
- id: empty
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 170
  - 171
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, which recover turns into a revert
  for:
  - justification
  - what
- id: bid-sig
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  line: 262
  has: require(validateSignature(buyerPayload.buyer, buyerHash, buyerSig), "H155");
  says: an auction sale needs the winning bidder's signature
  for:
  - evidence-3
  - justification
  - what
- id: bid-sender
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  line: 264
  has: require(_msgSender() == sellerPayload.seller || admin == _msgSender(), "H156");
  says: the seller or the admin sends the auction sale, not the bidder
  for:
  - evidence-3
  - justification
  - what
- id: bid-sender-ext
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  lines:
  - 296
  - 297
  has: admin == _msgSender(), "H156");
  says: the auction sale of another collection's NFT has the same signature and sender rules
  for:
  - what
- id: pay-seller
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  lines:
  - 624
  - 628
  has: payable(_data.seller).transfer(_transferAbleAmount);
  says: the buyer's payment goes to the seller in the same transaction
  for:
  - whose
  - justification

- id: cancel
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  line: 329
  has: require(validateSignature(_msgSender(), hash, sig), "H107");
  says: a signer cancels its own open signature by its own call
  for:
  - notes
- id: buyer-buys
  call: '0x788ec4ba70f8167d24001bb9d1d2d979bc6b7e72'
  data: '0x5d1b092a0000000000000000000000000000000000000000000000000af0f59f74eb00010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060946929b9a6ffc12396f883214a2ae087aa7765000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001b07c8f044b878fbed1ce381a9ab01b317e2e9e145432c93eab10d6f4d56c288691ce733c21aa8a5fa75657b760d99fc5f971ef78fd1d8879b782bcde2756e076400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: '0x0000000000000000000000000000000000000000000000000af0f59f74eb0001'
  says: a simulated zero-price purchase with a test seller's signature, sent by another account, succeeds
  for:
  - what
- id: wrong-seller
  call: '0x788ec4ba70f8167d24001bb9d1d2d979bc6b7e72'
  data: '0x5d1b092a0000000000000000000000000000000000000000000000000af0f59f74eb00010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001b07c8f044b878fbed1ce381a9ab01b317e2e9e145432c93eab10d6f4d56c288691ce733c21aa8a5fa75657b760d99fc5f971ef78fd1d8879b782bcde2756e076400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: H107
  says: the same purchase naming a seller who did not sign is refused with H107
  for:
  - what
- id: sales
  call: '0x788ec4ba70f8167d24001bb9d1d2d979bc6b7e72'
  fn: getCommissionBalance(address)(uint256)
  args:
  - '0x24183515f684aed3a5f9d7131ad2cd4c6990b5fe'
  from: '0x243054189418de2ba60fd6f0b18cd2a2e30b2428'
  is: 99897000000000000
  says: the contract has recorded about 0.0999 ETH of commission from past sales
  for:
  - notes
- id: sales-write
  source: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  file: /contracts/HumblGalleryERC721.sol
  line: 587
  has: _setCommissionBalance(_data.commissionReceiver, _data.commissionAmount);
  says: commission is recorded when a sale is paid in ETH
  for:
  - notes
- id: no-1271
  bytecode: '0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 magic value is not in the code that runs
  for:
  - action
- id: proxy-admin
  storage: '0x788ec4ba70f8167d24001bb9d1d2d979bc6b7e72'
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
  source: '0x788ec4ba70f8167d24001bb9d1d2d979bc6b7e72'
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
- who: r-788ec4ba, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''buyers then cannot use that account''s signature'' is false for a bidder: the
    bidder is the buyer, and the seller or the admin submits its signature. Say for example: ''Works until a seller
    or bidder moves to real code; the other side then cannot use that account''s signature.'' (the card was edited
    after this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: HumblGalleryERC721 (proxy, implementation 0x643e3ef2): safeBuyNFT needs the seller''s own ECDSA
    signature and the buyer sends it; an auction''s safeTransferNFT needs the bidder''s signature and the seller
    or the admin sends it; no ERC-1271. The path is open (a simulated purchase passes). PQ-21 INFORMATIONAL, liveness,
    unfixed no-vouch under the lead''s interim rule (2026-12-21, 15:00 UTC on #209): the signer loses and someone
    else sends the call. The proxy''s admin can upgrade. The refuter disagreed on the justification only, which
    named the buyer as the one who submits a bidder''s signature; the reader corrected it to ''the other side''.'
- who: "reader-184"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. kept: HumblGalleryERC721 (proxy, implementation 0x643e3ef2): safeBuyNFT needs the seller's own ECDSA signature and the buyer sends it; an auction's saf"
  claims: "f752665f70ec88d8750a7fc191e8cfee89ad2a505d95e8c737fe8fb3aee98023"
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
  claims: "c2e87cd65fff84ee039665434363e8d33e3351adf4c14b1620988fef38d4a9f4"

related: []
---

## What happens

HumblGallery sells an NFT at a fixed price when the buyer submits the seller's ECDSA signature, and an auction when the seller or admin submits the winning bidder's. The buyer or seller who sends it loses or earns the sale, so it can call the signer's wallet first.

## Evidence

- [safeBuyNFT](https://etherscan.io/address/0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f#code) requires the seller's signature and makes the sender the buyer.
- [validateSignature](https://etherscan.io/address/0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f#code) compares the recovered address with the named signer and asks nothing else.
- [safeTransferNFT](https://etherscan.io/address/0x643e3ef26ed2a0881ccd84b117f02fef276a5a2f#code) requires the bidder's signature; the seller or the admin sends it.

## Reviewer notes

### Mechanism

The address is a transparent proxy that runs HumblGalleryERC721. safeBuyNFT, lazyMint and safeBuyNFTERC721 (fixed price) hash the listing and require validateSignature(seller, hash, sig), which recovers with ECDSA and compares with the seller named in the call. The sender is the buyer in all three, so the signer who loses the sale does not send the transaction. safeTransferNFT and safeTransferNFTERC721 (auctions) require the signatures of the seller and the winning bidder; the seller or the stored admin sends them, never the bidder as such. The buyer or seller sends the call and loses or earns the sale (checks buy-sender, bid-sender, pay-seller); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The signed path is live by its guards: not paused, and a simulated purchase signed by a test seller and sent by another account succeeds. An EIP-7702 delegation keeps working. The owner of the ProxyAdmin can upgrade the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: validateSignature only compares the recovered address, and the magic value is not in the running code.
- Ruled out: a direct call that lists an NFT for sale: the contract stores no listing made by a call; the seller can still move its NFT with the token's own transfer functions, but that takes no payment here.
- Ruled out: a signature another party relied on that its signer cannot take back: cancelHash lets a seller or bidder cancel an open signature by its own call today.
- Ruled out: funds locked in the contract: a sale pays the seller, the royalties and the commission in the same call; the address holds no ETH and no priced token at the block.
- Ruled out: a retired copy: the proxy is initialized, not paused, and has recorded commission from past sales paid in ETH. When the last sale took place was not read.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
