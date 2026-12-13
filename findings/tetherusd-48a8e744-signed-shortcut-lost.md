---
id: tetherusd-48a8e744-signed-shortcut-lost
format: 2
title: TetherUSD permit stops for owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48a8e744640f241a72607c5aa482119d91194d8e'
  name: TetherUSD
  code: verified
  code_url: https://etherscan.io/address/0x48a8e744640f241a72607c5aa482119d91194d8e#code
  copies: 3
  family: ad5e1512fb09330d97c4202ae38529b1
  upgradeable: 'no'
  admin: '0x9a366d76a27aabfe17017db7276b9ab933923750'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of signing a permit before moving an account to real code.
evidence_level: source
checks:
- id: name
  source: '0x48a8e744640f241a72607c5aa482119d91194d8e'
  file: TetherUSD.sol
  line: 9
  has: contract TetherUSD is ERC20, ERC20Permit, Ownable {
  says: the contract is named TetherUSD and inherits the permit
  for:
  - what
- id: recov
  source: '0x48a8e744640f241a72607c5aa482119d91194d8e'
  file: ERC20Permit.sol
  lines:
  - 59
  - 60
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) {
  says: permit recovers the signer with ECDSA and compares it with the owner, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: live
  call: '0x48a8e744640f241a72607c5aa482119d91194d8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0ACA525A76CEcdd253438f3f2323699bFC784e94'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '18446744073709551615'
  - 28
  - '0xa62f407812104d835efe442cb545e78af0c56ff62b0b996abb6a87c538e1e4a4'
  - '0x48dc669386ce16ebff6294408e179714e6ce2f4f1f06fe8706594bcdb32e16da'
  is: ''
  says: permit accepts a valid signature of a throwaway key whose account has no code
  for:
  - what
- id: wrong
  call: '0x48a8e744640f241a72607c5aa482119d91194d8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0ACA525A76CEcdd253438f3f2323699bFC784e94'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '18446744073709551615'
  - 27
  - '0x81d591a481e5df24663bf9ddc3281f945afeebe8ad0ae5e10b295cd958b1f489'
  - '0x0018aad3b3643d29322b3b504e8c257011f3ef267dde7b4177430a3b1de00836'
  reverts_with: '0x4b800e46'
  says: the same permit signed by another key reverts as an invalid signer
  for:
  - evidence-1
  - what
- id: nostub
  call: '0x48a8e744640f241a72607c5aa482119d91194d8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000005151'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '18446744073709551615'
  - 27
  - '0xaff660931c120b5f1181ee60f77b9cda84d4ebf9cf71532c55745bcca42d1527'
  - '0x227c6758d3f6967b29f2cd5859654b4e66b316f0a39fe4ba1dc628372f70b6da'
  reverts_with: '0x4b800e46'
  says: a permit for an owner address with no code, signed by a key that is not that owner, reverts as an invalid
    signer
  for:
  - notes
- id: stub
  call: '0x48a8e744640f241a72607c5aa482119d91194d8e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000005151'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '18446744073709551615'
  - 27
  - '0xaff660931c120b5f1181ee60f77b9cda84d4ebf9cf71532c55745bcca42d1527'
  - '0x227c6758d3f6967b29f2cd5859654b4e66b316f0a39fe4ba1dc628372f70b6da'
  override:
    '0x0000000000000000000000000000000000005151':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: the identical permit still reverts when the owner address holds code that answers ERC-1271 with its magic
    value
  for:
  - what
- id: direct
  call: '0x48a8e744640f241a72607c5aa482119d91194d8e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x0ACA525A76CEcdd253438f3f2323699bFC784e94'
  is: true
  says: the holder's own approve succeeds
  for:
  - action
  - justification
  - what
- id: directcode
  call: '0x48a8e744640f241a72607c5aa482119d91194d8e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x0ACA525A76CEcdd253438f3f2323699bFC784e94'
  override:
    '0x0aca525a76cecdd253438f3f2323699bfc784e94':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: true
  says: the holder's own approve still succeeds when its account holds code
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
- who: r-0x48a8e744, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ECDSA only, approve works; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA and requires signer == owner (ERC20Permit.sol:59-60); live accepts a valid signature, stub equals nostub, approve works with and without code"
  claims: "08d5657429d7d97f394d90d32d41c11d4225531c3bc65cc3df00d959f67fc714"
related: []
---

## What happens

TetherUSD's permit recovers the signer with ECDSA only and compares it with the owner; it never asks ERC-1271. It accepts a valid signature, and the holder's own approve works. An owner whose account takes real code can no longer use permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x48a8e744640f241a72607c5aa482119d91194d8e#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

recov: permit recovers with ECDSA and compares with the owner. stub against nostub: giving the owner address code that answers ERC-1271 changes nothing. live and wrong: permit executes for the owner's own signature only. direct and directcode: approve does not depend on the owner's code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 path for owners with code: stub reverts like nostub, and recov shows none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
