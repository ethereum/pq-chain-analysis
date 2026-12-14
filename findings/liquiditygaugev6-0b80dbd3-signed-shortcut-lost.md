---
id: liquiditygaugev6-0b80dbd3-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for an owner whose account takes real code; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd#code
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
- id: recover
  source: '0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitfn
  source: '0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed approval function is permit
  for:
  - what
- id: approvefn
  source: '0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd'
  file: LiquidityGaugeV6.vy
  line: 514
  has: def approve(
  says: approve is the direct path
  for:
  - what
- id: valid
  call: '0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcc6d6ad3d9639862b6822d2544052c68610cb5d0'
  - '0x955d72200af935ed599f5d09b04b754cd47b1022'
  - '1000'
  - '4102444800'
  - '27'
  - '0xfaf4928343a7afc7a699dae67b73a16bc30c30fcc04aaaf4005b02f894b4b0d5'
  - '0x2c4f9c6cceff896334494b0e8c9f5e671e9fb91c0308cc7d5872d25bb2cc15b8'
  is: 'true'
  says: permit passes for a valid signature by an account without code
  for:
  - notes
- id: wrong
  call: '0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcc6d6ad3d9639862b6822d2544052c68610cb5d0'
  - '0x955d72200af935ed599f5d09b04b754cd47b1022'
  - '1000'
  - '4102444800'
  - '27'
  - '0x8a4054933ce57a93f940a7e8377a8dfa14674b0544a52d4987fe3f6611d25f98'
  - '0x07941bd58d9a8856b24684ec30f200367b7536d7959c4c4ac50a80fefdf6cf84'
  reverts: true
  says: permit refuses a signature by another key
  for:
  - what
- id: wrongstub
  call: '0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xcc6d6ad3d9639862b6822d2544052c68610cb5d0'
  - '0x955d72200af935ed599f5d09b04b754cd47b1022'
  - '1000'
  - '4102444800'
  - '27'
  - '0x8a4054933ce57a93f940a7e8377a8dfa14674b0544a52d4987fe3f6611d25f98'
  - '0x07941bd58d9a8856b24684ec30f200367b7536d7959c4c4ac50a80fefdf6cf84'
  reverts: true
  override:
    '0xcc6d6ad3d9639862b6822d2544052c68610cb5d0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same refused call still reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x955d72200af935ed599f5d09b04b754cd47b1022'
  - '1000'
  from: '0xcc6d6ad3d9639862b6822d2544052c68610cb5d0'
  is: 'true'
  says: the holder's own approve call succeeds
  for:
  - justification
  - what
- id: supply
  call: '0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no tokens exist yet
  for:
  - what
- id: name
  call: '0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd'
  fn: name()(string)
  args: []
  is: Curve.fi YUSDfrxUSD Gauge Deposit
  says: the token's name
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0b80dbd3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the gauge''s permit accepts only an ecrecover result equal to the owner,
    approve works; dormant (total supply 0); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == owner (LiquidityGaugeV6.vy:573); wrongstub shows no ERC-1271 branch, direct shows approve works; supply 0 and name read."
  claims: "a8e402814e40b16f7c476a46e49d1601618095ef9ec34861d146114acbd2e378"
related: []
---

## What happens

A holder approves a spender by permit signature or by calling approve. Permit accepts only an ecrecover result equal to the owner; ERC-1271 is not asked. Holders whose accounts take real code lose permit but keep approve. No tokens exist yet: total supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0x0b80dbd34b862ea1121fe1a5a26738eddfcb62cd#code) requires ecrecover to return the owner and has no ERC-1271 branch.

## Reviewer notes

### Mechanism

recover shows permit compares the ecrecover result with the owner. wrong and wrongstub show the same bad signature reverts with and without ERC-1271-answering code at the owner; valid shows a good signature passes; direct shows approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: wrongstub: ERC-1271 is not asked for the owner, so EIP-8151 changes the outcome for owners with real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
