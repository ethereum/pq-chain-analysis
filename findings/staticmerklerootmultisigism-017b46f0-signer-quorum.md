---
id: staticmerklerootmultisigism-017b46f0-signer-quorum
format: 2
title: "Hyperlane module for chain 7002 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; its routes have two owners, who would each have to name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x017b46f0ebd5d7a8a7e25e22c4e7c785222306ef#code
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
  call: "0x017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xfdc174e393844cd1ec5b58a2151398cd8c3046d6"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  has: "000000000000000000000000fdc174e393844cd1ec5b58a2151398cd8c3046d6"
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
  bytecode: "0x017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x6f9e3c3618af7fddcd2c897a88c4a43a75eda166"
  data: "0xde523cf3"
  is: "0x0000000000000000000000002df19c67f74bea7eccefef81880418d7134f7b03"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x2df19c67f74bea7eccefef81880418d7134f7b03"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001b5a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006f9e3c3618af7fddcd2c897a88c4a43a75eda16600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000005dedae305dafa4e93f51fb13b5cdfd2f8a6f7257"
  says: "for a message from chain 7002, 0x2df19c67 hands the check to 0x5dedae30"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5dedae305dafa4e93f51fb13b5cdfd2f8a6f7257"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001b5a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006f9e3c3618af7fddcd2c897a88c4a43a75eda16600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000017b46f0ebd5d7a8a7e25e22c4e7c785222306ef0000000000000000000000004b5d8002dc3afaff6d19e2916181ba5d71e1b3ef"
  says: "0x5dedae30 wants one of its two modules, 0x017b46f0 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0x6f9e3c3618af7fddcd2c897a88c4a43a75eda166"
  fn: "owner()(address)"
  is: "0xfdc174e393844cd1ec5b58a2151398cd8c3046d6"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x4b5d8002dc3afaff6d19e2916181ba5d71e1b3ef"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000fdc174e393844cd1ec5b58a2151398cd8c3046d6"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x2df19c67f74bea7eccefef81880418d7134f7b03"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001b5a000000000000000000000000017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  from: "0xfdc174e393844cd1ec5b58a2151398cd8c3046d6"
  is: "0x"
  says: "the owner of the routing module 0x2df19c67 names another module there for chain 7002 in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x2df19c67f74bea7eccefef81880418d7134f7b03"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001b5a000000000000000000000000017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x13246b4164fa31f0b32c5e2c50eac845ba176c8b"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001b5a000000000000000000000000017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  from: "0xfdc174e393844cd1ec5b58a2151398cd8c3046d6"
  is: "0x"
  says: "the owner of the routing module 0x13246b41 names another module there for chain 7002 in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-ism"
  call: "0x8560f3f72d7eb74fc33c30dd1b8d53817fb257a4"
  fn: "interchainSecurityModule()(address)"
  is: "0x2df19c67f74bea7eccefef81880418d7134f7b03"
  says: "the route 0x8560f3f7 names its own module"
  for:
  - notes
- id: "sw-r1"
  call: "0x26c2bc6f098c1dc5384a3f5f1614a4f887509b74"
  data: "0x0e72cc06000000000000000000000000017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  from: "0xfdc174e393844cd1ec5b58a2151398cd8c3046d6"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r1-other"
  call: "0x26c2bc6f098c1dc5384a3f5f1614a4f887509b74"
  data: "0x0e72cc06000000000000000000000000017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-r2"
  call: "0x6f9e3c3618af7fddcd2c897a88c4a43a75eda166"
  data: "0x0e72cc06000000000000000000000000017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  from: "0xfdc174e393844cd1ec5b58a2151398cd8c3046d6"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r2-other"
  call: "0x6f9e3c3618af7fddcd2c897a88c4a43a75eda166"
  data: "0x0e72cc06000000000000000000000000017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-r3"
  call: "0x8560f3f72d7eb74fc33c30dd1b8d53817fb257a4"
  data: "0x0e72cc06000000000000000000000000017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
  from: "0x4609d3cff812722b8505ff8b3980b255c0e4ee40"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r3-other"
  call: "0x8560f3f72d7eb74fc33c30dd1b8d53817fb257a4"
  data: "0x0e72cc06000000000000000000000000017b46f0ebd5d7a8a7e25e22c4e7c785222306ef"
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
  claims: "c9acf744fc7f19d4d96f5c86e4dfa6500779dac5290507d4652a7474666d0caa"
related: []
---

## What happens

This Hyperlane module decides whether a message from chain 7002 is genuine: its one validator must have signed it with ECDSA. Three contracts trust it. A quantum attacker who derives one key can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x017b46f0ebd5d7a8a7e25e22c4e7c785222306ef#code) names its one validator in its own code, so nothing can change it.
- [One of them](https://etherscan.io/address/0x6f9e3c3618af7fddcd2c897a88c4a43a75eda166) accepts messages from chain 7002 through this module.
- [A second module](https://etherscan.io/address/0x4b5d8002dc3afaff6d19e2916181ba5d71e1b3ef) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module, 3 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x4b5d8002, with the same validators and the same threshold, so one validator key is enough for the route named above. Rated MEDIUM (exposure rubric, step 3): its routes have two owners, 0x4609d3cf, 0xfdc174e3, who would each have to name another module by a setter call; up to ten is several (the owner's answer of 2026-12-25). Hyperlane's Safe 0x562dfaac isn't counted (R1/R2, the owner, 2026-12-25).

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x017b46f0ebd5d7a8a7e25e22c4e7c785222306ef: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (step 3): two route owners must each act (R1/R2, the owner, 2026-12-25; the owner's answer of 2026-12-25).
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
