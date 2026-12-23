---
id: contract-598f3bb0-signed-shortcut-lost
format: 2
title: Permit asks no ERC-1271 of owners that hold code
status: candidate
severity: INFORMATIONAL
justification: 'Permit takes a bare signature: a stub returning the ERC-1271 magic value at the owner changes nothing.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x598f3bb0a88739c33c398993bd5e66466ec4b766'
  code: bytecode
  code_url: https://etherscan.io/address/0x598f3bb0a88739c33c398993bd5e66466ec4b766#code
  proxy_of: '0x27a5e5424d306c4908a8fef61066f8d86e8f7ed0'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Holders approve spenders directly before moving their account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x598f3bb0a88739c33c398993bd5e66466ec4b766'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: this address holds the implementation in its EIP-1967 slot
  is: '0x00000000000000000000000027a5e5424d306c4908a8fef61066f8d86e8f7ed0'
  for:
  - notes
- id: supply
  call: '0x598f3bb0a88739c33c398993bd5e66466ec4b766'
  fn: totalSupply()(uint256)
  says: total supply reads 1001000000000000000000000
  is: '1001000000000000000000000'
  for:
  - what
- id: permit-sel
  selector: '0x27a5e5424d306c4908a8fef61066f8d86e8f7ed0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code has the permit selector
  for:
  - what
- id: no1271
  bytecode: '0x27a5e5424d306c4908a8fef61066f8d86e8f7ed0'
  has: 1626ba7e
  absent: true
  says: the implementation code does not contain the ERC-1271 selector
  for:
  - justification
  - what
- id: good-permit
  call: '0x598f3bb0a88739c33c398993bd5e66466ec4b766'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cb3635d077491040ea9c5df35d48ffa25840e549a0298d134cb0de64399ec74eb3800596479482a5671c2bec236afe534227b3097810a4bcd3a5ee49ac4249c69'
  says: permit with a valid signature of an owner with no code returns
  is: 0x
  for:
  - evidence-1
  - what
- id: bad-permit
  call: '0x598f3bb0a88739c33c398993bd5e66466ec4b766'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c0c1d37a1a192d1da54df6a0b7d11d493ae977eb457e73ed835acdcc519c6063b699271c75dbb606bf94f656c82a545820898bc5a9689fac2c19d12022fb8dad7'
  reverts_with: '0x4b800e460000000000000000000000001563915e194d8cfba1943570603f7606a311550800000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: permit signed by a different key than the owner's reverts
  for:
  - evidence-1
  - what
- id: stub-good
  call: '0x598f3bb0a88739c33c398993bd5e66466ec4b766'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001cb3635d077491040ea9c5df35d48ffa25840e549a0298d134cb0de64399ec74eb3800596479482a5671c2bec236afe534227b3097810a4bcd3a5ee49ac4249c69'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: permit with a valid signature still returns when the owner holds code that returns the ERC-1271 magic value
  is: 0x
  for:
  - evidence-1
  - justification
  - what
- id: stub-bad
  call: '0x598f3bb0a88739c33c398993bd5e66466ec4b766'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000aa00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c0c1d37a1a192d1da54df6a0b7d11d493ae977eb457e73ed835acdcc519c6063b699271c75dbb606bf94f656c82a545820898bc5a9689fac2c19d12022fb8dad7'
  reverts_with: '0x4b800e460000000000000000000000001563915e194d8cfba1943570603f7606a311550800000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit reverts the same when the owner holds code that returns the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x598f3bb0a88739c33c398993bd5e66466ec4b766'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x1804c8AB1F12E6bbf3894d4083f33e07309d1f38'
  says: approve from an address with a nonzero balance returns true
  is: true
  for:
  - action
  - what
- id: bal
  call: '0x598f3bb0a88739c33c398993bd5e66466ec4b766'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1804c8ab1f12e6bbf3894d4083f33e07309d1f38'
  is: '1000000000000000000000000'
  says: that address's balance reads 1000000000000000000000000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit takes a bare signature: a stub returning the ERC-1271 magic value
    at the owner changes nothing. (candidate); the refuter was unsure, with these remarks the reader accepted as
    wording or stated limits: breaks-by-itself could not be checked: needs EIP-8151 fork replay.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: good/bad-permit and stub-good/stub-bad differ only in owner code (magic-value stub): same accept and same revert; no1271 shows no 1626ba7e in the implementation; approve-call returns true."
  claims: "b7029e0f30b696f73065b42ccc457df4980abe77857bcf5551b77b98cd041763"
related: []
---

## What happens

permit accepts a valid owner signature and reverts for another key's. The code has no ERC-1271 selector. With the magic-value stub at the owner, a valid signature is still accepted and another key's still reverts. The direct approve call returns true. Total supply reads 1001000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x27a5e5424d306c4908a8fef61066f8d86e8f7ed0#code) with the stub at the owner still accepts a valid signature and reverts for another key's.

## Reviewer notes

### Mechanism

permit-sel shows the permit selector in the implementation code. good-permit and bad-permit show a valid signature accepted and one by a different key refused. stub-good and stub-bad repeat both with code at the owner that returns the ERC-1271 magic value; no1271 shows no ERC-1271 selector. approve-call shows the direct approve call returning true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no1271 reads the code without selector 1626ba7e; stub-bad gives the same revert as bad-permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
