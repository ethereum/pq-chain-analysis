---
id: staticmerklerootmultisigism-8eafe86d-signer-quorum
format: 2
title: "Hyperlane module for Solana trusts three of four ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 396629
  whose: users
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "vt"
  call: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcb6bcbd0de155072a7ff486d9d7286b0f71dcc2d", "0xd90ea26ff731d967c5ea660851f7d63cb04ab820"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cb6bcbd0de155072a7ff486d9d7286b0f71dcc2d000000000000000000000000d90ea26ff731d967c5ea660851f7d63cb04ab820"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a076bf16992ef5e54a52b4002e3a1b5353a5f14f"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xa076bf16992ef5e54a52b4002e3a1b5353a5f14f"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000003ede2f2e4ba434242eb1865f52d279da43cbfd02000000000000000000000000435e9f0e54af1e0c37a6075233059f7625f2cfc900000000000000000000000052d10c47e9e4a20e4561271a8440e32c44c00f45"
  says: "0xa076bf16 wants three of its three modules, 0x3ede2f2e among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x3ede2f2e4ba434242eb1865f52d279da43cbfd02"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Solana, 0x3ede2f2e hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009680b054742e709b7d3c471bc59297649f81e999"
  says: "for a message from Solana, 0x5777ee08 hands the check to 0x9680b054"
  for:
  - evidence-2
- id: "step-5"
  call: "0x9680b054742e709b7d3c471bc59297649f81e999"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000684cd5879e2a4bcb33c58c18f0e7d92a432644d0000000000000000000000008eafe86d8ad2ba180fe57d3e7ac3319f13e57d60"
  says: "0x9680b054 wants one of its two modules, 0x8eafe86d among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-678996-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x67899664446ccfadf75e0d3f5668be262acd1069"]
  is: "180395117332"
  says: "the route 0x67899664 holds 180,395.1173 USDC"
  for:
  - what
  - evidence-2
- id: "holds-691208-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6912088890254e69970baedb03284fb3d8fbcda0"]
  is: "63900759705"
  says: "the route 0x69120888 holds 63,900.7597 USDC"
  for:
  - what
- id: "holds-e1de99-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe1de9910fe71cc216490ac7fcf019e13a34481d7"]
  is: "60340071127"
  says: "the route 0xe1de9910 holds 60,340.0711 USDC"
  for:
  - what
- id: "can-change"
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  fn: "owner()(address)"
  is: "0x995a921d333029512aa166885856c8af760e9381"
  says: "the owner of the route, a Safe that needs two signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cb6bcbd0de155072a7ff486d9d7286b0f71dcc2d000000000000000000000000d90ea26ff731d967c5ea660851f7d63cb04ab820"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-8eafe86d-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Solana is genuine: three of its four validators must have signed it with ECDSA. 43 contracts trust it, and they hold about $397,000. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x67899664446ccfadf75e0d3f5668be262acd1069) holds 180,395.12 USDC and accepts messages from Solana through this module.
- [A second module](https://etherscan.io/address/0x0684cd5879e2a4bcb33c58c18f0e7d92a432644d) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 43 of them reach this module, 6 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x67899664 180,395.12 USDC; 0x69120888 63,900.76 USDC; 0xe1de9910 60,340.07 USDC; 0x3c43c421 45,004.66 USDC; 0xa9c9a8fb 23,995.88 USDC; 0x647c621c 17,358.40 USDT; 0xc927767c 5,573.87 USDC). 5 of them hold a token with no price here: 10,011 TBT, 43,097,496.56 ES, 704,652.25 BAT, 253,222.05 DIME. 9 of them mint a token on a message, which no price here counts: ALEO, sUSN, ETN, SMOL, ETH, ETH and others. An aggregation module wants one of two: this module or 0x0684cd58, with the same validators and the same threshold, so three keys are enough for the largest route. 1 route also caps the amount with a rate limit (0x647c621c). Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x8eafe86d8ad2ba180fe57d3e7ac3319f13e57d60: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
