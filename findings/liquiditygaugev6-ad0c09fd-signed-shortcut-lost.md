---
id: liquiditygaugev6-ad0c09fd-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account moves to real code loses permit; approve from that holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly instead of permit before moving an account to real code.
evidence_level: source
checks:
- id: rec
  source: '0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: nosel
  bytecode: '0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear in the runtime code
  for:
  - what
- id: valid
  call: '0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 4102444800
  - 28
  - '0x70e036c49953aa0d3893f738630009bd757e92f598ca6f59599a296975371997'
  - '0x5039f1cbbee49bae2d50b506b84bbdea3379838aa36ee5e5828e1c06a57fabeb'
  is: true
  says: a valid signature of a throwaway key is accepted
  for:
  - what
- id: stub
  call: '0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 4102444800
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: a bad signature is refused for an owner whose code answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: nostub
  call: '0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 4102444800
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same bad signature is refused with no code at the owner
  for:
  - notes
- id: direct
  call: '0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve called by an account holding that code returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: killed
  call: '0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb'
  fn: is_killed()(bool)
  is: false
  says: the killed flag reads false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xad0c09fd, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); no 1271 selector, stub with magic-value code still reverts, approve from that account returns true."
  claims: "6a5fde02a3b781de9541b872c4812546a9f75b987fba9e73f200da9170867873"
related: []
---

## What happens

The token's permit accepts a signature only when ecrecover returns the owner; it never asks the owner's account. A holder whose account takes real code loses permit, while approve from the holder still works. Total supply is 0 and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0xad0c09fd5080c1458d2eaa0e44787738eda2ccbb#code) requires ecrecover of the signature to equal the owner.

## Reviewer notes

### Mechanism

rec: permit compares the ecrecover result with the owner. nosel: the runtime has no ERC-1271 selector. stub: with an owner that answers the magic value, a bad signature still reverts, as it does without the stub. valid: a valid signature is accepted. direct: approve from the holder returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: nosel shows the selector absent, and stub shows an owner that answers the magic value is not accepted for a bad signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
