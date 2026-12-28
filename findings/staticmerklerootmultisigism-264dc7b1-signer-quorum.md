---
id: staticmerklerootmultisigism-264dc7b1-signer-quorum
format: 2
title: "Hyperlane module for Optimism trusts four of six ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys pass any message; its routes have two owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x264dc7b10a70416a83d72b524aa0c479d8e1a316"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x264dc7b10a70416a83d72b524aa0c479d8e1a316#code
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
  call: "0x264dc7b10a70416a83d72b524aa0c479d8e1a316"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x1b9e5f36c4bfdb0e3f0df525ef5c888a4459ef99", "0x20349eadc6c72e94ce38268b96692b1a5c20de4f", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xd8c1ccbff28413ce6c6ebe11a3e29b0d8384edbb", "0xf9dfaa5c20ae1d84da4b2696b8dc80c919e48b12"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x264dc7b10a70416a83d72b524aa0c479d8e1a316"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000001b9e5f36c4bfdb0e3f0df525ef5c888a4459ef9900000000000000000000000020349eadc6c72e94ce38268b96692b1a5c20de4f0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000d8c1ccbff28413ce6c6ebe11a3e29b0d8384edbb000000000000000000000000f9dfaa5c20ae1d84da4b2696b8dc80c919e48b12"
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
  bytecode: "0x264dc7b10a70416a83d72b524aa0c479d8e1a316"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x264dc7b10a70416a83d72b524aa0c479d8e1a316"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cb0407ec7004e9017ead0975d2358c7acb862a0800000000000000000000000099e055700c437d2127b7b0dd9fb96119a7cd021a"
  says: "0xe6896bbb wants two of its two modules, 0xcb0407ec among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xcb0407ec7004e9017ead0975d2358c7acb862a08"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d0e8ffc4278ba6aa457da1722a14ff99d326e7d5"
  says: "for a message from Optimism, 0xcb0407ec hands the check to 0xd0e8ffc4"
  for:
  - evidence-2
- id: "step-3"
  call: "0xd0e8ffc4278ba6aa457da1722a14ff99d326e7d5"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000264dc7b10a70416a83d72b524aa0c479d8e1a316000000000000000000000000288dd3e0e85293818a3855f5fab961290f2b86d3"
  says: "0xd0e8ffc4 wants one of its two modules, 0x264dc7b1 among them"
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
  - notes
- id: "twin"
  call: "0x288dd3e0e85293818a3855f5fab961290f2b86d3"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000001b9e5f36c4bfdb0e3f0df525ef5c888a4459ef9900000000000000000000000020349eadc6c72e94ce38268b96692b1a5c20de4f0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000d8c1ccbff28413ce6c6ebe11a3e29b0d8384edbb000000000000000000000000f9dfaa5c20ae1d84da4b2696b8dc80c919e48b12"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0x0e72cc06000000000000000000000000264dc7b10a70416a83d72b524aa0c479d8e1a316"
  from: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  is: "0x"
  says: "the owner of the route 0xba18df45 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0x0e72cc06000000000000000000000000264dc7b10a70416a83d72b524aa0c479d8e1a316"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc06000000000000000000000000264dc7b10a70416a83d72b524aa0c479d8e1a316"
  from: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  is: "0x"
  says: "the owner of the route 0x6e34d5f4 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b000000000000000000000000000000000000000000000000000000000000000000000000000000006e34d5f4e90ac603e4d832282a4696219e7424800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a72f2eac9e63fa5789dd46871dcce70459e63a9c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  says: "who controls one route of each owner: 2 reads, no two owners the same"
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ae57-fad2-72d3-88bd-3e7743a35c35, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: 4 of 6 validators fixed in code; the largest route holds 90,147.59 USDT behind this module; two owners each switch their routes by a setter call, refused to another account."
  claims: "57ee06b7eb37cc64a304777e0a3533723503f00deff034772f5cf3ef585f06cf"
related: []
---

## What happens

This Hyperlane module decides whether a message from Optimism is genuine: four of its six validators must have signed it with ECDSA. Three contracts trust it, and they hold about $90,700. A quantum attacker who derives four keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x264dc7b10a70416a83d72b524aa0c479d8e1a316#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xba18df45758a09647f1902a06807844ea5dd47b4) holds 90,147.59 USDT and accepts messages from Optimism through this module.
- [A second module](https://etherscan.io/address/0x288dd3e0e85293818a3855f5fab961290f2b86d3) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module, 3 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xba18df45 90,147.59 USDT; 0x424712be 661.41 USDC). Don't add this value to others: the same routes already stand behind staticmessageidmultisigism-288dd3e0-signer-quorum. An aggregation module wants one of two: this module or 0x288dd3e0, with the same validators and the same threshold, so four validator keys are enough for the largest route. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Two independent owners would each have to act: 0xa72f2eac (2 routes), 0xdbf7e43f.

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x264dc7b10a70416a83d72b524aa0c479d8e1a316: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM kept (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
