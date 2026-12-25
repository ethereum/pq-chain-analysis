---
id: contract-c6af1195-signer-quorum
format: 2
title: "Hyperlane module for chain 14508 trusts four of seven ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Four forged keys pass any message; the Mailbox's owner can change the default module, and a route can name its own."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
  call: "0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x268c371c56d806cf9705dd806ba0f995d4e54999", "0x2c5837df8bdd96acc01fa5d787996a2bec6f9a08", "0x4c628300aff35103e094aac686db47fb1386135c", "0x8be84b0d7566e0fcc668925da3e516b75caff0e1", "0xacd8a29b5ac6a20816f1c3cbbbc08faec18b8512", "0xb1dcc7b7d9a3b9a51132f1b30bc8456e64019da1", "0xf79ea6dcc3ed7c213b35d140afd9bd91ac24100b"], 4]
  says: "validatorsAndThreshold returns the fixed validators and threshold"
  for:
  - evidence-1
  - what
- id: "tail"
  bytecode: "0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20"
  has: "000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000007000000000000000000000000268c371c56d806cf9705dd806ba0f995d4e549990000000000000000000000002c5837df8bdd96acc01fa5d787996a2bec6f9a080000000000000000000000004c628300aff35103e094aac686db47fb1386135c0000000000000000000000008be84b0d7566e0fcc668925da3e516b75caff0e1000000000000000000000000acd8a29b5ac6a20816f1c3cbbbc08faec18b8512000000000000000000000000b1dcc7b7d9a3b9a51132f1b30bc8456e64019da1000000000000000000000000f79ea6dcc3ed7c213b35d140afd9bd91ac24100b0000000000000000000000000000000000000000000000000000000000000140"
  says: "the clone tail encodes the validators and threshold"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x6580bd05a5eb816440020a42c97eff49cd54f982"
  has: "60015afa15"
  says: "the implementation calls ecrecover"
  for:
  - evidence-1
  - what
- id: "noowner"
  selector: "0x6580bd05a5eb816440020a42c97eff49cd54f982"
  fn: "owner()"
  absent: true
  says: "the implementation has no owner function"
  for:
  - notes
- id: "route-ism"
  call: "0x3e911cb18a09e4bb81330c17271a13d3e9fa815e"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0x45767896a25d8020b8f1a7191a4eef516ca885f4"
  data: "0x6e5f516e"
  is: "0x00000000000000000000000041ae9c3a746101f38f1521fc9e77260f6448cf01"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x41ae9c3a746101f38f1521fc9e77260f6448cf01"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000012f174a087aca588acdc6a0786d00b0c328dc998000000000000000000000000172c88d6ed819c3b121d3d6a6795f3cb38c896ea"
  says: "0x41ae9c3a wants two of its two modules, 0x172c88d6 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x172c88d6ed819c3b121d3d6a6795f3cb38c896ea"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000034c588eaf4cca882ebbc70de21ea84a7e7bc5cfd"
  says: "for a message from chain 14508, 0x172c88d6 hands the check to 0x34c588ea"
  for:
  - evidence-2
- id: "step-3"
  call: "0x34c588eaf4cca882ebbc70de21ea84a7e7bc5cfd"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000038ac0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003e911cb18a09e4bb81330c17271a13d3e9fa815e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a3c30a4979efdb489642a0a11d1bc527e01857d8000000000000000000000000c6af1195587ae082d0b9a3e072c7e41ff32f1e20"
  says: "0x34c588ea wants one of its two modules, 0xc6af1195 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-3e911c"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3e911cb18a09e4bb81330c17271a13d3e9fa815e"]
  is: "1000003"
  says: "the route 0x3e911cb1 holds 1 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x45767896a25d8020b8f1a7191a4eef516ca885f4"
  fn: "owner()(address)"
  is: "0xde94dd1289dbde810b46b8ea46068178d52dc68a"
  says: "the owner of the Mailbox, who sets its default module, a contract"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xa3c30a4979efdb489642a0a11d1bc527e01857d8"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000007000000000000000000000000268c371c56d806cf9705dd806ba0f995d4e549990000000000000000000000002c5837df8bdd96acc01fa5d787996a2bec6f9a080000000000000000000000004c628300aff35103e094aac686db47fb1386135c0000000000000000000000008be84b0d7566e0fcc668925da3e516b75caff0e1000000000000000000000000acd8a29b5ac6a20816f1c3cbbbc08faec18b8512000000000000000000000000b1dcc7b7d9a3b9a51132f1b30bc8456e64019da1000000000000000000000000f79ea6dcc3ed7c213b35d140afd9bd91ac24100b"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-c6af1195-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from chain 14508 is genuine: four of its seven validators must have signed it with ECDSA. One contract trusts it, and holds about $1. A quantum attacker who derives four keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20#code) names its seven validators and the threshold of four in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x3e911cb18a09e4bb81330c17271a13d3e9fa815e) holds 1 USDC and accepts messages from chain 14508 through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0xa3c30a4979efdb489642a0a11d1bc527e01857d8) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module. Value basis escrow: what those routes hold in ETH and priced tokens (). 1 of them holds a token with no price here: 1 USDC. An aggregation module wants one of two: this module or 0xa3c30a49, with the same validators and the same threshold, so four keys are enough for the route. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 406 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xc6af1195587ae082d0b9a3e072c7e41ff32f1e20: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
