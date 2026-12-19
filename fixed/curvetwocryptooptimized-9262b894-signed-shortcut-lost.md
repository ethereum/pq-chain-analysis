---
id: curvetwocryptooptimized-9262b894-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A permit from a holder whose account takes real code stops working; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9262b894e9105a3f17de2dd078b79511f8f893ed'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x9262b894e9105a3f17de2dd078b79511f8f893ed#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by a direct call instead of a permit signature before moving the account to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x9262b894e9105a3f17de2dd078b79511f8f893ed'
  file: CurveTwocryptoOptimized.vy
  line: 1406
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if the recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: live
  call: '0x9262b894e9105a3f17de2dd078b79511f8f893ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1099511627776
  - 27
  - '0x4a588fb547cae9798dc3427b98ecd91ef4cfbc2d7b73cbb74267fe3c7a297124'
  - '0x65bfa929843186eead5eeafc4bdb28d615fa8339c1a6c7dad8e0e01dbe046d5b'
  is: true
  says: a valid signature from an owner without code is accepted
  for:
  - notes
- id: livecode
  call: '0x9262b894e9105a3f17de2dd078b79511f8f893ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1099511627776
  - 27
  - '0x4a588fb547cae9798dc3427b98ecd91ef4cfbc2d7b73cbb74267fe3c7a297124'
  - '0x65bfa929843186eead5eeafc4bdb28d615fa8339c1a6c7dad8e0e01dbe046d5b'
  is: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same valid signature is accepted when the owner's address holds code that answers the ERC-1271 magic
    value
  for:
  - notes
- id: no1271
  call: '0x9262b894e9105a3f17de2dd078b79511f8f893ed'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1099511627776
  - 27
  - '0x4a588fb547cae9798dc3427b98ecd91ef4cfbc2d7b73cbb74267fe3c7a297124'
  - '0x65bfa929843186eead5eeafc4bdb28d615fa8339c1a6c7dad8e0e01dbe046d5b'
  reverts: true
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a bad signature for an owner address holding code that answers the magic value is refused
  for:
  - justification
  - what
- id: direct
  call: '0x9262b894e9105a3f17de2dd078b79511f8f893ed'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x00000000000000000000000000000000000000a1'
  is: true
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an address holding code can approve by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x9262b894e9105a3f17de2dd078b79511f8f893ed'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9262b894, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == _owner (CurveTwocryptoOptimized.vy:1406); no ERC-1271 in source, no1271 reverts; direct approve works; live check passes; totalSupply 0."
  claims: "b07fcfae5023748a195a500be9dbc6469aec980f5622439c08bc19af926407b3"
related: []
---

## What happens

The permit function accepts a signature only when ECDSA recovery returns the owner, and it never asks ERC-1271. A holder whose account takes real code can still approve by a direct call. Total supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0x9262b894e9105a3f17de2dd078b79511f8f893ed#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

ecrecover: permit compares the recovered address with the owner. live: a valid signature passes for an owner without code and for an owner whose address holds code. no1271: a bad signature for an owner address that holds code and answers the magic value is refused. direct: approve from that address works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no1271 shows an owner address holding code that answers the magic value is still refused on a bad signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
