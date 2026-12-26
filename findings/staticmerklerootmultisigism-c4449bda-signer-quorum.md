---
id: staticmerklerootmultisigism-c4449bda-signer-quorum
format: 2
title: "Hyperlane module for chain 1717982311 trusts two of two ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc4449bdaf6191afbe9c8767f315aeb033a885f32"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc4449bdaf6191afbe9c8767f315aeb033a885f32#code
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
  call: "0xc4449bdaf6191afbe9c8767f315aeb033a885f32"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xc7363673c23d70f6c7dcb34b0883a86e6ae96029", "0xda34b140bb69f9224d434f90c4b36511261db75b"], 2]
  says: "the module names 2 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xc4449bdaf6191afbe9c8767f315aeb033a885f32"
  has: "000000000000000000000000c7363673c23d70f6c7dcb34b0883a86e6ae96029000000000000000000000000da34b140bb69f9224d434f90c4b36511261db75b"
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
  bytecode: "0xc4449bdaf6191afbe9c8767f315aeb033a885f32"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xc4449bdaf6191afbe9c8767f315aeb033a885f32"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xef3b901fdfd470f1e4837ab7a1e07e4670ec2495"
  data: "0xde523cf3"
  is: "0x000000000000000000000000861b40db1dfc8b5cf4da6368d25d7984a3ef17e2"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x861b40db1dfc8b5cf4da6368d25d7984a3ef17e2"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000166665467010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ef3b901fdfd470f1e4837ab7a1e07e4670ec249500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000b3cec4ddc7d3246c6109d41cb0cccd96a3239ef0000000000000000000000007191104584944cd8d57594221e934aaf5b3d9197"
  says: "0x861b40db wants two of its two modules, 0x71911045 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7191104584944cd8d57594221e934aaf5b3d9197"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000166665467010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ef3b901fdfd470f1e4837ab7a1e07e4670ec249500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ab3689bd7f3b38730a2effa1454c2ec9b0c6007a"
  says: "for a message from chain 1717982311, 0x71911045 hands the check to 0xab3689bd"
  for:
  - evidence-2
- id: "step-3"
  call: "0xab3689bd7f3b38730a2effa1454c2ec9b0c6007a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000166665467010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ef3b901fdfd470f1e4837ab7a1e07e4670ec249500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000003c82db7a3be14f9e18d10d0c5cfb11dde48c78e9000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
  says: "0xab3689bd wants one of its two modules, 0xc4449bda among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xef3b901fdfd470f1e4837ab7a1e07e4670ec2495"
  fn: "owner()(address)"
  is: "0xe677aad642dbac1ef801fac1dd4d2b9558011055"
  says: "the owner of the route, a Safe that needs two signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x3c82db7a3be14f9e18d10d0c5cfb11dde48c78e9"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000c7363673c23d70f6c7dcb34b0883a86e6ae96029000000000000000000000000da34b140bb69f9224d434f90c4b36511261db75b"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x7191104584944cd8d57594221e934aaf5b3d9197"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000066665467000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
  from: "0xe677aad642dbac1ef801fac1dd4d2b9558011055"
  is: "0x"
  says: "the owner of the routing module 0x71911045 names another module there for chain 1717982311 in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x7191104584944cd8d57594221e934aaf5b3d9197"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000066665467000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x4e372f0730ed080fb9e2cfbd422f93f0b3d404e5"
  fn: "interchainSecurityModule()(address)"
  is: "0x861b40db1dfc8b5cf4da6368d25d7984a3ef17e2"
  says: "the route 0x4e372f07 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x861b40db1dfc8b5cf4da6368d25d7984a3ef17e2"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000166665467d62af7089e28ca6d60024f7338a7d737139444237cf068c33115a88dc7b4dea1000000010000000000000000000000004e372f0730ed080fb9e2cfbd422f93f0b3d404e5000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000b3cec4ddc7d3246c6109d41cb0cccd96a3239ef0000000000000000000000007191104584944cd8d57594221e934aaf5b3d9197"
  says: "for a message from chain 1717982311 to it, 0x861b40db passes the check on to 0x71911045"
  for:
  - notes
- id: "sw-r1"
  call: "0x4e372f0730ed080fb9e2cfbd422f93f0b3d404e5"
  data: "0x0e72cc06000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
  from: "0xe677aad642dbac1ef801fac1dd4d2b9558011055"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r1-other"
  call: "0x4e372f0730ed080fb9e2cfbd422f93f0b3d404e5"
  data: "0x0e72cc06000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-r2"
  call: "0x60e1b23fdc21a1cea6c214e98366a07d9a27763d"
  data: "0x0e72cc06000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
  from: "0xe677aad642dbac1ef801fac1dd4d2b9558011055"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r2-other"
  call: "0x60e1b23fdc21a1cea6c214e98366a07d9a27763d"
  data: "0x0e72cc06000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-r3"
  call: "0xc12b2ba231d421a72489b1f4edaa22fa07c08ad4"
  data: "0x0e72cc06000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
  from: "0xe677aad642dbac1ef801fac1dd4d2b9558011055"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r3-other"
  call: "0xc12b2ba231d421a72489b1f4edaa22fa07c08ad4"
  data: "0x0e72cc06000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-r4"
  call: "0xef3b901fdfd470f1e4837ab7a1e07e4670ec2495"
  data: "0x0e72cc06000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
  from: "0xe677aad642dbac1ef801fac1dd4d2b9558011055"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r4-other"
  call: "0xef3b901fdfd470f1e4837ab7a1e07e4670ec2495"
  data: "0x0e72cc06000000000000000000000000c4449bdaf6191afbe9c8767f315aeb033a885f32"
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
  note: "tools/verify_card.py, another model, from --prepare: Every check re-run at block 26,700,000 holds: the validators and threshold in the module's code, the path from the route to it, and the route owner's setter call that switches it while another account's call reverts."
  claims: "945d78ed63285edd7e995160d85170e9f1fe2dddb3db945acc1d033add5202ac"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (all 4 routes belong to one owner, 0xe677aad6, who names another module on each with one setter call); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "0a42c304a95aa36101e74c80d12a0bebcf3cdab134b71b0699bfed3a67bbb79b"
related: []
---

## What happens

This Hyperlane module decides whether a message from chain 1717982311 is genuine: both of its validators must have signed it with ECDSA. Four contracts trust it. A quantum attacker who derives two keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xc4449bdaf6191afbe9c8767f315aeb033a885f32#code) names its two validators and the threshold of two in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0xef3b901fdfd470f1e4837ab7a1e07e4670ec2495) accepts messages from chain 1717982311 through this module.
- [A second module](https://etherscan.io/address/0x3c82db7a3be14f9e18d10d0c5cfb11dde48c78e9) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 4 of them reach this module, 4 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x3c82db7a, with the same validators and the same threshold, so two validator keys are enough for the route named above. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): all 4 routes belong to one owner, 0xe677aad6, who names another module on each with one setter call. Hyperlane's Safe 0x562dfaac isn't counted (R1/R2, the owner, 2026-12-25). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xc4449bdaf6191afbe9c8767f315aeb033a885f32: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: the routes' own owner decides, not Hyperlane's Safe (R1/R2, the owner, 2026-12-25; the owner's answer of 2026-12-25).
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
