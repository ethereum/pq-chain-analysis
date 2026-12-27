---
id: staticmessageidmultisigism-ab483b62-signer-quorum
format: 2
title: "Hyperlane module for BOB trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xab483b624d00dcf8a88403493aec00e700fed3ae"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xab483b624d00dcf8a88403493aec00e700fed3ae#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 6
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
  call: "0xab483b624d00dcf8a88403493aec00e700fed3ae"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x227646cb36221030f3e14b9b09d70694efd08491"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xab483b624d00dcf8a88403493aec00e700fed3ae"
  has: "000000000000000000000000227646cb36221030f3e14b9b09d70694efd08491"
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
  bytecode: "0xab483b624d00dcf8a88403493aec00e700fed3ae"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xab483b624d00dcf8a88403493aec00e700fed3ae"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x93840e9885c6dedcc0e9f4440d3defe914b755c3"
  data: "0xde523cf3"
  is: "0x000000000000000000000000456d415a0399fc638be7adc2a83d7694e538dee1"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x456d415a0399fc638be7adc2a83d7694e538dee1"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000ed8801010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000093840e9885c6dedcc0e9f4440d3defe914b755c300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000001e6434089bd93049fe9088e18776b817e044817a"
  says: "for a message from BOB, 0x456d415a hands the check to 0x1e643408"
  for:
  - evidence-2
- id: "step-2"
  call: "0x1e6434089bd93049fe9088e18776b817e044817a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000ed8801010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000093840e9885c6dedcc0e9f4440d3defe914b755c300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000037c546e4ad667ca9a17d359bea6c0b5f22598d7a000000000000000000000000ab483b624d00dcf8a88403493aec00e700fed3ae"
  says: "0x1e643408 wants one of its two modules, 0xab483b62 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-93840e-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x93840e9885c6dedcc0e9f4440d3defe914b755c3"]
  is: "6000000"
  says: "the route 0x93840e98 holds 6.0000 USDT"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x93840e9885c6dedcc0e9f4440d3defe914b755c3"
  fn: "owner()(address)"
  is: "0x34d42b0acdfa33cfca6847b5280db425f1b75f74"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x37c546e4ad667ca9a17d359bea6c0b5f22598d7a"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000227646cb36221030f3e14b9b09d70694efd08491"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x456d415a0399fc638be7adc2a83d7694e538dee1"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000ed88000000000000000000000000ab483b624d00dcf8a88403493aec00e700fed3ae"
  from: "0x34d42b0acdfa33cfca6847b5280db425f1b75f74"
  is: "0x"
  says: "the owner of the routing module 0x456d415a names another module there for BOB in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x456d415a0399fc638be7adc2a83d7694e538dee1"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000ed88000000000000000000000000ab483b624d00dcf8a88403493aec00e700fed3ae"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x93840e9885c6dedcc0e9f4440d3defe914b755c3"
  fn: "interchainSecurityModule()(address)"
  is: "0x456d415a0399fc638be7adc2a83d7694e538dee1"
  says: "the route 0x93840e98 names its own module"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; the one route holds 6 USDT; one owner sets the routing module it follows, and another account is refused."
  claims: "6a9d69d124dc9a1988c64050409ed1359cf1e967be59160d329a8fc5c3536a02"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x34d42b0a, controls (set on the routing module 0x456d415a), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "f5ac72c44ed6857be8a3f024d81935652723a37ce2264b620373c2ca3952e605"
related: []
---

## What happens

This Hyperlane module decides whether a message from BOB is genuine: its one validator must have signed it with ECDSA. One contract trusts it, and holds about $6. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xab483b624d00dcf8a88403493aec00e700fed3ae#code) names its one validator in its own code, so nothing can change it.
- [One route](https://etherscan.io/address/0x93840e9885c6dedcc0e9f4440d3defe914b755c3) holds 6 USDT and accepts messages from BOB through this module.
- [A second module](https://etherscan.io/address/0x37c546e4ad667ca9a17d359bea6c0b5f22598d7a) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. Value basis escrow: what those routes hold in ETH and priced tokens (0x93840e98 6 USDT). No module with an older card guards these routes. The card of 0x37c546e4 counts the same routes. An aggregation module wants one of two: this module or 0x37c546e4, with the same validators and the same threshold, so one validator key is enough for the route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x34d42b0a, controls (set on the routing module 0x456d415a), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xab483b624d00dcf8a88403493aec00e700fed3ae: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
