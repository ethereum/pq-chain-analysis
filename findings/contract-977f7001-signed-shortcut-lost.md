---
id: contract-977f7001-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A permit signature is lost for a holder whose account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x977f7001815cf13ed1f0548ec68bec4ea561e3d6'
  code: bytecode
  code_url: https://etherscan.io/address/0x977f7001815cf13ed1f0548ec68bec4ea561e3d6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x94dfbe39556b7d5b66dc6b35adc3a2f4c9b29a1a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code, instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x977f7001815cf13ed1f0548ec68bec4ea561e3d6'
  fn: name()(string)
  is: GEROV2
  says: the token is named GEROV2
  for:
  - what
- id: supply
  call: '0x977f7001815cf13ed1f0548ec68bec4ea561e3d6'
  fn: totalSupply()(uint256)
  is: 500000000000000000000000000
  says: total supply is 500000000000000000000000000
  for:
  - what
- id: permitok
  call: '0x977f7001815cf13ed1f0548ec68bec4ea561e3d6'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b29acc6f0065626b00fba228ee211f9e4526358817fe34ef426c2a53b6d2ccb7a1d3f56670f3b9b55b8846525878a5132a27c5c6f5fe0b98f5e47e877aeac90d6'
  is: 0x
  says: permit with a valid signature by a throwaway key for its own address does not revert
  for:
  - justification
  - what
- id: nostub
  call: '0x977f7001815cf13ed1f0548ec68bec4ea561e3d6'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000a1000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b29acc6f0065626b00fba228ee211f9e4526358817fe34ef426c2a53b6d2ccb7a1d3f56670f3b9b55b8846525878a5132a27c5c6f5fe0b98f5e47e877aeac90d6'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same permit with an owner address that has no code and a bad signature reverts
  for:
  - evidence-1
  - what
- id: stub
  call: '0x977f7001815cf13ed1f0548ec68bec4ea561e3d6'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000a1000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000001b29acc6f0065626b00fba228ee211f9e4526358817fe34ef426c2a53b6d2ccb7a1d3f56670f3b9b55b8846525878a5132a27c5c6f5fe0b98f5e47e877aeac90d6'
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with ERC-1271-answering code at that owner address reverts the same way
  for:
  - evidence-1
  - justification
  - what
- id: noerc1271
  selector: '0x977f7001815cf13ed1f0548ec68bec4ea561e3d6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature selector
  for:
  - what
- id: approve
  call: '0x977f7001815cf13ed1f0548ec68bec4ea561e3d6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: a direct approve from an address returns true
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
- who: r-0x977f7001, the row's refuter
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
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit accepts a valid signature (permitok); bad-signature owner reverts identically with and without ERC-1271 code (nostub/stub); no isValidSignature selector; direct approve works."
  claims: "bf468c7a51cebfe9a72e172d06681a48725e59e0955025d5eb9727b44f063b4c"
related: []
---

## What happens

The token named GEROV2 accepts a permit signature and its total supply is 500000000000000000000000000. An owner address that holds ERC-1271 code is not asked: a bad signature reverts as without code. A holder whose account takes real code loses the signed path; a direct approve works.

## Evidence

- [GEROV2](https://etherscan.io/address/0x977f7001815cf13ed1f0548ec68bec4ea561e3d6#code): a bad signature for an owner address that holds ERC-1271 code reverts like one for an address without code.

## Reviewer notes

### Mechanism

permitok: a valid signature by a throwaway key passes. stub and nostub: the same call with a bad signature for an owner address reverts with ERC20Permit: invalid signature both with and without ERC-1271-answering code there. noerc1271: the runtime has no ERC-1271 selector. approve: a direct approve works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a differently-guarded real path: permitok runs the real code without any override and passes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
