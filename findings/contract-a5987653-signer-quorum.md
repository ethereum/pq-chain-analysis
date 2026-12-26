---
id: contract-a5987653-signer-quorum
format: 2
title: "Hyperlane module for chain 3501 and chain 3502 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa598765309cb7b463b287f92aa6ee89e0e6781aa"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa598765309cb7b463b287f92aa6ee89e0e6781aa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 2506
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
  call: "0xa598765309cb7b463b287f92aa6ee89e0e6781aa"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x22813ac6784460ab632dc500aaf84764c298a806"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xa598765309cb7b463b287f92aa6ee89e0e6781aa"
  has: "00000000000000000000000022813ac6784460ab632dc500aaf84764c298a806"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x0563e85803c0fafee1e9890c058aeb903bfcc417"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xa598765309cb7b463b287f92aa6ee89e0e6781aa"
  has: "730563e85803c0fafee1e9890c058aeb903bfcc417"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xa598765309cb7b463b287f92aa6ee89e0e6781aa"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x681fed0bb621e9f4654623b0ed621ccb164e878e"
  data: "0xde523cf3"
  is: "0x00000000000000000000000076556325692034ac9a468d695bf30355e1092b96"
  says: "the route names a module itself, and it is the Mailbox's default one"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0xac866b5a8119324e2b2ee5464973874dd534efca"
  data: "0x6e5f516e"
  is: "0x00000000000000000000000076556325692034ac9a468d695bf30355e1092b96"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x76556325692034ac9a468d695bf30355e1092b96"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000dad010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000681fed0bb621e9f4654623b0ed621ccb164e878e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000b74114b7b270d9057ab7ff5e0ab94b5741028244"
  says: "for a message from chain 3501, 0x76556325 hands the check to 0xb74114b7"
  for:
  - evidence-2
- id: "step-2"
  call: "0xb74114b7b270d9057ab7ff5e0ab94b5741028244"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000dad010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000681fed0bb621e9f4654623b0ed621ccb164e878e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a598765309cb7b463b287f92aa6ee89e0e6781aa000000000000000000000000f38274a3aac5059c1c2249b7cdf00730839b7c69"
  says: "0xb74114b7 wants one of its two modules, 0xa5987653 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-681fed-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x681fed0bb621e9f4654623b0ed621ccb164e878e"]
  is: "2509410100"
  says: "the route 0x681fed0b holds 2,509.4101 USDT"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xac866b5a8119324e2b2ee5464973874dd534efca"
  fn: "owner()(address)"
  is: "0x124f5438467d5d685bf3c54ecf13b1a535062f72"
  says: "the owner of the Mailbox, who sets its default module, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xf38274a3aac5059c1c2249b7cdf00730839b7c69"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000022813ac6784460ab632dc500aaf84764c298a806"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x58a098405b6a6a4888ec28b08a8820b84d860751"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000dae000000000000000000000000a598765309cb7b463b287f92aa6ee89e0e6781aa"
  from: "0x124f5438467d5d685bf3c54ecf13b1a535062f72"
  is: "0x"
  says: "the owner of the routing module 0x58a09840 names another module there for chain 3502 in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x58a098405b6a6a4888ec28b08a8820b84d860751"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000dae000000000000000000000000a598765309cb7b463b287f92aa6ee89e0e6781aa"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x681fed0bb621e9f4654623b0ed621ccb164e878e"
  data: "0x0e72cc06000000000000000000000000a598765309cb7b463b287f92aa6ee89e0e6781aa"
  from: "0x124f5438467d5d685bf3c54ecf13b1a535062f72"
  is: "0x"
  says: "the owner of the route 0x681fed0b names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-ism"
  call: "0x56122b44789d0824f07a6a6c451c23c9bd33af43"
  fn: "interchainSecurityModule()(address)"
  is: "0x58a098405b6a6a4888ec28b08a8820b84d860751"
  says: "the route 0x56122b44 names its own module"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; the largest route holds 2,509.41 USDT; one owner sets the routing module and the route's own module, and another account is refused."
  claims: "d7751d4fa266163f48b6c967ec182b3d99041a4b657debd079d204561a3edf4a"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x124f5438, controls (set on the routing module 0x58a09840 and setInterchainSecurityModule on 0x681fed0b), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "08be694bd5fa947126abe23a598d4e6319ecb7b6f71203122a6f8dbdb262f934"
related:
- contract-a5987653-fixed-signer
---

## What happens

This Hyperlane module decides whether messages from chain 3501 and chain 3502 are genuine: its one validator must have signed each with ECDSA. Three contracts trust it, and they hold about $2,510. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xa598765309cb7b463b287f92aa6ee89e0e6781aa#code) names its one validator in its own code, so nothing can change it.
- [The largest route](https://etherscan.io/address/0x681fed0bb621e9f4654623b0ed621ccb164e878e) holds 2,509.41 USDT and accepts messages from chain 3501 through this module. It names the Mailbox's default module itself.
- [A second module](https://etherscan.io/address/0xf38274a3aac5059c1c2249b7cdf00730839b7c69) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module, 3 by naming a module themselves. Value basis escrow: what those routes hold in ETH and priced tokens (0x681fed0b 2,509.41 USDT). One of them holds a token with no price here: 2,000 MVP. No module with an older card guards these routes. The card of 0xf38274a3 counts the same routes. One of them mints a token on a message, which no price here counts: WJFIN. An aggregation module wants one of two: this module or 0xf38274a3, with the same validators and the same threshold, so one validator key is enough for the largest route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x124f5438, controls (set on the routing module 0x58a09840 and setInterchainSecurityModule on 0x681fed0b), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xa598765309cb7b463b287f92aa6ee89e0e6781aa: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
