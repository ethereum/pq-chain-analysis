---
id: liquiditygaugev6-91d0f702-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A permit signature stops working for such a holder, while a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving the holder's account
  to real code.
evidence_level: source
checks:
- id: def
  source: '0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the contract has a permit function
  for:
  - what
- id: ec
  source: '0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit asserts that ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: okplain
  call: '0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xcd18a7b1e84a9a63380cd411d0e230f806192185159a00a3cab73b6dc9b4b7f9'
  - '0x5619703c1029d95179c60c7c19d565faa96cab39106dea915182a0efede66ad0'
  is: true
  says: a valid permit signature of a throwaway key is accepted
  for:
  - evidence-1
- id: okstub
  call: '0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xcd18a7b1e84a9a63380cd411d0e230f806192185159a00a3cab73b6dc9b4b7f9'
  - '0x5619703c1029d95179c60c7c19d565faa96cab39106dea915182a0efede66ad0'
  is: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with ERC-1271-answering code at the owner is accepted
  for:
  - notes
- id: junkplain
  call: '0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xcd18a7b1e84a9a63380cd411d0e230f806192185159a00a3cab73b6dc9b4b7f9'
  - '0xcd18a7b1e84a9a63380cd411d0e230f806192185159a00a3cab73b6dc9b4b7f9'
  reverts: true
  says: a bad signature reverts
  for:
  - what
- id: junkstub
  call: '0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - 5
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0xcd18a7b1e84a9a63380cd411d0e230f806192185159a00a3cab73b6dc9b4b7f9'
  - '0xcd18a7b1e84a9a63380cd411d0e230f806192185159a00a3cab73b6dc9b4b7f9'
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a bad signature still reverts with ERC-1271-answering code at the owner
  for:
  - justification
  - what
- id: stubans
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00'
  is: '0x1626ba7e'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code answers the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 5
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a direct approve from an owner address that holds code returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30'
  fn: is_killed()(bool)
  is: true
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x91d0f702, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); junkstub reverts with ERC-1271 stub code, okplain passes, approve from code owner passes; supply 0 and killed true read."
  claims: "30d1afd462f972bbb0300d50fc21921ee96913ab80f7df0bd8f7981b6e63b10c"
related: []
---

## What happens

permit needs ecrecover to return the owner. Owner code that answers the ERC-1271 magic value does not rescue a bad signature. Holders whose accounts take real code lose permit; a direct approve still works. Total supply reads 0 and the killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0x91d0f7022edb620429b4f63d482fcfbb2cbe7f30#code) requires ecrecover to equal the owner, and a valid signature is accepted.

## Reviewer notes

### Mechanism

ec: permit asserts that ecrecover of the EIP-2612 digest equals the owner. okplain: a valid signature of a throwaway key passes. okstub and junkstub: the same calls with owner code that answers the magic value (stubans); the valid one passes and the bad one reverts as junkplain does, so owner code is not asked. approve: a direct approve from that owner passes.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for owners with code: junkstub reverts like junkplain.
- Ruled out: a closed path: okplain shows permit runs for a valid signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
