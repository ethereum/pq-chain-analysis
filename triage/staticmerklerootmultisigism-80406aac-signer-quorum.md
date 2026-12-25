---
id: staticmerklerootmultisigism-80406aac-signer-quorum
format: 2
title: "Hyperlane module for Robinhood Chain trusts three of four ECDSA validator keys"
status: candidate
severity: LOW
justification: "Three forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x80406aac6283b86e441007d58a472ebbf813a8a3"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x80406aac6283b86e441007d58a472ebbf813a8a3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 5279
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
  call: "0x80406aac6283b86e441007d58a472ebbf813a8a3"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc9ec22da8648563a42882dfe3dcfc004e2d1e842"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x80406aac6283b86e441007d58a472ebbf813a8a3"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c9ec22da8648563a42882dfe3dcfc004e2d1e842"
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
  bytecode: "0x80406aac6283b86e441007d58a472ebbf813a8a3"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x80406aac6283b86e441007d58a472ebbf813a8a3"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x7dca030594c6695fc24b874917d0beaa38715639"
  data: "0xde523cf3"
  is: "0x0000000000000000000000004426dcb597f11fd958db6f03097f631a78ae5fc4"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x4426dcb597f11fd958db6f03097f631a78ae5fc4"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dca030594c6695fc24b874917d0beaa3871563900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ddd1e8ae84f84183ff3a660b2c40698760344fa000000000000000000000000bd578c902625406cd301a4cd2ad1e51df7a04b11"
  says: "0x4426dcb5 wants one of its two modules, 0xbd578c90 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xbd578c902625406cd301a4cd2ad1e51df7a04b11"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dca030594c6695fc24b874917d0beaa3871563900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Robinhood Chain, 0xbd578c90 hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dca030594c6695fc24b874917d0beaa3871563900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dca030594c6695fc24b874917d0beaa3871563900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000085769885e029a990fd682573fc1e5f97621ea0d4"
  says: "for a message from Robinhood Chain, 0x5777ee08 hands the check to 0x85769885"
  for:
  - evidence-2
- id: "step-5"
  call: "0x85769885e029a990fd682573fc1e5f97621ea0d4"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dca030594c6695fc24b874917d0beaa3871563900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000080406aac6283b86e441007d58a472ebbf813a8a3000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  says: "0x85769885 wants one of its two modules, 0x80406aac among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-7dca03-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7dca030594c6695fc24b874917d0beaa38715639"]
  is: "3347087137108878302"
  says: "the route 0x7dca0305 holds 3.3471 ETH"
  for:
  - what
  - evidence-2
- id: "holds-07c747-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x07c747b0d99abe8132f771cf6d2365d19ed1ffba"]
  is: "38023244970415762"
  says: "the route 0x07c747b0 holds 0.0380 ETH"
  for:
  - what
- id: "can-change"
  call: "0x7dca030594c6695fc24b874917d0beaa38715639"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c9ec22da8648563a42882dfe3dcfc004e2d1e842"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "factory-once"
  source: "0x72b3288863ba7d39b329667baa4878a19d4db9f7"
  file: "src/CoinDeployer.sol"
  line: 71
  has: "if (ism != address(0)) revert AlreadyBound();"
  says: "the factories' deployer lets the module be set once only"
  for:
  - notes
- id: "factory-open"
  source: "0xff52c5736ad036d2a29712b0f5c12b75d7b241cf"
  file: "src/PulseFactory.sol"
  lines: [305, 309]
  has: "_open(message);"
  says: "a message to the factory only opens a coin"
  for:
  - notes
- id: "sw-1"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a00000000000000000000000080406aac6283b86e441007d58a472ebbf813a8a3"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a00000000000000000000000080406aac6283b86e441007d58a472ebbf813a8a3"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0xff52c5736ad036d2a29712b0f5c12b75d7b241cf"
  fn: "interchainSecurityModule()(address)"
  is: "0xbba8ce5ae24d173135955890817c384dcb9ed5e0"
  says: "the route 0xff52c573 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xbba8ce5ae24d173135955890817c384dcb9ed5e0"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001237010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ff52c5736ad036d2a29712b0f5c12b75d7b241cf000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Robinhood Chain to it, 0xbba8ce5a passes the check on to 0x9890de74, the Mailbox's default module"
  for:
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

This Hyperlane module decides whether a message from Robinhood Chain is genuine: three of its four validators must have signed it with ECDSA. Five contracts trust it, and they hold about $5,280. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x80406aac6283b86e441007d58a472ebbf813a8a3#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x7dca030594c6695fc24b874917d0beaa38715639) holds 3.3471 ETH and accepts messages from Robinhood Chain through this module.
- [A second module](https://etherscan.io/address/0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 5 of them reach this module, 3 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x7dca0305 3.3471 ETH; 0x07c747b0 0.0380 ETH). Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. Don't add this value to others: the same routes already stand behind contract-eb2a48dd-hyperlane-multisig-ism-validators. One of them mints a token on a message, which no price here counts: iKAS. An aggregation module wants one of two: this module or 0xa56e1a37, with the same validators and the same threshold, so three validator keys are enough for the largest route. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x562dfaac, controls (setDefaultIsm on the Mailbox), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x80406aac6283b86e441007d58a472ebbf813a8a3: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
