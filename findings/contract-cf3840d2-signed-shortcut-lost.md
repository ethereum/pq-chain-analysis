---
id: contract-cf3840d2-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A permit signature is not passed to an owner's ERC-1271 code; the holder's direct approve call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c'
  code: bytecode
  code_url: https://etherscan.io/address/0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c#code
  proxy_of: '0x29ffee1af94c4cedc620adc0e0197d8988f40ee2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x357c5dfff77a577c771b0044eeaed2128f0be1fb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve with a direct call instead of a permit signature before moving the account to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000029ffee1af94c4cedc620adc0e0197d8988f40ee2'
  says: the EIP-1967 implementation slot holds the address whose code runs
  for:
  - notes
- id: good
  call: '0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x5555555555555555555555555555555555555555'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x053244f45681b678eefe75f415e3765b585779989412ce28400974fe1eedc7aa'
  - '0x6d0ee2a403ff1b3bb63aac40aa9bb62705b33898d90bf8347819ea2dc74c384a'
  is: ''
  says: a permit signed by the owner's key is accepted
  for:
  - evidence-1
  - what
- id: bad
  call: '0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x5555555555555555555555555555555555555555'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x0caa989a4483e3d061bd204ec53f35fa9914b93cc7e5ab9f3ec6089d4cd35fb4'
  - '0x602447f696413b470b1ee363d49ea469fcdedbad1d051a855e22328d1434e097'
  reverts_with: '0x4b800e460000000000000000000000001563915e194d8cfba1943570603f7606a311550800000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: a permit signed by another key reverts with that key's address and the owner argument
  for:
  - evidence-1
  - what
- id: stub-bad
  call: '0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x5555555555555555555555555555555555555555'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x0caa989a4483e3d061bd204ec53f35fa9914b93cc7e5ab9f3ec6089d4cd35fb4'
  - '0x602447f696413b470b1ee363d49ea469fcdedbad1d051a855e22328d1434e097'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e460000000000000000000000001563915e194d8cfba1943570603f7606a311550800000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  says: the same bad permit with code that answers the ERC-1271 magic value at the owner address reverts the same
  for:
  - justification
  - what
- id: stub-answers
  call: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub code answers the ERC-1271 magic value
  for:
  - what
- id: no1271
  bytecode: '0x29ffee1af94c4cedc620adc0e0197d8988f40ee2'
  has: 1626ba7e
  absent: true
  says: the implementation code holds no isValidSignature selector
  for:
  - justification
  - what
- id: permit-sel
  selector: '0x29ffee1af94c4cedc620adc0e0197d8988f40ee2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code holds the permit selector
  for:
  - notes
- id: approve
  call: '0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '1'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: 'true'
  says: a direct approve from the owner address returns true
  for:
  - action
  - evidence-1
  - what
- id: approve-stub
  call: '0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x5555555555555555555555555555555555555555'
  - '1'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: the same direct approve with that code at the owner address returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c'
  fn: totalSupply()(uint256)
  args: []
  is: '28575124340581406'
  says: total supply reads 28575124340581406
  for:
  - what
- id: paused
  call: '0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: paused() reads false
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xcf3840d2, the row's refuter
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
    direct approve call stays open. (candidate); the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stub-bad repeats bad's revert with only the owner's code changed to return 0x1626ba7e (stub-answers); no1271 finds no 1626ba7e; approve and approve-stub return true; supply read."
  claims: "e03e03aaab5851228a4b62c65a6acf7e56e2a9a4eb7a0c2c54dc72dea1a91e7b"
related: []
---

## What happens

A permit with a valid signature succeeds; one signed by another key reverts. Code at the owner that answers the ERC-1271 magic value does not change that revert, and the code has no such selector. The holder's direct approve call still works. Total supply reads 28575124340581406.

## Evidence

- [Code](https://etherscan.io/address/0xcf3840d24ae8a06b0c4b5b9ee41f8032d4031c8c#code) takes a permit and a direct approve call; the permit check ties the signer to the owner argument.

## Reviewer notes

### Mechanism

good and bad show permit accepts the owner's own signature and reverts for another key's, naming both addresses. stub-bad, stub-answers and no1271 show the owner's code is not asked. approve and approve-stub show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no1271 reads the implementation code without selector 1626ba7e; stub-bad gives the same revert as bad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
