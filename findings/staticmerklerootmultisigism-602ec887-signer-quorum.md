---
id: staticmerklerootmultisigism-602ec887-signer-quorum
format: 2
title: "Hyperlane module for LUKSO trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x602ec8873b65e6258cd6496414a77014642d76db"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x602ec8873b65e6258cd6496414a77014642d76db#code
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
  call: "0x602ec8873b65e6258cd6496414a77014642d76db"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x101ce77261245140a0871f9407d6233c8230ec47", "0xa5e953701dcddc5b958b5defb677a829d908df6d", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x602ec8873b65e6258cd6496414a77014642d76db"
  has: "000000000000000000000000101ce77261245140a0871f9407d6233c8230ec47000000000000000000000000a5e953701dcddc5b958b5defb677a829d908df6d000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  bytecode: "0x602ec8873b65e6258cd6496414a77014642d76db"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x602ec8873b65e6258cd6496414a77014642d76db"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x6ffbf42324e05fe6ce457a6ea5b43cb9263f6459"
  data: "0xde523cf3"
  is: "0x00000000000000000000000076061d613634ae070d50e26d248d519ccab57d59"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x76061d613634ae070d50e26d248d519ccab57d59"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006ffbf42324e05fe6ce457a6ea5b43cb9263f645900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000fc440a9c946bf4840623e4adf49646089361584a0000000000000000000000004037929e9c00723318edb00a0c43f12e5520500a"
  says: "0x76061d61 wants one of its two modules, 0xfc440a9c among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xfc440a9c946bf4840623e4adf49646089361584a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006ffbf42324e05fe6ce457a6ea5b43cb9263f645900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dc98a856fb9112894c2fe32267da8bf35645faf3000000000000000000000000f83b63d1c299336f8d64dad9ba79c01cf5086d03"
  says: "0xfc440a9c wants two of its two modules, 0xf83b63d1 among them"
  for:
  - evidence-2
- id: "step-3"
  call: "0xf83b63d1c299336f8d64dad9ba79c01cf5086d03"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006ffbf42324e05fe6ce457a6ea5b43cb9263f645900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000002300ce8c3170f987522d9839c79b4f1cc527f097"
  says: "for a message from LUKSO, 0xf83b63d1 hands the check to 0x2300ce8c"
  for:
  - evidence-2
- id: "step-4"
  call: "0x2300ce8c3170f987522d9839c79b4f1cc527f097"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006ffbf42324e05fe6ce457a6ea5b43cb9263f645900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000602ec8873b65e6258cd6496414a77014642d76db000000000000000000000000b1f99e482365d67a2593aa2b16dd1c24d0e4c009"
  says: "0x2300ce8c wants one of its two modules, 0x602ec887 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-6ffbf4"
  call: "0x97761f61736ec2d108a1b6826f5ee2e02d1b333e"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6ffbf42324e05fe6ce457a6ea5b43cb9263f6459"]
  is: "1800000000000000000"
  says: "the route 0x6ffbf423 holds 1.80 LYX"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x6ffbf42324e05fe6ce457a6ea5b43cb9263f6459"
  fn: "owner()(address)"
  is: "0x67e5855aa4d5786c086b7fc6b4203a5ea50e93f8"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xb1f99e482365d67a2593aa2b16dd1c24d0e4c009"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000101ce77261245140a0871f9407d6233c8230ec47000000000000000000000000a5e953701dcddc5b958b5defb677a829d908df6d000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xb53fdbdb650ef99b1055bcc149e923dd56f9e18f"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000602ec8873b65e6258cd6496414a77014642d76db"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the routing module 0xb53fdbdb names another module there for LUKSO in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xb53fdbdb650ef99b1055bcc149e923dd56f9e18f"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000602ec8873b65e6258cd6496414a77014642d76db"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xf83b63d1c299336f8d64dad9ba79c01cf5086d03"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000002a000000000000000000000000602ec8873b65e6258cd6496414a77014642d76db"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the routing module 0xf83b63d1 names another module there for LUKSO in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-ism"
  call: "0x6ffbf42324e05fe6ce457a6ea5b43cb9263f6459"
  fn: "interchainSecurityModule()(address)"
  is: "0x76061d613634ae070d50e26d248d519ccab57d59"
  says: "the route 0x6ffbf423 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x76061d613634ae070d50e26d248d519ccab57d59"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a0000000000000000000000006602dc9b6bd964c2a11bbda9b2275308d1bbc14f000000010000000000000000000000006ffbf42324e05fe6ce457a6ea5b43cb9263f6459000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000fc440a9c946bf4840623e4adf49646089361584a0000000000000000000000004037929e9c00723318edb00a0c43f12e5520500a"
  says: "for a message from LUKSO to it, 0x76061d61 passes the check on to 0xfc440a9c"
  for:
  - notes
- id: "sw-path-2"
  call: "0xfc440a9c946bf4840623e4adf49646089361584a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a0000000000000000000000006602dc9b6bd964c2a11bbda9b2275308d1bbc14f000000010000000000000000000000006ffbf42324e05fe6ce457a6ea5b43cb9263f6459000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000dc98a856fb9112894c2fe32267da8bf35645faf3000000000000000000000000f83b63d1c299336f8d64dad9ba79c01cf5086d03"
  says: "for a message from LUKSO to it, 0xfc440a9c passes the check on to 0xf83b63d1"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: two of three validators fixed in code; a route holds 1.80 LYX; one owner sets the routing modules both routes follow, and another account is refused."
  claims: "703a6c6388f3c4172d8ee6b01ee535424cf843f17845fab49d4cb1d187a4f8a6"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x3965ac3d, controls (set on the routing modules 0xb53fdbdb and 0xf83b63d1), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "66f8b57419b20e695b4ec951f6bf8960212caed5a5a24867ed4564abceeaa370"
related: []
---

## What happens

This Hyperlane module decides whether a message from LUKSO is genuine: two of its three validators must have signed it with ECDSA. Two contracts trust it. A quantum attacker who derives two keys can fake a message and take what they hold.

## Evidence

- [The module](https://etherscan.io/address/0x602ec8873b65e6258cd6496414a77014642d76db#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0x6ffbf42324e05fe6ce457a6ea5b43cb9263f6459) holds 1.80 LYX and accepts messages from LUKSO through this module.
- [A second module](https://etherscan.io/address/0xb1f99e482365d67a2593aa2b16dd1c24d0e4c009) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. They hold no priced token. One of them holds a token with no price here: 1.80 LYX. No module with an older card guards these routes. The card of 0xb1f99e48 counts the same routes. An aggregation module wants one of two: this module or 0xb1f99e48, with the same validators and the same threshold, so two validator keys are enough for the route named above. 1 of the route and chain pairs also wants a second committee (0x65b9b2ad); there three keys are needed in all. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x3965ac3d, controls (set on the routing modules 0xb53fdbdb and 0xf83b63d1), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x602ec8873b65e6258cd6496414a77014642d76db: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
