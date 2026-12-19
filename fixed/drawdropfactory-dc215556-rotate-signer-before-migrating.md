---
id: drawdropfactory-dc215556-rotate-signer-before-migrating
format: 2
title: Drop factory refuses attested drops if its attester moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the attester's account takes real code; the owner can set a new attester first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc2155561ef71aa495a5aa9a099c22df03c398f9'
  name: DrawDropFactory
  code: verified
  code_url: https://etherscan.io/address/0xdc2155561ef71aa495a5aa9a099c22df03c398f9#code
  copies: 1
  admin: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Set a new attester with setCreatorCoreAttester before the current attester's account moves to real code.
evidence_level: source
checks:
- id: entry
  source: '0xdc2155561ef71aa495a5aa9a099c22df03c398f9'
  file: contracts/DrawDropFactory.sol
  lines:
  - 69
  - 97
  has: _requireCreatorCoreAttestation(
  says: createDrawDropWithCoreAttestation requires the attestation before it deploys a drop
  for:
  - what
- id: compare
  source: '0xdc2155561ef71aa495a5aa9a099c22df03c398f9'
  file: contracts/CreatorCoreFactoryBase.sol
  line: 194
  has: ) == creatorCoreAttester;
  says: the recovered address must equal the stored attester
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xdc2155561ef71aa495a5aa9a099c22df03c398f9'
  file: contracts/CreatorCoreFactoryBase.sol
  line: 289
  has: recovered = ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover, with no ERC-1271 fallback
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xdc2155561ef71aa495a5aa9a099c22df03c398f9'
  file: contracts/CreatorCoreFactoryBase.sol
  lines:
  - 67
  - 71
  has: function setCreatorCoreAttester(address attester_) external onlyOwner {
  says: the owner can replace the attester key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xdc2155561ef71aa495a5aa9a099c22df03c398f9'
  fn: owner()(address)
  is: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  says: the owner that can set a new attester
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f'
  min: 7043
  says: the owner has sent 7,043 transactions, so its key is in use
  for:
  - action
  - justification
- id: attester
  call: '0xdc2155561ef71aa495a5aa9a099c22df03c398f9'
  fn: creatorCoreAttester()(address)
  is: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  says: the stored attester key at the block
  for:
  - what
- id: attester-code
  code: '0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e'
  is: empty
  says: the attester's account has no code at the block, so its signatures still count
  for:
  - what
- id: drops
  call: '0xdc2155561ef71aa495a5aa9a099c22df03c398f9'
  fn: allDropsLength()(uint256)
  is: 0
  says: no drop had been created by this factory at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc215556, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DrawDropFactory: attested drops need an ECDSA signature from the one stored attester, no ERC-1271;
    the live owner can setCreatorCoreAttester first. Key-rotation notice: INFORMATIONAL (PQ-17), from the study''s
    LOW. Refuter agreed. Candidate: whose open (no drop created yet).'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "6969c06ac65da334adbe1f775d486f5f5e46922ffdc5adfd65382b3533174de9"
related: []
---

## What happens

This factory creates a drop with an attested creator contract only when one stored attester key signs with ECDSA. If that key's account takes real code, attested drops stop until the owner sets a new attester; an EIP-7702 delegation keeps working. No drop had been created at the block.

## Evidence

- [_isCreatorCoreAttestationValid](https://etherscan.io/address/0xdc2155561ef71aa495a5aa9a099c22df03c398f9#code) recovers the signature with ecrecover and requires it to equal the stored creatorCoreAttester.
- [setCreatorCoreAttester](https://etherscan.io/address/0xdc2155561ef71aa495a5aa9a099c22df03c398f9#code) lets the owner replace the attester key.

## Reviewer notes

### Mechanism

createDrawDropWithCoreAttestation (DrawDropFactory.sol lines 69-97) calls _requireCreatorCoreAttestation (CreatorCoreFactoryBase.sol lines 133-165), which reverts unless _isCreatorCoreAttestationValid (lines 167-195) returns true: _recover (lines 277-290) calls ecrecover on an EIP-191 digest, and the result must equal the stored creatorCoreAttester (line 194). setCreatorCoreAttester (lines 67-71, onlyOwner) replaces that key. At the block the attester 0xc8c0e35b7aece482fffc486ffd9a6067593c6d2e has no code and nonce 0; the owner 0x0f94325dcc0e118fb3454bceff6bcd814ad2b58f is an account with an EIP-7702 delegation and nonce 7043, so it is live and can rotate. A second path, createDrawDrop (DrawDropFactory.sol lines 55-67), needs no signature: it accepts a creator whose runtime codehash the owner approved. allDropsLength() is 0 at the block: neither path has created a drop. The three calls in the 90 days before the block were the owner's setCreatorLineageApproval.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attester with code: _recover (lines 277-290) uses ecrecover only and nothing asks the attester's account.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards the gas it needs.
- Ruled out: the attester can do the same act by a direct call: no function takes a call from the attester; the signature-free createDrawDrop is gated by owner-approved codehashes, not by the attester.
- Ruled out: a dead owner: owner() is an account with an EIP-7702 delegation and 7043 transactions at the block.
- Ruled out: the drops this factory deploys: their code is not this address; no drop exists at the block.

### Questions

- Whose money depends on this factory: it held no priced value at the block and had created no drop, so whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
