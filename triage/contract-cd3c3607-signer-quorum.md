---
id: contract-cd3c3607-signer-quorum
format: 2
title: "Hyperlane module for Gnosis trusts three of four ECDSA validator keys"
status: candidate
severity: LOW
justification: "Three forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xcd3c360748951d4794453ef38f6af133b4dd301b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcd3c360748951d4794453ef38f6af133b4dd301b#code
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
  call: "0xcd3c360748951d4794453ef38f6af133b4dd301b"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4075c2f6bd6d9562067cfe551d49c2bcafa7d692", "0x8a72ff8571c53c62c7ca02e8c97a443cd5674383", "0xa18580444eaeb1c5957e7b66a6bf84b6519f904d", "0xd0529ec8df08d0d63c0f023786bfa81e4bb51fd6"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xcd3c360748951d4794453ef38f6af133b4dd301b"
  has: "0000000000000000000000004075c2f6bd6d9562067cfe551d49c2bcafa7d6920000000000000000000000008a72ff8571c53c62c7ca02e8c97a443cd5674383000000000000000000000000a18580444eaeb1c5957e7b66a6bf84b6519f904d000000000000000000000000d0529ec8df08d0d63c0f023786bfa81e4bb51fd6"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x545c89c388e557114b743b4e04a803f9097d3174"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xcd3c360748951d4794453ef38f6af133b4dd301b"
  has: "73545c89c388e557114b743b4e04a803f9097d3174"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xcd3c360748951d4794453ef38f6af133b4dd301b"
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
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000640101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000007e6bb017e3a4ac7b4104d1e30c3d23f93645e18d"
  says: "for a message from Gnosis, 0x3ef03aef hands the check to 0x7e6bb017"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7e6bb017e3a4ac7b4104d1e30c3d23f93645e18d"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000640101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cd3c360748951d4794453ef38f6af133b4dd301b000000000000000000000000f835b90787bdedab0452ee41aa067dbf432c4969"
  says: "0x7e6bb017 wants one of its two modules, 0xcd3c3607 among them"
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
  call: "0xf835b90787bdedab0452ee41aa067dbf432c4969"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000004075c2f6bd6d9562067cfe551d49c2bcafa7d6920000000000000000000000008a72ff8571c53c62c7ca02e8c97a443cd5674383000000000000000000000000a18580444eaeb1c5957e7b66a6bf84b6519f904d000000000000000000000000d0529ec8df08d0d63c0f023786bfa81e4bb51fd6"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x3ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000064000000000000000000000000cd3c360748951d4794453ef38f6af133b4dd301b"
  from: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  is: "0x"
  says: "the owner of the routing module 0x3ef03aef names another module there for Gnosis in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x3ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000064000000000000000000000000cd3c360748951d4794453ef38f6af133b4dd301b"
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

This Hyperlane module decides whether a message from Gnosis is genuine: three of its four validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives three keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xcd3c360748951d4794453ef38f6af133b4dd301b#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x9311cee522a7c122b843b66cc31c6a63e2f92641) accepts messages from Gnosis through this module.
- [A second module](https://etherscan.io/address/0xf835b90787bdedab0452ee41aa067dbf432c4969) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0xf835b907, with the same validators and the same threshold, so three validator keys are enough for the route. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x12c5ab61, controls (set on the routing module 0x3ef03aef), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xcd3c360748951d4794453ef38f6af133b4dd301b: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
