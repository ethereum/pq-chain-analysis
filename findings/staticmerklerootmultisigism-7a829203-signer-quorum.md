---
id: staticmerklerootmultisigism-7a829203-signer-quorum
format: 2
title: "Hyperlane module for Zircuit trusts three of four ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7a82920302d0b7fbebea71ccdde661e689b6f5f1"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7a82920302d0b7fbebea71ccdde661e689b6f5f1#code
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
action: "Point the route to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x7a82920302d0b7fbebea71ccdde661e689b6f5f1"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x169ec400cc758fef3df6a0d6c51fbc6cdd1015bb", "0x1da9176c2ce5cc7115340496fa7d1800a98911ce", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x7ac6584c068eb2a72d4db82a7b7cd5ab34044061"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x7a82920302d0b7fbebea71ccdde661e689b6f5f1"
  has: "000000000000000000000000169ec400cc758fef3df6a0d6c51fbc6cdd1015bb0000000000000000000000001da9176c2ce5cc7115340496fa7d1800a98911ce0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000007ac6584c068eb2a72d4db82a7b7cd5ab34044061"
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
  bytecode: "0x7a82920302d0b7fbebea71ccdde661e689b6f5f1"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x7a82920302d0b7fbebea71ccdde661e689b6f5f1"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000bf040101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "0xf5b0e5db wants two of its two modules, 0xff641195 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000bf040101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000132c2ccc9140dc2f38d85627f1ddccd85a74fa6e"
  says: "for a message from Zircuit, 0xff641195 hands the check to 0x132c2ccc"
  for:
  - evidence-2
- id: "step-3"
  call: "0x132c2ccc9140dc2f38d85627f1ddccd85a74fa6e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000bf040101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e74248000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000020a3d46156e768869519829f7f01297450f0d0da0000000000000000000000007a82920302d0b7fbebea71ccdde661e689b6f5f1"
  says: "0x132c2ccc wants one of its two modules, 0x7a829203 among them"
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
  call: "0x20a3d46156e768869519829f7f01297450f0d0da"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000169ec400cc758fef3df6a0d6c51fbc6cdd1015bb0000000000000000000000001da9176c2ce5cc7115340496fa7d1800a98911ce0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000007ac6584c068eb2a72d4db82a7b7cd5ab34044061"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc060000000000000000000000007a82920302d0b7fbebea71ccdde661e689b6f5f1"
  is: "0x"
  from: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  says: "the owner of the route 0x6e34d5f4 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc060000000000000000000000007a82920302d0b7fbebea71ccdde661e689b6f5f1"
  reverts: true
  from: "0x2222222222222222222222222222222222222222"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000bf040000000000000000000000004e4f35f3bd87e15b7faed916118aec6bf32a8fc1000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e742480000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "for a message from Zircuit to it, 0xf5b0e5db passes the check on to 0xff641195"
  for:
  - notes
- id: "safe-t"
  call: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  fn: "getThreshold()(uint256)"
  is: "1"
  says: "the route's owner is a Safe with a threshold of one"
  for:
  - justification
  - notes
- id: "safe-o"
  call: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  fn: "getOwners()(address[])"
  is: ["0x9c44e853894b16733e21745745b2c05df99afb78", "0x8a5a84a048f14fd8793c97b6005a2e9b54af5716", "0x91e659ab0e4eaec222be7c39f983214b92115771"]
  says: "the Safe has three owners"
  for:
  - justification
  - notes
- id: "token"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  fn: "wrappedToken()(address)"
  is: "0xc91934f40ca98a4f24af3ffae2a6381a4a418f27"
  says: "the route mints its token TigerOG on a passing message"
  for:
  - what
  - evidence-2
  - notes
- id: "holds"
  call: "0xc91934f40ca98a4f24af3ffae2a6381a4a418f27"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6e34d5f4e90ac603e4d832282a4696219e742480"]
  is: "0"
  says: "the route holds no TigerOG"
  for:
  - what
  - evidence-2
  - notes
