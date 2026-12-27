---
id: staticmessageidmultisigism-c41255c7-signer-quorum
format: 2
title: "Hyperlane module for Arbitrum trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc41255c77b8e5311d92d8b3dee903918977ca5cf"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc41255c77b8e5311d92d8b3dee903918977ca5cf#code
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
  call: "0xc41255c77b8e5311d92d8b3dee903918977ca5cf"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x12e532cfec36546c92bd5f775c99faf3d0f815a5"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xc41255c77b8e5311d92d8b3dee903918977ca5cf"
  has: "00000000000000000000000012e532cfec36546c92bd5f775c99faf3d0f815a5"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xc41255c77b8e5311d92d8b3dee903918977ca5cf"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xc41255c77b8e5311d92d8b3dee903918977ca5cf"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xbdcba287d6c2a4e70b2930a7dd7536b28d7c1de3"
  data: "0xde523cf3"
  is: "0x000000000000000000000000fb6399dc68ad4d90dfd2ed50874aaaafc5756c02"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xfb6399dc68ad4d90dfd2ed50874aaaafc5756c02"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000bdcba287d6c2a4e70b2930a7dd7536b28d7c1de300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000593ff3809ea66195d5b5fbc297c1e462626d97ce"
  says: "for a message from Arbitrum, 0xfb6399dc hands the check to 0x593ff380"
  for:
  - evidence-2
- id: "step-2"
  call: "0x593ff3809ea66195d5b5fbc297c1e462626d97ce"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000bdcba287d6c2a4e70b2930a7dd7536b28d7c1de300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000df5c31941adb87315a9653047f6461a09fc6c54e000000000000000000000000c41255c77b8e5311d92d8b3dee903918977ca5cf"
  says: "0x593ff380 wants one of its two modules, 0xc41255c7 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xbdcba287d6c2a4e70b2930a7dd7536b28d7c1de3"
  fn: "owner()(address)"
  is: "0xa1a389eec7fea1d94b8b58b102c6bdf7d2056676"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xdf5c31941adb87315a9653047f6461a09fc6c54e"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000012e532cfec36546c92bd5f775c99faf3d0f815a5"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xbdcba287d6c2a4e70b2930a7dd7536b28d7c1de3"
  data: "0x0e72cc06000000000000000000000000c41255c77b8e5311d92d8b3dee903918977ca5cf"
  from: "0xa1a389eec7fea1d94b8b58b102c6bdf7d2056676"
  is: "0x"
  says: "the owner of the route 0xbdcba287 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xbdcba287d6c2a4e70b2930a7dd7536b28d7c1de3"
  data: "0x0e72cc06000000000000000000000000c41255c77b8e5311d92d8b3dee903918977ca5cf"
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
  claims: "5df83a9812099a7a47b3468e26a1d442e7a9cc5988c3ce974c314daebabbcef1"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xa1a389ee, controls (setInterchainSecurityModule on 0xbdcba287)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "e41af2e0f48b3aa768f8db302cb94615074d89b5b30fbc441bd9ccc71ba6d1bb"
related: []
---

## What happens

This Hyperlane module decides whether a message from Arbitrum is genuine: its one validator must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives one key can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xc41255c77b8e5311d92d8b3dee903918977ca5cf#code) names its one validator in its own code, so nothing can change it.
- [One route](https://etherscan.io/address/0xbdcba287d6c2a4e70b2930a7dd7536b28d7c1de3) accepts messages from Arbitrum through this module.
- [A second module](https://etherscan.io/address/0xdf5c31941adb87315a9653047f6461a09fc6c54e) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0xdf5c3194, with the same validators and the same threshold, so one validator key is enough for the route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xa1a389ee, controls (setInterchainSecurityModule on 0xbdcba287). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xc41255c77b8e5311d92d8b3dee903918977ca5cf: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
