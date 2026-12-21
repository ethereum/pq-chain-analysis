---
id: liquiditygaugev6-6c2fcf12-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves its account to real code loses permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c2fcf12a67e6591436ff8693d227ccb49392283'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x6c2fcf12a67e6591436ff8693d227ccb49392283#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving an account to real code, and stop relying on permit
  for it.
evidence_level: source
checks:
- id: supply
  call: '0x6c2fcf12a67e6591436ff8693d227ccb49392283'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply is 0, so no one holds a balance
  for:
  - what
- id: killed
  call: '0x6c2fcf12a67e6591436ff8693d227ccb49392283'
  fn: is_killed()(bool)
  args: []
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: recover
  source: '0x6c2fcf12a67e6591436ff8693d227ccb49392283'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x6c2fcf12a67e6591436ff8693d227ccb49392283'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
- id: live
  call: '0x6c2fcf12a67e6591436ff8693d227ccb49392283'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - '27'
  - '0x842a976534a13af98bb5d3c9492b40330698e6e351ac1d462410098bcbc83c9a'
  - '0x4353953fa91b6254cbc756f88663f7c7912486d35f0689ef123ff41beb1b30a0'
  is: 'true'
  says: permit succeeds for a valid signature of the owner (an account with no code)
  for:
  - what
- id: bad
  call: '0x6c2fcf12a67e6591436ff8693d227ccb49392283'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - '27'
  - '0x0c157c6b74cd08e83a08aa2b0d94d09597cd56ff1ec59de3aae3ceece90e689f'
  - '0x0f229992d6891679d7341e3a38da3ca562e9714d14add710d5fc6d0825e200ee'
  reverts: true
  says: the same permit with another key's signature reverts
  for:
  - what
- id: stub
  call: '0x6c2fcf12a67e6591436ff8693d227ccb49392283'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - '27'
  - '0x0c157c6b74cd08e83a08aa2b0d94d09597cd56ff1ec59de3aae3ceece90e689f'
  - '0x0f229992d6891679d7341e3a38da3ca562e9714d14add710d5fc6d0825e200ee'
  reverts: true
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with the owner given code that answers the ERC-1271 magic value, the other key's signature still reverts
  for:
  - justification
  - what
- id: approve
  call: '0x6c2fcf12a67e6591436ff8693d227ccb49392283'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same owner, with that code, can still approve directly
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
- who: r-0x6c2fcf12, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's only signature check is ecrecover == owner (LiquidityGaugeV6.vy:573); stub shows an ERC-1271 owner still reverts, approve works with code, live path read (supply 0, not killed, valid permit ok)"
  claims: "45519c44b7b2a5b8cc3e1b7ac47c232b429dee43cea97e24e2f205b3b8c2b49b"
related: []
---

## What happens

Total supply is 0 and no one holds a balance; the killed flag reads false, and a valid permit signature is accepted. Permit accepts a signature only if it recovers to the owner; it does not ask an owner with code. A holder whose account takes real code loses permit but can still approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x6c2fcf12a67e6591436ff8693d227ccb49392283#code) accepts a signature only when ecrecover returns the owner.

## Reviewer notes

### Mechanism

recover shows the only signature check in permit. live accepts a valid signature; bad and stub show the same wrong signature reverts with and without code at the owner. approve shows the direct path with code at the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a ERC-1271 branch: stub shows an owner with code answering the magic value is not accepted for another key's signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
