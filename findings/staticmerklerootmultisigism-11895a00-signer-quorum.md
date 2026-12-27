---
id: staticmerklerootmultisigism-11895a00-signer-quorum
format: 2
title: "Hyperlane module for BOB trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x11895a00581126404d055b9439e9a8570a8e2968"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x11895a00581126404d055b9439e9a8570a8e2968#code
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
  call: "0x11895a00581126404d055b9439e9a8570a8e2968"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x20f283be1eb0e81e22f51705dcb79883cfdd34aa", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x53d2738453c222e49c556d937bcef3f80f1c2eec", "0xb574b2b5822a8cb9ca071e7d43865694f23b0bde", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x11895a00581126404d055b9439e9a8570a8e2968"
  has: "00000000000000000000000020f283be1eb0e81e22f51705dcb79883cfdd34aa0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000053d2738453c222e49c556d937bcef3f80f1c2eec000000000000000000000000b574b2b5822a8cb9ca071e7d43865694f23b0bde000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  bytecode: "0x11895a00581126404d055b9439e9a8570a8e2968"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x11895a00581126404d055b9439e9a8570a8e2968"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0xde523cf3"
  is: "0x000000000000000000000000f5b0e5dbc75982a44025253612f98fbab146d161"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000ed880101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "0xf5b0e5db wants two of its two modules, 0xff641195 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000ed880101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e74cfcea5da1c29e48880dc6a5117ee1862be518"
  says: "for a message from BOB, 0xff641195 hands the check to 0xe74cfcea"
  for:
  - evidence-2
- id: "step-3"
  call: "0xe74cfcea5da1c29e48880dc6a5117ee1862be518"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000ed880101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000011895a00581126404d055b9439e9a8570a8e29680000000000000000000000004dd81d73037fcba5d51030936fa31a06bc787ba5"
  says: "0xe74cfcea wants one of its two modules, 0x11895a00 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  fn: "owner()(address)"
  is: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  says: "the owner of the route, a Safe that needs one signature"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x4dd81d73037fcba5d51030936fa31a06bc787ba5"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000500000000000000000000000020f283be1eb0e81e22f51705dcb79883cfdd34aa0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000053d2738453c222e49c556d937bcef3f80f1c2eec000000000000000000000000b574b2b5822a8cb9ca071e7d43865694f23b0bde000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000ed8800000000000000000000000011895a00581126404d055b9439e9a8570a8e2968"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the routing module 0xff641195 names another module there for BOB in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000ed8800000000000000000000000011895a00581126404d055b9439e9a8570a8e2968"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  fn: "interchainSecurityModule()(address)"
  is: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  says: "the route 0x6e34d5f4 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000ed880000000000000000000000007eea1b5cb63d418084e23119b52cf99588760418000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e742480000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "for a message from BOB to it, 0xf5b0e5db passes the check on to 0xff641195"
  for:
  - notes
- id: "sw-route"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc0600000000000000000000000011895a00581126404d055b9439e9a8570a8e2968"
  from: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-route-other"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc0600000000000000000000000011895a00581126404d055b9439e9a8570a8e2968"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; the route's own owner names another module in one call and another account cannot, so LOW; the Safe on the path isn't counted (R1/R2, 2026-12-25)."
  claims: "b06b0c3ad1180c9e4a832b5878da382566c61281d52ea164cd6a243d70b2eac3"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (the route's own owner, 0xdbf7e43f, can name another module with one setter call); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "e3462e5b2cec61a94bb18d04f011b8e9bcd048bb9ef29a86be9d77a09a6f8f44"
related: []
---

## What happens

This Hyperlane module decides whether a message from BOB is genuine: three of its five validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives three keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x11895a00581126404d055b9439e9a8570a8e2968#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x6e34d5f4e90ac603e4d832282a4696219e742480) accepts messages from BOB through this module.
- [A second module](https://etherscan.io/address/0x4dd81d73037fcba5d51030936fa31a06bc787ba5) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x4dd81d73, with the same validators and the same threshold, so three validator keys are enough for the route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): the route's own owner, 0xdbf7e43f, can name another module with one setter call. Hyperlane's Safe 0x562dfaac can also switch a shared module on the path, but it is outside the route's administration and isn't counted (R1/R2, the owner, 2026-12-25). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x11895a00581126404d055b9439e9a8570a8e2968: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-25: the rating rests on the route's own owner, not on Hyperlane's Safe 0x562dfaac, which is outside the route's administration (R1/R2, the owner, 2026-12-25).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
