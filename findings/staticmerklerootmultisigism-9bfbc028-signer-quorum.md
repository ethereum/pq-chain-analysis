---
id: staticmerklerootmultisigism-9bfbc028-signer-quorum
format: 2
title: "Hyperlane module for Metis Andromeda trusts four of six ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9bfbc028b52195d2e57b016d948a1f07b5d039a8"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9bfbc028b52195d2e57b016d948a1f07b5d039a8#code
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
  call: "0x9bfbc028b52195d2e57b016d948a1f07b5d039a8"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4272e7b93e127da5bc7cee617febf47bcad20def", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xad1df94ae078631bfea1623520125e93a6085555", "0xc4a3d25107060e800a43842964546db508092260", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x9bfbc028b52195d2e57b016d948a1f07b5d039a8"
  has: "0000000000000000000000004272e7b93e127da5bc7cee617febf47bcad20def0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000ad1df94ae078631bfea1623520125e93a6085555000000000000000000000000c4a3d25107060e800a43842964546db508092260000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  bytecode: "0x9bfbc028b52195d2e57b016d948a1f07b5d039a8"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x9bfbc028b52195d2e57b016d948a1f07b5d039a8"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000004400101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "0xf5b0e5db wants two of its two modules, 0xff641195 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000004400101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ccf2abf1fbf945f0d580e2e1a0aeeb53d6128484"
  says: "for a message from Metis Andromeda, 0xff641195 hands the check to 0xccf2abf1"
  for:
  - evidence-2
- id: "step-3"
  call: "0xccf2abf1fbf945f0d580e2e1a0aeeb53d6128484"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000004400101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000006b56877f66a783ea82ab49f263fb70b4afc517540000000000000000000000009bfbc028b52195d2e57b016d948a1f07b5d039a8"
  says: "0xccf2abf1 wants one of its two modules, 0x9bfbc028 among them"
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
  call: "0x6b56877f66a783ea82ab49f263fb70b4afc51754"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000004272e7b93e127da5bc7cee617febf47bcad20def0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000ad1df94ae078631bfea1623520125e93a6085555000000000000000000000000c4a3d25107060e800a43842964546db508092260000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000004400000000000000000000000009bfbc028b52195d2e57b016d948a1f07b5d039a8"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the routing module 0xff641195 names another module there for Metis Andromeda in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000004400000000000000000000000009bfbc028b52195d2e57b016d948a1f07b5d039a8"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000004400000000000000000000000008e8128e74a431d780628b61c7654cc0368d4d426000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e742480000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "for a message from Metis Andromeda to it, 0xf5b0e5db passes the check on to 0xff641195"
  for:
  - notes
- id: "sw-route"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc060000000000000000000000009bfbc028b52195d2e57b016d948a1f07b5d039a8"
  from: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-route-other"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc060000000000000000000000009bfbc028b52195d2e57b016d948a1f07b5d039a8"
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
  claims: "b5fa453b275dbab06a53b5042ea39b3d18ec9c5bb1c3a2b55da2d1df050e427d"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (the route's own owner, 0xdbf7e43f, can name another module with one setter call); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "bcab6b58fbf9e207ad0707169e12fb06448ffa2ab0e43aa743b4850612629013"
related: []
---

## What happens

This Hyperlane module decides whether a message from Metis Andromeda is genuine: four of its six validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives four keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x9bfbc028b52195d2e57b016d948a1f07b5d039a8#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x6e34d5f4e90ac603e4d832282a4696219e742480) accepts messages from Metis Andromeda through this module.
- [A second module](https://etherscan.io/address/0x6b56877f66a783ea82ab49f263fb70b4afc51754) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x6b56877f, with the same validators and the same threshold, so four validator keys are enough for the route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): the route's own owner, 0xdbf7e43f, can name another module with one setter call. Hyperlane's Safe 0x562dfaac can also switch a shared module on the path, but it is outside the route's administration and isn't counted (R1/R2, the owner, 2026-12-25). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x9bfbc028b52195d2e57b016d948a1f07b5d039a8: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-25: the rating rests on the route's own owner, not on Hyperlane's Safe 0x562dfaac, which is outside the route's administration (R1/R2, the owner, 2026-12-25).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
