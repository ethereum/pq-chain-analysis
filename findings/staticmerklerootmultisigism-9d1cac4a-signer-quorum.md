---
id: staticmerklerootmultisigism-9d1cac4a-signer-quorum
format: 2
title: "Hyperlane module for chain 11155111 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9d1cac4a1e88e7530c19421e3366e44477efdb41"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9d1cac4a1e88e7530c19421e3366e44477efdb41#code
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
  call: "0x9d1cac4a1e88e7530c19421e3366e44477efdb41"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0f2163ce5209fdc97710bcee1c0d201b019242f4"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x9d1cac4a1e88e7530c19421e3366e44477efdb41"
  has: "0000000000000000000000000f2163ce5209fdc97710bcee1c0d201b019242f4"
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
  bytecode: "0x9d1cac4a1e88e7530c19421e3366e44477efdb41"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x9d1cac4a1e88e7530c19421e3366e44477efdb41"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x8c95540fb7eeba511a3dceaf405329f87b6d22fa"
  data: "0xde523cf3"
  is: "0x0000000000000000000000007e0972fac8074024f124e009ae0ad72652df40c4"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x7e0972fac8074024f124e009ae0ad72652df40c4"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100aa36a70101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000008c95540fb7eeba511a3dceaf405329f87b6d22fa00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d42bad8449054f879004f39a164d0cf043363cec"
  says: "for a message from chain 11155111, 0x7e0972fa hands the check to 0xd42bad84"
  for:
  - evidence-2
- id: "step-2"
  call: "0xd42bad8449054f879004f39a164d0cf043363cec"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100aa36a70101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000008c95540fb7eeba511a3dceaf405329f87b6d22fa00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000006f2d56c7e4577e9cf643a7d70a42f5083ced1c1d0000000000000000000000009d1cac4a1e88e7530c19421e3366e44477efdb41"
  says: "0xd42bad84 wants one of its two modules, 0x9d1cac4a among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0x8c95540fb7eeba511a3dceaf405329f87b6d22fa"
  fn: "owner()(address)"
  is: "0xe5a870f784d64cda0c74e55c991f4ad5aa2e7282"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x6f2d56c7e4577e9cf643a7d70a42f5083ced1c1d"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000f2163ce5209fdc97710bcee1c0d201b019242f4"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x7e0972fac8074024f124e009ae0ad72652df40c4"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000aa36a70000000000000000000000009d1cac4a1e88e7530c19421e3366e44477efdb41"
  from: "0xe5a870f784d64cda0c74e55c991f4ad5aa2e7282"
  is: "0x"
  says: "the owner of the routing module 0x7e0972fa names another module there for chain 11155111 in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x7e0972fac8074024f124e009ae0ad72652df40c4"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000aa36a70000000000000000000000009d1cac4a1e88e7530c19421e3366e44477efdb41"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x13bbc06706be895b130dea34bfcf0bdfb0b02b0f"
  fn: "interchainSecurityModule()(address)"
  is: "0x7e0972fac8074024f124e009ae0ad72652df40c4"
  says: "the route 0x13bbc067 names its own module"
  for:
  - notes
- id: "sw-route-1"
  call: "0x13bbc06706be895b130dea34bfcf0bdfb0b02b0f"
  data: "0x0e72cc060000000000000000000000009d1cac4a1e88e7530c19421e3366e44477efdb41"
  from: "0xe5a870f784d64cda0c74e55c991f4ad5aa2e7282"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-route-1-other"
  call: "0x13bbc06706be895b130dea34bfcf0bdfb0b02b0f"
  data: "0x0e72cc060000000000000000000000009d1cac4a1e88e7530c19421e3366e44477efdb41"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-route-2"
  call: "0x8c95540fb7eeba511a3dceaf405329f87b6d22fa"
  data: "0x0e72cc060000000000000000000000009d1cac4a1e88e7530c19421e3366e44477efdb41"
  from: "0xe5a870f784d64cda0c74e55c991f4ad5aa2e7282"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-route-2-other"
  call: "0x8c95540fb7eeba511a3dceaf405329f87b6d22fa"
  data: "0x0e72cc060000000000000000000000009d1cac4a1e88e7530c19421e3366e44477efdb41"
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
  claims: "45faba6bad740f4e2b4032cec359bd9b77e6ed1c669ac4fe498efb1a05edc2b6"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xe5a870f7, controls (set on the routing module 0x7e0972fa), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "81e1f1c0d83f7db473e3fb7d862a77e79bf8d56af247aaada92d920a1c0ed439"
related: []
---

## What happens

This Hyperlane module decides whether a message from chain 11155111 is genuine: its one validator must have signed it with ECDSA. Two contracts trust it. A quantum attacker who derives one key can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x9d1cac4a1e88e7530c19421e3366e44477efdb41#code) names its one validator in its own code, so nothing can change it.
- [One of them](https://etherscan.io/address/0x8c95540fb7eeba511a3dceaf405329f87b6d22fa) accepts messages from chain 11155111 through this module.
- [A second module](https://etherscan.io/address/0x6f2d56c7e4577e9cf643a7d70a42f5083ced1c1d) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x6f2d56c7, with the same validators and the same threshold, so one validator key is enough for the route named above. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xe5a870f7, controls (set on the routing module 0x7e0972fa), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x9d1cac4a1e88e7530c19421e3366e44477efdb41: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-25: both routes belong to the account 0xe5a870f7, which can name another module on each; Hyperlane's Safe isn't counted (R1/R2, the owner, 2026-12-25).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
