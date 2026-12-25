---
id: contract-97bf2601-signer-quorum
format: 2
title: "Hyperlane module for Avalanche trusts four of six ECDSA validator keys"
status: candidate
severity: LOW
justification: "Four forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x97bf2601a8d114f55c9c1ac11f01c64f4ffc240d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x97bf2601a8d114f55c9c1ac11f01c64f4ffc240d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x97bf2601a8d114f55c9c1ac11f01c64f4ffc240d"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x1418126f944a44dad9edbab32294a8c890e7a9e3", "0x73853ed9a5f6f2e4c521970a94d43469e3cdaea6", "0xa07e213e0985b21a6128e6c22ab5fb73948b0cc2", "0xa7aa52623fe3d78c343008c95894be669e218b8d", "0xb6004433fb04f643e2d48ae765c0e7f890f0bc0c", "0xbd2e136cda02ba627ca882e49b184cbe976081c8"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x97bf2601a8d114f55c9c1ac11f01c64f4ffc240d"
  has: "0000000000000000000000001418126f944a44dad9edbab32294a8c890e7a9e300000000000000000000000073853ed9a5f6f2e4c521970a94d43469e3cdaea6000000000000000000000000a07e213e0985b21a6128e6c22ab5fb73948b0cc2000000000000000000000000a7aa52623fe3d78c343008c95894be669e218b8d000000000000000000000000b6004433fb04f643e2d48ae765c0e7f890f0bc0c000000000000000000000000bd2e136cda02ba627ca882e49b184cbe976081c8"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xbcdb5dc418c88b993e13bc83f74b4a5ca511dc64"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x97bf2601a8d114f55c9c1ac11f01c64f4ffc240d"
  has: "73bcdb5dc418c88b993e13bc83f74b4a5ca511dc64"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x97bf2601a8d114f55c9c1ac11f01c64f4ffc240d"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  data: "0xde523cf3"
  is: "0x0000000000000000000000003ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x3ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000007e7017164f5198b49f0053b3c0a2794a803e3d81"
  says: "for a message from Avalanche, 0x3ef03aef hands the check to 0x7e701716"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7e7017164f5198b49f0053b3c0a2794a803e3d81"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000097bf2601a8d114f55c9c1ac11f01c64f4ffc240d000000000000000000000000e2422941ac74b328d8a6b8580653077e63314ebc"
  says: "0x7e701716 wants one of its two modules, 0x97bf2601 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  fn: "owner()(address)"
  is: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xe2422941ac74b328d8a6b8580653077e63314ebc"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000001418126f944a44dad9edbab32294a8c890e7a9e300000000000000000000000073853ed9a5f6f2e4c521970a94d43469e3cdaea6000000000000000000000000a07e213e0985b21a6128e6c22ab5fb73948b0cc2000000000000000000000000a7aa52623fe3d78c343008c95894be669e218b8d000000000000000000000000b6004433fb04f643e2d48ae765c0e7f890f0bc0c000000000000000000000000bd2e136cda02ba627ca882e49b184cbe976081c8"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x3ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000a86a00000000000000000000000097bf2601a8d114f55c9c1ac11f01c64f4ffc240d"
  from: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  is: "0x"
  says: "the owner of the routing module 0x3ef03aef names another module there for Avalanche in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x3ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000a86a00000000000000000000000097bf2601a8d114f55c9c1ac11f01c64f4ffc240d"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  fn: "interchainSecurityModule()(address)"
  is: "0x3ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  says: "the route 0x9311cee5 names its own module"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Hyperlane module decides whether a message from Avalanche is genuine: four of its six validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives four keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x97bf2601a8d114f55c9c1ac11f01c64f4ffc240d#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x9311cee522a7c122b843b66cc31c6a63e2f92641) accepts messages from Avalanche through this module.
- [A second module](https://etherscan.io/address/0xe2422941ac74b328d8a6b8580653077e63314ebc) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0xe2422941, with the same validators and the same threshold, so four validator keys are enough for the route. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x12c5ab61, controls (set on the routing module 0x3ef03aef), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x97bf2601a8d114f55c9c1ac11f01c64f4ffc240d: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
