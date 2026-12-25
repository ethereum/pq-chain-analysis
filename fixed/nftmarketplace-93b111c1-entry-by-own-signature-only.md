---
id: nftmarketplace-93b111c1-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code cannot sell NFTs here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a seller with real code; the buyer sends and loses the item, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93b111c1adbc086ab87392d8e440b34848a3fec6'
  name: NFTMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x485d191fb6b4e727f66d839c0a240fca83992520#code
  proxy_of: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  copies: 1
  upgradeable: 'yes'
  admin: '0xad3794ef13bb0be422d53cabbeeaec31059c64f4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to finish their sales here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x93b111c1adbc086ab87392d8e440b34848a3fec6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000485d191fb6b4e727f66d839c0a240fca83992520'
  says: the proxy stores the NFTMarketplace implementation in the EIP-1967 slot
  for:
  - notes
- id: impl-code
  code: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  is: contract
  bytes: 16889
  says: the implementation behind the proxy is verified contract code of 16,889 bytes
  for:
  - notes
- id: buy-entry
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  lines:
  - 186
  - 189
  has: function buyItem(
  says: buyItem is the external entry point that buys a listed NFT
  for:
  - what
- id: buy-caller
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  line: 190
  has: bytes32 hash = _buyItemHash(params, msg.sender);
  says: buyItem hashes msg.sender, the caller, into the hash the verifier signs
  for:
  - evidence-2
  - justification
  - what
- id: buy-verifier
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  lines:
  - 190
  - 194
  has: bool verified = verifier.verifySigner(hash, signature);
  says: buyItem also requires the verifier contract's signature over that hash
  for:
  - notes
- id: listing-hash
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  lines:
  - 237
  - 255
  has: function listingHash(Listing calldata listing) public view returns (bytes32) {
  says: listingHash is the EIP-712 hash of a listing prepared off-chain
  for:
  - what
- id: seller-payee
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  line: 370
  has: address seller = listing.fees[0].payee;
  says: the seller is the payee of the listing's first fee, named in the call's listing
  for:
  - evidence-1
  - justification
  - what
- id: seller-sig-call
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  line: 271
  has: _verifySeller(seller, hash, params.sellerSignature);
  says: buyItem verifies the seller's signature from the listing parameters
  for:
  - what
- id: seller-recover
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  lines:
  - 408
  - 413
  has: address signer = ECDSAUpgradeable.recover(hash, signature);
  says: _verifySeller recovers the listing signer with ECDSA
  for:
  - action
  - evidence-1
  - evidence-2
  - what
- id: seller-compare
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  line: 410
  has: if (signer != seller) {
  says: the recovered signer must equal the seller or the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile directly
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 140
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery returns InvalidSignature
  for:
  - evidence-1
  - what
- id: ecdsa-revert
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'ECDSA: invalid signature'
  says: recover reverts with an invalid signature error
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
- id: no-1271-legacy
  selector: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy isValidSignature selector
  for:
  - evidence-2
- id: paused
  call: '0x93b111c1adbc086ab87392d8e440b34848a3fec6'
  fn: paused()(bool)
  is: false
  says: the marketplace is not paused at the block
  for:
  - evidence-3
- id: verifier
  call: '0x93b111c1adbc086ab87392d8e440b34848a3fec6'
  fn: verifier()(address)
  is: '0xA88d97Bf1D079b872b366E0361C5b44b8682eb73'
  says: the verifier contract is set at the block
  for:
  - evidence-3
- id: operator
  call: '0x93b111c1adbc086ab87392d8e440b34848a3fec6'
  fn: nftOperator()(address)
  is: '0xA9eed960c8b148B352f2e35d9c2a841Aaa1Ae454'
  says: the NFT operator that moves the token is set at the block
  for:
  - evidence-3
- id: fee-dist
  call: '0x93b111c1adbc086ab87392d8e440b34848a3fec6'
  fn: feeDistributor()(address)
  is: '0x85800628c0d83511AAa2b828F5D0316D27a657af'
  says: the fee distributor is set at the block
  for:
  - evidence-3
- id: operator-role
  call: '0xa9eed960c8b148b352f2e35d9c2a841aaa1ae454'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4f95d38bdf1c10f97389d9165d78fbae18ad4454e53a8ce330a76ca571454f85'
  - '0x93b111c1adbc086ab87392d8e440b34848a3fec6'
  is: true
  says: the NFT operator grants this marketplace its transfer role at the block
  for:
  - notes
- id: operator-paused
  call: '0xa9eed960c8b148b352f2e35d9c2a841aaa1ae454'
  fn: paused()(bool)
  is: false
  says: the NFT operator is not paused at the block
  for:
  - notes
- id: fee-paused
  call: '0x85800628c0d83511aaa2b828f5d0316d27a657af'
  fn: paused()(bool)
  is: false
  says: the fee distributor is not paused at the block
  for:
  - notes
- id: fees-caller
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  lines:
  - 308
  - 321
  has: feeDistributor.distributeFeesForPayer(fees, caller);
  says: the caller is the payer of the fees
  for:
  - evidence-2
  - what
- id: transfer
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  line: 283
  has: nftOperator.safeTransfer(collection, tokenId, seller, params.tokenReceiver);
  says: buyItem moves the seller's NFT to the receiver through the NFT operator
  for:
  - justification
- id: cancel-caller
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  line: 341
  has: _verifyLister(msg.sender, hash, hashSignatures[i]);
  says: cancelItems checks the caller's own signature; the caller sends that call
  for:
  - notes
- id: cancel-recover
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  lines:
  - 418
  - 423
  has: function _verifyLister(address lister, bytes32 hash, bytes calldata signature) private pure {
  says: _verifyLister recovers the signature and compares it with the caller
  for:
  - notes
- id: cancel-mark
  source: '0x485d191fb6b4e727f66d839c0a240fca83992520'
  file: contracts/NFTMarketplace.sol
  line: 346
  has: canceledListers[hash] = msg.sender;
  says: cancelItems only records the listing as canceled
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x93b111c1adbc086ab87392d8e440b34848a3fec6'
  is: 0
  says: the marketplace holds no ETH at the block
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code that has not vouched, and still recovers
    an EIP-7702 delegation
  for:
  - action
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-93b111c1, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-183, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFTMarketplace proxy (implementation 0x485d191f): buyItem is sent by the buyer and requires the seller''s
    ECDSA signature over the listing (_verifySeller) to equal the seller; the buyer pays fees and sends, so a seller
    whose account takes real code cannot vouch; cancelItems checks the caller''s own signature; no ERC-1271 path;
    the separate verifier proxy''s signer state was not read (noted in ruled out). PQ-21, INFORMATIONAL, liveness.
    Kept in findings/ with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses,
    and another party (the buyer) sends the checking call, which the card''s check names; until the owner rules,
    such rows do not move to fixed/. The refuter agreed with no objection.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NFTMarketplace proxy (impl 0x485d191f): buyItem (186-197) is sent by the buyer, requires verifier.verifySigner (190-194) and _verifySeller ECDSA recovery == listing.fees[0].payee (271, 370, 408-413); no ERC-1271 selector; not paused, operator and fee distributor set; holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (buyer sends, seller cannot vouch)."
  claims: "b2540ec2f23696b0cc7d05f5bfe4fe5ce8bd04e7154bf412b57d60f4f5250849"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends the call and loses the item when the seller's signature fails, so it calls the seller's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The buyer sends the call and loses the item if the seller's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "edf12ded8c6b538ee54a7a03837b77f3f534fc1793dba0297174d6696cae2520"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy-caller and seller-compare show the buyer sends buyItem and loses the item when the seller's signature fails, so it calls that wallet first: covered"
  claims: "edf12ded8c6b538ee54a7a03837b77f3f534fc1793dba0297174d6696cae2520"
related: []
---

## What happens

Sellers sign listings off-chain; a buyer calls buyItem with the seller's signature, which must recover by ECDSA to the listing's seller. The buyer sends the call and loses the item if that fails, so it can call the seller's wallet first, which vouches.

## Evidence

- [buyItem](https://etherscan.io/address/0x485d191fb6b4e727f66d839c0a240fca83992520#code) recovers the listing signer with ECDSA and reverts unless it equals the seller named in the listing's first fee.
- [buyItem](https://etherscan.io/address/0x485d191fb6b4e727f66d839c0a240fca83992520#code) hashes msg.sender as the buyer and has no ERC-1271 path; an EIP-7702 delegation still recovers.
- [The marketplace](https://etherscan.io/address/0x93b111c1adbc086ab87392d8e440b34848a3fec6#code) is not paused at the block, with its verifier, NFT operator and fee distributor set.

## Reviewer notes

### Mechanism

NFTMarketplace runs behind an EIP-1967 proxy here; the implementation slot holds 0x485d191fb6b4e727f66d839c0a240fca83992520. buyItem (NFTMarketplace.sol 186-197, whenNotPaused) hashes msg.sender into the call hash (190), requires the verifier's signature (191-194) and calls _buyItem (262-290). _buyItem takes seller = listing.fees[0].payee (370), computes listingHash(listing) (266) and calls _verifySeller (271): ECDSAUpgradeable.recover (409) reaches ecrecover (ECDSAUpgradeable.sol 139), returns InvalidSignature on an empty answer (140-141) and reverts (27) when the signer differs from seller (410-412). It moves the NFT from seller to tokenReceiver through nftOperator.safeTransfer (283) and charges the caller the fees (286, 308-321). The buyer sends the call and loses the item when the seller's signature fails, so it can call the seller's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy); _verifySeller only uses ECDSAUpgradeable.recover (seller-recover).
- Ruled out: Direct path: only buyItem moves the NFT, through nftOperator.safeTransfer (transfer), and needs the seller's signature (seller-sig-call); cancelItems only marks canceled (cancel-mark).
- Ruled out: Relied on earlier: the listing signature is checked in the same buyItem call that transfers the NFT (seller-sig-call, transfer) and the buyer pays then (fees-caller).
- Ruled out: Fixed gas: recover calls the ecrecover builtin (ecdsa), which forwards all gas; the dossier has no replay.
- Ruled out: Path open: paused() is false; verifier, operator and fee distributor are set; the operator grants this marketplace its transfer role and neither it nor the fee distributor is paused (paused, verifier, operator, fee-dist, operator-role, operator-paused, fee-paused).
- Ruled out: In use here: an initialized proxy with its state and implementation slot set (impl-slot, impl-code); the dossier lists no copies or dependents.
- Ruled out: Verifier key: buyItem also needs verifier.verifySigner over the hash including msg.sender (buy-verifier); that signer belongs to the separate verifier contract 0xA88d97Bf1D079b872b366E0361C5b44b8682eb73; whether one is set at the block was not read (no logs).
- Ruled out: Use: no use leads in the dossier; logs were not read.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
