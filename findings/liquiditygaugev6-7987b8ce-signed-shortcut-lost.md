---
id: liquiditygaugev6-7987b8ce-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; a holder can still approve directly, and total supply is 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7987b8cea5b61642f94259318fa59c5f0cafe221'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x7987b8cea5b61642f94259318fa59c5f0cafe221#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve directly instead of signing a permit before their accounts take real code.
evidence_level: source
checks:
- id: supply
  call: '0x7987b8cea5b61642f94259318fa59c5f0cafe221'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - justification
  - what
- id: killed
  call: '0x7987b8cea5b61642f94259318fa59c5f0cafe221'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: permit-src
  source: '0x7987b8cea5b61642f94259318fa59c5f0cafe221'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: the signed function is permit
  for:
  - what
- id: recover-src
  source: '0x7987b8cea5b61642f94259318fa59c5f0cafe221'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the recovered address is compared with the owner
  for:
  - evidence-1
- id: approve-src
  source: '0x7987b8cea5b61642f94259318fa59c5f0cafe221'
  file: LiquidityGaugeV6.vy
  line: 514
  has: def approve(
  says: the direct call is approve
  for:
  - action
- id: sig-live
  call: '0x7987b8cea5b61642f94259318fa59c5f0cafe221'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x6F8CC5349925913e2080778b7e1146c87886d80F'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '18446744073709551615'
  - '28'
  - '0xaa7c0d895020397c80c08f3e3cd5bcedaa03124cd74a54162db22ff343ed878b'
  - '0x1bc033d0e414271c81566645e75faa74180187af27e5568bff1b23310e048fd3'
  is: 'true'
  says: a valid signature of its owner is accepted
  for:
  - what
- id: no-stub
  call: '0x7987b8cea5b61642f94259318fa59c5f0cafe221'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '18446744073709551615'
  - '28'
  - '0xaa7c0d895020397c80c08f3e3cd5bcedaa03124cd74a54162db22ff343ed878b'
  - '0x1bc033d0e414271c81566645e75faa74180187af27e5568bff1b23310e048fd3'
  reverts: true
  says: with this owner (no code) and a signature that is not its own, permit reverts
  for:
  - evidence-1
  - what
- id: stub-owner
  call: '0x7987b8cea5b61642f94259318fa59c5f0cafe221'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '18446744073709551615'
  - '28'
  - '0xaa7c0d895020397c80c08f3e3cd5bcedaa03124cd74a54162db22ff343ed878b'
  - '0x1bc033d0e414271c81566645e75faa74180187af27e5568bff1b23310e048fd3'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: 'same call with ERC-1271-answering code at the owner: still reverts, the owner is not asked'
  for:
  - evidence-1
  - what
- id: approve-direct
  call: '0x7987b8cea5b61642f94259318fa59c5f0cafe221'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: a holder whose account has code can approve directly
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
- who: r-0x7987b8ce, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); a magic-value stub owner still reverts, while sig-live passes and approve works from a code account."
  claims: "7d1dd3fff3e16584a24ca88de459f7b84d35d1c294215368dfceb102232482e1"
related: []
---

## What happens

Total supply is 0 and the killed flag reads false. permit accepts a valid signature of the owner and does not ask an owner with real code through ERC-1271; approve still works from any holder.

## Evidence

- [permit](https://etherscan.io/address/0x7987b8cea5b61642f94259318fa59c5f0cafe221#code) compares the recovered signer with the owner and has no ERC-1271 branch.

## Reviewer notes

### Mechanism

recover-src shows the recovered address is compared with the owner. sig-live shows a valid owner signature is accepted. no-stub and stub-owner are the same call with a bad signature, with and without ERC-1271-answering code at the owner: both revert. approve-direct shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for owners with code: no-stub and stub-owner both revert, so the signed path never asks the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
