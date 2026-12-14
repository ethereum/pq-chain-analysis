---
id: liquiditygaugev6-4b968684-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit works only for owners whose recovered key matches; the holder's direct approve stays open.
  No balances exist yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b968684529840aea8172c1dd390d32d114e8b92'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x4b968684529840aea8172c1dd390d32d114e8b92#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by a direct approve call, not by permit, before moving the account to real code.
evidence_level: source
checks:
- id: permit-ec
  source: '0x4b968684529840aea8172c1dd390d32d114e8b92'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x4b968684529840aea8172c1dd390d32d114e8b92'
  file: LiquidityGaugeV6.vy
  lines:
  - 527
  - 530
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the allowance for the caller with no signature
  for:
  - action
  - justification
  - what
- id: permit-plain
  call: '0x4b968684529840aea8172c1dd390d32d114e8b92'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x6666666666666666666666666666666666666666'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a permit with a bad signature for an owner with no code reverts
  for:
  - notes
- id: permit-stub
  call: '0x4b968684529840aea8172c1dd390d32d114e8b92'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x6666666666666666666666666666666666666666'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same permit reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve-call
  call: '0x4b968684529840aea8172c1dd390d32d114e8b92'
  fn: approve(address,uint256)(bool)
  args:
  - '0x6666666666666666666666666666666666666666'
  - '5'
  from: '0x7777777777777777777777777777777777777777'
  is: 'true'
  says: a direct approve from any account returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x4b968684529840aea8172c1dd390d32d114e8b92'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - justification
  - what
- id: killed
  call: '0x4b968684529840aea8172c1dd390d32d114e8b92'
  fn: is_killed()(bool)
  is: 'false'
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
- who: r-0x4b968684, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); permit-stub reverts with ERC-1271 owner code; approve (527-530) acts for msg.sender; supply 0, killed false read."
  claims: "028f7771b8a80119107f6feef8696c85624af33c1e5a72cf761496e791e4c1b9"
related: []
---

## What happens

The permit function accepts an approval only if ecrecover returns the owner, and it never asks the owner's own code. A holder whose account takes real code loses permit; approve by a direct call still works. Total supply is 0 and no one holds a balance at the block; the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x4b968684529840aea8172c1dd390d32d114e8b92#code) compares the ecrecover result with the owner and has no other signature check.

## Reviewer notes

### Mechanism

permit-ec shows the signature check is ecrecover compared with the owner. permit-stub shows an owner address given code that answers the ERC-1271 magic value is not asked: a bad signature still reverts. approve-src and approve-call show the direct approve acts for the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: permit-stub reverts with owner code that answers the magic value, same as without it (permit-plain).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
