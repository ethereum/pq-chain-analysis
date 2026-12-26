---
id: contract-a3c30a49-signer-quorum
format: 2
title: "Hyperlane module for chain 14508 trusts four of seven ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa3c30a4979efdb489642a0a11d1bc527e01857d8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa3c30a4979efdb489642a0a11d1bc527e01857d8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 11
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
  call: "0xa3c30a4979efdb489642a0a11d1bc527e01857d8"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x268c371c56d806cf9705dd806ba0f995d4e54999", "0x2c5837df8bdd96acc01fa5d787996a2bec6f9a08", "0x4c628300aff35103e094aac686db47fb1386135c", "0x8be84b0d7566e0fcc668925da3e516b75caff0e1", "0xacd8a29b5ac6a20816f1c3cbbbc08faec18b8512", "0xb1dcc7b7d9a3b9a51132f1b30bc8456e64019da1", "0xf79ea6dcc3ed7c213b35d140afd9bd91ac24100b"], 4]
  says: "the module names 7 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xa3c30a4979efdb489642a0a11d1bc527e01857d8"
  has: "000000000000000000000000268c371c56d806cf9705dd806ba0f995d4e549990000000000000000000000002c5837df8bdd96acc01fa5d787996a2bec6f9a080000000000000000000000004c628300aff35103e094aac686db47fb1386135c0000000000000000000000008be84b0d7566e0fcc668925da3e516b75caff0e1000000000000000000000000acd8a29b5ac6a20816f1c3cbbbc08faec18b8512000000000000000000000000b1dcc7b7d9a3b9a51132f1b30bc8456e64019da1000000000000000000000000f79ea6dcc3ed7c213b35d140afd9bd91ac24100b"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x207a153377dfd08dc937cdf91396cb68fca6b574"
  has: "600093849182805260015afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xa3c30a4979efdb489642a0a11d1bc527e01857d8"
  has: "73207a153377dfd08dc937cdf91396cb68fca6b574"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xa3c30a4979efdb489642a0a11d1bc527e01857d8"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x3e911cb18a09e4bb81330c17271a13d3e9fa815e"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0x45767896a25d8020b8f1a7191a4eef516ca885f4"
  data: "0x6e5f516e"
  is: "0x00000000000000000000000041ae9c3a746101f38f1521fc9e77260f6448cf01"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x41ae9c3a746101f38f1521fc9e77260f6448cf01"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000012f174a087aca588acdc6a0786d00b0c328dc998000000000000000000000000172c88d6ed819c3b121d3d6a6795f3cb38c896ea"
  says: "0x41ae9c3a wants two of its two modules, 0x172c88d6 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x172c88d6ed819c3b121d3d6a6795f3cb38c896ea"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000034c588eaf4cca882ebbc70de21ea84a7e7bc5cfd"
  says: "for a message from chain 14508, 0x172c88d6 hands the check to 0x34c588ea"
  for:
  - evidence-2
- id: "step-3"
  call: "0x34c588eaf4cca882ebbc70de21ea84a7e7bc5cfd"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a3c30a4979efdb489642a0a11d1bc527e01857d8000000000000000000000000c6af1195587ae082d0b9a3e072c7e41ff32f1e20"
  says: "0x34c588ea wants one of its two modules, 0xa3c30a49 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-3e911c"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3e911cb18a09e4bb81330c17271a13d3e9fa815e"]
  is: "1000003"
  says: "the route 0x3e911cb1 holds 1 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x45767896a25d8020b8f1a7191a4eef516ca885f4"
  fn: "owner()(address)"
  is: "0xde94dd1289dbde810b46b8ea46068178d52dc68a"
  says: "the owner of the Mailbox, who sets its default module, a contract"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000007000000000000000000000000268c371c56d806cf9705dd806ba0f995d4e549990000000000000000000000002c5837df8bdd96acc01fa5d787996a2bec6f9a080000000000000000000000004c628300aff35103e094aac686db47fb1386135c0000000000000000000000008be84b0d7566e0fcc668925da3e516b75caff0e1000000000000000000000000acd8a29b5ac6a20816f1c3cbbbc08faec18b8512000000000000000000000000b1dcc7b7d9a3b9a51132f1b30bc8456e64019da1000000000000000000000000f79ea6dcc3ed7c213b35d140afd9bd91ac24100b"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "r1-vault"
  call: "0xfe81d1d1710212bac0b90a5291bccf1450eb52cd"
  fn: "maxWithdraw(address)(uint256)"
  args: ["0x3e911cb18a09e4bb81330c17271a13d3e9fa815e"]
  is: "10159854"
  says: "the route 0x3e911cb1 can withdraw 10.16 USDC from the vault 0xfe81d1d1"
  for:
  - what
  - evidence-2
  - notes
