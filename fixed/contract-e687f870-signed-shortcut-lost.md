---
id: contract-e687f870-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit asks no ERC-1271 of owners with code; the direct approve call stays.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe687f870e0f14ebd6ac54e89ddd3e64375e6de9c'
  code: bytecode
  code_url: https://etherscan.io/address/0xe687f870e0f14ebd6ac54e89ddd3e64375e6de9c#code
  proxy_of: '0x2ead51bce9b9c553936f22e19d6d780466b2943c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3df461f2936eede49ead072ea40dccb5d4ee7b73'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Holders approve spenders directly before moving their account to real code, since permit signatures will
  no longer count.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xe687f870e0f14ebd6ac54e89ddd3e64375e6de9c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002ead51bce9b9c553936f22e19d6d780466b2943c'
  says: the proxy's EIP-1967 implementation slot holds the implementation address
  for:
  - evidence-2
- id: no1271
  selector: '0x2ead51bce9b9c553936f22e19d6d780466b2943c'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: accepted
  call: '0xe687f870e0f14ebd6ac54e89ddd3e64375e6de9c'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b01b4045cc10f33679320ceb2925ba9f4835157d94d56f2041f89c35b596822690b9e613f08b18ef645c73d31f4792b42ac407c25e16e3847aaa3c93e6a350c67'
  is: 0x
  says: permit with a signature by the owner's key succeeds
  for:
  - what
- id: refused
  call: '0xe687f870e0f14ebd6ac54e89ddd3e64375e6de9c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x01b4045cc10f33679320ceb2925ba9f4835157d94d56f2041f89c35b59682269'
  - '0x0b9e613f08b18ef645c73d31f4792b42ac407c25e16e3847aaa3c93e6a350c67'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same signature with another owner reverts
  for:
  - what
- id: refusedstub
  call: '0xe687f870e0f14ebd6ac54e89ddd3e64375e6de9c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x01b4045cc10f33679320ceb2925ba9f4835157d94d56f2041f89c35b59682269'
  - '0x0b9e613f08b18ef645c73d31f4792b42ac407c25e16e3847aaa3c93e6a350c67'
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call reverts when that owner address holds code that returns the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0xe687f870e0f14ebd6ac54e89ddd3e64375e6de9c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '1'
  from: '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  is: true
  says: the holder's direct approve call returns true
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
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xe687f870, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit asks no ERC-1271 of owners with code; the direct approve call stays.
    (candidate); the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accepted/refused change only the owner; refusedstub (stub returns 1626ba7e at the owner) still reverts; no1271 absent on impl; approve returns true; impl slot read"
  claims: "8e8b64bd6c899ea529008f983e0ca4d45810c0916b44f3f5b45a9a6adba7c3e3"
related: []
---

## What happens

The token accepts a permit signed by the owner's key. It refuses the same signature for another owner, also when that address holds code that answers ERC-1271. The holder's direct approve call still works.

## Evidence

- [Implementation code](https://etherscan.io/address/0x2ead51bce9b9c553936f22e19d6d780466b2943c#code) holds no ERC-1271 selector.
- [Proxy](https://etherscan.io/address/0xe687f870e0f14ebd6ac54e89ddd3e64375e6de9c) holds that implementation in its EIP-1967 slot.

## Reviewer notes

### Mechanism

accepted and refused show a permit passes only when the signature is the owner's; refusedstub repeats refused with ERC-1271-answering code at the owner address and still reverts; no1271 shows the selector absent from the implementation (impl names it).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with code: refusedstub reverts and no1271 finds no selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
