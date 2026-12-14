---
id: contract-4c5894ad-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit path is lost for such a holder; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c5894ad42d2f4ec4282851b32287f317c067293'
  code: bytecode
  code_url: https://etherscan.io/address/0x4c5894ad42d2f4ec4282851b32287f317c067293#code
  copies: 3
  family: 682ac1cee7c3a81769aa0e281a07b2d9
  admin: '0xe95a9bf8344a48cd69785ac568410a553fe45b9d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: name
  call: '0x4c5894ad42d2f4ec4282851b32287f317c067293'
  fn: name()(string)
  is: HealthHabit
  says: the token's name
  for:
  - what
- id: supply
  call: '0x4c5894ad42d2f4ec4282851b32287f317c067293'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the total supply is 1,000,000,000 tokens at 18 decimals, so holders exist
  for:
  - what
- id: valid
  call: '0x4c5894ad42d2f4ec4282851b32287f317c067293'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  - '0x1111111111111111111111111111111111111111'
  - 1000
  - 4000000000
  - 28
  - '0xa8b09437ce835d0f37162ae61aba81dc275dab22547f498f3ccb08c16c23915d'
  - '0x062f84e99e69e92d233a485db836cf4bf9d364f7d50d6997d24e821668d75838'
  says: a permit with the owner's own ECDSA signature runs, so the path is live
  is: []
  for:
  - evidence-1
  - justification
  - what
- id: wrongplain
  call: '0x4c5894ad42d2f4ec4282851b32287f317c067293'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1000
  - 4000000000
  - 27
  - '0x7d51fb49160586fa5d08aa6523acda7d42892feff747670cd4aa97d4bf368390'
  - '0x67fb0fa406698daeca7ac04863ef007617000e9773e7109e73f0c73d04408d35'
  reverts_with: '0x4b800e4600000000000000000000000089fd7c610ac4aa2e17c3b15a2c386a4b215f96d90000000000000000000000001111111111111111111111111111111111111111'
  says: a permit naming an owner with no code but signed by another key reverts
  for:
  - evidence-1
  - justification
  - what
- id: wrongstub
  call: '0x4c5894ad42d2f4ec4282851b32287f317c067293'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111'
  - 1000
  - 4000000000
  - 27
  - '0x7d51fb49160586fa5d08aa6523acda7d42892feff747670cd4aa97d4bf368390'
  - '0x67fb0fa406698daeca7ac04863ef007617000e9773e7109e73f0c73d04408d35'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e4600000000000000000000000089fd7c610ac4aa2e17c3b15a2c386a4b215f96d90000000000000000000000001111111111111111111111111111111111111111'
  says: the identical permit reverts with the same data when the owner has code that answers the ERC-1271 magic
    value
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x4c5894ad42d2f4ec4282851b32287f317c067293'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1000
  from: '0x563Bd9e11d18b6eA60c2f159F8D3062d30E8039e'
  is: true
  says: the direct approve call works from a holder's address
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
- who: r-0x4c5894ad, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): the permit accepts the owner''s
    ECDSA signature and an ERC-1271 stub at the owner changes nothing, approve works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: name() returned HealthHabit; permit ran for the owner's valid signature, while wrongplain and wrongstub (only the owner's code differs, ERC-1271 stub) revert with identical data; approve works."
  claims: "9ca22df70a2e61babb177442f6cf48df65dd7941915d09d8bd8bdc59f610e6f6"
related: []
---

## What happens

The token called HealthHabit has a permit that runs for a valid ECDSA signature of the owner. It does not ask an owner with code that answers ERC-1271: the same wrong signature reverts with and without such code. A holder whose account takes real code loses permit; its own approve call still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x4c5894ad42d2f4ec4282851b32287f317c067293#code): a valid permit from a throwaway owner runs; the same wrong signature reverts whether or not the owner answers ERC-1271.

## Reviewer notes

### Mechanism

valid: permit with the owner's own signature runs. wrongplain and wrongstub: the same permit with another key's signature reverts with identical data, with and without ERC-1271-answering code at the named owner. approve: the direct call works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 branch for owners with code: wrongstub reverts exactly as wrongplain does, although the stub answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
