---
id: staticmessageidmultisigism-c9bc31a4-signer-quorum
format: 2
title: "Hyperlane module for Arc trusts three of four ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have two owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc9bc31a423876f0866c326e6b8b21d8418a60461"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc9bc31a423876f0866c326e6b8b21d8418a60461#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 84322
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
  call: "0xc9bc31a423876f0866c326e6b8b21d8418a60461"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xad5f240f0187d16281f407ed8f019569a5ae6c48"], 3]
  says: "the clone's fixed set is 4 validators with a threshold of 3"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers threshold ECDSA signatures and matches them to validators in order"
  for:
  - evidence-1
  - what
- id: "noowner"
  call: "0xc9bc31a423876f0866c326e6b8b21d8418a60461"
  fn: "owner()(address)"
  reverts: true
  says: "the clone has no owner function"
  for:
  - notes
- id: "route-ism"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a6ee6d81d31f202b1ded93b22c031998e6aecbb5"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013b2010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "0xa6ee6d81 wants one of its two modules, 0x7ff375ef among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013b2010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Arc, 0x7ff375ef hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013b2010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013b2010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000003c9f04d68d58fbf24360dcaa6444587ecf214c7"
  says: "for a message from Arc, 0x5777ee08 hands the check to 0x03c9f04d"
  for:
  - evidence-2
- id: "step-5"
  call: "0x03c9f04d68d58fbf24360dcaa6444587ecf214c7"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013b2010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000222f5c38069c665ff04b0629ec99405bdf6e11f6000000000000000000000000c9bc31a423876f0866c326e6b8b21d8418a60461"
  says: "0x03c9f04d wants one of its two modules, 0xc9bc31a4 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-e1de99-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe1de9910fe71cc216490ac7fcf019e13a34481d7"]
  is: "60340071127"
  says: "the route 0xe1de9910 holds 60,340.0711 USDC"
  for:
  - what
  - evidence-2
- id: "holds-a9c9a8-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa9c9a8fb36ce3e5ffbac3757da7141262723541f"]
  is: "23995884737"
  says: "the route 0xa9c9a8fb holds 23,995.8847 USDC"
  for:
  - what
- id: "can-change"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - notes
- id: "twin"
  call: "0x222f5c38069c665ff04b0629ec99405bdf6e11f6"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000ad5f240f0187d16281f407ed8f019569a5ae6c48"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: setter-owner
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  data: '0x0e72cc06000000000000000000000000c9bc31a423876f0866c326e6b8b21d8418a60461'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the owner can point the route at another module
  for:
  - notes
- id: setter-other
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  data: '0x0e72cc06000000000000000000000000c9bc31a423876f0866c326e6b8b21d8418a60461'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs three signatures
  for:
  - notes
- id: safe-version
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
  file: contracts/client/Router.sol
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 97
  - 110
- id: route-router
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
  file: contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
  file: contracts/token/libs/TokenCollateral.sol
  has: token.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 60
- id: set-in-code
  bytecode: '0xc9bc31a423876f0866c326e6b8b21d8418a60461'
  has: 0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000ad5f240f0187d16281f407ed8f019569a5ae6c48
  says: the validators stand in the module's own code, so nothing can change them
  for:
  - evidence-1
  - upgradeable
- id: clone
  bytecode: '0xc9bc31a423876f0866c326e6b8b21d8418a60461'
  has: 5371942d3ed75b10d77f0f4184ddc85cc35a1420
  says: the code is a small proxy that pushes this one implementation address
  for:
  - notes
- id: owner-7ff375ef
  call: '0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the routing module 0x7ff375ef on the route's path is owned by 0x3965ac3d
  for:
  - notes
