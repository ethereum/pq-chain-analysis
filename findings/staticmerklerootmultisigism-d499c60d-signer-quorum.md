---
id: staticmerklerootmultisigism-d499c60d-signer-quorum
format: 2
title: "Hyperlane module for chain 6278 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd499c60df3d0ae916fea1887411740eed92afc84"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd499c60df3d0ae916fea1887411740eed92afc84#code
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
  call: "0xd499c60df3d0ae916fea1887411740eed92afc84"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x3b3d32a2bd4e7db655ddf1893649fc1ab0128d74"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xd499c60df3d0ae916fea1887411740eed92afc84"
  has: "0000000000000000000000003b3d32a2bd4e7db655ddf1893649fc1ab0128d74"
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
  bytecode: "0xd499c60df3d0ae916fea1887411740eed92afc84"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xd499c60df3d0ae916fea1887411740eed92afc84"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x77964604f58bdf600bfb19bfbdc13694e3ecc57b"
  data: "0xde523cf3"
  is: "0x0000000000000000000000001db546de35500cc4b65a18233b620039dacf2e22"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x1db546de35500cc4b65a18233b620039dacf2e22"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000188601010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000077964604f58bdf600bfb19bfbdc13694e3ecc57b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000695d32451ff099d3294e4037bd379ba7e0d30e80"
  says: "for a message from chain 6278, 0x1db546de hands the check to 0x695d3245"
  for:
  - evidence-2
- id: "step-2"
  call: "0x695d32451ff099d3294e4037bd379ba7e0d30e80"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000188601010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000077964604f58bdf600bfb19bfbdc13694e3ecc57b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f20d2d48a4f938e29edbefa33ff9e6bb9a93bef000000000000000000000000d499c60df3d0ae916fea1887411740eed92afc84"
  says: "0x695d3245 wants one of its two modules, 0xd499c60d among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0x77964604f58bdf600bfb19bfbdc13694e3ecc57b"
  fn: "owner()(address)"
  is: "0x3b3d32a2bd4e7db655ddf1893649fc1ab0128d74"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x0f20d2d48a4f938e29edbefa33ff9e6bb9a93bef"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000003b3d32a2bd4e7db655ddf1893649fc1ab0128d74"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x1db546de35500cc4b65a18233b620039dacf2e22"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001886000000000000000000000000d499c60df3d0ae916fea1887411740eed92afc84"
  from: "0x3b3d32a2bd4e7db655ddf1893649fc1ab0128d74"
  is: "0x"
  says: "the owner of the routing module 0x1db546de names another module there for chain 6278 in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x1db546de35500cc4b65a18233b620039dacf2e22"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001886000000000000000000000000d499c60df3d0ae916fea1887411740eed92afc84"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x77964604f58bdf600bfb19bfbdc13694e3ecc57b"
  fn: "interchainSecurityModule()(address)"
  is: "0x1db546de35500cc4b65a18233b620039dacf2e22"
  says: "the route 0x77964604 names its own module"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ae57-fad2-72d3-88bd-3e7743a35c35, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; one owner sets the routing module both routes follow, and another account is refused."
  claims: "737b368e30546bd1eb7d23cd8cfe1a13ee1a9a6099a23b9fce9c2bf4da2936c5"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x3b3d32a2, controls (set on the routing module 0x1db546de), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "b2f998e7b02759ba8d0c483c0f368a5f3b836537c2d411a46f81fcabcddad277"
related: []
---

## What happens

This Hyperlane module decides whether a message from chain 6278 is genuine: its one validator must have signed it with ECDSA. Two contracts trust it. A quantum attacker who derives one key can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xd499c60df3d0ae916fea1887411740eed92afc84#code) names its one validator in its own code, so nothing can change it.
- [One of them](https://etherscan.io/address/0x77964604f58bdf600bfb19bfbdc13694e3ecc57b) accepts messages from chain 6278 through this module.
- [A second module](https://etherscan.io/address/0x0f20d2d48a4f938e29edbefa33ff9e6bb9a93bef) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. They hold no priced token. No module with an older card guards these routes. The card of 0x0f20d2d4 counts the same routes. An aggregation module wants one of two: this module or 0x0f20d2d4, with the same validators and the same threshold, so one validator key is enough for the route named above. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x3b3d32a2, controls (set on the routing module 0x1db546de), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xd499c60df3d0ae916fea1887411740eed92afc84: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
