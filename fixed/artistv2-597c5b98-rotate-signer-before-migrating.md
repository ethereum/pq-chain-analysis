---
id: artistv2-597c5b98-rotate-signer-before-migrating
format: 2
title: Signed purchase minter key must rotate before real code
status: candidate
severity: INFORMATIONAL
justification: The signer is a MINTER_ROLE holder; a holder that takes real code stops matching.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  name: ArtistV2
  code: verified
  code_url: https://etherscan.io/address/0x597c5b98c20d777d0910c5b8499e92a81ebcf37b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7d68b1225eb77590dec9996b88876ad579103f2a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: contract
  source: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  file: contracts/ArtistV2.sol
  line: 19
  has: contract ArtistV2 is
  says: the contract declaration
  for:
  - name
- id: buy-hdr
  source: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  file: contracts/ArtistV2.sol
  line: 143
  has: function buyFullTrack(
  says: the signed purchase function
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  file: contracts/ArtistV2.sol
  line: 240
  has: return ECDSAUpgradeable.recover(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: minter
  source: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  file: contracts/ArtistV2.sol
  line: 168
  has: hasRole(MINTER_ROLE, signer),
  says: the recovered account must hold MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: soldout
  source: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  file: contracts/ArtistV2.sol
  lines:
  - 160
  - 164
  has: 'ArtistV2: FullTrack is sold out'
  says: purchase requires supply above sold
  for:
  - notes
- id: holder-grant
  logs: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 15116218
  to: 15116218
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  count: 1
  says: one RoleGranted log of the minter role in this block
  for:
  - notes
- id: holder-has
  call: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x06384804f3d1d7c1c234dd49b5431984d8723f26'
  is: true
  says: the account holds MINTER_ROLE at the block
  for:
  - what
- id: holder-code
  code: '0x06384804f3d1d7c1c234dd49b5431984d8723f26'
  is: empty
  says: the holder account has no code
  for:
  - what
- id: holder-nonce
  nonce: '0x06384804f3d1d7c1c234dd49b5431984d8723f26'
  is: 34
  says: the holder has sent 34 transactions
  for:
  - what
- id: paused
  call: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  fn: paused()(bool)
  args: []
  is: false
  says: paused reads false
  for:
  - what
- id: track1
  call: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  fn: fullTrackIdToFullTrack(uint256)(uint32,uint32,uint32,uint256,string)
  args:
  - 1
  is:
  - '0'
  - '0'
  - '0'
  - '0'
  - ''
  says: the record for id 1 reads zeros
  for:
  - what
- id: no-1271
  selector: '0x597c5b98c20d777d0910c5b8499e92a81ebcf37b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x597c5b98, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The signer is a MINTER_ROLE holder; a holder that takes real code stops
    matching. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyFullTrack (ArtistV2.sol:143) takes the ECDSA signer (240) and requires hasRole(MINTER_ROLE, signer) (168); holder has MINTER_ROLE, no code, nonce 34, as checks read."
  claims: "f21a002a5e77f3a0c42f207409a9dbcea93f715a3a954af9c804e1f676b9a8a3"
related: []
---

## What happens

buyFullTrack recovers the signer with ECDSA and requires that account to hold MINTER_ROLE. The read account holding the role has no code and has sent transactions. paused() reads false; the track record for id 1 reads supply 0. The track counter is not read here.

## Evidence

- [buyFullTrack](https://etherscan.io/address/0x597c5b98c20d777d0910c5b8499e92a81ebcf37b#code) recovers the signer and requires MINTER_ROLE.

## Reviewer notes

### Mechanism

buy-hdr, recover and minter show the signed path; holder-grant, holder-has, holder-code and holder-nonce read one role holder; paused, track1 and soldout read the guards.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271 shows the 1626ba7e selector absent from the runtime code.

### Questions

- The count of created tracks is a private counter and was not read; the record for id 1 alone does not show none exist.
- Who can grant or revoke the role was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
