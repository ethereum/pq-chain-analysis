---
id: contract-f18ac348-signer-quorum
format: 2
title: "Hyperlane module for Binance Smart Chain and Sei trusts two ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xf18ac348017b9faf82748502420082caac66e986"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf18ac348017b9faf82748502420082caac66e986#code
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
  call: "0xf18ac348017b9faf82748502420082caac66e986"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0a2a1f2c339ed0e82e8f1433cf66f5d7ffa674fb", "0x56da18befe983f9d928a0ad6a581aa20ea69aaf5", "0x9e27d2cba81e462a1f4b6eeb646ced29ac5fdea7"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xf18ac348017b9faf82748502420082caac66e986"
  has: "0000000000000000000000000a2a1f2c339ed0e82e8f1433cf66f5d7ffa674fb00000000000000000000000056da18befe983f9d928a0ad6a581aa20ea69aaf50000000000000000000000009e27d2cba81e462a1f4b6eeb646ced29ac5fdea7"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x972fe7e1a25a5038703a4591f074ca1b05a7771f"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xf18ac348017b9faf82748502420082caac66e986"
  has: "73972fe7e1a25a5038703a4591f074ca1b05a7771f"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xf18ac348017b9faf82748502420082caac66e986"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x437d9daeab444812cf4c7828ce10e8dacde8c6f9"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0x611b0886d5f0ebe41df3cd57d29aff653061f2b0"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000f18ac348017b9faf82748502420082caac66e986"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "holds-437d9d-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x437d9daeab444812cf4c7828ce10e8dacde8c6f9"]
  is: "1891005"
  says: "the route 0x437d9dae holds 1.8910 USDT"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x611b0886d5f0ebe41df3cd57d29aff653061f2b0"
  fn: "owner()(address)"
  is: "0x8c9f5c276b224d4425fb5474108f8cea30fb3304"
  says: "the owner of the Mailbox, who sets its default module, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x611b0886d5f0ebe41df3cd57d29aff653061f2b0"
  data: "0xf794687a000000000000000000000000f18ac348017b9faf82748502420082caac66e986"
  from: "0x8c9f5c276b224d4425fb5474108f8cea30fb3304"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x611b0886d5f0ebe41df3cd57d29aff653061f2b0"
  data: "0xf794687a000000000000000000000000f18ac348017b9faf82748502420082caac66e986"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: two of three validators fixed in code; the route holds 1.89 USDT and follows its Mailbox's default, which the Mailbox's owner switches in one call, refused to another account."
  claims: "63d9591f7e601dcb584c9200cc826842f4727137ba3f743cd33b61471c23efd0"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x8c9f5c27, controls (setDefaultIsm on the Mailbox)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "2b327568d41663b80b92503fe114ff2dccd86397b400656b555dc3065150738d"
related: []
---

## What happens

This Hyperlane module decides whether messages from Binance Smart Chain and Sei are genuine: two of its three validators must have signed each with ECDSA. One contract trusts it, and holds about $2. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xf18ac348017b9faf82748502420082caac66e986#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x437d9daeab444812cf4c7828ce10e8dacde8c6f9) holds 1.89 USDT and accepts messages from Binance Smart Chain through this module, the Mailbox's default for that chain.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module. Value basis escrow: what those routes hold in ETH and priced tokens (0x437d9dae 1.89 USDT). No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is two. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x8c9f5c27, controls (setDefaultIsm on the Mailbox). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xf18ac348017b9faf82748502420082caac66e986: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
