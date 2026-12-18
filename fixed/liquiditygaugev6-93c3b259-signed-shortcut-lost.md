---
id: liquiditygaugev6-93c3b259-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93c3b25926a0db22de1df19d9ba03456d8e264d1'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x93c3b25926a0db22de1df19d9ba03456d8e264d1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with approve, not a signed permit, before moving the account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x93c3b25926a0db22de1df19d9ba03456d8e264d1'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0, so no one holds a balance
  for:
  - what
- id: killed
  call: '0x93c3b25926a0db22de1df19d9ba03456d8e264d1'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: rec
  source: '0x93c3b25926a0db22de1df19d9ba03456d8e264d1'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit compares the ecrecover result with the owner and has no other signature check
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x93c3b25926a0db22de1df19d9ba03456d8e264d1'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve is a direct call that needs no signature
  for:
  - action
- id: permit-ok
  call: '0x93c3b25926a0db22de1df19d9ba03456d8e264d1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4102444800'
  - '27'
  - '0x7dd3131164dbd3037a865ff08c4e25f7c6563a61a161d07f5b475bf1ddc3be76'
  - '0x7c0ebd711541ec3ffae4a1936fbc0e102be3dabfaaf8a6b3fc840bab3c3e8129'
  is: 'true'
  says: permit accepts a valid signature of its owner
  for:
  - what
- id: permit-stub-bad
  call: '0x93c3b25926a0db22de1df19d9ba03456d8e264d1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  - '4102444800'
  - '27'
  - '0x7dd3131164dbd3037a865ff08c4e25f7c6563a61a161d07f5b475bf1ddc3be76'
  - '0x7c0ebd711541ec3ffae4a1936fbc0e102be3dabfaaf8a6b3fc840bab3c3e8129'
  reverts: true
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with code that answers the ERC-1271 magic value at the owner, a signature that is not its own still reverts
  for:
  - what
- id: approve-ok
  call: '0x93c3b25926a0db22de1df19d9ba03456d8e264d1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1000'
  is: 'true'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve works from an account that holds code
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
- who: r-0x93c3b259, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit (LiquidityGaugeV6.vy:573) is a bare ecrecover==owner with no 1271 branch; stub-owner differential reverts, approve works from code; supply 0, killed false read."
  claims: "954d6166b4aebdd48a5d7cc310c78ce9a470c2caf5ba99bdb81c3089d801aa91"
related: []
---

## What happens

Total supply is 0 and the killed flag reads false. Permit accepts a valid signature and recovers it with ecrecover alone, never asking an owner that holds code. An owner whose account takes real code loses permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x93c3b25926a0db22de1df19d9ba03456d8e264d1#code) compares ecrecover's result with the owner.

## Reviewer notes

### Mechanism

rec: permit's signature check is a bare ecrecover compared with the owner. permit-ok: a valid signature passes. permit-stub-bad: with code answering the ERC-1271 magic value at the owner, a signature that is not the owner's still reverts, so no ERC-1271 branch is asked. approve-ok: approve works from an owner that holds code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: permit-stub-bad shows a signer that holds code is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
