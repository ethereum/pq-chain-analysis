---
id: contract-00c014ef-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval path is lost; the holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00c014ef213c79c87d1d8b44b18414808499cab6'
  code: bytecode
  code_url: https://etherscan.io/address/0x00c014ef213c79c87d1d8b44b18414808499cab6#code
  copies: 16
  family: 0d4b0f512fb83cb44ab38d4f6283f191
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: impl
  bytecode: '0x00c014ef213c79c87d1d8b44b18414808499cab6'
  has: 73210dfec4fc0c3b88e7984a86dc315f43aa07a68a5af4
  says: the code at this address contains the address of the implementation it delegate-calls
  for:
  - evidence-1
- id: permit-sel
  selector: '0x210dfec4fc0c3b88e7984a86dc315f43aa07a68a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has a permit function
  for:
  - evidence-1
- id: noasks
  selector: '0x210dfec4fc0c3b88e7984a86dc315f43aa07a68a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x00c014ef213c79c87d1d8b44b18414808499cab6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '28'
  - '0xda554118f2bacbe2e9b35c9387f153ac85a04e7b4adda9b24998e51e2db21d00'
  - '0x238e7aebbc524e242fd9b61632f0f8acfffc9992980f7637e5fce19442096dc7'
  is: []
  says: a permit signed by the owner's own key is accepted for that owner
  for:
  - justification
  - what
- id: stub-refused
  call: '0x00c014ef213c79c87d1d8b44b18414808499cab6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000057a8'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '28'
  - '0xda554118f2bacbe2e9b35c9387f153ac85a04e7b4adda9b24998e51e2db21d00'
  - '0x238e7aebbc524e242fd9b61632f0f8acfffc9992980f7637e5fce19442096dc7'
  reverts_with: '0xddafbaef'
  override:
    '0x00000000000000000000000000000000000057a8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit for an owner whose code answers the ERC-1271 magic value, with a signature by another key,
    is refused
  for:
  - justification
  - what
- id: direct
  call: '0x00c014ef213c79c87d1d8b44b18414808499cab6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: the owner can approve directly
  for:
  - justification
  - what
- id: supply
  call: '0x00c014ef213c79c87d1d8b44b18414808499cab6'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x00c014ef, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: the clone runs unverified code): permit accepts
    only a signature that recovers to the owner and never asks an owner with ERC-1271 code, while approve works;
    dormant (total supply 0); a reviewer rejected the first title (a label no check backed) and the author removed
    it.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok accepts an owner-key signature, stub-refused rejects an owner whose code answers the ERC-1271 magic value, direct approve works, supply 0 states the dormant state; title makes no token-kind claim."
  claims: "beca0a58cea83ecbbe21f76ed7ee900e65099b6047f8d989843ff6bc6b2795b2"
related: []
---

## What happens

The token's permit accepts a signature only if it recovers to the owner; an owner whose account holds code that answers ERC-1271 is not asked. A holder whose account takes real code can no longer approve by signature, but can still call approve itself. The token supply is 0.

## Evidence

- [Contract code](https://etherscan.io/address/0x00c014ef213c79c87d1d8b44b18414808499cab6#code): permit runs the code of a shared implementation and has no ERC-1271 selector.

## Reviewer notes

### Mechanism

permit-ok: a permit signed by a throwaway key is accepted for its own address. stub-refused: the same call with an owner whose code answers the ERC-1271 magic value is refused. noasks: the implementation has no isValidSignature selector. direct: approve from the owner works. supply: total supply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: An ERC-1271 branch: noasks and stub-refused show none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
