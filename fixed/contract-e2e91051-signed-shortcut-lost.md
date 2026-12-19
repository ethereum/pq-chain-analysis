---
id: contract-e2e91051-signed-shortcut-lost
format: 2
title: Permit does not ask an owner address that holds code
status: candidate
severity: INFORMATIONAL
justification: Permit does not use an ERC-1271 answer from an owner that holds code; approve from the owner returns
  true.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2e910511030cc6914490f66f855b07fdabc3f05'
  code: bytecode
  code_url: https://etherscan.io/address/0xe2e910511030cc6914490f66f855b07fdabc3f05#code
  proxy_of: '0xb3ffa6588ecbccb80b2c9cfdb5dacf0a5a618c70'
  copies: 1
  admin: '0xc4556ef6d584592ef0181ebd107e96ee78501a27'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xe2e910511030cc6914490f66f855b07fdabc3f05'
  has: b3ffa6588ecbccb80b2c9cfdb5dacf0a5a618c70
  says: the runtime code at this address embeds the target address
  for:
  - evidence-1
- id: sel-permit
  selector: '0xb3ffa6588ecbccb80b2c9cfdb5dacf0a5a618c70'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  says: the target's runtime code has the permit selector
  for:
  - evidence-1
- id: no1271
  bytecode: '0xb3ffa6588ecbccb80b2c9cfdb5dacf0a5a618c70'
  has: 1626ba7e
  absent: true
  says: the target's runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - justification
  - what
- id: permit-valid
  call: '0xe2e910511030cc6914490f66f855b07fdabc3f05'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xcfE178e6cC7ab7b2c0471609A268e98ea93A88C4'
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x167fea1ddd6db6f470dca5fdff2dbfa2dc46cd34a31102a1ce2f165d261d1592'
  - '0x674fa09d81cea668047053f0b5435431e53937a233e6af91514ab86b0b910731'
  says: permit with a valid signature of a throwaway key and the maximum deadline returns
  is: 0x
  for:
  - what
- id: permit-changed
  call: '0xe2e910511030cc6914490f66f855b07fdabc3f05'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xcfE178e6cC7ab7b2c0471609A268e98ea93A88C4'
  - '0x1111111111111111111111111111111111111111'
  - '1001'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x167fea1ddd6db6f470dca5fdff2dbfa2dc46cd34a31102a1ce2f165d261d1592'
  - '0x674fa09d81cea668047053f0b5435431e53937a233e6af91514ab86b0b910731'
  says: the same call with the value changed reverts with data starting 0x4b800e46
  reverts_with: '0x4b800e46'
  for:
  - justification
  - what
- id: permit-changed-stub
  call: '0xe2e910511030cc6914490f66f855b07fdabc3f05'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xcfE178e6cC7ab7b2c0471609A268e98ea93A88C4'
  - '0x1111111111111111111111111111111111111111'
  - '1001'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 28
  - '0x167fea1ddd6db6f470dca5fdff2dbfa2dc46cd34a31102a1ce2f165d261d1592'
  - '0x674fa09d81cea668047053f0b5435431e53937a233e6af91514ab86b0b910731'
  says: the changed call still reverts with the owner address given code that returns the ERC-1271 magic value
  reverts_with: '0x4b800e46'
  override:
    '0xcfe178e6cc7ab7b2c0471609a268e98ea93a88c4':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: approve
  call: '0xe2e910511030cc6914490f66f855b07fdabc3f05'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  from: '0xcfE178e6cC7ab7b2c0471609A268e98ea93A88C4'
  is: true
  says: approve called from the owner address returns true
  for:
  - justification
  - what
- id: approve-stub
  call: '0xe2e910511030cc6914490f66f855b07fdabc3f05'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '1000'
  from: '0xcfE178e6cC7ab7b2c0471609A268e98ea93A88C4'
  is: true
  says: approve called from the owner address given that code returns true
  override:
    '0xcfe178e6cc7ab7b2c0471609a268e98ea93a88c4':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe2e91051, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit does not use an ERC-1271 answer from an owner that holds code; approve
    from the owner returns true. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-valid, permit-changed and permit-changed-stub show permit rejects a changed value even when the owner holds ERC-1271 code; approve from the owner returns true"
  claims: "f95a700c4952792be2526a0763e65db592c571185635aa114beb68e990227711"
related: []
---

## What happens

Permit returns for a valid signature of the owner's key and reverts when the value changes. The same changed call still reverts when the owner address holds code that answers ERC-1271. Approve called from that owner address returns true, with and without that code.

## Evidence

- [This address](https://etherscan.io/address/0xe2e910511030cc6914490f66f855b07fdabc3f05#code) runs the code of an EIP-1167 clone target that has the permit selector.
- [The target's code](https://etherscan.io/address/0xb3ffa6588ecbccb80b2c9cfdb5dacf0a5a618c70#code) has no ERC-1271 selector.

## Reviewer notes

### Mechanism

clone: the 45-byte code embeds the target. sel-permit: the target has the permit selector. permit-valid and permit-changed: a throwaway key's signature is accepted, a changed value reverts. permit-changed-stub: the same changed call still reverts with the owner address given code that returns the ERC-1271 magic value. no1271: the target has no 1626ba7e. approve and approve-stub: approve from the owner address returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause or blacklist guard on permit: not read, see questions.

### Questions

- The code is unverified: the guards of the permit function (pause, blacklist, other modifiers) and whether it is the only signed function are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
