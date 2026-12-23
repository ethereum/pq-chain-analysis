---
id: eip712verifierauction-f33211b1-entry-by-own-signature-only
format: 2
title: Sellers whose accounts take real code cannot list on this verifier
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a seller moves its account to real code; the buyer sends the call and cannot make
  the seller vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf33211b194269ce3f2eb96faf9aa5bc54ade7af6'
  name: EIP712VerifierAuction
  code: verified
  code_url: https://etherscan.io/address/0xf33211b194269ce3f2eb96faf9aa5bc54ade7af6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell sellers to finish listings before moving their accounts to real code, or accept ERC-1271 in the verifier.
evidence_level: source
checks:
- id: bid-sig
  source: '0xf33211b194269ce3f2eb96faf9aa5bc54ade7af6'
  file: project:/contracts/auction/base/EIP712VerifierAuction.sol
  lines:
  - 31
  - 34
  has: return signer == recoveredSigner;
  says: verifyBid recovers the bid signer and compares it with the named signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: seller-sig
  source: '0xf33211b194269ce3f2eb96faf9aa5bc54ade7af6'
  file: project:/contracts/auction/base/EIP712VerifierAuction.sol
  line: 47
  has: return bidInput.seller == bidInput.paymentId.toEthSignedMessageHash().recover(sellerSignature);
  says: verifySellerSignature compares the recovery with the seller named in the bid
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buynow-sig
  source: '0xf33211b194269ce3f2eb96faf9aa5bc54ade7af6'
  file: project:/contracts/buyNow/base/EIP712VerifierBuyNow.sol
  lines:
  - 32
  - 35
  has: return signer == recoveredSigner;
  says: verifyBuyNow recovers the buy-now signer and compares it with the named signer
  for:
  - action
  - what
- id: buynow-seller
  source: '0xf33211b194269ce3f2eb96faf9aa5bc54ade7af6'
  file: project:/contracts/buyNow/base/EIP712VerifierBuyNow.sol
  line: 66
  has: return buyNowInp.seller == buyNowInp.paymentId.toEthSignedMessageHash().recover(sellerSignature);
  says: verifySellerSignature compares the recovery with the seller named in the buy-now input
  for:
  - what
- id: ecdsa
  source: '0xf33211b194269ce3f2eb96faf9aa5bc54ade7af6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas cap
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xf33211b194269ce3f2eb96faf9aa5bc54ade7af6'
  has: 1626ba7e
  says: the runtime code holds no ERC-1271 isValidSignature selector
  absent: true
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xf33211b194269ce3f2eb96faf9aa5bc54ade7af6'
  has: 20c13b0b
  says: the runtime code holds no legacy isValidSignature selector
  absent: true
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - evidence-2
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f33211b1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP712VerifierAuction (verified source): verifyBid and verifySellerSignature recover with ECDSA and
    compare with the named seller/signer; verifyBuyNow and verifyAssetTransferResult do the same. The verifier is
    called by the marketplace, the buyer sends the call, so the seller cannot vouch. PQ-21 INFORMATIONAL, liveness,
    unfixed third-party. Author and refuter agreed; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "f30304867f4714c23095f5478b34aaba6fb48b87a0f2638ee8d58b5f28fb967d"
related: []
---

## What happens

EIP712VerifierAuction recovers the signer of a bid or buy-now listing and returns whether it equals the seller named in it. The buyer sends the listing or buy call through the marketplace, so a seller whose account takes real code cannot list: it cannot vouch there. A 7702 delegation still works.

## Evidence

- [verifyBid](https://etherscan.io/address/0xf33211b194269ce3f2eb96faf9aa5bc54ade7af6#code) recovers the bid signer and compares it with the named signer; verifySellerSignature compares it with bidInput.seller.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

verifyBid (EIP712VerifierAuction.sol 26-35) recovers the bid signer with OZ ECDSA (ECDSA.sol 169 ecrecover) and returns signer == recoveredSigner; verifySellerSignature (38-48) compares the recovered signer with bidInput.seller. EIP712VerifierBuyNow.sol verifyBuyNow (27-36) and verifyAssetTransferResult (39-54) compare the recovered signer with the supplied signer; verifySellerSignature (57-67) compares with buyNowInp.seller. The verifier is stateless and called by the marketplace; the buyer sends the call, so the seller cannot vouch. No ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code
- Ruled out: Direct path: the marketplace checks the seller signature for listings and bids
- Ruled out: Re-checked signature (PQ-15): the seller signature is checked in the same call that uses it
- Ruled out: Unused implementation: this is the verifier in use, verified source, not a proxy
- Ruled out: Fixed gas (PQ-14): ECDSA.recover uses the ecrecover builtin with all gas

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
