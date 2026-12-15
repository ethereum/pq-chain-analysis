---
id: contract-5a814915-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A permit signature is not passed to an owner's ERC-1271 code; the holder's direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a814915db804d1d4020f0882437a20f80544254'
  code: bytecode
  code_url: https://etherscan.io/address/0x5a814915db804d1d4020f0882437a20f80544254#code
  proxy_of: '0x2560fded6c46a1028b545d7593b6ea17ebdf9468'
  copies: 1
  upgradeable: 'yes'
  admin: '0x74884ea2288c8208d53d8470eb042239db6f4357'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve with a direct call instead of a permit signature before moving the account to real code.
evidence_level: bytecode
checks:
- id: good
  call: '0x5a814915db804d1d4020f0882437a20f80544254'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2c9FE3f1D2Ca4E43Eec3560ed340A6eBF00854E2'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0xa06e33833be8d8100dbc4b2f7b756de923aae617f3740764a77bfa24aaa2b44b'
  - '0x71e9b0915448efdfe0c6419b9fec45279990d6129ec5b69bd7d98e293764b292'
  is: ''
  says: a permit signed by a throwaway key for itself is accepted
  for:
  - evidence-1
  - what
- id: bad
  call: '0x5a814915db804d1d4020f0882437a20f80544254'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x2c9FE3f1D2Ca4E43Eec3560ed340A6eBF00854E2'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0x37ebfb3f1ae530bc42eb548cecb123b45e8a58d1a154a616dba8a5f77a0feffd'
  - '0x0375137089ab32b4562e54310d1e0b479146726e9a167321c3e76e017d8661f7'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit signed by another key reverts
  for:
  - what
- id: stub-bad
  call: '0x5a814915db804d1d4020f0882437a20f80544254'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x2c9FE3f1D2Ca4E43Eec3560ed340A6eBF00854E2'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '28'
  - '0x37ebfb3f1ae530bc42eb548cecb123b45e8a58d1a154a616dba8a5f77a0feffd'
  - '0x0375137089ab32b4562e54310d1e0b479146726e9a167321c3e76e017d8661f7'
  override:
    '0x2c9fe3f1d2ca4e43eec3560ed340a6ebf00854e2':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with code at the owner that answers the ERC-1271 magic value reverts the same
  for:
  - justification
  - what
- id: stub-answers
  call: '0x2c9fe3f1d2ca4e43eec3560ed340a6ebf00854e2'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  override:
    '0x2c9fe3f1d2ca4e43eec3560ed340a6ebf00854e2':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub code answers the ERC-1271 magic value
  for:
  - what
- id: no1271
  bytecode: '0x2560fded6c46a1028b545d7593b6ea17ebdf9468'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no 1626ba7e selector
  for:
  - justification
  - what
- id: approve
  call: '0x5a814915db804d1d4020f0882437a20f80544254'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x2c9fe3f1d2ca4e43eec3560ed340a6ebf00854e2'
  is: 'true'
  says: a direct approve from the owner address returns true
  for:
  - action
  - evidence-1
  - what
- id: approve-stub
  call: '0x5a814915db804d1d4020f0882437a20f80544254'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x2c9fe3f1d2ca4e43eec3560ed340a6ebf00854e2'
  override:
    '0x2c9fe3f1d2ca4e43eec3560ed340a6ebf00854e2':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: the same direct approve with that code at the owner address returns true
  for:
  - action
  - justification
  - what
- id: sel-bysig
  bytecode: '0x2560fded6c46a1028b545d7593b6ea17ebdf9468'
  has: c3cda520
  says: the implementation code holds the delegateBySig selector c3cda520
  for:
  - what
- id: sel-delegate
  bytecode: '0x2560fded6c46a1028b545d7593b6ea17ebdf9468'
  has: 5c19a95c
  says: the implementation code holds the delegate selector 5c19a95c
  for:
  - what
- id: slot
  storage: '0x5a814915db804d1d4020f0882437a20f80544254'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002560fded6c46a1028b545d7593b6ea17ebdf9468'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - evidence-1
  - proxy_of
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x5a814915, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A permit signature is not passed to an owner''s ERC-1271 code; the holder''s
    direct approve call still works. (candidate); the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stub-bad (only the owner's code changes, stub returns the magic value) still reverts the permit while good succeeds; no1271 and approve-stub back the rest; slot backs the proxy."
  claims: "6c3fb106c67de3a9e56d82f7da285ed982b78a829f72f41e652fe14f9f22d78e"
related: []
---

## What happens

A permit with a valid signature succeeds; one signed by another key reverts. Code at the owner that answers the ERC-1271 magic value does not change that revert. The holder's direct approve call still works. This card is about permit; the code also holds the delegateBySig and delegate selectors.

## Evidence

- The address at [this link](https://etherscan.io/address/0x5a814915db804d1d4020f0882437a20f80544254#code) has 0x2560fded6c46a1028b545d7593b6ea17ebdf9468 in its EIP-1967 implementation slot and answers the permit and approve calls read here.

## Reviewer notes

### Mechanism

good: a valid signature is accepted. bad: another key's signature reverts. stub-bad: the same call with code at the owner that returns the magic value (stub-answers) reverts the same. no1271: the implementation holds no 1626ba7e selector. approve and approve-stub: the direct call returns true without and with that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub-bad and no1271 show none.

### Questions

- Is the implementation upgradeable? Its source is not verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
