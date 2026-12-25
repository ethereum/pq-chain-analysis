---
id: contract-568bd0c4-signer-quorum
format: 2
title: "Hyperlane module for chain 936369 trusts one ECDSA validator key"
status: candidate
severity: LOW
justification: "One forged key passes any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x568bd0c465260d2c8ce20151590a8a6397a2b6d0#code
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
  call: "0x568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xc50eae567930171bb9450721e1c020eb32ab7ed6"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  has: "000000000000000000000000c50eae567930171bb9450721e1c020eb32ab7ed6"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xd24741df8f9e2b00edc2936d021c70836afd604b"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  has: "73d24741df8f9e2b00edc2936d021c70836afd604b"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x492d866e112d3ed4fb4ad0326e9655a6a73616e8"
  data: "0xde523cf3"
  is: "0x00000000000000000000000045a34d603f1ffe981e5ea4c28d35337ddb6f845d"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x45a34d603f1ffe981e5ea4c28d35337ddb6f845d"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000492d866e112d3ed4fb4ad0326e9655a6a73616e800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000019579d2048939ef7c2c0ed361d0a57adf5fbf783000000000000000000000000ca19dd067bb05d0ea8229b211d367f7e8fbb881e"
  says: "0x45a34d60 wants one of its two modules, 0x19579d20 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x19579d2048939ef7c2c0ed361d0a57adf5fbf783"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000492d866e112d3ed4fb4ad0326e9655a6a73616e800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  says: "for a message from chain 936369, 0x19579d20 hands the check to 0x568bd0c4"
  for:
  - evidence-2
- id: "can-change"
  call: "0x492d866e112d3ed4fb4ad0326e9655a6a73616e8"
  fn: "owner()(address)"
  is: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x7f57973dd9276b09e7d7897bcbbef36099435b7c"
  data: "0xf794687a000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  from: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x7f57973dd9276b09e7d7897bcbbef36099435b7c"
  data: "0xf794687a000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xc462b90fbe05c2d9fd290bb51387ded72d65de88"
  data: "0x0e72cc06000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  from: "0xc8bc853c09ddbbbd4f5b07e711e5a63c22b1e8f6"
  is: "0x"
  says: "the owner of the route 0xc462b90f names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-ism"
  call: "0x464b14e852868135ebf46d3df61667d30288f7c8"
  fn: "interchainSecurityModule()(address)"
  is: "0x502664ea040ba5162bdf1c2d5f989b6a4b11200a"
  says: "the route 0x464b14e8 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x502664ea040ba5162bdf1c2d5f989b6a4b11200a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1000000000000000000000000f6b6f512870536338061a76e16bebf36a837381800000001000000000000000000000000464b14e852868135ebf46d3df61667d30288f7c8000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000067b45408b5e7680888439d6b9b9c69e0e373d460000000000000000000000004882520d47491561f51ea96abc0397776efc6cfd"
  says: "for a message from chain 936369 to it, 0x502664ea passes the check on to 0x067b4540"
  for:
  - notes
- id: "sw-path-2"
  call: "0x067b45408b5e7680888439d6b9b9c69e0e373d46"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000e49b1000000000000000000000000f6b6f512870536338061a76e16bebf36a837381800000001000000000000000000000000464b14e852868135ebf46d3df61667d30288f7c8000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000568bd0c465260d2c8ce20151590a8a6397a2b6d0"
  says: "for a message from chain 936369 to it, 0x067b4540 passes the check on to 0x568bd0c4, the Mailbox's default module"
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

This Hyperlane module decides whether a message from chain 936369 is genuine: its one validator must have signed it with ECDSA. Four contracts trust it. A quantum attacker who derives one key can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x568bd0c465260d2c8ce20151590a8a6397a2b6d0#code) names its one validator in its own code, so nothing can change it.
- [One of them](https://etherscan.io/address/0x492d866e112d3ed4fb4ad0326e9655a6a73616e8) accepts messages from chain 936369 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 4 of them reach this module, 3 through a module of their own. They hold no priced token. No second module can pass the same messages, so the threshold that counts for the route is one. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0xc8bc853c, controls (setDefaultIsm on the Mailbox and setInterchainSecurityModule on 0xc462b90f), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x568bd0c465260d2c8ce20151590a8a6397a2b6d0: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
