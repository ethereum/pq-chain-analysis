---
id: liquiditygaugev6-0a9f94b8-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signature route is lost; the holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a9f94b8ed9b52e508a49bc7e7b0dd3fed3967f2'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x0a9f94b8ed9b52e508a49bc7e7b0dd3fed3967f2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: perm
  source: '0x0a9f94b8ed9b52e508a49bc7e7b0dd3fed3967f2'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  call: '0x0a9f94b8ed9b52e508a49bc7e7b0dd3fed3967f2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: an owner with ERC-1271-answering code can still approve directly
  for:
  - justification
  - what
- id: supply
  call: '0x0a9f94b8ed9b52e508a49bc7e7b0dd3fed3967f2'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: good
  call: '0x0a9f94b8ed9b52e508a49bc7e7b0dd3fed3967f2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '28'
  - '0x57e1c298b32097fc2c9edcec43e32bdbaf4a3315ebed57f59285524419a30e63'
  - '0x09e8f29117b0bf12f0108480c543181c61d6dc471911d48ce4fb285893153777'
  is: 'true'
  says: permit accepts a valid ECDSA signature from a throwaway key
  for:
  - what
- id: plainbad
  call: '0x0a9f94b8ed9b52e508a49bc7e7b0dd3fed3967f2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '28'
  - '0x57e1c298b32097fc2c9edcec43e32bdbaf4a3315ebed57f59285524419a30e63'
  - '0x09e8f29117b0bf12f0108480c543181c61d6dc471911d48ce4fb285893153777'
  reverts: true
  says: permit for an owner the signature does not recover to reverts
  for:
  - what
- id: stubbad
  call: '0x0a9f94b8ed9b52e508a49bc7e7b0dd3fed3967f2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '99999999999'
  - '28'
  - '0x57e1c298b32097fc2c9edcec43e32bdbaf4a3315ebed57f59285524419a30e63'
  - '0x09e8f29117b0bf12f0108480c543181c61d6dc471911d48ce4fb285893153777'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call reverts with ERC-1271-answering code at the owner
  for:
  - justification
  - what
- id: stubans
  call: '0x3333333333333333333333333333333333333333'
  data: '0x1626ba7e0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub returns the ERC-1271 magic value
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0a9f94b8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ecrecover result equal to the owner
    and never asks the owner''s code, approve works; dormant (total supply 0); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,_v,_r,_s)==_owner (LiquidityGaugeV6.vy:573); stubbad vs plainbad differ only by owner code; appr and good show direct approve and valid permit work"
  claims: "68111ddbb6cfa9e69e7af5ffe900bc69b2bd9e03268962799bd44d1334b7bb94"
related: []
---

## What happens

Permit accepts a signature only when ECDSA recovery returns the owner; it never asks the owner's code. A holder whose account takes real code loses signed approval; a direct approve still works. Total supply is 0, so nobody holds yet; permit runs for a valid signature.

## Evidence

- [permit](https://etherscan.io/address/0x0a9f94b8ed9b52e508a49bc7e7b0dd3fed3967f2#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

perm: the signed approval is accepted only if ecrecover equals the owner. stubbad vs plainbad: the same call with an owner whose code answers the magic value reverts as without it. appr: the direct approval works for that owner. supply and good: no balance yet; a valid signature is accepted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for owners with code: stubbad reverts although the stub at the owner returns the magic value (stubans).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