- id: "mint-max"
  call: "0xc91934f40ca98a4f24af3ffae2a6381a4a418f27"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args: ["0x6e34d5f4e90ac603e4d832282a4696219e742480"]
  is: "0"
  says: "the route's maximum mint limit for TigerOG is zero"
  for:
  - what
  - evidence-2
  - notes
- id: "mint-now"
  call: "0xc91934f40ca98a4f24af3ffae2a6381a4a418f27"
  fn: "mintingCurrentLimitOf(address)(uint256)"
  args: ["0x6e34d5f4e90ac603e4d832282a4696219e742480"]
  is: "0"
  says: "the route can mint no TigerOG at the block"
  for:
  - what
  - notes
- id: "mint-src"
  source: "0x9b1ff392d4f319cf346fb975339465fb4509acd7"
  file: "HypXERC20.sol"
  line: 53
  has: "wrappedToken.mint(_recipient, _amountOrId);"
  says: "on a message the route mints its token to the recipient"
  for:
  - what
  - evidence-2
  - notes
- id: "pausable"
  call: "0x162c202229268970f06480beed0e8a82725a5b60"
  fn: "owner()(address)"
  is: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "the PausableIsm 0x162c2022 that the route also asks has another owner"
  for:
  - notes
- id: "pause-src"
  source: "0x162c202229268970f06480beed0e8a82725a5b60"
  file: "PausableIsm.sol"
  line: 32
  has: "return true;"
  says: "the second module passes any message unless paused"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3170-728f-930e-ac7887de72ce, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: the module names 4 validators with threshold 3; route 0x6e34d5f4 mints TigerOG with a zero mint limit and holds none; the route's owner switches it with setInterchainSecurityModule."
  claims: "1017c103df98e5120fe847a0c2c2b678cad56ad30ed7e196e9b7ccddd605eaad"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (the route's own owner, 0xdbf7e43f, can name another module for it with one setter call (setInterchainSecurityModule on 0x6e34d5f4)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "23853221b409dcc7619715a7257328a4c4d981c2827f519ec146077955717267"
related: []
---

## What happens

This Hyperlane module decides whether a message from Zircuit is genuine: three of its four validators must have signed it with ECDSA. One route trusts it; it mints TigerOG with a zero mint limit and holds none. A quantum attacker who derives three keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x7a82920302d0b7fbebea71ccdde661e689b6f5f1#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x6e34d5f4e90ac603e4d832282a4696219e742480) accepts messages from Zircuit through this module; a passing message mints its token TigerOG, whose mint limit is zero, and it holds none.
- [A second module](https://etherscan.io/address/0x20a3d46156e768869519829f7f01297450f0d0da) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module through a module of its own. The route's own module is an aggregation of a PausableIsm, 0x162c202229268970f06480beed0e8a82725a5b60, which passes any message unless its owner pauses it, and a routing module, 0xff641195, that hands a check for Zircuit to 0x132c2ccc9140dc2f38d85627f1ddccd85a74fa6e. An aggregation module wants one of two: this module or 0x20a3d461, with the same validators and the same threshold, so three validator keys are enough for the route. The route mints its token TigerOG on a passing message; its mint limit is zero at the block and it holds none. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): the route's own owner, 0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b, can name another module for it with one setter call (setInterchainSecurityModule on 0x6e34d5f4e90ac603e4d832282a4696219e742480). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x7a82920302d0b7fbebea71ccdde661e689b6f5f1: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- the route 0x6e34d5f4e90ac603e4d832282a4696219e742480: owner 0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b (a Safe with one of three signatures); it mints TigerOG with a mint limit of zero and holds none
- the PausableIsm 0x162c202229268970f06480beed0e8a82725a5b60: its owner is 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, who can pause it; not counted as the fix

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): the route's own owner, 0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b, can switch it to another module with a setting.
- 2026-12-25: confirmed by a second reader (#5309): checks re-run at the block; LOW by the route owner's setter (#5229).
- 2026-12-25: stands under the owner's answers of 2026-12-25: one owner, no route left unfixed.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
