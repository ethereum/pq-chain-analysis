---
id: staticmessageidmultisigism-c47bf243-signer-quorum
format: 2
title: "Hyperlane module for three chains trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc47bf2437f9200c594ea07402bacd0d04ead9b69"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc47bf2437f9200c594ea07402bacd0d04ead9b69#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 1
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
  call: "0xc47bf2437f9200c594ea07402bacd0d04ead9b69"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x343518d9f82e2aae0285253bd14a2a7e4c90fcc8"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xc47bf2437f9200c594ea07402bacd0d04ead9b69"
  has: "000000000000000000000000343518d9f82e2aae0285253bd14a2a7e4c90fcc8"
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
  bytecode: "0xc47bf2437f9200c594ea07402bacd0d04ead9b69"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xc47bf2437f9200c594ea07402bacd0d04ead9b69"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x53189234cf3420ad3ff755392152e87f61f6a0dc"
  data: "0xde523cf3"
  is: "0x000000000000000000000000c47bf2437f9200c594ea07402bacd0d04ead9b69"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "can-change"
  call: "0x53189234cf3420ad3ff755392152e87f61f6a0dc"
  fn: "owner()(address)"
  is: "0x343d6a582ee6430da8a63909aef66735dda0ef6f"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x53189234cf3420ad3ff755392152e87f61f6a0dc"
  data: "0x0e72cc06000000000000000000000000c47bf2437f9200c594ea07402bacd0d04ead9b69"
  from: "0x343d6a582ee6430da8a63909aef66735dda0ef6f"
  is: "0x"
  says: "the owner of the route 0x53189234 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x53189234cf3420ad3ff755392152e87f61f6a0dc"
  data: "0x0e72cc06000000000000000000000000c47bf2437f9200c594ea07402bacd0d04ead9b69"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xf84354ff045ab38c5adce408baa2a6d4950c8720"
  data: "0x0e72cc06000000000000000000000000c47bf2437f9200c594ea07402bacd0d04ead9b69"
  from: "0x343d6a582ee6430da8a63909aef66735dda0ef6f"
  is: "0x"
  says: "the owner of the route 0xf84354ff names another module in one call"
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; one owner names another module on both routes in one call each, and another account is refused."
  claims: "e21529457c19af85fbc36bdd00f7b30697ab9a15d67d397cbf2dfdf83c0f157e"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x343d6a58, controls (setInterchainSecurityModule on 0x53189234 and 0xf84354ff)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "ea11b832507a533ac5d6ff1cdb94932eaacffd80a699b75b6524383ecae0e698"
related: []
---

## What happens

This Hyperlane module decides whether messages from three chains are genuine: its one validator must have signed each with ECDSA. Two contracts trust it, and they hold about $1. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xc47bf2437f9200c594ea07402bacd0d04ead9b69#code) names its one validator in its own code, so nothing can change it.
- [The largest route](https://etherscan.io/address/0x53189234cf3420ad3ff755392152e87f61f6a0dc) accepts messages from Polygon through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens, about $1 in all. No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is one. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x343d6a58, controls (setInterchainSecurityModule on 0x53189234 and 0xf84354ff). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xc47bf2437f9200c594ea07402bacd0d04ead9b69: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
