---
id: hinatamarketv2-464cf888-entry-by-own-signature-only
format: 2
title: HinataMarket sellers lose sales if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a seller with real code; the buyer sends and loses the purchase, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x464cf8880524f70b8f956f5042a7f712d759c516'
  name: HinataMarketV2
  code: verified
  code_url: https://etherscan.io/address/0x746e5a7ec17259166029739a7d84e551fd752a01#code
  proxy_of: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to finish their sales before their account takes real code; the buyer sends purchaseListing.
evidence_level: source
checks:
- id: purchase
  source: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  file: contracts/core/HinataMarketV2.sol
  lines:
  - 101
  - 105
  has: function purchaseListing(
  says: purchaseListing is the external function that fills a signed listing
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  file: contracts/core/HinataMarketV2.sol
  line: 151
  has: data.toEthSignedMessageHash().recover(signature) == listing.seller,
  says: the recovered address must equal the seller
  for:
  - evidence-1
  - what
- id: neq
  source: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  file: contracts/core/HinataMarketV2.sol
  line: 108
  has: 'require(msg.sender != listing.seller, "MarketV2: IS_SELLER");'
  says: the seller cannot be the caller who fills the listing
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nft
  source: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  file: contracts/core/HinataMarketV2.sol
  line: 156
  has: _transferNFTs(listing, listing.seller, msg.sender);
  says: the purchase transfers the NFTs from the seller to the caller
  for:
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - evidence-3
  - what
- id: zero
  source: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 170
  - 171
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty ecrecover result is an invalid signature
  for:
  - evidence-3
  - justification
  - what
- id: throw
  source: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - evidence-3
  - justification
  - what
- id: auction
  source: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  file: contracts/core/HinataMarketV2.sol
  line: 180
  has: 'require(listing.seller == msg.sender, "MarketV2: IS_NOT_SELLER");'
  says: completeAuction requires the seller to send it
  for:
  - notes
- id: bid
  source: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  file: contracts/core/HinataMarketV2.sol
  lines:
  - 224
  - 227
  has: data.toEthSignedMessageHash().recover(signatureForBid) == bidding.bidder,
  says: completeAuction also requires the bidder's ECDSA signature
  for:
  - notes
- id: proxy
  storage: '0x464cf8880524f70b8f956f5042a7f712d759c516'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000746e5a7ec17259166029739a7d84e551fd752a01'
  says: the proxy's implementation slot holds the implementation address
  for:
  - notes
- id: init
  call: '0x464cf8880524f70b8f956f5042a7f712d759c516'
  fn: initialize(address[],address,address,uint256)
  args:
  - []
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 0
  reverts_with: 'Initializable: contract is already initialized'
  says: the proxy is already initialized
  for:
  - notes
- id: accept
  call: '0x464cf8880524f70b8f956f5042a7f712d759c516'
  fn: acceptPayTokens(address)(bool)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: true
  says: WETH is an accepted pay token at the block
  for:
  - notes
- id: factory
  call: '0x464cf8880524f70b8f956f5042a7f712d759c516'
  fn: factory()(address)
  args: []
  is: '0x41a508E15F391b2AA3129c9fE054f9A48226AC4F'
  says: the proxy has a collection factory set
  for:
  - notes
- id: beneficiary
  call: '0x464cf8880524f70b8f956f5042a7f712d759c516'
  fn: beneficiary()(address)
  args: []
  is: '0x2004C4E60B314604c5786dCa88e8D9B89cF3660a'
  says: the proxy has a beneficiary set
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x464cf8880524f70b8f956f5042a7f712d759c516'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: no-1271
  bytecode: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x746e5a7ec17259166029739a7d84e551fd752a01'
  has: 20c13b0b
  absent: true
  says: the implementation code holds no legacy ERC-1271 selector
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
- who: r-464cf888, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-183, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HinataMarketV2 proxy (implementation 0x746e5a7e): purchaseListing (HinataMarketV2.sol:101-167) recovers
    the seller''s ECDSA signature and requires it to equal listing.seller (lines 150-153) while barring the seller
    as caller (line 108), so a buyer sends it and a seller whose account takes real code cannot vouch; no ERC-1271
    selector in the implementation; the proxy is initialized and accepts WETH; completeAuction (lines 169-242) also
    checks the bidder''s signature the seller submits. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed:
    no-vouch, by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party (the buyer)
    sends the checking call, which the card''s check names; until the owner rules, such rows do not move to fixed/.
    The refuter agreed with no objection.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HinataMarketV2 proxy (implementation 0x746e5a7e): purchaseListing (HinataMarketV2.sol 101-167) requires msg.sender != listing.seller (line 108) and ECDSA recovery to equal listing.seller (lines 150-153); ECDSAUpgradeable rejects address(0) (lines 170-171, 27); no ERC-1271 selectors, proxy initialized and WETH accepted, holds 0 ETH; PQ-21 INFORMATIONAL, unfixed no-vouch per the 2026-12-21 ruling (buyer sends, seller cannot vouch)."
  claims: "92dd2a44d66e45159ed4ce481ee1a54ff089b0645d781c5b209aa89544e2cbab"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer sends the call and loses the purchase when the seller's signature fails, so it calls the seller's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The buyer sends the call and loses the purchase if the seller's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "0630fd21e8d8baeb4f33707c33f3d5ac63b4be346d2e48e213d81910e792f3c6"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and neq show the buyer fills the seller's listing and loses the purchase when the signature fails, so it calls that wallet first: covered"
  claims: "0630fd21e8d8baeb4f33707c33f3d5ac63b4be346d2e48e213d81910e792f3c6"
related: []
---

## What happens

Sellers sign listings that a buyer fills through purchaseListing, which must recover the seller with ECDSA. The buyer sends the call and loses the purchase if that signature fails, so it can call the seller's wallet first, which vouches.

## Evidence

- [purchaseListing](https://etherscan.io/address/0x746e5a7ec17259166029739a7d84e551fd752a01#code) recovers the seller's signature with ECDSA and requires it to equal the seller.
- [purchaseListing](https://etherscan.io/address/0x746e5a7ec17259166029739a7d84e551fd752a01#code) rejects the seller as caller, so a buyer sends it and the NFTs move from seller to buyer.
- [ECDSA](https://etherscan.io/address/0x746e5a7ec17259166029739a7d84e551fd752a01#code) treats an empty ecrecover result as invalid and reverts, so a seller with real code sells only if its wallet vouched first.

## Reviewer notes

### Mechanism

purchaseListing (HinataMarketV2.sol, lines 101-167) takes a listing, a nonce and a signature, requires msg.sender != listing.seller (line 108), hashes the listing fields and nonce, and requires data.toEthSignedMessageHash().recover(signature) == listing.seller (lines 150-153). ECDSAUpgradeable.recover calls tryRecover, which calls ecrecover (line 169) and returns InvalidSignature for address(0) (lines 170-171); _throwError then reverts with "ECDSA: invalid signature" (line 27). The NFT transfer at line 156 and the payment at lines 157-164 run only after the check. The buyer sends the call and loses the purchase when the seller's signature fails, so it can call the seller's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a seller with real code: the source has no isValidSignature call, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code (no-1271, no-1271-legacy).
- Ruled out: a direct call that sells the seller's NFTs without a signature: _transferNFTs is reached from purchaseListing (line 156) and completeAuction (line 231) only after the signature check, and completeAuction also requires the seller's signature (lines 218-221) (nft, auction, bid).
- Ruled out: a stored key that a setter can replace: the recovered address is compared with listing.seller or bidding.bidder named in the calldata, not a stored key, and no setter touches that comparison (recover, bid).
- Ruled out: an unused implementation: this address is an ERC1967 proxy whose implementation slot holds 0x746e5a7ec17259166029739a7d84e551fd752a01; the proxy is already initialized (initialize reverts) and configured (WETH is an accepted pay token, factory and beneficiary are set) (proxy, init, accept, factory, beneficiary).
- Ruled out: a signature re-checked later: the seller's signature is checked in the same call that uses it, and no earlier step relied on it (purchase, recover).
- Ruled out: a fixed gas amount: ECDSAUpgradeable.recover calls ecrecover with all remaining gas (line 169), so this is not a gas-limit finding (ecrecover).
- Ruled out: a contract holding funds: it holds no ETH at the block and the NFTs are transferred directly from the seller to the buyer, not held by the contract (eth, nft).
- Ruled out: an EIP-7702 delegation: it still recovers under EIP-8151; the card says accounts that take real code.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
