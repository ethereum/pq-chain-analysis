---
id: avastarsmarketplace-8994179d-entry-by-own-signature-only
format: 2
title: AvastarsMarketplace stops filling offers from accounts that take real code
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only for a seller with real code; the buyer sends and loses the purchase, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8994179d61b924fd5cb7c661ae75ae8a73ce3bae'
  name: AvastarsMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x462490500e6168bcd97688f3e4242fd1a54a170a#code
  proxy_of: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb8aab114f5874d441ee7603d8c27b67c7088fb9a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell sellers to finish open offers before their account takes real code; the owner can add an ERC-1271 check
  by upgrading.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x8994179d61b924fd5cb7c661ae75ae8a73ce3bae'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000462490500e6168bcd97688f3e4242fd1a54a170a'
  says: the proxy's EIP-1967 slot holds the marketplace implementation
  for:
  - notes
- id: owner
  call: '0x8994179d61b924fd5cb7c661ae75ae8a73ce3bae'
  fn: owner()(address)
  is: '0xb8aab114f5874d441ee7603d8c27b67c7088fb9a'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  code: '0xb8aab114f5874d441ee7603d8c27b67c7088fb9a'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0xb8aab114f5874d441ee7603d8c27b67c7088fb9a'
  min: 1
  says: the owner account has sent transactions
  for:
  - action
- id: paused
  call: '0x8994179d61b924fd5cb7c661ae75ae8a73ce3bae'
  fn: paused()(bool)
  is: false
  says: the marketplace is not paused at the block
  for:
  - notes
- id: avastars
  call: '0x8994179d61b924fd5cb7c661ae75ae8a73ce3bae'
  fn: Avastars()(address)
  is: '0xf3e778f839934fc819cfa1040aabacecba01e049'
  says: the Avastars contract whose ownerOf the market reads is set
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8994179d61b924fd5cb7c661ae75ae8a73ce3bae'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: offer-trait
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 190
  - 193
  has: address signer = ECDSA.recover(digest, signedOffer.signature); if (signer != owner) { return bytes32(0);
    }
  says: a trait offer needs ECDSA to recover the owner
  for:
  - what
- id: offer-prime
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 213
  - 216
  has: address signer = ECDSA.recover(digest, sOffer.signature); if (signer != owner) { return bytes32(0); }
  says: a prime offer needs ECDSA to recover the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offer-token
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 236
  - 239
  has: address signer = ECDSA.recover(digest, sOffer.signature); if (signer != owner) { return bytes32(0); }
  says: a token offer needs ECDSA to recover the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: trait-owner
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  line: 273
  has: address primeOwner = Avastars.ownerOf(traitSources[s_idx].primeId);
  says: a trait offer is checked against the prime's current owner
  for:
  - what
- id: trait-sig
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  line: 289
  has: bytes32 digest = offerIsValid(primeOwner, offers[nextOffer]);
  says: a consumed trait needs an offer from the prime's owner
  for:
  - what
- id: prime-check
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 486
  - 489
  has: address primeOwner = Avastars.ownerOf(request.consumeOffer.offer.primeId); bytes32 digest = offerIsValid(primeOwner,
    request.consumeOffer); require(digest != bytes32(0));
  says: a prime purchase checks the offer against the prime's current owner
  for:
  - evidence-1
  - what
- id: token-check
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 505
  - 508
  has: address tokenOwner = tokenContract.ownerOf(sOffer.offer.tokenId); bytes32 digest = offerIsValid(tokenOwner,
    sOffer); require(digest != bytes32(0));
  says: a token purchase checks the offer against the token's current owner
  for:
  - evidence-1
  - what
- id: prime-move
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  line: 494
  has: Avastars.safeTransferFrom(primeOwner, msg.sender, request.consumeOffer.offer.primeId);
  says: the prime moves from its owner to the caller, the buyer
  for:
  - evidence-1
  - what
