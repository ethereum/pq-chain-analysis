---
id: staticmerklerootmultisigism-c40608a1-signer-quorum
format: 2
title: "Hyperlane module for Optimism trusts one of two ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys of two committees pass a message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc40608a1c1470c15e731998ce539f8dada7b72ee"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc40608a1c1470c15e731998ce539f8dada7b72ee#code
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
  call: "0xc40608a1c1470c15e731998ce539f8dada7b72ee"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x6f4cb8e96db5d44422a4495faa73fffb9d30e9e2", "0xe2593d205f5e7f74a50fa900824501084e092ebd"], 1]
  says: "the module names 2 validators and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xc40608a1c1470c15e731998ce539f8dada7b72ee"
  has: "0000000000000000000000006f4cb8e96db5d44422a4495faa73fffb9d30e9e2000000000000000000000000e2593d205f5e7f74a50fa900824501084e092ebd"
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
  bytecode: "0xc40608a1c1470c15e731998ce539f8dada7b72ee"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xc40608a1c1470c15e731998ce539f8dada7b72ee"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xdfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a343c5c484b617f781a0c3fd32b510e0c2574f10"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xa343c5c484b617f781a0c3fd32b510e0c2574f10"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dfa407edf065b7ecfd95c3c5f4c32f9f34a5fe8000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000056957f8b03fec07fc3a3396727a4956665536680000000000000000000000000c0d005bf99d73daf5a093417ef4446abd939ef15"
  says: "0xa343c5c4 wants two of its two modules, 0xc0d005bf among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xc0d005bf99d73daf5a093417ef4446abd939ef15"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dfa407edf065b7ecfd95c3c5f4c32f9f34a5fe8000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000001ddbd196d2b7c250e37b22cd5d09c8651ec04f8e"
  says: "for a message from Optimism, 0xc0d005bf hands the check to 0x1ddbd196"
  for:
  - evidence-2
- id: "step-3"
  call: "0x1ddbd196d2b7c250e37b22cd5d09c8651ec04f8e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dfa407edf065b7ecfd95c3c5f4c32f9f34a5fe8000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000542251d1171190a06356fe3a6a10f28de46e09d4000000000000000000000000c40608a1c1470c15e731998ce539f8dada7b72ee"
  says: "0x1ddbd196 wants one of its two modules, 0xc40608a1 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xdfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80"
  fn: "owner()(address)"
  is: "0xa9421c6f339ec414b7e77449986be9c2ae430c25"
  says: "the owner of the route, a Safe that needs one signature"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x542251d1171190a06356fe3a6a10f28de46e09d4"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000006f4cb8e96db5d44422a4495faa73fffb9d30e9e2000000000000000000000000e2593d205f5e7f74a50fa900824501084e092ebd"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xc0d005bf99d73daf5a093417ef4446abd939ef15"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000c40608a1c1470c15e731998ce539f8dada7b72ee"
  from: "0xa9421c6f339ec414b7e77449986be9c2ae430c25"
  is: "0x"
  says: "the owner of the routing module 0xc0d005bf names another module there for Optimism in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xc0d005bf99d73daf5a093417ef4446abd939ef15"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000c40608a1c1470c15e731998ce539f8dada7b72ee"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0xdfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80"
  fn: "interchainSecurityModule()(address)"
  is: "0xa343c5c484b617f781a0c3fd32b510e0c2574f10"
  says: "the route 0xdfa407ed names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xa343c5c484b617f781a0c3fd32b510e0c2574f10"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a000000000000000000000000ba6bbae1c1d25ffdd5bb74192d687a25d5e6532600000001000000000000000000000000dfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000056957f8b03fec07fc3a3396727a4956665536680000000000000000000000000c0d005bf99d73daf5a093417ef4446abd939ef15"
  says: "for a message from Optimism to it, 0xa343c5c4 passes the check on to 0xc0d005bf"
  for:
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
  claims: "75eb733a048a97ecffa8476b1ad0e1b940c571f5a317f5dbb3b63b14bfb426e0"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xa9421c6f, controls (set on the routing module 0xc0d005bf), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "042de347eb7f58fd6ddcc75d23511688dd2e72a1262ea33464e4ad3f4e25042a"
related: []
---

## What happens

This Hyperlane module decides whether a message from Optimism is genuine: one of its two validators must have signed it with ECDSA. One contract trusts it, together with a second committee. A quantum attacker who derives four keys across both can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xc40608a1c1470c15e731998ce539f8dada7b72ee#code) names its two validators and the threshold of one in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0xdfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80) accepts messages from Optimism through this module.
- [A second module](https://etherscan.io/address/0x542251d1171190a06356fe3a6a10f28de46e09d4) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x542251d1, with the same validators and the same threshold, so one validator key passes this module's part of the check. 1 of the route and chain pairs also wants a second committee (0x8d90ce9b); there four keys are needed in all. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xa9421c6f, controls (set on the routing module 0xc0d005bf), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xc40608a1c1470c15e731998ce539f8dada7b72ee: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
