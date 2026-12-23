---
id: contract-b6dc5e5f-signed-shortcut-lost
format: 2
title: PJAF Class B Tokenized permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed route stops for such a holder; approve still works from its own account, and the
  total supply is 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6dc5e5f5b6f8cc25243c7966708785b7273d72f'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6dc5e5f5b6f8cc25243c7966708785b7273d72f#code
  proxy_of: '0xcbbc75f39e370e2b8312ea2d24648f3edc47760d'
  copies: 3
  family: 54e24cf97ab87866831651db979e61e8
  upgradeable: 'yes'
  admin: '0x59c1eacec450c57dcb9b8725d0f96635c2b676ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Use approve from your own account instead of permit before moving your account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xb6dc5e5f5b6f8cc25243c7966708785b7273d72f'
  fn: name()(string)
  is: PJAF Class B Tokenized
  says: the contract's name() returns PJAF Class B Tokenized
  for:
  - what
- id: supply
  call: '0xb6dc5e5f5b6f8cc25243c7966708785b7273d72f'
  fn: totalSupply()(uint256)
  is: '0'
  says: the total supply is 0 at the block
  for:
  - justification
  - what
- id: valid
  call: '0xb6dc5e5f5b6f8cc25243c7966708785b7273d72f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x67ce7a06b7a6dc512cf9b577210de2d1375709a7705560e90924c68c1c73ec84'
  - '0x64b11bdca7fac43f0a9b34216264cb24bc6a655e1b2ac7930a2d6f301722b634'
  is: []
  says: permit runs without reverting for a signature made by the named owner's key
  for:
  - evidence-1
  - what
- id: wrong
  call: '0xb6dc5e5f5b6f8cc25243c7966708785b7273d72f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000001234'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x67ce7a06b7a6dc512cf9b577210de2d1375709a7705560e90924c68c1c73ec84'
  - '0x64b11bdca7fac43f0a9b34216264cb24bc6a655e1b2ac7930a2d6f301722b634'
  reverts_with: 'Permit: invalid signature'
  says: 'the same signature with another owner reverts with Permit: invalid signature'
  for:
  - what
- id: stub
  call: '0xb6dc5e5f5b6f8cc25243c7966708785b7273d72f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000001234'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x67ce7a06b7a6dc512cf9b577210de2d1375709a7705560e90924c68c1c73ec84'
  - '0x64b11bdca7fac43f0a9b34216264cb24bc6a655e1b2ac7930a2d6f301722b634'
  reverts_with: 'Permit: invalid signature'
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'the same call with the owner given code that answers the ERC-1271 magic value reverts the same way: no
    ERC-1271 path'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stubok
  call: '0x0000000000000000000000000000000000001234'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  is: '0x1626ba7e'
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code does answer the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0xb6dc5e5f5b6f8cc25243c7966708785b7273d72f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x0000000000000000000000000000000000001234'
  is: 'true'
  says: approve succeeds when called from the holder's own account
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
- who: r-0xb6dc5e5f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: name, supply 0, valid/wrong/stub/stubok permit differential (only owner code changes) and approve from own account are all read at the block; dormant state rests on totalSupply 0."
  claims: "2c3240ecfc3e3a3a4b7e21a4897bf8d7dfa61ded3e163646866ca8182eb3456d"
related: []
---

## What happens

The contract named PJAF Class B Tokenized accepts a permit only for a signature by the named owner's key; owner code that answers ERC-1271 is not asked. A holder whose account takes real code loses permit; approve still works. The total supply is 0, so the signed route is dormant.

## Evidence

- [Contract code page](https://etherscan.io/address/0xb6dc5e5f5b6f8cc25243c7966708785b7273d72f#code): unverified implementation, read by calls at the block.

## Reviewer notes

### Mechanism

valid: permit passes for a signature by the owner's key; wrong: the same signature with another owner reverts; stub and stubok: the same call as wrong with ERC-1271-answering code at the owner reverts with the same reason.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: stub reverts the same as wrong.
- Ruled out: a closed path: supply shows 0, but a mint route is not read, so it is not called closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