- id: "r1-step-1"
  call: "0x41ae9c3a746101f38f1521fc9e77260f6448cf01"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000012f174a087aca588acdc6a0786d00b0c328dc998000000000000000000000000172c88d6ed819c3b121d3d6a6795f3cb38c896ea"
  says: "0x41ae9c3a wants two of its two modules, 0x172c88d6 among them"
  for:
  - notes
- id: "r1-step-2"
  call: "0x172c88d6ed819c3b121d3d6a6795f3cb38c896ea"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x00000000000000000000000034c588eaf4cca882ebbc70de21ea84a7e7bc5cfd"
  says: "for a message from chain 14508 to that route, 0x172c88d6 hands the check to 0x34c588ea"
  for:
  - notes
- id: "r1-step-3"
  call: "0x34c588eaf4cca882ebbc70de21ea84a7e7bc5cfd"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a3c30a4979efdb489642a0a11d1bc527e01857d8000000000000000000000000c6af1195587ae082d0b9a3e072c7e41ff32f1e20"
  says: "0x34c588ea wants one of its two modules, 0xa3c30a49 among them"
  for:
  - notes
- id: "sw-1"
  call: "0x172c88d6ed819c3b121d3d6a6795f3cb38c896ea"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000038ac000000000000000000000000a3c30a4979efdb489642a0a11d1bc527e01857d8"
  from: "0xde94dd1289dbde810b46b8ea46068178d52dc68a"
  is: "0x"
  says: "the owner of the routing module 0x172c88d6 names another module there for chain 14508 in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x172c88d6ed819c3b121d3d6a6795f3cb38c896ea"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000038ac000000000000000000000000a3c30a4979efdb489642a0a11d1bc527e01857d8"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: 4 of 7 validators fixed in code; the route draws 10.16 USDC from a vault; the owner of its Mailbox's routing module switches it in one call, refused to another account."
  claims: "2eb1989442a4c49905a3ec09642a48da158b39b8ffe6bc074f627292cdbf0127"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xde94dd12, controls (set on the routing module 0x172c88d6)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "f5b23b233161253c6273812c68b82774759fd9970e4a4284da4c286b66d45fad"
related: []
---

## What happens

This Hyperlane module checks messages from chain 14508: four of its seven validators must sign each with ECDSA. One contract trusts it, and about $11 stands behind it, most of it USDC in a vault. A quantum attacker with four keys can fake a message and take it.

## Evidence

- [The module](https://etherscan.io/address/0xa3c30a4979efdb489642a0a11d1bc527e01857d8#code) names its seven validators and the threshold of four in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x3e911cb18a09e4bb81330c17271a13d3e9fa815e) takes its tokens from [a vault](https://etherscan.io/address/0xfe81d1d1710212bac0b90a5291bccf1450eb52cd), where it has 10.16 USDC, on a message from chain 14508 that this module passes.
- [A second module](https://etherscan.io/address/0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module. Value basis escrow: what those routes hold in ETH and priced tokens, about $1 in all. Don't add this value to others: other modules' cards count the same routes. An aggregation module wants one of two: this module or 0xc6af1195, with the same validators and the same threshold, so four validator keys are enough for the route. The value also counts what routes release from elsewhere: 0x3e911cb1 takes tokens from the vault 0xfe81d1d1 (10.16 USDC). Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xde94dd12, controls (set on the routing module 0x172c88d6). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 406 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xa3c30a4979efdb489642a0a11d1bc527e01857d8: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
