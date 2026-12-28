---
id: staticmerklerootmultisigism-7e3f9ba8-signer-quorum
format: 2
title: "Hyperlane module for Solaxy trusts two of two ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7e3f9ba85e27115f32966a6d11f9a16352243432"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7e3f9ba85e27115f32966a6d11f9a16352243432#code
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
  call: "0x7e3f9ba85e27115f32966a6d11f9a16352243432"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x4fa10dd6d854cd05f57bacf6f46d1a72eb1396e5"], 2]
  says: "the module names 2 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x7e3f9ba85e27115f32966a6d11f9a16352243432"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000004fa10dd6d854cd05f57bacf6f46d1a72eb1396e5"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x7e3f9ba85e27115f32966a6d11f9a16352243432"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x7e3f9ba85e27115f32966a6d11f9a16352243432"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  data: "0xde523cf3"
  is: "0x00000000000000000000000069d39cd0b60d47460f30f0bd5200f9c46e924ce1"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x69d39cd0b60d47460f30f0bd5200f9c46e924ce1"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001736f6c78010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000002ea653968633b1c91d35f62821fc019158b214dc000000000000000000000000ccbc73c251bccaa5fef457bdd404b0fb2a776b33"
  says: "0x69d39cd0 wants two of its two modules, 0x2ea65396 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x2ea653968633b1c91d35f62821fc019158b214dc"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001736f6c78010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ba62ff03f938ccdb5fc739e75e027a5a71b5f5ad"
  says: "for a message from Solaxy, 0x2ea65396 hands the check to 0xba62ff03"
  for:
  - evidence-2
- id: "step-3"
  call: "0xba62ff03f938ccdb5fc739e75e027a5a71b5f5ad"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001736f6c78010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007e3f9ba85e27115f32966a6d11f9a163522434320000000000000000000000008d1bbc9d97893f77e1f1d6b36a8b30815336954c"
  says: "0xba62ff03 wants one of its two modules, 0x7e3f9ba8 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-261a17"
  call: "0xe0b7ad7f8f26e2b00c8b47b5df370f15f90fcf48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x261a172eb72d8d32837d123e8acc4d2e44117195"]
  is: "3160606435762155941249271952"
  says: "the route 0x261a172e holds 3,160,606,435.76 SOLX"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  fn: "owner()(address)"
  is: "0xbd7d967514272c6f8f712e68814cb9a96b1c7bf9"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x8d1bbc9d97893f77e1f1d6b36a8b30815336954c"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000004fa10dd6d854cd05f57bacf6f46d1a72eb1396e5"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x2ea653968633b1c91d35f62821fc019158b214dc"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000736f6c780000000000000000000000007e3f9ba85e27115f32966a6d11f9a16352243432"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the routing module 0x2ea65396 names another module there for Solaxy in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x2ea653968633b1c91d35f62821fc019158b214dc"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000736f6c780000000000000000000000007e3f9ba85e27115f32966a6d11f9a16352243432"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  fn: "interchainSecurityModule()(address)"
  is: "0x69d39cd0b60d47460f30f0bd5200f9c46e924ce1"
  says: "the route 0x261a172e names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x69d39cd0b60d47460f30f0bd5200f9c46e924ce1"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001736f6c785d63ad95a6b14913a2def780dbde9c42898ff1397cf0a9cec92b6bbb09ed9f7800000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e44117195000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000002ea653968633b1c91d35f62821fc019158b214dc000000000000000000000000ccbc73c251bccaa5fef457bdd404b0fb2a776b33"
  says: "for a message from Solaxy to it, 0x69d39cd0 passes the check on to 0x2ea65396"
  for:
  - notes
- id: "sw-route"
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  data: "0x0e72cc060000000000000000000000007e3f9ba85e27115f32966a6d11f9a16352243432"
  from: "0xbd7d967514272c6f8f712e68814cb9a96b1c7bf9"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-route-other"
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  data: "0x0e72cc060000000000000000000000007e3f9ba85e27115f32966a6d11f9a16352243432"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ac94-7484-7463-bda3-2928bd827903, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; the route's own owner names another module in one call and another account cannot, so LOW; the Safe on the path isn't counted (R1/R2, 2026-12-25)."
  claims: "d15bab55a0318c1fe3e40c3586aae9a1cc5c0276f6217b0968fba64eda2d98be"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (the route's own owner, 0xbd7d9675, can name another module with one setter call); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "38d0825c7abb7381a41d061335dcfbef24ca6f17327d6129deca41f9fef011c5"
related: []
---

## What happens

This Hyperlane module decides whether a message from Solaxy is genuine: both of its validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives two keys can fake a message and take what they hold.

## Evidence

- [The module](https://etherscan.io/address/0x7e3f9ba85e27115f32966a6d11f9a16352243432#code) names its two validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x261a172eb72d8d32837d123e8acc4d2e44117195) holds 3,160,606,435.76 SOLX and accepts messages from Solaxy through this module.
- [A second module](https://etherscan.io/address/0x8d1bbc9d97893f77e1f1d6b36a8b30815336954c) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. One of them holds a token with no price here: 3,160,606,435.76 SOLX. An aggregation module wants one of two: this module or 0x8d1bbc9d, with the same validators and the same threshold, so two validator keys are enough for the route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): the route's own owner, 0xbd7d9675, can name another module with one setter call. Hyperlane's Safe 0x562dfaac can also switch a shared module on the path, but it is outside the route's administration and isn't counted (R1/R2, the owner, 2026-12-25). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x7e3f9ba85e27115f32966a6d11f9a16352243432: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-25: the rating rests on the route's own owner, not on Hyperlane's Safe 0x562dfaac, which is outside the route's administration (R1/R2, the owner, 2026-12-25).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