- id: token-move
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  line: 512
  has: tokenContract.safeTransferFrom(tokenOwner, msg.sender, sOffer.offer.tokenId);
  says: the token moves from its owner to the caller, the buyer
  for:
  - evidence-1
  - what
- id: order-public
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 520
  - 525
  has: bytes memory verifiedBuyerSignature ) public payable nonReentrant whenNotPaused {
  says: processOrder is public and runs only while not paused
  for:
  - evidence-2
  - what
- id: order-buyer
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  line: 526
  has: require(buyerIsVerified(msg.sender, verifiedBuyerSignature));
  says: processOrder requires a minter-signed approval of msg.sender, the buyer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buyer-verified
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 245
  - 253
  has: keccak256("VerifiedBuyer(address buyer)"), buyer ))); address signer = ECDSA.recover(digest, signature);
    if (!isValidMinter(signer)) { return false; }
  says: the buyer's approval is an ECDSA signature by an address in Minters
  for:
  - evidence-2
  - what
- id: is-minter
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 165
  - 167
  has: function isValidMinter(address minter) internal view returns (bool) { return Minters[minter]; }
  says: isValidMinter reads the Minters mapping
  for:
  - evidence-2
  - what
- id: add-minter
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 78
  - 80
  has: function addMinter(address minter) public onlyOwner { Minters[minter] = true; }
  says: the owner can add a minter
  for:
  - notes
- id: remove-minter
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 86
  - 88
  has: function removeMinter(address minter) public onlyOwner { Minters[minter] = false; }
  says: the owner can remove a minter
  for:
  - notes
- id: upgrade
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  line: 609
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner alone can upgrade the implementation
  for:
  - action
