---
id: staticmessageidmultisigism-b4017cb1-signer-quorum
format: 2
title: "Hyperlane module for 14 chains trusts two of two ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb4017cb11313da30503e9448724dc9036571dcb0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 501231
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
  call: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 2 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  bytecode: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xb4017cb11313da30503e9448724dc9036571dcb0"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xe78fa49be021e533cd8f6e10931b796d89cd80dd"
  data: "0xde523cf3"
  is: "0x000000000000000000000000103f0364b4b397808003eff122e1003eb850a357"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x103f0364b4b397808003eff122e1003eb850a357"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000bf91d262fdf612ccdc62f7d557b582ccf0c2c5cf"
  says: "for a message from Krown, 0x103f0364 hands the check to 0xbf91d262"
  for:
  - evidence-2
- id: "step-2"
  call: "0xbf91d262fdf612ccdc62f7d557b582ccf0c2c5cf"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000000f4457519098a3f16b0b18493c919ae69eb13f780000000000000000000000008889ca7da10f30c548ab4bdaa6df610781bd2bbf000000000000000000000000d886e5dea5591791f1bb656058a0378514689c8a"
  says: "0xbf91d262 wants three of its three modules, 0x0f445751 among them"
  for:
  - evidence-2
- id: "step-3"
  call: "0x0f4457519098a3f16b0b18493c919ae69eb13f78"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Krown, 0x0f445751 hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-4"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-5"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000602dac35e0159e009abeb6f52958612fba9cc955"
  says: "for a message from Krown, 0x5777ee08 hands the check to 0x602dac35"
  for:
  - evidence-2
- id: "step-6"
  call: "0x602dac35e0159e009abeb6f52958612fba9cc955"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000007bf010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e78fa49be021e533cd8f6e10931b796d89cd80dd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b4017cb11313da30503e9448724dc9036571dcb0000000000000000000000000f1ba8ffa2cf032758d110a6730c242f6e2058fb7"
  says: "0x602dac35 wants one of its two modules, 0xb4017cb1 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-e78fa4-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe78fa49be021e533cd8f6e10931b796d89cd80dd"]
  is: "298679302909"
  says: "the route 0xe78fa49b holds 298,679.3029 USDT"
  for:
  - what
  - evidence-2
- id: "holds-e1de99-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe1de9910fe71cc216490ac7fcf019e13a34481d7"]
  is: "60340071127"
  says: "the route 0xe1de9910 holds 60,340.0711 USDC"
  for:
  - what
- id: "holds-11a483-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x11a483d69cc67140fb98a0082837aec11246a0ba"]
  is: "50963875155"
  says: "the route 0x11a483d6 holds 50,963.8752 USDC"
  for:
  - what
- id: "can-change"
  call: "0xe78fa49be021e533cd8f6e10931b796d89cd80dd"
  fn: "owner()(address)"
  is: "0x3ea04c1cddebf600da09e6fe0654835f27258f30"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: "relayer"
  call: "0xd886e5dea5591791f1bb656058a0378514689c8a"
  fn: "trustedRelayer()(address)"
  is: "0x74cae0ecc47b02ed9b9d32e000fd70b9417970c5"
  says: "the largest route also wants the message delivered by this account"
  for:
  - what
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-b4017cb1-fixed-signer
---

## What happens

This Hyperlane module checks that messages from 14 chains are genuine: both of its validators sign each with ECDSA. 59 contracts trust it, with about $501,000. A quantum attacker who derives two keys can fake a message and take those tokens; the largest route also takes its relayer's key.

## Evidence

- [The module](https://etherscan.io/address/0xb4017cb11313da30503e9448724dc9036571dcb0#code) names its two validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xe78fa49be021e533cd8f6e10931b796d89cd80dd) holds 298,679.30 USDT and accepts messages from Krown through this module.
- [A second module](https://etherscan.io/address/0xf1ba8ffa2cf032758d110a6730c242f6e2058fb7) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 59 of them reach this module, 11 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xe78fa49b 298,679.30 USDT; 0xe1de9910 60,340.07 USDC; 0x11a483d6 50,963.88 USDC; 0xeb1b48b2 42,949.84 USDT; 0xa9c9a8fb 23,995.88 USDC; 0xc3f8b345 7,293.92 USDC; 0x97b80b1d 7,286.98 USDT). 2 of them hold a token with no price here: 5,069,627.36 deUSD, 100 AKTOM. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. Don't add this value to others: $195,317 of it already stands behind contract-eb2a48dd-hyperlane-multisig-ism-validators, staticmessageidmultisigism-969e8a22-signer-quorum; $305,914 stands behind no module with an older card. The card of 0xf1ba8ffa counts the same routes. 8 of them mint a token on a message, which no price here counts: NES, KII, iKAS, ETN, KROWN, KII and others. An aggregation module wants one of two: this module or 0xf1ba8ffa, with the same validators and the same threshold, so two validator keys are enough for the largest route. 7 of the route and chain pairs also want a second committee (0x06f01127, 0x28e6c09c, 0x5a6ab9be); there three keys are needed in all. 2 routes also cap the amount with a rate limit (0x863f08a3, 0xeec6574e). 3 routes, with $305,326, also want the message delivered by one named relayer account (0x74cae0ec); there an attacker needs that account's key as well, three ECDSA keys in all. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xb4017cb11313da30503e9448724dc9036571dcb0: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
