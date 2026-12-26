---
id: staticmessageidmultisigism-21263056-signer-quorum
format: 2
title: "Hyperlane module for Base trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x21263056729656eed23327aa62a7c3da0b7a728e"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x21263056729656eed23327aa62a7c3da0b7a728e#code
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
  call: "0x21263056729656eed23327aa62a7c3da0b7a728e"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xb07768d6efcd4b632097a202171fb8bd21166f9e"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x21263056729656eed23327aa62a7c3da0b7a728e"
  has: "000000000000000000000000b07768d6efcd4b632097a202171fb8bd21166f9e"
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
  bytecode: "0x21263056729656eed23327aa62a7c3da0b7a728e"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x21263056729656eed23327aa62a7c3da0b7a728e"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x6c94b1c1bcd9f4a1ce9d76bb95447521231e2bd9"
  data: "0xde523cf3"
  is: "0x00000000000000000000000021263056729656eed23327aa62a7c3da0b7a728e"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "can-change"
  call: "0x6c94b1c1bcd9f4a1ce9d76bb95447521231e2bd9"
  fn: "owner()(address)"
  is: "0x172295445113a63f439a10e524c5779f470f31d9"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x6c94b1c1bcd9f4a1ce9d76bb95447521231e2bd9"
  data: "0x0e72cc0600000000000000000000000021263056729656eed23327aa62a7c3da0b7a728e"
  from: "0x172295445113a63f439a10e524c5779f470f31d9"
  is: "0x"
  says: "the owner of the route 0x6c94b1c1 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x6c94b1c1bcd9f4a1ce9d76bb95447521231e2bd9"
  data: "0x0e72cc0600000000000000000000000021263056729656eed23327aa62a7c3da0b7a728e"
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
  claims: "e91b73da9357392cce1da8edec89673b5a81fcb28664ca9e0699a299359692de"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x17229544, controls (setInterchainSecurityModule on 0x6c94b1c1)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "1d28e731feb0a7f20f9363511c26c1786e30aee0b75345df22fd63378acf8cf5"
related: []
---

## What happens

This Hyperlane module decides whether a message from Base is genuine: its one validator must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives one key can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x21263056729656eed23327aa62a7c3da0b7a728e#code) names its one validator in its own code, so nothing can change it.
- [One route](https://etherscan.io/address/0x6c94b1c1bcd9f4a1ce9d76bb95447521231e2bd9) accepts messages from Base through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. No second module can pass the same messages, so the threshold that counts for the route is one. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x17229544, controls (setInterchainSecurityModule on 0x6c94b1c1). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x21263056729656eed23327aa62a7c3da0b7a728e: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