- id: setter-7ff375ef-owner
  call: '0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000013b2000000000000000000000000222f5c38069c665ff04b0629ec99405bdf6e11f6'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-7ff375ef-other
  call: '0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000013b2000000000000000000000000222f5c38069c665ff04b0629ec99405bdf6e11f6'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: owner-5777ee08
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing module 0x5777ee08 on the route's path is owned by 0x562dfaac
  for:
  - notes
- id: setter-5777ee08-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000013b2000000000000000000000000222f5c38069c665ff04b0629ec99405bdf6e11f6'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000013b2000000000000000000000000222f5c38069c665ff04b0629ec99405bdf6e11f6'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  data: "0x0e72cc06000000000000000000000000c9bc31a423876f0866c326e6b8b21d8418a60461"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the route 0xe1de9910 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  data: "0x0e72cc06000000000000000000000000c9bc31a423876f0866c326e6b8b21d8418a60461"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x62883205eebc88ed39496a572b095c6a2673f107"
  data: "0x0e72cc06000000000000000000000000c9bc31a423876f0866c326e6b8b21d8418a60461"
  from: "0x3f13c1351ac66ca0f4827c607a94c93c82ad0913"
  is: "0x"
  says: "the owner of the route 0x62883205 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b0000000000000000000000000000000000000000000000000000000000000000000000000000000062883205eebc88ed39496a572b095c6a2673f1070000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000003965ac3d295641e452e0ea896a086a9cd7c6c5b60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000003f13c1351ac66ca0f4827c607a94c93c82ad0913"
  says: "who controls one route of each owner: 2 reads, no two owners the same"
  for:
  - justification
  - action
  - notes
- id: "eco-refund"
  call: "0x399dbd5df04f83103f77a58cba2b7c4d3cdede97"
  data: "0x308adade000000000000000000000000000000000000000000000000000000000000261186e0e6658a997f6a55ab895d884898a3722bfa587c2e0eb7a595521fd620b4fd00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000069a33c85000000000000000000000000b62c5b10ee7c494bf8dd4daa1c64b256a27710e5000000000000000000000000926ee8cf1ab25c0538a24ca933eda71a67b2bc69000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000c5787"
  from: "0x2222222222222222222222222222222222222222"
  is: "0x"
  says: "an order past its deadline: anyone can have Eco's portal send its reward back, with no message"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 4 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "73800cfe0c0c6c55c3ef199fe8b8edf0b003ef976ae92fd0863cb5cd226f84a1"
- who: "siriusthemaster:reader-5374, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 33/33 checks ok at block 26700000: 0xc9bc31a4 fixes 3 of 4 ECDSA validators; 2 independent route owners (MEDIUM)."
  claims: "8ff69f4daa71a816d190c6ccf770ec357651dbfef59ddb65e09131a327c26240"
related:
- contract-c9bc31a4-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Arc is genuine: three of its four validators must have signed it with ECDSA. Six contracts trust it, and they hold about $84,300. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xc9bc31a423876f0866c326e6b8b21d8418a60461#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xe1de9910fe71cc216490ac7fcf019e13a34481d7) holds 60,340.07 USDC and accepts messages from Arc through this module.
- [A second module](https://etherscan.io/address/0x222f5c38069c665ff04b0629ec99405bdf6e11f6) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 6 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xe1de9910 60,340.07 USDC; 0xa9c9a8fb 23,995.88 USDC). Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. An aggregation module wants one of two: this module or 0x222f5c38, with the same validators and the same threshold, so three keys are enough for the largest route. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Two independent owners would each have to act: 0x3965ac3d (2 routes), 0x3f13c135. Nobody can change the module of Eco's three order contracts here (0xec004ab4, 0xec03abb6, 0xec08fb46), but once an order's deadline passes with no proof, anyone can send its reward back to its maker, with no message. A forged proof before that takes the reward; about $106 was open over all of Eco's at the block. Hyperlane's Safe 0x562dfaac sets the Mailbox's default module, but it is outside the routes' administration and doesn't count.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xc9bc31a423876f0866c326e6b8b21d8418a60461: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
