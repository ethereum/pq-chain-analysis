---
id: staticmessageidmultisigism-a10f8a67-signer-quorum
format: 2
title: "Hyperlane module for Linea trusts one of two ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Four forged keys of two committees pass a message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b#code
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
evidence_level: source
checks:
- id: "vt"
  call: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0c760f4bcb508db9144b0579e26f5ff8d94daf4d", "0xcb3e44edd2229860bdbaa58ba2c3817d111bee9a"], 1]
  says: "the module names 2 validators and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  has: "0000000000000000000000000c760f4bcb508db9144b0579e26f5ff8d94daf4d000000000000000000000000cb3e44edd2229860bdbaa58ba2c3817d111bee9a"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0xde523cf3"
  is: "0x0000000000000000000000003883cfdba5458475440da5968a564e4bdea86f78"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x3883cfdba5458475440da5968a564e4bdea86f78"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004e00ed1498093c53dfb41f8343c5954e3b20a2ff00000000000000000000000099fe35ffb3548a676168d47c1ec0dbe450959eab"
  says: "0x3883cfdb wants two of its two modules, 0x99fe35ff among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x99fe35ffb3548a676168d47c1ec0dbe450959eab"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000075ee694344fe40534feb6876733fdc1052ca9090"
  says: "for a message from Linea, 0x99fe35ff hands the check to 0x75ee6943"
  for:
  - evidence-2
- id: "step-3"
  call: "0x75ee694344fe40534feb6876733fdc1052ca9090"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000033e58b3dbba834820f35a1d5e43ea57690167397000000000000000000000000a10f8a67ca51cdca99dad47c34b7ec7b8a8c921b"
  says: "0x75ee6943 wants one of its two modules, 0xa10f8a67 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  fn: "owner()(address)"
  is: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x33e58b3dbba834820f35a1d5e43ea57690167397"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000c760f4bcb508db9144b0579e26f5ff8d94daf4d000000000000000000000000cb3e44edd2229860bdbaa58ba2c3817d111bee9a"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-a10f8a67-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Linea is genuine: one of its two validators must have signed it with ECDSA. Two contracts trust it, together with a second committee. A quantum attacker who derives four keys of the two can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b#code) names its two validators and the threshold of one in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0xc59336d8edda9722b4f1ec104007191ec16f7087) accepts messages from Linea through this module.
- [A second module](https://etherscan.io/address/0x33e58b3dbba834820f35a1d5e43ea57690167397) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x33e58b3d, with the same validators and the same threshold, so four keys are enough for the route named above. 2 of the route and chain pairs also want a second committee (0x20962487); there four keys are needed in all. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xa10f8a67ca51cdca99dad47c34b7ec7b8a8c921b: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
