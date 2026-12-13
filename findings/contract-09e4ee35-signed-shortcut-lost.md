---
id: contract-09e4ee35-signed-shortcut-lost
format: 2
title: Shroud permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost for such a holder; approve still works from that account.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09e4ee3510a9ac9fc841c60b65e80741e55d2125'
  code: bytecode
  code_url: https://etherscan.io/address/0x09e4ee3510a9ac9fc841c60b65e80741e55d2125#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x09e4ee3510a9ac9fc841c60b65e80741e55d2125'
  fn: name()(string)
  is: Shroud
  says: the token's name
  for:
  - notes
- id: supply
  call: '0x09e4ee3510a9ac9fc841c60b65e80741e55d2125'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: supply is nonzero
  for:
  - notes
- id: permit-ok
  call: '0x09e4ee3510a9ac9fc841c60b65e80741e55d2125'
  says: a valid permit signed by the owner's key executes
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000b0b000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c09ea137f7251b0222e4f39f5dc0b3a167548e709e37344f80ceff4b593b1a6a36b2bb30956d40e91c9378a638076d9a1423df77468e88b849b3bbfd7e8b036b9'
  is: 0x
  for:
  - evidence-1
  - what
- id: permit-plain
  call: '0x09e4ee3510a9ac9fc841c60b65e80741e55d2125'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x00000000000000000000000000000000000b0b00'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a permit with an invalid signature for an owner with no code reverts
  for:
  - what
- id: permit-stub
  call: '0x09e4ee3510a9ac9fc841c60b65e80741e55d2125'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x00000000000000000000000000000000000b0b00'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: the same permit reverts the same way when the owner has code that answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve-stub
  call: '0x09e4ee3510a9ac9fc841c60b65e80741e55d2125'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b00'
  - '1'
  from: '0x00000000000000000000000000000000000a11ce'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: 'true'
  says: an owner with such code can still call approve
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
- who: r-0x09e4ee35, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok executes a valid permit; permit-stub reverts as permit-plain does with the ERC-1271 stub as owner (one variable); approve-stub succeeds; permit path stated live; name read as Shroud."
  claims: "20f045b4a7188d475793b0de5c69c4f0be9c01589c2deabd0e70a5225415d370"
related: []
---

## What happens

Shroud accepts a permit signed by the owner: a valid signature from the owner's key sets the allowance. An owner with real code that answers ERC-1271 is not asked: the same permit still reverts. The holder can still call approve directly.

## Evidence

- [Shroud on Etherscan](https://etherscan.io/address/0x09e4ee3510a9ac9fc841c60b65e80741e55d2125#code): the unverified code reverts a permit for an owner with real code that answers ERC-1271, and accepts a valid one.

## Reviewer notes

### Mechanism

permit-ok: a permit signed by a throwaway key for its own address succeeds. permit-plain and permit-stub: the same permit with an invalid signature reverts with the same error whether the named owner has no code or code that answers the ERC-1271 magic value. approve-stub: approve from that owner succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: permit-stub shows none (same revert as permit-plain).
- Ruled out: Dormant or closed path: permit-ok executes at the block and supply is read by supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
