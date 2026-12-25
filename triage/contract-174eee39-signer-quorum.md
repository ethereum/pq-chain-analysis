---
id: contract-174eee39-signer-quorum
format: 2
title: "Hyperlane module for chain 202601 trusts one ECDSA validator key"
status: candidate
severity: LOW
justification: "One forged key passes any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x174eee3929fb3cd1bb6775413d588be0e02b9722"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x174eee3929fb3cd1bb6775413d588be0e02b9722#code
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
  call: "0x174eee3929fb3cd1bb6775413d588be0e02b9722"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d405bbb7ac19304be599bdf43be6517a440fd41"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x174eee3929fb3cd1bb6775413d588be0e02b9722"
  has: "0000000000000000000000000d405bbb7ac19304be599bdf43be6517a440fd41"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xdbd5e9a856a56c09b0f5b526e94b42576d3599b2"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x174eee3929fb3cd1bb6775413d588be0e02b9722"
  has: "73dbd5e9a856a56c09b0f5b526e94b42576d3599b2"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x174eee3929fb3cd1bb6775413d588be0e02b9722"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xd14e8467799bf7f19a735af214e8825b3c305d20"
  data: "0xde523cf3"
  reverts: true
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0x65ce92935ed65cf2e5482e96e894588d52fb23bc"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000174eee3929fb3cd1bb6775413d588be0e02b9722"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "can-change"
  call: "0x65ce92935ed65cf2e5482e96e894588d52fb23bc"
  fn: "owner()(address)"
  is: "0x7a10020a0540cb2e4200cfec04458614fcee6de1"
  says: "the owner of the Mailbox, who sets its default module, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x65ce92935ed65cf2e5482e96e894588d52fb23bc"
  data: "0xf794687a000000000000000000000000174eee3929fb3cd1bb6775413d588be0e02b9722"
  from: "0x7a10020a0540cb2e4200cfec04458614fcee6de1"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x65ce92935ed65cf2e5482e96e894588d52fb23bc"
  data: "0xf794687a000000000000000000000000174eee3929fb3cd1bb6775413d588be0e02b9722"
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
reviews: []
related: []
---

## What happens

This Hyperlane module decides whether a message from chain 202601 is genuine: its one validator must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives one key can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x174eee3929fb3cd1bb6775413d588be0e02b9722#code) names its one validator in its own code, so nothing can change it.
- [One route](https://etherscan.io/address/0xd14e8467799bf7f19a735af214e8825b3c305d20) accepts messages from chain 202601 through this module, the Mailbox's default for that chain.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module. They hold no priced token. No second module can pass the same messages, so the threshold that counts for the route is one. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x7a10020a, controls (setDefaultIsm on the Mailbox).

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x174eee3929fb3cd1bb6775413d588be0e02b9722: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
