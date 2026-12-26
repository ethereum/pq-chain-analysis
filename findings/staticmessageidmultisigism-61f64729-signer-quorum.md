---
id: staticmessageidmultisigism-61f64729-signer-quorum
format: 2
title: "Hyperlane module for chain 771144 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x61f64729862af11d462ec33810a5d024f3a05d22"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x61f64729862af11d462ec33810a5d024f3a05d22#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 21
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
  call: "0x61f64729862af11d462ec33810a5d024f3a05d22"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x185cfb883c1671e5f7eae7dcc431f21b6ff5f9e6"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x61f64729862af11d462ec33810a5d024f3a05d22"
  has: "000000000000000000000000185cfb883c1671e5f7eae7dcc431f21b6ff5f9e6"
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
  bytecode: "0x61f64729862af11d462ec33810a5d024f3a05d22"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x61f64729862af11d462ec33810a5d024f3a05d22"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xa359a2e7a24770795edb62d356d2c968f5c2b166"
  data: "0xde523cf3"
  is: "0x00000000000000000000000061f64729862af11d462ec33810a5d024f3a05d22"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "holds-a359a2-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xa359a2e7a24770795edb62d356d2c968f5c2b166"]
  is: "13679831706147745"
  says: "the route 0xa359a2e7 holds 0.0137 ETH"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xa359a2e7a24770795edb62d356d2c968f5c2b166"
  fn: "owner()(address)"
  is: "0x30bd212bf82d0158ca798058972862de3acae615"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0xa359a2e7a24770795edb62d356d2c968f5c2b166"
  data: "0x0e72cc0600000000000000000000000061f64729862af11d462ec33810a5d024f3a05d22"
  from: "0x30bd212bf82d0158ca798058972862de3acae615"
  is: "0x"
  says: "the owner of the route 0xa359a2e7 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xa359a2e7a24770795edb62d356d2c968f5c2b166"
  data: "0x0e72cc0600000000000000000000000061f64729862af11d462ec33810a5d024f3a05d22"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; the one route holds 0.0137 ETH; its owner names another module in one call, and another account is refused."
  claims: "f8567d1db821f67bf017b100427f76cbba919ece7d1dec76ec9e9dc4adc8663b"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x30bd212b, controls (setInterchainSecurityModule on 0xa359a2e7)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "7030cfd1b00db70809e6ebbe79836f6a9b61bee614796bb92fde6c0ea8cefbea"
related:
- contract-61f64729-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from chain 771144 is genuine: its one validator must have signed it with ECDSA. One contract trusts it, and holds about $21. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x61f64729862af11d462ec33810a5d024f3a05d22#code) names its one validator in its own code, so nothing can change it.
- [One route](https://etherscan.io/address/0xa359a2e7a24770795edb62d356d2c968f5c2b166) holds 0.0137 ETH and accepts messages from chain 771144 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. Value basis escrow: what those routes hold in ETH and priced tokens (0xa359a2e7 0.0137 ETH). No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is one. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x30bd212b, controls (setInterchainSecurityModule on 0xa359a2e7). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x61f64729862af11d462ec33810a5d024f3a05d22: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
