---
id: editiondropfactory-6d8135dc-rotate-signer-before-migrating
format: 2
title: New drops stop if the factory attester moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Creating a drop with an attestation needs the stored attester's ECDSA signature; the owner can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d8135dc8808feeb6194d982553d1c3d792d9952'
  name: EditionDropFactory
  code: verified
  code_url: https://etherscan.io/address/0x6d8135dc8808feeb6194d982553d1c3d792d9952#code
  copies: 1
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the attester with setCreatorCoreAttester before moving that key's account to real code.
evidence_level: source
checks:
- id: compare
  source: '0x6d8135dc8808feeb6194d982553d1c3d792d9952'
  file: contracts/CreatorCoreFactoryBase.sol
  lines:
  - 190
  - 196
  has: ) == creatorCoreAttester;
  says: the recovered address must equal the stored attester
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x6d8135dc8808feeb6194d982553d1c3d792d9952'
  file: contracts/EditionDropFactory.sol
  lines:
  - 70
  - 72
  has: function createEditionDropWithCoreAttestation(
  says: attested drop creation is the entry point that reads the signature
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6d8135dc8808feeb6194d982553d1c3d792d9952'
  file: contracts/CreatorCoreFactoryBase.sol
  lines:
  - 67
  - 71
  has: function setCreatorCoreAttester(address attester_) external onlyOwner {
  says: the owner replaces the attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: attester-now
  call: '0x6d8135dc8808feeb6194d982553d1c3d792d9952'
  fn: creatorCoreAttester()(address)
  is: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  says: the attester set at the block
  for:
  - evidence-2
- id: owner
  call: '0x6d8135dc8808feeb6194d982553d1c3d792d9952'
  fn: owner()(address)
  is: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  says: the owner that can rotate the attester
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d8135dc, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The factory creates an edition drop from a creator-core attestation: it recovers the attestation
    with ecrecover and requires the stored creatorCoreAttester, which setCreatorCoreAttester replaces under onlyOwner.
    PQ-17 migration notice: if the attester''s account takes real code, attested drop creation stops until the owner
    sets a new key; the severity moves from the study''s LOW to INFORMATIONAL. No corrections; the refuter agreed
    and found the attested path live (a real attested creation succeeded) and the owner live.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the attestation recovers to the stored creatorCoreAttester and setCreatorCoreAttester lets the live owner replace it; no ERC-1271 path exists"
  claims: "782b72daec5d3e350ecd11f281fb93624545fa029ec6ea439fbee8724be66350"
related: []
---

## What happens

This factory creates edition drops from an attestation: it recovers the attestation signature with ECDSA and requires the stored attester. If that key's account takes real code the recovery returns nothing, so attested drop creation is refused until the owner sets a new attester.

## Evidence

- [createEditionDropWithCoreAttestation](https://etherscan.io/address/0x6d8135dc8808feeb6194d982553d1c3d792d9952#code) accepts a drop only when the attestation recovers to the stored attester.
- [setCreatorCoreAttester](https://etherscan.io/address/0x6d8135dc8808feeb6194d982553d1c3d792d9952#code) lets the owner replace the key; at the block the attester is 0xc8C0…6D2E.

## Reviewer notes

### Mechanism

createEditionDropWithCoreAttestation (EditionDropFactory.sol line 70) calls _isValidCreatorCoreAttestation (CreatorCoreFactoryBase.sol line 166), which checks that the attester, the owner, the creator and the implementation are set, that the implementation and creator code hashes are approved, and that the signature recovers to creatorCoreAttester (lines 190-196) through _recover's ecrecover (line 289). creatorCoreAttester is public (line 45), set in the constructor (line 61) and replaced by setCreatorCoreAttester under onlyOwner (lines 67-71).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the comparison is ecrecover's answer against the stored address, with no signature check on that address.
- Ruled out: no way to rotate: setCreatorCoreAttester (lines 67-71) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the factory has no pause, and createEditionDrop (line 56) without an attestation is a different, unsigned path.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
