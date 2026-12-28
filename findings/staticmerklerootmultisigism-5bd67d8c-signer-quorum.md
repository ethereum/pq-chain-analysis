---
id: staticmerklerootmultisigism-5bd67d8c-signer-quorum
format: 2
title: "Hyperlane module for chain 1404 trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5bd67d8c8991ad0b2c469fbbb989aa7913e2a868"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5bd67d8c8991ad0b2c469fbbb989aa7913e2a868#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 2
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
  call: "0x5bd67d8c8991ad0b2c469fbbb989aa7913e2a868"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x32a20a400c3f17790b1c341e31b32c9910d421d4", "0x406c0cf5ac3ec0e85d5e4f09c2e814583adb78dd", "0xad4d55d161c15f9e02dd044cd3299ca07b8fb89c"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x5bd67d8c8991ad0b2c469fbbb989aa7913e2a868"
  has: "00000000000000000000000032a20a400c3f17790b1c341e31b32c9910d421d4000000000000000000000000406c0cf5ac3ec0e85d5e4f09c2e814583adb78dd000000000000000000000000ad4d55d161c15f9e02dd044cd3299ca07b8fb89c"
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
  bytecode: "0x5bd67d8c8991ad0b2c469fbbb989aa7913e2a868"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x5bd67d8c8991ad0b2c469fbbb989aa7913e2a868"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x2f8fb824fd01e3157cb3b800214a4d9eeb0b998c"
  data: "0xde523cf3"
  is: "0x0000000000000000000000005bd67d8c8991ad0b2c469fbbb989aa7913e2a868"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "holds-2f8fb8-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2f8fb824fd01e3157cb3b800214a4d9eeb0b998c"]
  is: "2000000"
  says: "the route 0x2f8fb824 holds 2.0000 USDT"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x2f8fb824fd01e3157cb3b800214a4d9eeb0b998c"
  fn: "owner()(address)"
  is: "0x406c0cf5ac3ec0e85d5e4f09c2e814583adb78dd"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x2f8fb824fd01e3157cb3b800214a4d9eeb0b998c"
  data: "0x0e72cc060000000000000000000000005bd67d8c8991ad0b2c469fbbb989aa7913e2a868"
  from: "0x406c0cf5ac3ec0e85d5e4f09c2e814583adb78dd"
  is: "0x"
  says: "the owner of the route 0x2f8fb824 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x2f8fb824fd01e3157cb3b800214a4d9eeb0b998c"
  data: "0x0e72cc060000000000000000000000005bd67d8c8991ad0b2c469fbbb989aa7913e2a868"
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
- who: "skylenet:T-01a2ae57-fad2-72d3-88bd-3e7743a35c35, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: two of three validators fixed in code; the one route holds 2 USDT; its owner names another module in one call, and another account is refused."
  claims: "67af1e973ec7b41c35778d07c48f93026302bb8cf3ea4c9f33762884ffa5e4a5"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x406c0cf5, controls (setInterchainSecurityModule on 0x2f8fb824)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "c84c904d0cf67294f31460abd5e65d8d494b9b26f23c46a8abac3b86cbde9fde"
related: []
---

## What happens

This Hyperlane module decides whether a message from chain 1404 is genuine: two of its three validators must have signed it with ECDSA. One contract trusts it, and holds about $2. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x5bd67d8c8991ad0b2c469fbbb989aa7913e2a868#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x2f8fb824fd01e3157cb3b800214a4d9eeb0b998c) holds 2 USDT and accepts messages from chain 1404 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. Value basis escrow: what those routes hold in ETH and priced tokens (0x2f8fb824 2 USDT). No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is two. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x406c0cf5, controls (setInterchainSecurityModule on 0x2f8fb824). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x5bd67d8c8991ad0b2c469fbbb989aa7913e2a868: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
