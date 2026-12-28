---
id: staticmerklerootmultisigism-c9a7b67f-signer-quorum
format: 2
title: "Hyperlane module for Injective EVM trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc9a7b67fc43b377183b9e4ca9ba6b884ca691288"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9a7b67fc43b377183b9e4ca9ba6b884ca691288#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 44050
  whose: users
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0xc9a7b67fc43b377183b9e4ca9ba6b884ca691288"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xf9e35ee88e4448a3673b4676a4e153e3584a08eb"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xc9a7b67fc43b377183b9e4ca9ba6b884ca691288"
  has: "000000000000000000000000f9e35ee88e4448a3673b4676a4e153e3584a08eb"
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
  bytecode: "0xc9a7b67fc43b377183b9e4ca9ba6b884ca691288"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xc9a7b67fc43b377183b9e4ca9ba6b884ca691288"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xab852e67bf03e74c89af67c4ba97dd1088d3da19"
  data: "0xde523cf3"
  is: "0x000000000000000000000000e5072fc58d92adc51f966961bc193a3c06f8df9d"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xe5072fc58d92adc51f966961bc193a3c06f8df9d"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000009dd010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ab852e67bf03e74c89af67c4ba97dd1088d3da1900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000b6d699e5fcf6137860d311e8f223205a23b33b1"
  says: "for a message from Injective EVM, 0xe5072fc5 hands the check to 0x0b6d699e"
  for:
  - evidence-2
- id: "step-2"
  call: "0x0b6d699e5fcf6137860d311e8f223205a23b33b1"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000009dd010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ab852e67bf03e74c89af67c4ba97dd1088d3da1900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a394ef39906694b4f09a27a2868666c186d219d2000000000000000000000000c9a7b67fc43b377183b9e4ca9ba6b884ca691288"
  says: "0x0b6d699e wants one of its two modules, 0xc9a7b67f among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-ab852e-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xab852e67bf03e74c89af67c4ba97dd1088d3da19"]
  is: "25184011282"
  says: "the route 0xab852e67 holds 25,184.0113 USDT"
  for:
  - what
  - evidence-2
- id: "holds-ed5672-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xed56728fb977b0bbdacf65bcdd5e17bb7e84504f"]
  is: "18900079292"
  says: "the route 0xed56728f holds 18,900.0793 USDC"
  for:
  - what
- id: "can-change"
  call: "0xab852e67bf03e74c89af67c4ba97dd1088d3da19"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xa394ef39906694b4f09a27a2868666c186d219d2"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f9e35ee88e4448a3673b4676a4e153e3584a08eb"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xe5072fc58d92adc51f966961bc193a3c06f8df9d"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000009dd000000000000000000000000c9a7b67fc43b377183b9e4ca9ba6b884ca691288"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the routing module 0xe5072fc5 names another module there for Injective EVM in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xe5072fc58d92adc51f966961bc193a3c06f8df9d"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000009dd000000000000000000000000c9a7b67fc43b377183b9e4ca9ba6b884ca691288"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0xed56728fb977b0bbdacf65bcdd5e17bb7e84504f"
  fn: "interchainSecurityModule()(address)"
  is: "0xe5072fc58d92adc51f966961bc193a3c06f8df9d"
  says: "the route 0xed56728f names its own module"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; the largest route holds 25,184.01 USDT; one owner sets the routing module both routes follow, and another account is refused."
  claims: "c04ec7ff647fe5cbe626f70a15837bfa47d3f90a0f7dafb9f925aa272c566a73"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x3965ac3d, controls (set on the routing module 0xe5072fc5), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "f3c14e06dda7ba6865111e9b06cbfff7bea36fe84fd6a7988821f4131f6c2cfc"
related: []
---

## What happens

This Hyperlane module decides whether a message from Injective EVM is genuine: its one validator must have signed it with ECDSA. Two contracts trust it, and they hold about $44,000. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xc9a7b67fc43b377183b9e4ca9ba6b884ca691288#code) names its one validator in its own code, so nothing can change it.
- [The largest route](https://etherscan.io/address/0xab852e67bf03e74c89af67c4ba97dd1088d3da19) holds 25,184.01 USDT and accepts messages from Injective EVM through this module.
- [A second module](https://etherscan.io/address/0xa394ef39906694b4f09a27a2868666c186d219d2) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xab852e67 25,184.01 USDT; 0xed56728f 18,900.08 USDC). No module with an older card guards these routes. The card of 0xa394ef39 counts the same routes. An aggregation module wants one of two: this module or 0xa394ef39, with the same validators and the same threshold, so one validator key is enough for the largest route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x3965ac3d, controls (set on the routing module 0xe5072fc5), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xc9a7b67fc43b377183b9e4ca9ba6b884ca691288: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
