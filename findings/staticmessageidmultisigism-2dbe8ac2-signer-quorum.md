---
id: staticmessageidmultisigism-2dbe8ac2-signer-quorum
format: 2
title: "Hyperlane module for Stride trusts four of ten ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2dbe8ac257192a3bc72c448ba434ce11dde8c83a#code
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
  call: "0x2dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x38c7a4ca1273ead2e867d096adbcdd0e2acb21d8", "0x88f0e5528131b10e3463c4c68108217dd33462ac", "0xa3eaa1216827ad63dd9db43f6168258a89177990", "0x3f869c36110f00d10dc74cca3ac1fb133cf019ad", "0x502dc6135d16e74056f609fbaf76846814c197d3", "0xc36979780c1ad43275182600a61ce41f1c390fbe", "0x87460dced16a75aecdbffd4189111d30b099f5b0", "0xf54982134e52eb7253236943fbffe0886c5bde0c", "0x5937b7ce1029c3ec4bd8e1aacc0c0f9422654d7d", "0x3a446ed2923c08445af06e53f0acb558c0e0413c"], 4]
  says: "the module names 10 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x2dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  has: "00000000000000000000000038c7a4ca1273ead2e867d096adbcdd0e2acb21d800000000000000000000000088f0e5528131b10e3463c4c68108217dd33462ac000000000000000000000000a3eaa1216827ad63dd9db43f6168258a891779900000000000000000000000003f869c36110f00d10dc74cca3ac1fb133cf019ad000000000000000000000000502dc6135d16e74056f609fbaf76846814c197d3000000000000000000000000c36979780c1ad43275182600a61ce41f1c390fbe00000000000000000000000087460dced16a75aecdbffd4189111d30b099f5b0000000000000000000000000f54982134e52eb7253236943fbffe0886c5bde0c0000000000000000000000005937b7ce1029c3ec4bd8e1aacc0c0f9422654d7d0000000000000000000000003a446ed2923c08445af06e53f0acb558c0e0413c"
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
  bytecode: "0x2dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x2dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x48a612a6da945205a221e94bb9f40b0550cd2c4e"
  data: "0xde523cf3"
  is: "0x0000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "mints"
  call: "0x48a612a6da945205a221e94bb9f40b0550cd2c4e"
  fn: "symbol()(string)"
  is: "stTIA"
  says: "the token the route mints"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x48a612a6da945205a221e94bb9f40b0550cd2c4e"
  fn: "owner()(address)"
  is: "0xec00dbb4ca0a0fddb2dd3f02e3a37f253042d64a"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x48a612a6da945205a221e94bb9f40b0550cd2c4e"
  data: "0x0e72cc060000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  from: "0xec00dbb4ca0a0fddb2dd3f02e3a37f253042d64a"
  is: "0x"
  says: "the owner of the route 0x48a612a6 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x48a612a6da945205a221e94bb9f40b0550cd2c4e"
  data: "0x0e72cc060000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x89431e3047051fb40c8d745a3b4dab943fcd8b34"
  data: "0x0e72cc060000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  from: "0xec00dbb4ca0a0fddb2dd3f02e3a37f253042d64a"
  is: "0x"
  says: "the owner of the route 0x89431e30 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0xb9b2c73e26c5cb222625150920f10acb8735d8ef"
  data: "0x0e72cc060000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  from: "0xec00dbb4ca0a0fddb2dd3f02e3a37f253042d64a"
  is: "0x"
  says: "the owner of the route 0xb9b2c73e names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r1"
  call: "0x48a612a6da945205a221e94bb9f40b0550cd2c4e"
  data: "0x0e72cc060000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  from: "0xec00dbb4ca0a0fddb2dd3f02e3a37f253042d64a"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r1-other"
  call: "0x48a612a6da945205a221e94bb9f40b0550cd2c4e"
  data: "0x0e72cc060000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-r2"
  call: "0x89431e3047051fb40c8d745a3b4dab943fcd8b34"
  data: "0x0e72cc060000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  from: "0xec00dbb4ca0a0fddb2dd3f02e3a37f253042d64a"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r2-other"
  call: "0x89431e3047051fb40c8d745a3b4dab943fcd8b34"
  data: "0x0e72cc060000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-r3"
  call: "0xb9b2c73e26c5cb222625150920f10acb8735d8ef"
  data: "0x0e72cc060000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
  from: "0xec00dbb4ca0a0fddb2dd3f02e3a37f253042d64a"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-r3-other"
  call: "0xb9b2c73e26c5cb222625150920f10acb8735d8ef"
  data: "0x0e72cc060000000000000000000000002dbe8ac257192a3bc72c448ba434ce11dde8c83a"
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
- who: "skylenet:T-01a2ac94-7484-7463-bda3-2928bd827903, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-run at block 26,700,000 holds: the validators and threshold in the module's code, the path from the route to it, and the route owner's setter call that switches it while another account's call reverts."
  claims: "eddda399e810c4e6f11259476d3bc217d4e8f215cf455141f546cd39204e0cd5"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (all 3 routes belong to one owner, 0xec00dbb4, who names another module on each with one setter call); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "fb454be98fdb5aea2984c219a76a61bdd5a6f0ad5a5adb3c0ec928ba9582f48d"
related: []
---

## What happens

This Hyperlane module decides whether a message from Stride is genuine: four of its ten validators must have signed it with ECDSA. Three contracts trust it. A quantum attacker who derives four keys can fake a message and mint stTIA.

## Evidence

- [The module](https://etherscan.io/address/0x2dbe8ac257192a3bc72c448ba434ce11dde8c83a#code) names its ten validators and the threshold of four in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0x48a612a6da945205a221e94bb9f40b0550cd2c4e) mints stTIA and accepts messages from Stride through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module, 3 through a module of their own. They hold no priced token. 3 of them mint a token on a message, which no price here counts: stTIA, stTIA, TIA. No second module can pass the same messages, so the threshold that counts for the route is four. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): all 3 routes belong to one owner, 0xec00dbb4, who names another module on each with one setter call. Hyperlane's Safe 0x562dfaac isn't counted (R1/R2, the owner, 2026-12-25). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 502 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x2dbe8ac257192a3bc72c448ba434ce11dde8c83a: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: the routes' own owner decides, not Hyperlane's Safe (R1/R2, the owner, 2026-12-25; the owner's answer of 2026-12-25).
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
