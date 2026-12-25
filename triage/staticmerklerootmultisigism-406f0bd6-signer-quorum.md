---
id: staticmerklerootmultisigism-406f0bd6-signer-quorum
format: 2
title: "Hyperlane module for Arbitrum trusts three of five ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have three owners, who would each have to name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 90698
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
  call: "0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4d966438fe9e2b1e7124c87bbb90cb4f0f6c59a1", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x57ddf0cd46f31ead8084069ce481507f4305c716", "0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee"
  has: "0000000000000000000000004d966438fe9e2b1e7124c87bbb90cb4f0f6c59a10000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000de6c50c3e49852dd9fe0388166ebc1ba39ad8505"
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
  bytecode: "0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0xde523cf3"
  is: "0x000000000000000000000000e6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cb0407ec7004e9017ead0975d2358c7acb862a0800000000000000000000000099e055700c437d2127b7b0dd9fb96119a7cd021a"
  says: "0xe6896bbb wants two of its two modules, 0xcb0407ec among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xcb0407ec7004e9017ead0975d2358c7acb862a08"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000cd3441e6fef598fb3e5d9e88ff6bf2632b41be66"
  says: "for a message from Arbitrum, 0xcb0407ec hands the check to 0xcd3441e6"
  for:
  - evidence-2
- id: "step-3"
  call: "0xcd3441e6fef598fb3e5d9e88ff6bf2632b41be66"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000024963f240efd2dc17260e987142dc10ec5d40ff000000000000000000000000406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee"
  says: "0xcd3441e6 wants one of its two modules, 0x406f0bd6 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-ba18df-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xba18df45758a09647f1902a06807844ea5dd47b4"]
  is: "90147586125"
  says: "the route 0xba18df45 holds 90,147.5861 USDT"
  for:
  - what
  - evidence-2
- id: "holds-424712-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x424712bec7c94a0f804c50f77b641a24f33a138e"]
  is: "661409828"
  says: "the route 0x424712be holds 661.4098 USDC"
  for:
  - what
- id: "can-change"
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  fn: "owner()(address)"
  is: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  says: "the owner of the route, a contract"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000004d966438fe9e2b1e7124c87bbb90cb4f0f6c59a10000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000de6c50c3e49852dd9fe0388166ebc1ba39ad8505"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "own-1"
  call: "0x424712bec7c94a0f804c50f77b641a24f33a138e"
  fn: "owner()(address)"
  is: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  says: "the owner of 0x424712be, who sets its module"
  for:
  - justification
  - action
  - notes
- id: "own-2"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  fn: "owner()(address)"
  is: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  says: "the owner of 0x6e34d5f4, who sets its module"
  for:
  - justification
  - action
  - notes
- id: "own-3"
  call: "0xe0d19eb19dbefe967a41ff7b650434b1c85011fc"
  fn: "owner()(address)"
  is: "0xaced1b5e8b5ffe49b74e93b2c5ff1504558b7fd9"
  says: "the owner of 0xe0d19eb1, who sets its module"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Hyperlane module decides whether a message from Arbitrum is genuine: three of its five validators must have signed it with ECDSA. Four contracts trust it, and they hold about $90,700. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xba18df45758a09647f1902a06807844ea5dd47b4) holds 90,147.59 USDT and accepts messages from Arbitrum through this module.
- [A second module](https://etherscan.io/address/0x024963f240efd2dc17260e987142dc10ec5d40ff) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 4 of them reach this module, 4 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xba18df45 90,147.59 USDT; 0x424712be 661.41 USDC). Don't add this value to others: the same routes already stand behind staticmessageidmultisigism-288dd3e0-signer-quorum. An aggregation module wants one of two: this module or 0x024963f2, with the same validators and the same threshold, so three validator keys are enough for the largest route. Rated MEDIUM (exposure rubric, step 3): the routes answer to 3 owners, who would each have to name another module (0xa72f2eac, 0xdbf7e43f, 0xaced1b5e).

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
