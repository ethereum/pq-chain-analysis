---
id: staticmerklerootmultisigism-054b75b8-signer-quorum
format: 2
title: "Hyperlane module for Ancient8 trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x054b75b89da7a428c2bf1f6b5df33944167b785c"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x054b75b89da7a428c2bf1f6b5df33944167b785c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 5241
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
  call: "0x054b75b89da7a428c2bf1f6b5df33944167b785c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x95c7bf235837cb5a609fe6c95870410b9f68bcff", "0xa5a56e97fb46f0ac3a3d261e404acb998d9a6969", "0xbb5842ae0e05215b53df4787a29144efb7e67551"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x054b75b89da7a428c2bf1f6b5df33944167b785c"
  has: "00000000000000000000000095c7bf235837cb5a609fe6c95870410b9f68bcff000000000000000000000000a5a56e97fb46f0ac3a3d261e404acb998d9a6969000000000000000000000000bb5842ae0e05215b53df4787a29144efb7e67551"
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
  bytecode: "0x054b75b89da7a428c2bf1f6b5df33944167b785c"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x054b75b89da7a428c2bf1f6b5df33944167b785c"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x8b4192b9ad1fca440a5808641261e5289e6de95d"
  data: "0xde523cf3"
  is: "0x0000000000000000000000009c764df6bdd6b716cfadeaa348e1db146694f67f"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x9c764df6bdd6b716cfadeaa348e1db146694f67f"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000134fb5e380101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000008b4192b9ad1fca440a5808641261e5289e6de95d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000054b75b89da7a428c2bf1f6b5df33944167b785c000000000000000000000000d32513263eb3190c4da126fe418864904d9f4a32"
  says: "0x9c764df6 wants one of its two modules, 0x054b75b8 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-8b4192-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8b4192b9ad1fca440a5808641261e5289e6de95d"]
  is: "5242344910"
  says: "the route 0x8b4192b9 holds 5,242.3449 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x8b4192b9ad1fca440a5808641261e5289e6de95d"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xd32513263eb3190c4da126fe418864904d9f4a32"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000095c7bf235837cb5a609fe6c95870410b9f68bcff000000000000000000000000a5a56e97fb46f0ac3a3d261e404acb998d9a6969000000000000000000000000bb5842ae0e05215b53df4787a29144efb7e67551"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x8b4192b9ad1fca440a5808641261e5289e6de95d"
  data: "0x0e72cc06000000000000000000000000054b75b89da7a428c2bf1f6b5df33944167b785c"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the route 0x8b4192b9 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x8b4192b9ad1fca440a5808641261e5289e6de95d"
  data: "0x0e72cc06000000000000000000000000054b75b89da7a428c2bf1f6b5df33944167b785c"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: 2 of 3 validators fixed in code; the one route holds 5,242.34 USDC; its owner names another module in one call, and another account is refused."
  claims: "371c542f3588b02cc21c13bc9fd0d552f47aa630966e1bd71c6600c0914813d1"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x3965ac3d, controls (setInterchainSecurityModule on 0x8b4192b9)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "e77288796b61de70a2f21b59d75545499c6d493dc46c248f0156ecb13c03bd53"
related: []
---

## What happens

This Hyperlane module decides whether a message from Ancient8 is genuine: two of its three validators must have signed it with ECDSA. One contract trusts it, and holds about $5,240. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x054b75b89da7a428c2bf1f6b5df33944167b785c#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x8b4192b9ad1fca440a5808641261e5289e6de95d) holds 5,242.34 USDC and accepts messages from Ancient8 through this module.
- [A second module](https://etherscan.io/address/0xd32513263eb3190c4da126fe418864904d9f4a32) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. Value basis escrow: what those routes hold in ETH and priced tokens (0x8b4192b9 5,242.34 USDC). No module with an older card guards these routes. The card of 0xd3251326 counts the same routes. An aggregation module wants one of two: this module or 0xd3251326, with the same validators and the same threshold, so two validator keys are enough for the route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x3965ac3d, controls (setInterchainSecurityModule on 0x8b4192b9). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x054b75b89da7a428c2bf1f6b5df33944167b785c: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