- id: internal-prime
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 482
  - 484
  has: function processPurchasePrime( PurchasePrimeRequest memory request ) internal returns (uint256 totalPaid)
    {
  says: processPurchasePrime is an internal function
  for:
  - what
- id: internal-token
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 499
  - 501
  has: function processPurchaseToken( SignedTokenOffer memory sOffer ) internal returns (uint256 totalPaid) {
  says: processPurchaseToken is an internal function
  for:
  - what
- id: cancel-sig
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: contracts/AvastarsMarketplace.sol
  lines:
  - 546
  - 549
  has: function cancelTraitOffer(SignedTraitOffer memory offer) internal { bytes32 digest = offerIsValid(msg.sender,
    offer); require(digest != bytes32(0));
  says: cancelling an offer also needs the caller's own ECDSA signature
  for:
  - notes
- id: oz-revert
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 160
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: an empty ecrecover answer is an invalid signature
  for:
  - evidence-3
  - what
- id: oz-throw
  source: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: '} else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts with an invalid signature error
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - evidence-3
- id: no-1271-old
  selector: '0x462490500e6168bcd97688f3e4242fd1a54a170a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 selector
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text covers a signature only when the signer's own code runs first to vouch
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8994179d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-183, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AvastarsMarketplace proxy (implementation 0x46249050): processOrder is sent by the buyer and requires
    the minter''s signature and ECDSA recovery of each offer''s seller to equal the asset''s current owner; the
    buyer''s call does not run the seller''s wallet first, so a seller whose account takes real code cannot vouch;
    no ERC-1271 path; the owner can upgrade the proxy. PQ-21, INFORMATIONAL, liveness. Stays a candidate with its
    question on which addresses are in Minters at the block. Kept in findings/ with unfixed: no-vouch, by the lead''s
    ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party (the buyer) sends the checking call,
    which the card''s check names; until the owner rules, such rows do not move to fixed/. The refuter agreed with
    no objection.'
- who: "reader-183"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: AvastarsMarketplace proxy (impl 0x46249050): processOrder (520-544) is sent by the buyer and requires the minter's signature and ECDSA recovery of each offer's seller to equal the asset's current owner; no ERC-1271 selector; owner 0xb8aab114 can upgrade; holds 0 ETH; PQ-21 INFORMATIONAL candidate (Minters question), unfixed no-vouch per the 2026-12-21 ruling (buyer sends, seller cannot vouch)."
  claims: "425563d485998d7a5db915f3cae5a10af8dd4d415284980ef9efabccdef9a9ce"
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
  claims: "53462f784f063e2d33c280d3054db37e21638892fa19108ed9936983d16be42c"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: offer-trait and the fill path show the buyer sends and loses the purchase when a seller's or minter's signature fails: covered"
  claims: "53462f784f063e2d33c280d3054db37e21638892fa19108ed9936983d16be42c"
related: []
---

## What happens

AvastarsMarketplace fills an order only when ECDSA recovers the seller from each offer and a minter has signed for the buyer. The buyer sends the call and loses the purchase if that signature fails, so it can call the seller's wallet first, which vouches.

## Evidence

- [processPurchasePrime and processPurchaseToken](https://etherscan.io/address/0x462490500e6168bcd97688f3e4242fd1a54a170a#code) require the offer's ECDSA signer to be the asset's current owner and move the asset from that owner to the caller.
- [processOrder](https://etherscan.io/address/0x462490500e6168bcd97688f3e4242fd1a54a170a#code) takes the buyer as its caller and requires a minter's signature over that buyer before any offer is checked.
- [ECDSA.recover](https://etherscan.io/address/0x462490500e6168bcd97688f3e4242fd1a54a170a#code) reverts when ecrecover returns nothing, and the code has no ERC-1271 check.

## Reviewer notes

### Mechanism

AvastarsMarketplace runs behind this ERC1967 proxy (lines are contracts/AvastarsMarketplace.sol of implementation 0x462490500e6168bcd97688f3e4242fd1a54a170a). processOrder (520-544) is the only public entry that moves assets; it first requires buyerIsVerified(msg.sender, verifiedBuyerSignature) (526), an ECDSA signature by an address in Minters over VerifiedBuyer(buyer) (244-255, 165-167). processPurchasePrime reads primeOwner = Avastars.ownerOf(primeId) (486) and calls offerIsValid(primeOwner, offer) (488); processPurchaseToken reads tokenOwner = tokenContract.ownerOf(tokenId) (505) and calls offerIsValid(tokenOwner, offer) (507); hasAccessToTraits checks trait offers against Avastars.ownerOf(primeId) (273, 289). offerIsValid (179-242) hashes the EIP-712 offer, recovers the signer with ECDSA.recover and returns zero unless signer == owner; callers require a nonzero digest (489, 508). The asset moves from the owner to msg.sender (494, 512). ECDSA.recover reverts when ecrecover returns nothing (ECDSA.sol 157-159, 23-34); there is no ERC-1271 path. cancelOffers (568-584) checks offers against msg.sender (546-562). Before the recovery, the only external calls are ownerOf views, not the owner's wallet. The buyer sends the call and loses the purchase when the seller's signature fails, so it can call the seller's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code; the offers call only ECDSA.recover (190, 213, 236).
- Ruled out: Direct call: no marketplace function places or sells without the owner's signature; only processOrder moves an asset, to msg.sender (494, 512). The token can still be transferred directly on its ERC-721 contract, so nothing is locked.
- Ruled out: Closed or dormant: paused() is false; the owner is an EOA with nonce 152 and can add or remove a minter (78-88) and upgrade (609). Whether any address is in Minters is not established (addMinter emits no event; the mapping cannot be listed); if none is set, processOrder reverts until the owner adds one.
- Ruled out: Rechecked later: the offer is checked in the same call that uses it.
- Ruled out: The minter path (buyerIsVerified 244-255, isValidMint 356-374) checks Minters, a stored set the owner replaces (78-88): a separate rotation notice.
- Ruled out: Value: 0 ETH at the block (Multicall3 getEthBalance); other tokens were not enumerated.

### Questions

- Which addresses are in Minters at block 26,438,999? The mapping cannot list its keys and addMinter emits no event; if none is set, processOrder reverts for every buyer until the owner adds one.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
