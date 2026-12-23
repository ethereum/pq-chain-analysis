---
id: nftmarketplace-02d06e8a-entry-by-own-signature-only
format: 2
title: Sellers lose NFT redemptions if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The buyer sends redeemToken, so a seller whose account takes real code cannot vouch; the seller loses
  only the sale.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca'
  name: NFTMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe7e419695295eaac0f9bf45fb91265e7580ee66c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Have buyers redeem the sellers' vouchers, or finish the sales, before the account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca'
  file: NFTMarketplace.sol
  line: 2214
  has: return ECDSA.recover(digest, voucher.signature);
  says: verifyVoucher recovers the voucher signer with ECDSA
  for:
  - evidence-1
  - evidence-2
  - what
- id: ecdsa
  source: '0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca'
  file: NFTMarketplace.sol
  line: 236
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls ecrecover directly
  for:
  - evidence-2
  - what
- id: signer
  source: '0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca'
  file: NFTMarketplace.sol
  line: 1834
  has: address _signer = verifyVoucher(voucher);
  says: redeemToken recovers the voucher signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca'
  file: NFTMarketplace.sol
  line: 1836
  has: require(_signer != msg.sender);
  says: the recovered signer must differ from the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: target
  source: '0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca'
  file: NFTMarketplace.sol
  line: 1844
  has: 'require(voucher.isAuction ? voucher.target == msg.sender : voucher.target == _signer);'
  says: for a non-auction voucher the recovered signer must equal the voucher target
  for:
  - evidence-1
  - what
- id: pays
  source: '0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca'
  file: NFTMarketplace.sol
  line: 1860
  has: payable(_signer).transfer(msg.value - ((msg.value * serviceCharge) / (100000)));
  says: redeemToken pays the recovered signer the buyer's payment
  for:
  - evidence-1
  - what
- id: mint
  source: '0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca'
  file: NFTMarketplace.sol
  line: 1814
  has: require(_signer == msg.sender && _signer == voucher.target);
  says: mintToken requires the signer to be the caller
  for:
  - evidence-3
- id: price
  source: '0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca'
  file: NFTMarketplace.sol
  line: 2244
  has: require(price > 0);
  says: _createNFTItem requires a positive price
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-02d06e8a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2 and evidence-1: ''requires the recovered address to equal the voucher target'' holds only
    for non-auction vouchers; for an isAuction voucher line 1844 requires voucher.target == msg.sender (the caller),
    so the card should state both branches.; action: a seller cannot call redeemToken on their own voucher (line
    1836 requires _signer != msg.sender); the card should say to have buyers redeem the sellers'' vouchers (or finish
    their sales) before the account takes real code. (the card was edited after this answer)'
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFTMarketplace (Xungible NFT), verified source: sellers sign EIP-712 vouchers; redeemToken recovers
    the signer with ECDSA and the buyer sends and pays, so a seller whose account takes real code cannot vouch and
    loses the sale. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch; contract holds $0 and has no upgrade
    or setting for the check. Draft written in this lane''s author session; its refuter objected that line 1844''s
    target equality is a ternary (auction vouchers require target == msg.sender) and that the seller cannot call
    redeemToken (line 1836 requires signer != msg.sender). Corrected what-2, evidence-1 and the action accordingly;
    the refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeemToken recovers the seller with ecrecover and requires signer != caller; the buyer sends, so the signer cannot vouch; mintToken requires signer == caller; checks all pass."
  claims: "da8b1ff284270ad6b0db8ab5b97ba96ca27522a47d1fd857b0601619e8ef5686"
related: []
---

## What happens

Sellers sign vouchers that let a buyer redeem their NFT. redeemToken recovers the seller with ECDSA and requires it to differ from the caller and match the target (the caller for an auction). The buyer sends and pays, so a seller whose account takes real code cannot vouch and loses the sale.

## Evidence

- [redeemToken](https://etherscan.io/address/0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca#code) requires the signer to differ from the caller, match the target (the caller for an auction) and pays it.
- [verifyVoucher](https://etherscan.io/address/0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca#code) returns ECDSA.recover, which calls ecrecover.
- [mintToken](https://etherscan.io/address/0x02d06e8a3348f5d277d9ff3160c8d3017aa0c4ca#code) requires the signer to be the caller, so only the redeem path has a third-party sender.

## Reviewer notes

### Mechanism

verifyVoucher hashes the voucher and returns ECDSA.recover(digest, voucher.signature), which reaches ecrecover. redeemToken requires voucher.isRedeem and voucher.isForSale, msg.value equal to voucher.price, then _signer = verifyVoucher(voucher); it requires _signer != msg.sender and, for a non-auction voucher, voucher.target == _signer. It mints the NFT to _signer, transfers it to msg.sender, and pays _signer msg.value minus the service charge. The buyer sends redeemToken, so a seller whose account has real code cannot run its code first to vouch; the recovery returns no address and the call reverts. mintToken requires _signer == msg.sender && _signer == voucher.target, so its sender can vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: mintToken is covered: it requires the signer to be the caller, who can vouch.
- Ruled out: A direct call to redeem without the seller's signature: none; redeemToken needs the signed voucher.
- Ruled out: State at the block: voucher fields are supplied off-chain, _createNFTItem requires price > 0, and the contract has no pause.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
