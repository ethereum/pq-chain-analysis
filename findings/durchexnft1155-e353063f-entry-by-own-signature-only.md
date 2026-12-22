---
id: durchexnft1155-e353063f-entry-by-own-signature-only
format: 2
title: Creators whose accounts take real code cannot sell editions
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a creator moves its account to real code; the marketplace sends the call and cannot
  make it vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe353063fa269752f9487af3e4af7800122a0b0a0'
  name: DurchexNFT1155
  code: verified
  code_url: https://etherscan.io/address/0xe353063fa269752f9487af3e4af7800122a0b0a0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf1b1f1410d82bb5e4bc775a6ddfba895e396314d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell creators to finish sales before moving their accounts to real code, or add an ERC-1271 check in the
  marketplace.
evidence_level: source
checks:
- id: only-mkt
  source: '0xe353063fa269752f9487af3e4af7800122a0b0a0'
  file: contracts/DurchexNFT1155.sol
  line: 106
  has: 'require(msg.sender == marketplace, "DurchexNFT1155: only marketplace");'
  says: redeem is callable only by the marketplace contract
  for:
  - action
  - evidence-1
  - justification
  - what
- id: redeem-sig
  source: '0xe353063fa269752f9487af3e4af7800122a0b0a0'
  file: contracts/DurchexNFT1155.sol
  lines:
  - 113
  - 114
  has: 'require(signer == voucher.creator, "DurchexNFT1155: invalid signature");'
  says: redeem recovers the voucher signer and requires it to equal the creator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xe353063fa269752f9487af3e4af7800122a0b0a0'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas cap
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe353063fa269752f9487af3e4af7800122a0b0a0'
  has: 1626ba7e
  says: the runtime code holds no ERC-1271 isValidSignature selector
  absent: true
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xe353063fa269752f9487af3e4af7800122a0b0a0'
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
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e353063f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DurchexNFT1155 redeem (verified source): marketplace-only; recovers the creator ECDSA signature over
    an EditionVoucher with OZ ECDSA and requires signer == voucher.creator; the buyer calls through the marketplace
    so the creator cannot vouch. PQ-21 INFORMATIONAL, liveness, unfixed third-party. Author and refuter agreed;
    no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "35c0c091cd6feb233ef0795f09efd058c748d24193200a2480d752d4951d506b"
related: []
---

## What happens

DurchexNFT1155's redeem, called by the marketplace, recovers the creator's ECDSA signature over a voucher and mints to the buyer. The buyer sends the call, so a creator whose account has real code cannot sell: it cannot vouch there. An EIP-7702 delegation still works.

## Evidence

- [redeem](https://etherscan.io/address/0xe353063fa269752f9487af3e4af7800122a0b0a0#code) requires the marketplace caller and recovers the creator's signature from the edition voucher.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

redeem (DurchexNFT1155.sol 100-126) is callable only by marketplace; it hashes the EditionVoucher with EIP-712, recovers the signer with OZ ECDSA (ECDSA.sol 190 ecrecover), requires signer == voucher.creator, mints to buyer. cancelEdition also recovers the creator signature. No ERC-1271 selector is in the runtime code. The buyer calls the marketplace, so the creator cannot vouch in that transaction. The owner can set the marketplace but not the signature check; the contract is not upgradeable.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code
- Ruled out: Direct listing: no function lets a creator mint without the voucher signature; cancelEdition only cancels and also needs the creator signature
- Ruled out: Re-checked signature (PQ-15): the voucher is checked in the same call that mints, not after another party relied on it
- Ruled out: Unused implementation: this is the contract in use, verified source, not a proxy
- Ruled out: Fixed gas (PQ-14): ECDSA.recover uses the ecrecover builtin with all gas

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
