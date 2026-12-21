---
id: contract-bab27afe-rotate-signer-before-migrating
format: 2
title: Sale pool's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop only if the signer's account moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  code: bytecode
  code_url: https://etherscan.io/address/0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11#code
  copies: 19
  family: 00e6ca7c98f9b052c846574bf2cb3e88
  upgradeable: 'no'
  admin: '0xa3cc8f60938977268750b1d1894483e4b3abdd67'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setNewSigner before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sig
  bytecode: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  has: 504f4f4c3a494e56414c49445f5349474e4154555245
  says: the code carries the revert for a signature that is not the stored signer's
  for:
  - evidence-1
  - justification
  - what
- id: claim
  bytecode: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  has: 504f4f4c3a3a4e4f545f414c4c4f575f544f5f434c41494d
  says: the claim path reverts when the recovered address is not the signer
  for:
  - evidence-1
  - what
- id: signer
  call: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  fn: signer()(address)
  args: []
  is: '0xAc3b3f7711Efe5378c3e1F622C2Dcf5DAf10f0F8'
  says: the stored signer at the block
  for:
  - what
- id: setter
  selector: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  fn: setNewSigner(address)
  says: the owner-only setter that replaces the signer is in the code
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  fn: owner()(address)
  args: []
  is: '0xA3Cc8F60938977268750b1D1894483E4b3Abdd67'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownereoa
  code: '0xa3cc8f60938977268750b1d1894483e4b3abdd67'
  is: empty
  says: the owner is a plain key account
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xa3cc8f60938977268750b1d1894483e4b3abdd67'
  min: 56
  says: the owner key has sent transactions
  for:
  - action
- id: close
  call: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  fn: closeTime()(uint256)
  args: []
  is: '1723640100'
  says: the sale closed on 2024-08-14
  for:
  - what
- id: no1271
  selector: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer with code through ERC-1271
  for:
  - what
- id: setclose
  selector: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  fn: setCloseTime(uint256)
  says: owner can move the close time
  for:
  - what
- id: sold0
  call: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  fn: tokenSold()(uint256)
  args: []
  is: '0'
  says: no tokens sold
  for:
  - what
  - whose
- id: unclaimed0
  call: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  fn: totalUnclaimed()(uint256)
  args: []
  is: '0'
  says: nothing left to claim
  for:
  - what
  - whose
- id: wld
  call: '0x163f8c2467924be0ae7b5347228cabf260318753'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  is: '1000000000000000000'
  says: the pool holds 1 WLD, its sale token
  for:
  - whose
- id: buy-by-owner
  logs: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  topic: '0x4d92fb73e67345bead3d18d4a17b25b9c8c9b5f469dc2a7cf6bb7e85f4a2d05e'
  from: 20526911
  to: 20528910
  count: 1
  says: the one purchase was by the owner
  has: a3cc8f60938977268750b1d1894483e4b3abdd67
  for:
  - what
- id: refund-claimed
  logs: '0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11'
  topic: '0x9fab4971721db13c12a631a8bcec540b7d94190bccbd4ea6014366ea106af149'
  from: 20526911
  to: 20528910
  count: 1
  has: a3cc8f60938977268750b1d1894483e4b3abdd67
  says: the owner's refund was claimed
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bab27afe, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: operator, not users: the pool holds only 1 WLD of unsold stock and no buyer has a claim
    (tokenSold 0, totalUnclaimed 0); what-1: no buyers hold claims; the only purchase was the owner''s own 0.1 USDT
    test, refunded and claimed in August 2024; the card should say the pool is a dormant test pool the owner could
    reopen (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token sale pool: claims of tokens or refunds need a signature from a stored signer
    (0xac3b3f77, plain, never sent), no ERC-1271; the live owner can replace it with setNewSigner. Re-rated from
    LOW to INFORMATIONAL PQ-17. The refuter''s objections are corrected: the card now says it is a dormant test
    pool (one purchase, the owner''s, refunded; tokenSold and totalUnclaimed 0; the owner can reopen it) and whose
    = operator (1 WLD of unsold stock). Stays a candidate (bytecode only).'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that passes on the node (the signer-only revert strings, setNewSigner, the owner as an EOA with nonce 56, the close time, nothing sold or unclaimed, the owner's one purchase and its refund). PQ-17 as an INFORMATIONAL migration notice with liveness impact and a rotate-the-signer action follows the rules."
  claims: "a66dfb19ad3fb926c6097245f27e19acb8833c0961855d1d80cd31f41dfdba33"
related: []
---

## What happens

This sale pool, closed in August 2024, pays claims only on a signature from one stored signer key. If that key takes real code, claims stop; a 7702 delegation keeps working. It is a dormant test pool: its one purchase was the owner's, refunded; nothing is owed, and the owner can reopen it.

## Evidence

- The [contract's code](https://etherscan.io/address/0xbab27afe3f6be3f39d70739eb846d53d7ffd0d11#code) rejects claims unless the recovered address is the stored signer, which the owner can replace.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. The claim (0x49e80422), refund-claim (0x1d433e34), refund (0x9e290cb5) and purchase (0xea0485ba) functions recover an ECDSA signature (OpenZeppelin ECDSA, 65 bytes) and require the result to equal the stored signer (signer(), 0xac3b3f77... at the block), reverting with POOL::NOT_ALLOW_TO_CLAIM or POOL:INVALID_SIGNATURE. setNewSigner(address) (0x0f9c5d9e) is onlyOwner and replaces it with any non-zero address. The owner is the EOA 0xa3cc8f60... with 56 transactions. closeTime is 1723640100 (2024-08-14), so only the claim and refund paths matter now. The pool holds 1e18 of token 0x163f8c24... (symbol WLD).

### Checks

- Header facts: this address alone, at block 26,438,999; 19 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the final ERC-1271 selector 0x1626ba7e is not in the bytecode.
- Ruled out: a fixed gas for the recovery: the scanner found no gas constant for the precompile call.
- Ruled out: a dead owner: owner() is an EOA with nonce 56 at the block.
- Ruled out: 18 other addresses run this code; each has its own signer and owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
