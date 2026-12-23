---
id: arttacamarketplaceupgradeable-05930e48-entry-by-own-signature-only
format: 2
title: Listings stop filling for sellers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a seller moves to real code; the NFT stays in its wallet, and a buyer sends the fill.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x05930e48405725d35c69ac3c15f073a71c65f047"
  name: "ArttacaMarketplaceUpgradeable"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc951779d0e227c3dda32ba26a6d1e01dfab3416e#code
  proxy_of: "0xc951779d0e227c3dda32ba26a6d1e01dfab3416e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6fc688a314e79ed4cdb88e71aac4160b0fd3778a"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Tell sellers to settle listings before moving their accounts to real code; an EIP-7702 delegation keeps signing.
evidence_level: source
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a1ca-bb04-7659-aed1-2c88a40b3dd8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: impl-slot
  storage: '0x05930e48405725d35c69ac3c15f073a71c65f047'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c951779d0e227c3dda32ba26a6d1e01dfab3416e'
  says: the proxy runs the ArttacaMarketplace implementation at 0xc951779d
  for:
  - proxy_of
  - upgradeable
  - what
  - notes
- id: impl-code
  code: '0xc951779d0e227c3dda32ba26a6d1e01dfab3416e'
  is: contract
  bytes: 22523
  says: the live implementation is a contract of 22,523 bytes
  for:
  - notes
- id: owner
  call: '0x05930e48405725d35c69ac3c15f073a71c65f047'
  fn: owner()(address)
  is: '0x7339f4a9db6e475b6c3b1bb4362886594132f5ac'
  says: the marketplace owner at the block
  for:
  - notes
- id: paused
  call: '0x05930e48405725d35c69ac3c15f073a71c65f047'
  fn: paused()(bool)
  is: false
  says: the marketplace is not paused at the block
  for:
  - what
  - evidence-3
  - notes
- id: operator
  call: '0x05930e48405725d35c69ac3c15f073a71c65f047'
  fn: isOperator(address)(bool)
  args:
  - '0x18f3d973f56899c1935748b34e43508edaf7f6c5'
  is: true
  says: the operator whose signature every sale checks is set at the block
  for:
  - what
  - evidence-2
  - notes
- id: payment-operator
  call: '0x05930e48405725d35c69ac3c15f073a71c65f047'
  fn: isPaymentOperator(address)(bool)
  args:
  - '0x53c945f2869af0e11558f5ce5789f1705870e62e'
  is: true
  says: the payment operator is set at the block
  for:
  - evidence-3
  - notes
- id: user-sig
  source: '0xc951779d0e227c3dda32ba26a6d1e01dfab3416e'
  file: contracts/marketplace/ArttacaMarketplace.sol
  line: 672
  has: userAddress_ == userRecovered,
  says: the recovered signer must equal the lister named in the call
  for:
  - what
  - evidence-1
  - justification
