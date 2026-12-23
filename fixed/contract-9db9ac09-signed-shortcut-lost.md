---
id: contract-9db9ac09-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder's permit signature fails once its account takes real code; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9db9ac09217b7f616cc83b688b85cc14d4cf355d'
  code: bytecode
  code_url: https://etherscan.io/address/0x9db9ac09217b7f616cc83b688b85cc14d4cf355d#code
  proxy_of: '0x74e2d4b72af8327ac0b3a7496f52e9dabf2ebe1c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x71e00fae102d2845fb53f55f651ff80673e9ef55'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Use approve from the account, not a permit signature, before moving the account to real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x9db9ac09217b7f616cc83b688b85cc14d4cf355d'
  fn: totalSupply()(uint256)
  is: '2500000000000000000000000000'
  says: total supply at the block
  for:
  - what
- id: permitok
  call: '0x9db9ac09217b7f616cc83b688b85cc14d4cf355d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '4102444800'
  - '27'
  - '0xe40e7df207c9c2030c45c8147cb68c60d05580c65296af752899455638573f76'
  - '0x5896c6a254695060c056ffa24c05bdc11381bd6e9cfd60ed3df02a4914c3c118'
  is: ''
  says: a permit signed by the owner's key succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badplain
  call: '0x9db9ac09217b7f616cc83b688b85cc14d4cf355d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '4102444800'
  - '27'
  - '0x71c42fcdcaee074592d48d1fc3233c31ffecdb6890770c345098d354dca02de0'
  - '0x2905c0d76b8ec2f2cdcaee31de8b14ed4b7c147a6b7e922a0c62363e14c06efb'
  reverts: true
  says: a permit signed by another key reverts
  for:
  - what
- id: badstub
  call: '0x9db9ac09217b7f616cc83b688b85cc14d4cf355d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  - '4102444800'
  - '27'
  - '0x71c42fcdcaee074592d48d1fc3233c31ffecdb6890770c345098d354dca02de0'
  - '0x2905c0d76b8ec2f2cdcaee31de8b14ed4b7c147a6b7e922a0c62363e14c06efb'
  reverts: true
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same permit still reverts when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: stubans
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  data: '0x1626ba7e'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub returns the ERC-1271 magic value
  for:
  - what
- id: no1271
  selector: '0x74e2d4b72af8327ac0b3a7496f52e9dabf2ebe1c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no isValidSignature selector
  for:
  - notes
- id: approve
  call: '0x9db9ac09217b7f616cc83b688b85cc14d4cf355d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 'true'
  says: the holder's direct approve succeeds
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
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified implementation). The refuter was
    unsure only about the EIP-8151 replay and a stub-free run, which cannot be done here; no claim was objected
    to.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok succeeds, badplain/badstub revert identically (stub answers magic per stubans), no1271 absent, approve works from the holder: every sentence matches what the checks read."
  claims: "8229b82ea52a946ee21d402ee0e1e6ff72934fc42badf3c676a6f4028c37e65a"
related: []
---

## What happens

Total supply is 2500000000000000000000000000 and permit accepts a valid holder signature. A holder whose account takes real code that answers ERC-1271 is not asked: a signature from another key still reverts. The holder's own approve still works.

## Evidence

- [Proxy page](https://etherscan.io/address/0x9db9ac09217b7f616cc83b688b85cc14d4cf355d#code) of the contract whose permit these checks call.

## Reviewer notes

### Mechanism

permitok: a valid signature by the owner passes. badstub and badplain: a signature by another key reverts the same way with and without code answering the magic value at the owner (stubans shows the stub answers). no1271: the implementation has no isValidSignature selector. approve: the holder's direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: badstub reverts although stubans returns the magic value; no1271 finds no isValidSignature selector in the implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
