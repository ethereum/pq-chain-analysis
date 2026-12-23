---
id: contract-5de30241-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5de3024121835bf526cb1c8fcf23889a15e9740a'
  code: bytecode
  code_url: https://etherscan.io/address/0x5de3024121835bf526cb1c8fcf23889a15e9740a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4b454f97cd02310fd4246fe271803f6ba1b5b111'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: supply
  call: '0x5de3024121835bf526cb1c8fcf23889a15e9740a'
  fn: totalSupply()(uint256)
  args: []
  is: '998252847218437811'
  says: total supply is not zero
  for:
  - evidence-1
  - what
- id: codeempty
  code: '0x059e692beb6ef28851d1aa4265d40ff18c253499'
  is: empty
  says: the throwaway owner has no code at the block
  for:
  - notes
- id: permitok
  call: '0x5de3024121835bf526cb1c8fcf23889a15e9740a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x059e692BeB6ef28851d1AA4265D40Ff18c253499'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0xcc070d5f788ba0700266b50023baa1123220c31ad479265161dbc072d0b23f25'
  - '0x63a612682d43a173554315b7b3b9c788f4a6bf16093bbc889177390c0ef18041'
  is: []
  says: a valid signature from an owner without code is accepted
  for:
  - justification
  - what
- id: badplain
  call: '0x5de3024121835bf526cb1c8fcf23889a15e9740a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x059e692BeB6ef28851d1AA4265D40Ff18c253499'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0xcc070d5f788ba0700266b50023baa1123220c31ad479265161dbc072d0b23f25'
  - '0x63a612682d43a173554315b7b3b9c788f4a6bf16093bbc889177390c0ef18041'
  reverts: true
  says: the same call with a wrong signature reverts
  for:
  - what
- id: badstub
  call: '0x5de3024121835bf526cb1c8fcf23889a15e9740a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x059e692BeB6ef28851d1AA4265D40Ff18c253499'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0xcc070d5f788ba0700266b50023baa1123220c31ad479265161dbc072d0b23f25'
  - '0x63a612682d43a173554315b7b3b9c788f4a6bf16093bbc889177390c0ef18041'
  override:
    '0x059e692beb6ef28851d1aa4265d40ff18c253499':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: with code at the owner that answers the ERC-1271 magic value, the same wrong signature still reverts
  for:
  - justification
  - what
- id: approveok
  call: '0x5de3024121835bf526cb1c8fcf23889a15e9740a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x059e692BeB6ef28851d1AA4265D40Ff18c253499'
  is: true
  says: a direct approve from the owner succeeds
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x5de30241, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit accepts the owner''s
    ECDSA signature only and an ERC-1271 stub at the owner changes nothing, approve works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok accepts a valid no-code-owner signature; badplain/badstub revert with a 1271-magic stub at the owner; approveok succeeds from the owner; supply read nonzero."
  claims: "515c60fabf7eb18c257a41db1b2a6be6a8969cee23ccfd5fe099414b033d04d0"
related: []
---

## What happens

The permit is live: a valid signature from an account without code is accepted; the supply is not zero. Signatures are checked by ECDSA alone: an owner with code that answers the ERC-1271 magic value cannot pass a bad one. A holder whose account takes real code loses permit but can still approve.

## Evidence

- [Total supply read at the block](https://etherscan.io/address/0x5de3024121835bf526cb1c8fcf23889a15e9740a) is not zero.

## Reviewer notes

### Mechanism

permitok: permit with a valid signature from an account with no code (codeempty) succeeds. badplain and badstub: the same call with a wrong signature reverts both without code at the owner and with code at the owner that answers the ERC-1271 magic value, so the stub does not change the outcome. approveok: the owner's direct approve succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for owners with code: badstub reverts like badplain.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