- id: recover
  source: '0xc951779d0e227c3dda32ba26a6d1e01dfab3416e'
  file: contracts/marketplace/ArttacaMarketplace.sol
  line: 660
  has: return ECDSAUpgradeable.recover(
  says: the listing signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: listing
  source: '0xc951779d0e227c3dda32ba26a6d1e01dfab3416e'
  file: contracts/marketplace/ArttacaMarketplace.sol
  line: 581
  has: _verifyUserSignature(
  says: the sale checks the lister's signature against saleData.lister
  for:
  - what
  - evidence-1
- id: buy
  source: '0xc951779d0e227c3dda32ba26a6d1e01dfab3416e'
  file: contracts/marketplace/ArttacaMarketplace.sol
  line: 177
  has: _verifySaleSignatures(_tokenData, _saleData, collectionAddress, collectionId);
  says: buySingles verifies the listing and node signatures before transfer
  for:
  - what
  - evidence-1
- id: buy-entry
  source: '0xc951779d0e227c3dda32ba26a6d1e01dfab3416e'
  file: contracts/marketplace/ArttacaMarketplace.sol
  line: 168
  has: function buySingles(
  says: buySingles is the external entry point that fills a listing
  for:
  - what
  - evidence-1
- id: operator-sig
  source: '0xc951779d0e227c3dda32ba26a6d1e01dfab3416e'
  file: contracts/marketplace/ArttacaMarketplace.sol
  line: 695
  has: isOperator(operatorSignerRecovered),
  says: the node signature must recover to a stored operator
  for:
  - what
  - evidence-2
  - notes
- id: add-operator
  source: '0xc951779d0e227c3dda32ba26a6d1e01dfab3416e'
  file: contracts/access/OperableUpgradeable.sol
  line: 28
  has: function addOperator(address operator) external onlyOwner {
  says: the owner adds operators on a direct call
  for:
  - evidence-2
  - notes
- id: remove-operator
  source: '0xc951779d0e227c3dda32ba26a6d1e01dfab3416e'
  file: contracts/access/OperableUpgradeable.sol
  line: 36
  has: function removeOperator(address operator) external onlyOwner {
  says: the owner removes operators on a direct call
  for:
  - evidence-2
  - notes
- id: check-signature
  source: '0xc951779d0e227c3dda32ba26a6d1e01dfab3416e'
  file: contracts/marketplace/ArttacaMarketplace.sol
  line: 645
  has: function _checkSignature(bytes calldata signature_) internal {
  says: each listing signature can be used only once
  for:
  - notes
---

## What happens

Sellers sign sale listings off-chain; the buyer calls buySingles with the listing and an operator's node signature. The listing recovers the lister with ECDSA and requires it to equal the seller named in the call, so a seller whose account has real code cannot vouch and its listings stop filling.

## Evidence

- buySingles checks the lister's ECDSA signature and requires it to equal saleData.lister: [ArttacaMarketplace.sol](https://etherscan.io/address/0xc951779d0e227c3dda32ba26a6d1e01dfab3416e#code).
- Every sale also needs an operator's signature, set by the owner, and the buyer submits it: [source](https://etherscan.io/address/0xc951779d0e227c3dda32ba26a6d1e01dfab3416e#code).
- Unpaused at the block, with operator 0x18f3d973 and payment operator 0x53c945f2 set: [source](https://etherscan.io/address/0xc951779d0e227c3dda32ba26a6d1e01dfab3416e#code).

## Reviewer notes

### Mechanism

The proxy 0x05930e48 runs implementation 0xc951779d (EIP-1967 slot; admin 0x6fc688a314e79ed4cdb88e71aac4160b0fd3778a; owner 0x7339f4a9db6e475b6c3b1bb4362886594132f5ac, EOA nonce 86). The census item names the implementation; the proxy is the address in use (only proxy pointing to 0xc951779d at block 26,660,000).

buySingles (line 168) calls _verifySaleSignatures (line 574), which calls _verifyUserSignature for saleData_.lister (line 581) and _verifyOperatorSignature for saleData_.nodeSignature (line 587). _verifyUserSignature recovers the signer with ECDSAUpgradeable.recover (line 660), requires it not to be expired (line 657), and requires userAddress_ == userRecovered (line 672). _verifyOperatorSignature requires isOperator(signer) (line 695); the owner changes the operator set with addOperator/removeOperator (OperableUpgradeable lines 28 and 36, onlyOwner). The listing is a signed order over the seller's NFT, which stays in the seller's wallet; no direct call places a listing on the marketplace. The buyer sends the call, and the sale also needs the operator's node signature, so a seller whose account has code cannot vouch in the buyer's transaction and its listings stop filling (unfixed third-party). The same _verifyUserSignature path serves buyMultis (line 600), createAndBuySingles, createAndBuyMultis and the NftPlus sales (lines 614 and 624); the gallery-admin path (line 677) checks GalleryManagement.isGalleryAdminAtTime. The operator path alone is PQ-17 rotate-signer-before-migrating; the seller's listing signature is the uncovered path filed here. State at block 26,660,000: paused false, owner set, operator 0x18f3d973f56899c1935748b34e43508edaf7f6c5 isOperator true, payment operator 0x53c945f2869af0e11558f5ce5789f1705870e62e isPaymentOperator true, both operator accounts have no code and nonce 0.

### Checks

- eth_getCode at block 26,660,000: proxy 2,141 bytes; implementation 22,523 bytes (runtime hash 0x7801265713d0f3cba0142ae0789fa9bb0028d61584dc57994aabc2ff32585511, deployed once at 0xc951779d); EIP-1967 slot = 0xc951779d0e227c3dda32ba26a6d1e01dfab3416e; admin slot = 0x6fc688a314e79ed4cdb88e71aac4160b0fd3778a.
- owner() = 0x7339f4a9db6e475b6c3b1bb4362886594132f5ac (no code, nonce 86); paused() false; isOperator(0x18f3d973f56899c1935748b34e43508edaf7f6c5) true; isPaymentOperator(0x53c945f2869af0e11558f5ce5789f1705870e62e) true.
- ArttacaMarketplace.sol lines 168-197, 574-611, 645-698 from the verified Sourcify source of 0xc951779d; OperableUpgradeable.sol lines 28 and 36.
- EIP-1967 slot scan at block 26,660,000 found 0x05930e48 as the only proxy pointing to 0xc951779d; addOperator(0x18f3d973...) at block 16,748,007 and changePaymentOperator(0x53c945f2..., true) at block 22,096,291 are the only operator-setting transactions to the proxy.

### History

- 2026-12-23: filed from the census tail item fam-b83297c8d9d5; read ArttacaMarketplace.sol and the proxy state at block 26,660,000.
