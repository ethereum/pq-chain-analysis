---
id: staticmerklerootmultisigism-65b9b2ad-signer-quorum
format: 2
title: "Hyperlane module for LUKSO trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "Three forged keys of two committees pass a message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x65b9b2ad51e38cdc8e62dd0c3c19995267dc177c"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x65b9b2ad51e38cdc8e62dd0c3c19995267dc177c#code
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
  call: "0x65b9b2ad51e38cdc8e62dd0c3c19995267dc177c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x936b6a667e4334ca58e09a7c3d0d0265d1432a8c"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x65b9b2ad51e38cdc8e62dd0c3c19995267dc177c"
  has: "000000000000000000000000936b6a667e4334ca58e09a7c3d0d0265d1432a8c"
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
  bytecode: "0x65b9b2ad51e38cdc8e62dd0c3c19995267dc177c"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x65b9b2ad51e38cdc8e62dd0c3c19995267dc177c"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xda88228ffe15a4289cf3de0073501dfe25f0dcbf"
  data: "0xde523cf3"
  is: "0x00000000000000000000000010c82311163218d6ec8cfb42a6441f1794b5b579"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x10c82311163218d6ec8cfb42a6441f1794b5b579"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000002a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000da88228ffe15a4289cf3de0073501dfe25f0dcbf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000300000000000000000000000054f42816229f0022c2ecd4d05c9f823a9d7f309300000000000000000000000065b9b2ad51e38cdc8e62dd0c3c19995267dc177c000000000000000000000000f59f09c08e4ae8b510c8e6b0f56024e583cad0df"
  says: "0x10c82311 wants three of its three modules, 0x65b9b2ad among them"
  for:
  - evidence-2
- id: "can-change"
  call: "0xda88228ffe15a4289cf3de0073501dfe25f0dcbf"
  fn: "owner()(address)"
  is: "0x67e5855aa4d5786c086b7fc6b4203a5ea50e93f8"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0xda88228ffe15a4289cf3de0073501dfe25f0dcbf"
  data: "0x0e72cc0600000000000000000000000065b9b2ad51e38cdc8e62dd0c3c19995267dc177c"
  from: "0x67e5855aa4d5786c086b7fc6b4203a5ea50e93f8"
  is: "0x"
  says: "the owner of the route 0xda88228f names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xda88228ffe15a4289cf3de0073501dfe25f0dcbf"
  data: "0x0e72cc0600000000000000000000000065b9b2ad51e38cdc8e62dd0c3c19995267dc177c"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code, beside a second committee on the one route; the route's owner names another module in one call, and another account is refused."
  claims: "124142dd6bd71b72409f8f5df33d260cf29ea36d694f589073d68126340e5b23"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x67e5855a, controls (setInterchainSecurityModule on 0xda88228f)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "87ecfe070a812a1ed7530d7b9ce930c6462fe8197099dec517b356eed22f594a"
related: []
---

## What happens

This Hyperlane module decides whether a message from LUKSO is genuine: its one validator must have signed it with ECDSA. One contract trusts it, together with a second committee. A quantum attacker who derives three keys across both can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x65b9b2ad51e38cdc8e62dd0c3c19995267dc177c#code) names its one validator in its own code, so nothing can change it.
- [One route](https://etherscan.io/address/0xda88228ffe15a4289cf3de0073501dfe25f0dcbf) accepts messages from LUKSO through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. They hold no priced token. No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is three. 1 of the route and chain pairs also wants a second committee (0x602ec887); there three keys are needed in all. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x67e5855a, controls (setInterchainSecurityModule on 0xda88228f). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x65b9b2ad51e38cdc8e62dd0c3c19995267dc177c: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
