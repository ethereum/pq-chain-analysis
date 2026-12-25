---
id: staticmessageidmultisigism-5485195c-signer-quorum
format: 2
title: "Hyperlane module for Arbitrum trusts one of two ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys of two committees pass a message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5485195ce65088aba7cce06daaf59e934056b374"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5485195ce65088aba7cce06daaf59e934056b374#code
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
  call: "0x5485195ce65088aba7cce06daaf59e934056b374"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x57ddf0cd46f31ead8084069ce481507f4305c716", "0xc27032c6bbd48c20005f552af3aaa0dbf14260f3"], 1]
  says: "the module names 2 validators and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x5485195ce65088aba7cce06daaf59e934056b374"
  has: "00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000c27032c6bbd48c20005f552af3aaa0dbf14260f3"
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
  bytecode: "0x5485195ce65088aba7cce06daaf59e934056b374"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x5485195ce65088aba7cce06daaf59e934056b374"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004e00ed1498093c53dfb41f8343c5954e3b20a2ff00000000000000000000000099fe35ffb3548a676168d47c1ec0dbe450959eab"
  says: "0x3883cfdb wants two of its two modules, 0x99fe35ff among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x99fe35ffb3548a676168d47c1ec0dbe450959eab"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000082dabe7f0426a9f0b9c81e00c80375fdeb1f16f"
  says: "for a message from Arbitrum, 0x99fe35ff hands the check to 0x082dabe7"
  for:
  - evidence-2
- id: "step-3"
  call: "0x082dabe7f0426a9f0b9c81e00c80375fdeb1f16f"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000005485195ce65088aba7cce06daaf59e934056b374000000000000000000000000cfe7047b0dad326263be13c0c860971071b29b53"
  says: "0x082dabe7 wants one of its two modules, 0x5485195c among them"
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
  call: "0xcfe7047b0dad326263be13c0c860971071b29b53"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000c27032c6bbd48c20005f552af3aaa0dbf14260f3"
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
- contract-5485195c-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Arbitrum is genuine: one of its two validators must have signed it with ECDSA. Two contracts trust it, together with a second committee. A quantum attacker who derives three keys of the two can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x5485195ce65088aba7cce06daaf59e934056b374#code) names its two validators and the threshold of one in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0xc59336d8edda9722b4f1ec104007191ec16f7087) accepts messages from Arbitrum through this module.
- [A second module](https://etherscan.io/address/0xcfe7047b0dad326263be13c0c860971071b29b53) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0xcfe7047b, with the same validators and the same threshold, so three keys are enough for the route named above. 2 of the route and chain pairs also want a second committee (0x56842e28); there three keys are needed in all. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x5485195ce65088aba7cce06daaf59e934056b374: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
