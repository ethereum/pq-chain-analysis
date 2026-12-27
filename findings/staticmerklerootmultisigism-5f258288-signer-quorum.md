---
id: staticmerklerootmultisigism-5f258288-signer-quorum
format: 2
title: "Hyperlane module for Starknet trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5f2582883c6ae4e788af5b9cddffea4490572060"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5f2582883c6ae4e788af5b9cddffea4490572060#code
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
  call: "0x5f2582883c6ae4e788af5b9cddffea4490572060"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x61204c987d1121175a74e04d5045ab708aa1489f", "0xb3ac35d3988bca8c2ffd195b1c6bee18536b317b"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x5f2582883c6ae4e788af5b9cddffea4490572060"
  has: "0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000061204c987d1121175a74e04d5045ab708aa1489f000000000000000000000000b3ac35d3988bca8c2ffd195b1c6bee18536b317b"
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
  bytecode: "0x5f2582883c6ae4e788af5b9cddffea4490572060"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x5f2582883c6ae4e788af5b9cddffea4490572060"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xd1519b8ea6b0571aee55d6a8c055220d9c7f386c"
  data: "0xde523cf3"
  is: "0x0000000000000000000000001d12265e3bc0a38c7c397665ab353a1631e16d66"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x1d12265e3bc0a38c7c397665ab353a1631e16d66"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000011565841e010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000d1519b8ea6b0571aee55d6a8c055220d9c7f386c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004560f7648cdf37d4f5d5d49318b7dc207490f38a00000000000000000000000055543694188a94f3aa44b7dc92f8bc4dfb6d3078"
  says: "0x1d12265e wants two of its two modules, 0x4560f764 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x4560f7648cdf37d4f5d5d49318b7dc207490f38a"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000011565841e010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000d1519b8ea6b0571aee55d6a8c055220d9c7f386c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000fc0c5668799c14b637a921b29547f7ec4cdde60f"
  says: "for a message from Starknet, 0x4560f764 hands the check to 0xfc0c5668"
  for:
  - evidence-2
- id: "step-3"
  call: "0xfc0c5668799c14b637a921b29547f7ec4cdde60f"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000011565841e010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000d1519b8ea6b0571aee55d6a8c055220d9c7f386c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001b0780a059f90f2ad5c41dc1d53adc78e6ce4b1b0000000000000000000000005f2582883c6ae4e788af5b9cddffea4490572060"
  says: "0xfc0c5668 wants one of its two modules, 0x5f258288 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xd1519b8ea6b0571aee55d6a8c055220d9c7f386c"
  fn: "owner()(address)"
  is: "0xed23975dd4a21a39d3bc4e47e785ad684077438d"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x1b0780a059f90f2ad5c41dc1d53adc78e6ce4b1b"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000061204c987d1121175a74e04d5045ab708aa1489f000000000000000000000000b3ac35d3988bca8c2ffd195b1c6bee18536b317b"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x4560f7648cdf37d4f5d5d49318b7dc207490f38a"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000001565841e0000000000000000000000005f2582883c6ae4e788af5b9cddffea4490572060"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the routing module 0x4560f764 names another module there for Starknet in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x4560f7648cdf37d4f5d5d49318b7dc207490f38a"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000001565841e0000000000000000000000005f2582883c6ae4e788af5b9cddffea4490572060"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0xd1519b8ea6b0571aee55d6a8c055220d9c7f386c"
  fn: "interchainSecurityModule()(address)"
  is: "0x1d12265e3bc0a38c7c397665ab353a1631e16d66"
  says: "the route 0xd1519b8e names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x1d12265e3bc0a38c7c397665ab353a1631e16d66"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000011565841e02361657076c480fece1dbd9f8b03921f25d7d629fc110f6154d22ac27806ba200000001000000000000000000000000d1519b8ea6b0571aee55d6a8c055220d9c7f386c000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004560f7648cdf37d4f5d5d49318b7dc207490f38a00000000000000000000000055543694188a94f3aa44b7dc92f8bc4dfb6d3078"
  says: "for a message from Starknet to it, 0x1d12265e passes the check on to 0x4560f764"
  for:
  - notes
- id: "sw-route"
  call: "0xd1519b8ea6b0571aee55d6a8c055220d9c7f386c"
  data: "0x0e72cc060000000000000000000000005f2582883c6ae4e788af5b9cddffea4490572060"
  from: "0xed23975dd4a21a39d3bc4e47e785ad684077438d"
  is: "0x"
  says: "the route's own owner names another module on the route in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-route-other"
  call: "0xd1519b8ea6b0571aee55d6a8c055220d9c7f386c"
  data: "0x0e72cc060000000000000000000000005f2582883c6ae4e788af5b9cddffea4490572060"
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
  claims: "9ac1805b4b548057aaadf7376ee28f8fff787b98887f7fa666c04b04b213faea"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (the route's own owner, 0xed23975d, can name another module with one setter call); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "77ec53f03a1a1c584a942cb9abfd79f864ef4b69b319fc75b2e9eb3a1031aec7"
related: []
---

## What happens

This Hyperlane module decides whether a message from Starknet is genuine: two of its three validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives two keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x5f2582883c6ae4e788af5b9cddffea4490572060#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0xd1519b8ea6b0571aee55d6a8c055220d9c7f386c) accepts messages from Starknet through this module.
- [A second module](https://etherscan.io/address/0x1b0780a059f90f2ad5c41dc1d53adc78e6ce4b1b) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x1b0780a0, with the same validators and the same threshold, so two validator keys are enough for the route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): the route's own owner, 0xed23975d, can name another module with one setter call. Hyperlane's Safe 0x562dfaac can also switch a shared module on the path, but it is outside the route's administration and isn't counted (R1/R2, the owner, 2026-12-25). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x5f2582883c6ae4e788af5b9cddffea4490572060: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-25: the rating rests on the route's own owner, not on Hyperlane's Safe 0x562dfaac, which is outside the route's administration (R1/R2, the owner, 2026-12-25).
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
