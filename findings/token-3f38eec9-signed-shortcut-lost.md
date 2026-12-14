---
id: token-3f38eec9-signed-shortcut-lost
format: 2
title: 67 OFFICIAL COIN permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers only with ECDSA; a holder whose account takes real code loses it, and approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f38eec99341124ca657d739f6acdc6a887b3ffd'
  name: __Token__
  code: verified
  code_url: https://etherscan.io/address/0x3f38eec99341124ca657d739f6acdc6a887b3ffd#code
  copies: 40
  family: e124cb959ca48f3c061cc31c9b8bdb5f
  upgradeable: 'no'
  admin: '0x50ba665bd710365fe8c902977fd0389bd37e6e48'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders directly instead of signing a permit, before moving the account to real code.
evidence_level: onchain
checks:
- id: name
  call: '0x3f38eec99341124ca657d739f6acdc6a887b3ffd'
  fn: name()(string)
  is: 67 OFFICIAL COIN
  says: the token's name
  for:
  - what
- id: supply
  call: '0x3f38eec99341124ca657d739f6acdc6a887b3ffd'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token has a supply, so it has holders
  for:
  - notes
- id: recover
  source: '0x3f38eec99341124ca657d739f6acdc6a887b3ffd'
  file: 67coin.sol
  line: 1431
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x3f38eec99341124ca657d739f6acdc6a887b3ffd'
  file: 67coin.sol
  line: 1432
  has: if (signer != owner_) {
  says: the recovered address must equal the owner argument, with no ERC-1271 call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0x3f38eec99341124ca657d739f6acdc6a887b3ffd'
  file: 67coin.sol
  line: 827
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovery is the ecrecover precompile
  for:
  - what
- id: live
  call: '0x3f38eec99341124ca657d739f6acdc6a887b3ffd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x1111111111111111111111111111111111111111'
  - 1000
  - 4102444800
  - 27
  - '0x164a5cfc327671021fcd1a27f69e128a8ee24cba1f3776e35899229191f0bceb'
  - '0x5cffdbd34ae9040bf969a5d8c852d711aff6ef6785017784228ec5e6ecaeae43'
  is: ''
  says: 'a permit signed by a key over its own address executes: the path is live'
  for:
  - what
- id: stub-wrong
  call: '0x3f38eec99341124ca657d739f6acdc6a887b3ffd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x1111111111111111111111111111111111111111'
  - 2000
  - 4102444800
  - 27
  - '0x164a5cfc327671021fcd1a27f69e128a8ee24cba1f3776e35899229191f0bceb'
  - '0x5cffdbd34ae9040bf969a5d8c852d711aff6ef6785017784228ec5e6ecaeae43'
  says: with real code at the owner answering the ERC-1271 magic value, a signature by another key still reverts
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  for:
  - justification
  - what
- id: direct
  call: '0x3f38eec99341124ca657d739f6acdc6a887b3ffd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f38eec9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit recovers with ECDSA only (no ERC-1271 branch:
    a stub is refused) and requires the owner; live as read; a direct approve works.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover (67coin.sol:1431) and requires signer == owner_ (1432); no ERC-1271 in source; live, stub-wrong and direct approve checks all pass."
  claims: "c28e48325ab16482ffbc1615f7c1f8a37a567d11577fcb98be4161095f3dfd1d"
related: []
---

## What happens

67 OFFICIAL COIN lets a holder approve a spender by signing a permit. Permit recovers the signer with ECDSA and compares it to the owner; it never asks the owner through ERC-1271. A holder whose account takes real code loses the signed path; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x3f38eec99341124ca657d739f6acdc6a887b3ffd#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

recover and compare show permit uses ECDSA only; ecrec shows the recovery is the precompile; live shows permit executes for a valid signature; stub-wrong shows no ERC-1271 path; direct shows approve works.

### Checks

- Header facts: this address alone, at block 26,438,999; 40 addresses run this code.
- Ruled out: live and stub-wrong show the signed path runs and has no ERC-1271 branch; direct shows the direct path remains.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
