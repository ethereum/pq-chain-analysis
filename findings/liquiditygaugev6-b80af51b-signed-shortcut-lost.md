---
id: liquiditygaugev6-b80af51b-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed permit stops for an account with real code; its direct approve call still works, so this is
  a notice.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xb80af51b6a6ff9253cffa30240f2fc7cc839a436#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call from the account before moving it to real code.
evidence_level: source
checks:
- id: ecrec
  source: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit requires the deadline not to have passed
  for:
  - evidence-1
- id: nonce-src
  source: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  file: LiquidityGaugeV6.vy
  line: 576
  has: self.nonces[_owner] = unsafe_add(nonce, 1)
  says: a successful permit increments the owner's nonce
  for:
  - notes
- id: nonce0
  call: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  fn: nonces(address)(uint256)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: '0'
  says: the test owner's nonce reads 0
  for:
  - notes
- id: supply
  call: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: good
  call: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 4102444800
  - 27
  - '0x2909f885bb185734634b079fe2332c5ad9e62a894f6a59905447377a32c9efa6'
  - '0x6bc94eb7d5520db952dfe7b2e3d0c72f4d185e556bd4b033bf8f9a4464e599a6'
  says: 'a valid signature by the owner''s key is accepted: permit returns true'
  is: 'true'
  for:
  - what
- id: bad
  call: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 4102444800
  - 28
  - '0xd4fcf8f48dbd2be1e092eb5f6987bdccc9dc1c1b0083b7bb455377fc9ee6615f'
  - '0x691d6a81e5b29d69dc2079700066b02131b8bac8005d619865d55d64f59d8a1c'
  says: a signature by another key is refused, with the owner address holding no code
  reverts: true
  for:
  - evidence-2
  - what
- id: bad-stub
  call: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 4102444800
  - 28
  - '0xd4fcf8f48dbd2be1e092eb5f6987bdccc9dc1c1b0083b7bb455377fc9ee6615f'
  - '0x691d6a81e5b29d69dc2079700066b02131b8bac8005d619865d55d64f59d8a1c'
  says: the same signature by another key is still refused when the owner address holds code that answers the ERC-1271
    magic value
  reverts: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - evidence-2
  - justification
  - what
- id: approve
  call: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: the owner's direct approve call returns true
  for:
  - action
  - what
- id: approve-stub
  call: '0xb80af51b6a6ff9253cffa30240f2fc7cc839a436'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the owner's direct approve call returns true when the owner address holds code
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
- who: r-0xb80af51b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover==owner at LiquidityGaugeV6.vy:573; bad-stub reverts like bad (no ERC-1271); approve works with owner code; good permit accepted, so path is live"
  claims: "b429c928638245b7a7716757265304972c8a01d5d75bdf1748bc6c345bc0802d"
related: []
---

## What happens

Permit accepts a signature only when ecrecover returns the owner; it never asks an owner address that holds code. A holder whose account takes real code loses permit, but its own approve call still works. Total supply reads 0, and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0xb80af51b6a6ff9253cffa30240f2fc7cc839a436#code) requires ecrecover to equal the owner and the deadline not to have passed.
- [permit](https://etherscan.io/address/0xb80af51b6a6ff9253cffa30240f2fc7cc839a436#code) refuses a bad signature even when the owner address holds code that answers ERC-1271.

## Reviewer notes

### Mechanism

ecrec: permit takes the owner only if ecrecover returns it. good: a valid signature passes. bad and bad-stub: a bad signature reverts the same with and without owner code that answers the magic value, so no ERC-1271 path. approve and approve-stub: the direct call works either way. deadline, nonce-src, nonce0: the other guards read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch: bad-stub reverts like bad, with owner code answering the magic value.
- Ruled out: Closed path: good is accepted at the block, past the deadline and nonce guards read in deadline and nonce-src.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
