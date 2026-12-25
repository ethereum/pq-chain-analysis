---
id: niftyapessellerfinancing-3a5846f8-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code can no longer list NFTs for financing
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a seller with real code; the buyer sends and loses the purchase, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a5846f85e7631c32b09528dd2479334a905ee42'
  name: NiftyApesSellerFinancing
  code: verified
  code_url: https://etherscan.io/address/0x0830b62367f0e0bce9f3742f2bd3c128d8b80b23#code
  proxy_of: '0x0830b62367f0e0bce9f3742f2bd3c128d8b80b23'
  copies: 1
  upgradeable: 'yes'
  admin: '0x60fa76dc7123529f8ee0feeeb2bea1962cae3e24'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add an ERC-1271 check for sellers whose accounts have real code in an upgrade; until then tell sellers to
  keep a plain key.
evidence_level: source
checks:
- id: seller
  source: '0x0830b62367f0e0bce9f3742f2bd3c128d8b80b23'
  file: src/SellerFinancing.sol
  line: 169
  has: address seller = getOfferSigner(offer, signature);
  says: buyWithFinancing takes the seller from the offer's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nft-owner
  source: '0x0830b62367f0e0bce9f3742f2bd3c128d8b80b23'
  file: src/SellerFinancing.sol
  line: 170
  has: _require721Owner(offer.nftContractAddress, offer.nftId, seller);
  says: the recovered seller must own the NFT
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x0830b62367f0e0bce9f3742f2bd3c128d8b80b23'
  file: src/SellerFinancing.sol
  line: 145
  has: return ECDSABridge.recover(getOfferHash(offer), signature);
  says: the offer signer is recovered with ECDSA only
  for:
  - justification
  - what
- id: zero
  source: '0x0830b62367f0e0bce9f3742f2bd3c128d8b80b23'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  lines:
  - 153
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery is an invalid signature, so the call reverts
  for:
  - justification
  - what
- id: buyer
  source: '0x0830b62367f0e0bce9f3742f2bd3c128d8b80b23'
  file: src/SellerFinancing.sol
  line: 216
  has: _safeMint(msg.sender, buyerNftId);
  says: the caller of buyWithFinancing is the buyer
  for:
  - what
- id: payment
  source: '0x0830b62367f0e0bce9f3742f2bd3c128d8b80b23'
  file: src/SellerFinancing.sol
  lines:
  - 255
  - 261
  has: address sellerAddress = ownerOf(loan.sellerNftId);
  says: makePayment finds the parties by ticket ownership and takes no signature
  for:
  - what
- id: not-paused
  call: '0x3a5846f85e7631c32b09528dd2479334a905ee42'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - evidence-2
- id: nonce
  storage: '0x3a5846f85e7631c32b09528dd2479334a905ee42'
  slot: '0x193'
  is: 4
  says: 'loanNftNonce (slot 403) is 4: two loans of two tickets each were made'
  for:
  - evidence-2
- id: impl-owner
  call: '0x3a5846f85e7631c32b09528dd2479334a905ee42'
  fn: owner()(address)
  is: '0xbe9b799d066a51f77d353fc72e832f3803789362'
  says: the contract's owner
  for:
  - action
- id: proxy-owner
  call: '0x60fa76dc7123529f8ee0feeeb2bea1962cae3e24'
  fn: owner()(address)
  is: '0xbe9b799d066a51f77d353fc72e832f3803789362'
  says: the same account owns the proxy admin that can upgrade the code
  for:
  - action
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
- who: r-3a5846f8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: ''third-party'' does not hold. The seller who would lose is the signer whose wallet
    can vouch in the buyer''s transaction, and the buyer who sends it also wants it to pass. The amended text covers
    this order flow like the other PQ-21 order books, so the card should drop unfixed and go to fixed/. (the card
    was edited after this answer)'
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NiftyApes Seller Financing proxy: buyWithFinancing is sent by the buyer and needs the seller''s EIP-712
    ECDSA offer from the NFT''s owner; payments on open loans need no signature; two loans open at the block. PQ-21,
    INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch, by the lead''s ruling of 2026-12-21 15:00
    on #4194: the signer loses, and another party sends the checking call, which the card''s check names; until
    the owner rules, such rows do not move to fixed/. Corrected by the reader after the refuter: unfixed added and
    What happens rewritten to say who sends.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyWithFinancing needs the seller's ECDSA offer to recover to the NFT owner; no 1271; payments unsigned; checks ok; sender gate checked: PQ-21, unfixed no-vouch per lead ruling"
  claims: "aefa669e8a667fabd7a297d11d00d1f6abc768d64f493cc9abbf13fcf0fbf35e"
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
  claims: "8adcd6f8f2fb597a200e0c47d66377be7f0324bea5a9c88f269f0063503a1fb0"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyer shows the caller of buyWithFinancing is the buyer, who loses the purchase when the seller's offer signature fails: covered"
  claims: "8adcd6f8f2fb597a200e0c47d66377be7f0324bea5a9c88f269f0063503a1fb0"
related: []
---

## What happens

NiftyApes sells an NFT on instalments from the seller's signed offer; the recovered signer must own the NFT. Open loans need no signature. The buyer sends the call and loses the purchase if that signature fails, so it can call the seller's wallet first, which vouches.

## Evidence

- [buyWithFinancing](https://etherscan.io/address/0x0830b62367f0e0bce9f3742f2bd3c128d8b80b23#code) recovers the seller from the offer's ECDSA signature and requires it to own the NFT.
- The [contract](https://etherscan.io/address/0x3a5846f85e7631c32b09528dd2479334a905ee42) is not paused and has financed two sales.

## Reviewer notes

### Mechanism

buyWithFinancing (SellerFinancing.sol, lines 165-253) is sent by the buyer, who pays the down payment and receives the buyer ticket (lines 184, 216). The seller is getOfferSigner(offer, signature) (line 169), which calls ECDSABridge.recover, a wrapper of OpenZeppelin ECDSA.recover (line 145); a zero result reverts (ECDSAUpgradeable lines 153-154). The recovered seller must own the NFT (lines 170, 642-651), gets the down payment and the seller ticket, and its NFT is moved into the contract. There is no ERC-1271 path and no function that lets a seller list by a direct call. Under EIP-8151 a seller whose account has real code recovers nothing, so its offers revert. The buyer sends the call and loses the purchase when the seller's signature fails, so it can call the seller's wallet first, whose code vouches. The proxy is not paused; owner() is 0xbe9b799d066a51f77d353fc72e832f3803789362, which also owns the proxy admin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct listing path: no function besides buyWithFinancing creates a loan (lines 165-253 are the only call to _createLoan).
- Ruled out: a gas fault: the recovery is an internal library call with all gas, no fixed amount.
- Ruled out: dormancy: paused() is false and the owner can pause or unpause (lines 105-111); the loan counter is 4, so two sales were financed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
