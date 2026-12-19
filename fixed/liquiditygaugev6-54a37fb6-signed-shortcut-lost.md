---
id: liquiditygaugev6-54a37fb6-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost for such a holder; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54a37fb633fbd07b9dc718553eefcea8e3392207'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x54a37fb633fbd07b9dc718553eefcea8e3392207#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code; an EIP-7702 delegation
  is not affected by this.
evidence_level: source
checks:
- id: ecr
  source: '0x54a37fb633fbd07b9dc718553eefcea8e3392207'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when the recovered address equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x54a37fb633fbd07b9dc718553eefcea8e3392207'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 531
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
- id: supply
  call: '0x54a37fb633fbd07b9dc718553eefcea8e3392207'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x54a37fb633fbd07b9dc718553eefcea8e3392207'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: live
  call: '0x54a37fb633fbd07b9dc718553eefcea8e3392207'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  - '99999999999'
  - '27'
  - '0x785f242e691a824f0adae1242a601f677c3ee9b69cdd6665972a0ac63fd516d5'
  - '0x12acfd5ae87a716a90454760e8ff484078841f8854ba486f56721c2012a489eb'
  is: 'true'
  says: a valid signature by the owner's key is accepted
  for:
  - what
- id: approve-call
  call: '0x54a37fb633fbd07b9dc718553eefcea8e3392207'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 'true'
  says: the holder's direct approve succeeds
  for:
  - action
  - justification
  - what
- id: plain-bad
  call: '0x54a37fb633fbd07b9dc718553eefcea8e3392207'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: an invalid signature reverts
  for:
  - notes
- id: stub-bad
  call: '0x54a37fb633fbd07b9dc718553eefcea8e3392207'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same invalid signature still reverts when the owner has code that answers the magic value
  for:
  - justification
  - what
- id: stub-ok
  call: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub code answers the ERC-1271 magic value
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x54a37fb6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag false; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); stub-bad reverts like plain-bad with ERC-1271 code at the owner; supply 0, killed false, live permit accepted, approve works."
  claims: "3f9410ce088af32eb9eac221eb473b6bb8c22a5e8150f2a606b0c7c63380adc0"
related: []
---

## What happens

The gauge's permit approves a spender when the signature recovers to the owner, and it never asks the owner's account. Total supply is 0, the killed flag reads false, and a valid signature is accepted. A holder whose account takes real code loses permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x54a37fb633fbd07b9dc718553eefcea8e3392207#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

ecr: the permit recovery is compared with the owner argument. stub-bad: with code that answers the ERC-1271 magic value at the owner, an invalid signature still reverts, as it does without that code (plain-bad). live: a valid signature is accepted. approve-src and approve-call: approve sets the allowance for the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stub-bad and plain-bad give the same revert with and without answering code at the owner (stub-ok shows the stub answers the magic value).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
