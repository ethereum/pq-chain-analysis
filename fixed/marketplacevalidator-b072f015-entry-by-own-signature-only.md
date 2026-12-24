---
id: marketplacevalidator-b072f015-entry-by-own-signature-only
format: 2
title: Listings and bids stall if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for signers with real code; the buyer or bidder sends and loses the item, so it calls their wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb072f015c1211e02204ddc0d8502fd8d4948c5ce'
  name: MarketplaceValidator
  code: verified
  code_url: https://etherscan.io/address/0x92a3bce67cad07005ab0beda6dde167d4a29a268#code
  proxy_of: '0x92a3bce67cad07005ab0beda6dde167d4a29a268'
  copies: 1
  upgradeable: 'yes'
  admin: '0x89109d3c2fe1e56ee3c83a442883b12c3042bd62'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users to finish listings and bids before moving accounts to code, or accept ERC-1271 in the validator.
evidence_level: source
checks:
- id: order-sig
  source: '0x92a3bce67cad07005ab0beda6dde167d4a29a268'
  file: contracts/utils/MarketplaceValidator.sol
  line: 203
  has: address signer = ECDSAUpgradeable.recover(digest, order.signature);
  says: validateOrder recovers the listing signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: order-check
  source: '0x92a3bce67cad07005ab0beda6dde167d4a29a268'
  file: contracts/utils/MarketplaceValidator.sol
  line: 259
  has: 'if (admins[signer] ? marketplace == order.seller : signer == order.seller) {'
  says: validateOrder requires the recovered signer to equal the order seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bid-sig
  source: '0x92a3bce67cad07005ab0beda6dde167d4a29a268'
  file: contracts/utils/MarketplaceValidator.sol
  line: 209
  has: address signer = ECDSAUpgradeable.recover(digest, bid.signature);
  says: validateBid recovers the bid signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bid-check
  source: '0x92a3bce67cad07005ab0beda6dde167d4a29a268'
  file: contracts/utils/MarketplaceValidator.sol
  line: 236
  has: if (_buyer != buyer) {
  says: validateBid requires the recovered signer to equal the buyer argument
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa
  source: '0x92a3bce67cad07005ab0beda6dde167d4a29a268'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas cap
  for:
  - notes
- id: no-1271
  bytecode: '0x92a3bce67cad07005ab0beda6dde167d4a29a268'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x92a3bce67cad07005ab0beda6dde167d4a29a268'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - evidence-3
  - justification
  - what
- id: "market"
  call: "0xb072f015c1211e02204ddc0d8502fd8d4948c5ce"
  fn: "marketplace()(address)"
  is: "0xd5a46b999e5731f683d41883f237af5269db545b"
  says: "the validator serves the marketplace 0xd5a46b99"
  for:
  - what
  - justification
- id: "market-code"
  storage: "0xd5a46b999e5731f683d41883f237af5269db545b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000001b3afc80a452ca0f570b1336a24878ac7051d493"
  says: "the marketplace runs ClubrareMarketplace 0x1b3afc80"
  for:
  - notes
- id: "bidder-pays"
  source: "0x1b3afc80a452ca0f570b1336a24878ac7051d493"
  file: "contracts/ClubrareMarketplace/ClubrareMarketplace.sol"
  line: 199
  has: "erc20Token.safeTransferFrom(msg.sender, address(this), amt);"
  says: "the bidder sends its own bid on a signed listing"
  for:
  - what
  - justification
- id: "claimer"
  source: "0x1b3afc80a452ca0f570b1336a24878ac7051d493"
  file: "contracts/ClubrareMarketplace/ClubrareMarketplace.sol"
  line: 276
  has: "msg.sender == auction.highestBidder"
  says: "only the seller or the winning bidder claims"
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
- who: r-b072f015, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-21 INFORMATIONAL migration notice, unfixed third-party. The Clubrare MarketplaceValidator
    proxy 0xb072f015 runs 0x92a3bce6: validateOrder (MarketplaceValidator.sol 203, 259) and validateBid (209, 236)
    recover the seller or bidder with ECDSAUpgradeable and compare with the named party; the counterparty sends
    the transaction, so a signer with real code cannot vouch. No ERC-1271 selector. Author and refuter agree; no
    reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "0daf286ddc675950b2501ddc19e9debdbf036fad41146f2ae009db24f38a0558"
- who: "CPerezz:lead-01a252b1.NoVouchFix4221, Claude Opus 5.5"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOrder/validateBid recover the seller/bidder and compare to the named party (order-sig, order-check, bid-sig, bid-check), never to msg.sender, so the counterparty submits and the signer cannot vouch: no-vouch holds, no other card covers this address"
  claims: "9a82eb810d4d53c03e19117b435cb8f129b87fd617bf3674e56977fdb6b131b5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the buyer or bidder who sends the call loses the item when the other side's signature fails, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The validator serves the Clubrare marketplace, where the buyer, bidder or winner sends and loses the item if the listing signature fails: covered."
  claims: "3507aa31d6cbf1249e9543c48c0fb04f96ba3c8406cd977759ae0fdbb7cd5d45"
related: []
---

## What happens

MarketplaceValidator recovers the seller from a listing signature or the bidder from a bid signature and checks it against the named party. The trader on the other side sends the call and loses the trade if the check fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [validateOrder](https://etherscan.io/address/0xb072f015c1211e02204ddc0d8502fd8d4948c5ce#code) recovers the listing signer with ECDSA and requires it to equal the order seller.
- [validateBid](https://etherscan.io/address/0xb072f015c1211e02204ddc0d8502fd8d4948c5ce#code) recovers the bid signer and requires it to equal the buyer named in the call.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

The proxy 0xb072f015 runs the verified MarketplaceValidator 0x92a3bce6 at the block. validateOrder (MarketplaceValidator.sol 249-262) calls _verifyOrderSig (201-205), which hashes the order and calls ECDSAUpgradeable.recover (203; ECDSAUpgradeable.sol 157 ecrecover); line 259 accepts when admins[signer] ? marketplace == order.seller : signer == order.seller. validateBid (230-243) recovers _buyer with _verifyBidSig (207-211, 209) and requires _buyer == buyer (236). The validator is a view contract the marketplace calls; the buyer or bidder (for a listing) or the seller (for a bid) sends the transaction and loses the trade when the signature fails, so it can call the signer's wallet first. That marketplace is Clubrare's, 0xd5a46b99: buy (141) and bidding (172) act for msg.sender, and claim (273) takes the seller or the winning bidder. Neither ERC-1271 selector is in the implementation code. Under EIP-8151 ecrecover returns nothing for an account with real code (a 7702 delegation still recovers), so the check returns false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the implementation code (no-1271, no-1271-legacy).
- Ruled out: A direct path: the validator is view; the marketplace calls it and no unsigned listing exists here.
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that validates the order or bid.
- Ruled out: Unused implementation: the EIP-1967 proxy in use points to 0x92a3bce6 at the block.
- Ruled out: Fixed gas (PQ-14): ECDSAUpgradeable.recover calls ecrecover with all gas.
- Ruled out: Admin upgrade: the EIP-1967 admin 0x89109d3c2fe1e56ee3c83a442883b12c3042bd62 can upgrade the proxy; the action names the fix.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: unfixed third-party -> no-vouch, after parithosh's second reading on #4221 (the lead's interim rule, #209 15:00)
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: the buyer or bidder who sends the call loses the item when the other side's signature fails, so it calls the signer's wallet first.
