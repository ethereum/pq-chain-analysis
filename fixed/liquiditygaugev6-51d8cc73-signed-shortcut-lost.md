---
id: liquiditygaugev6-51d8cc73-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses only the signed approval; the direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51d8cc735f933a6cfa3907dffe4b72021d785450'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x51d8cc735f933a6cfa3907dffe4b72021d785450#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving the account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x51d8cc735f933a6cfa3907dffe4b72021d785450'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the permit requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x51d8cc735f933a6cfa3907dffe4b72021d785450'
  file: LiquidityGaugeV6.vy
  line: 514
  has: def approve(
  says: a direct approve function exists
  for:
  - action
- id: supply
  call: '0x51d8cc735f933a6cfa3907dffe4b72021d785450'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0, so no one holds a balance
  for:
  - what
- id: killed
  call: '0x51d8cc735f933a6cfa3907dffe4b72021d785450'
  fn: is_killed()(bool)
  is: 'false'
  says: the killed flag reads false
  for:
  - what
- id: valid
  call: '0x51d8cc735f933a6cfa3907dffe4b72021d785450'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '99999999999'
  - '28'
  - '0x7a9772e74f2c3ae0f4df57954d14c3de56cae835d3d6d89da91272089aba7240'
  - '0x0b728575c7bf158d54f906262a2b17c171a9fb4502ea82f69e6b50872a85b409'
  is: 'true'
  says: a valid signature of a throwaway owner is accepted
  for:
  - what
- id: bad
  call: '0x51d8cc735f933a6cfa3907dffe4b72021d785450'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '6'
  - '99999999999'
  - '28'
  - '0x7a9772e74f2c3ae0f4df57954d14c3de56cae835d3d6d89da91272089aba7240'
  - '0x0b728575c7bf158d54f906262a2b17c171a9fb4502ea82f69e6b50872a85b409'
  reverts: true
  says: the same call with a signature for another value reverts
  for:
  - what
- id: badstub
  call: '0x51d8cc735f933a6cfa3907dffe4b72021d785450'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '6'
  - '99999999999'
  - '28'
  - '0x7a9772e74f2c3ae0f4df57954d14c3de56cae835d3d6d89da91272089aba7240'
  - '0x0b728575c7bf158d54f906262a2b17c171a9fb4502ea82f69e6b50872a85b409'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the identical call reverts although the owner has code that answers the ERC-1271 magic value
  for:
  - what
- id: direct
  call: '0x51d8cc735f933a6cfa3907dffe4b72021d785450'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: a direct approve from an owner with that code succeeds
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
- who: r-0x51d8cc73, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: Permit asserts ecrecover(...) == _owner (LiquidityGaugeV6.vy:573); badstub reverts with ERC-1271 code at the owner, direct approve succeeds; supply 0 and killed false stated."
  claims: "081c060ef0d92bce002b88722a50e0cb4eb5dfbd4622f81042ea9146260197f8"
related: []
---

## What happens

The token's permit accepts an owner's signature only if it recovers to that owner, and asks no ERC-1271 answer from an owner with code. Approve called by the holder itself still works. Total supply is 0 at the block and the killed flag reads false.

## Evidence

- [permit](https://etherscan.io/address/0x51d8cc735f933a6cfa3907dffe4b72021d785450#code) requires the recovered address to equal the owner.

## Reviewer notes

### Mechanism

recover shows the permit's signature check. valid: a throwaway owner's real signature is accepted. bad and badstub: the same call with an invalid signature reverts both without and with ERC-1271-answering code at the owner, so the permit does not ask the owner. direct: approve from an owner with that code succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: badstub reverts with code that answers the magic value at the owner, same as bad without it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
