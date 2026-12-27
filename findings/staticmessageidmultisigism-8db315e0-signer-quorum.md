---
id: staticmessageidmultisigism-8db315e0-signer-quorum
format: 2
title: "Hyperlane module for Ancient8 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8db315e0ecc514410505d32e0434b4a99f11257b"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8db315e0ecc514410505d32e0434b4a99f11257b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 27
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
  call: "0x8db315e0ecc514410505d32e0434b4a99f11257b"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xbb5842ae0e05215b53df4787a29144efb7e67551"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x8db315e0ecc514410505d32e0434b4a99f11257b"
  has: "000000000000000000000000bb5842ae0e05215b53df4787a29144efb7e67551"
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
  bytecode: "0x8db315e0ecc514410505d32e0434b4a99f11257b"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x8db315e0ecc514410505d32e0434b4a99f11257b"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x9f5cf636b4f2dc6d83c9d21c8911876c235dbc9f"
  data: "0xde523cf3"
  is: "0x000000000000000000000000d17b4100cc66a2f1b9a452007ff26365aaeb7ec3"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xd17b4100cc66a2f1b9a452007ff26365aaeb7ec3"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000134fb5e380101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009f5cf636b4f2dc6d83c9d21c8911876c235dbc9f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000008db315e0ecc514410505d32e0434b4a99f11257b000000000000000000000000996bee5e613386018f130098e1922d43a6af1f17"
  says: "0xd17b4100 wants one of its two modules, 0x8db315e0 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-9f5cf6-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9f5cf636b4f2dc6d83c9d21c8911876c235dbc9f"]
  is: "26671500"
  says: "the route 0x9f5cf636 holds 26.6715 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x9f5cf636b4f2dc6d83c9d21c8911876c235dbc9f"
  fn: "owner()(address)"
  is: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x996bee5e613386018f130098e1922d43a6af1f17"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bb5842ae0e05215b53df4787a29144efb7e67551"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x9f5cf636b4f2dc6d83c9d21c8911876c235dbc9f"
  data: "0x0e72cc060000000000000000000000008db315e0ecc514410505d32e0434b4a99f11257b"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  is: "0x"
  says: "the owner of the route 0x9f5cf636 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x9f5cf636b4f2dc6d83c9d21c8911876c235dbc9f"
  data: "0x0e72cc060000000000000000000000008db315e0ecc514410505d32e0434b4a99f11257b"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; the one route holds 26.67 USDC; its owner names another module in one call, and another account is refused."
  claims: "3c7e42091977535be9d0ed56feb6e73f2ce0e2eaa7ae072b595e4325c5a35612"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xa7eccdb9, controls (setInterchainSecurityModule on 0x9f5cf636)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "3bf98d75a16e19e6e846a6d6e433c9afc6de7ac826d2c2b0dfd2a89872f6942c"
related: []
---

## What happens

This Hyperlane module decides whether a message from Ancient8 is genuine: its one validator must have signed it with ECDSA. One contract trusts it, and holds about $27. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x8db315e0ecc514410505d32e0434b4a99f11257b#code) names its one validator in its own code, so nothing can change it.
- [One route](https://etherscan.io/address/0x9f5cf636b4f2dc6d83c9d21c8911876c235dbc9f) holds 26.67 USDC and accepts messages from Ancient8 through this module.
- [A second module](https://etherscan.io/address/0x996bee5e613386018f130098e1922d43a6af1f17) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. Value basis escrow: what those routes hold in ETH and priced tokens (0x9f5cf636 26.67 USDC). No module with an older card guards these routes. The card of 0x996bee5e counts the same routes. An aggregation module wants one of two: this module or 0x996bee5e, with the same validators and the same threshold, so one validator key is enough for the route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xa7eccdb9, controls (setInterchainSecurityModule on 0x9f5cf636). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x8db315e0ecc514410505d32e0434b4a99f11257b: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
