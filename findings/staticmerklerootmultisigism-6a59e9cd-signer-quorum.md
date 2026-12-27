---
id: staticmerklerootmultisigism-6a59e9cd-signer-quorum
format: 2
title: "Hyperlane module for Aleo trusts three of four ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have three owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6a59e9cd52006ed0fe622c6c817de277ab21b10f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 916417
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
  call: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x98ea4149045841d5d0423198bc3ad754227e8185", "0x9a400971b5ae35bafb9d0bfaba49b45cdac6e8ef", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000098ea4149045841d5d0423198bc3ad754227e81850000000000000000000000009a400971b5ae35bafb9d0bfaba49b45cdac6e8ef000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  bytecode: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001616c656f01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001616c656f01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000b357df70cc6ece91d012b9c028a5dafbc767fa71"
  says: "for a message from Aleo, 0x5777ee08 hands the check to 0xb357df70"
  for:
  - evidence-2
- id: "step-3"
  call: "0xb357df70cc6ece91d012b9c028a5dafbc767fa71"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001616c656f01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000011f145b615f8f7854bdbe08727b7e90fcdf55bec0000000000000000000000006a59e9cd52006ed0fe622c6c817de277ab21b10f"
  says: "0xb357df70 wants one of its two modules, 0x6a59e9cd among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-38d447-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"]
  is: "513485582361178691217"
  says: "the route 0x38d44769 holds 513.4856 ETH"
  for:
  - what
  - evidence-2
- id: "holds-20cdc8-wbtc"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x20cdc85778b732073f7eecef3df25c0d310f8772"]
  is: "239755562"
  says: "the route 0x20cdc857 holds 2.3976 WBTC"
  for:
  - what
- id: "holds-78ac7f-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x78ac7fecd1857f5beee98ab39096c9781f976d97"]
  is: "93818584"
  says: "the route 0x78ac7fec holds 93.8186 USDC"
  for:
  - what
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - notes
- id: "twin"
  call: "0x11f145b615f8f7854bdbe08727b7e90fcdf55bec"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000098ea4149045841d5d0423198bc3ad754227e81850000000000000000000000009a400971b5ae35bafb9d0bfaba49b45cdac6e8ef000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  says: the owner is a Safe that needs six signatures
  for:
  - notes
- id: safe-version
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0x3fbc926e59ea0ec964983139df5f822f13d5311a'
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
  source: '0x3fbc926e59ea0ec964983139df5f822f13d5311a'
  file: contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x3fbc926e59ea0ec964983139df5f822f13d5311a'
  file: contracts/token/libs/TokenCollateral.sol
  has: Address.sendValue(payable(_recipient), _amount);
  says: a delivered message sends the native token to the recipient
  for:
  - what
  - evidence-2
  line: 21
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-5777ee08
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing module 0x5777ee08 on the route's path is owned by 0x562dfaac
  for:
  - notes
- id: setter-5777ee08-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000616c656f00000000000000000000000011f145b615f8f7854bdbe08727b7e90fcdf55bec'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000616c656f00000000000000000000000011f145b615f8f7854bdbe08727b7e90fcdf55bec'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
  data: "0x0e72cc060000000000000000000000006a59e9cd52006ed0fe622c6c817de277ab21b10f"
  from: "0x738bb9f27b5757797ba730390b4e43a9f4c2a011"
  is: "0x"
  says: "the owner of the route 0x38d44769 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
  data: "0x0e72cc060000000000000000000000006a59e9cd52006ed0fe622c6c817de277ab21b10f"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x516e156e987175d74614cc2bc960f148a610f0b3"
  data: "0x0e72cc060000000000000000000000006a59e9cd52006ed0fe622c6c817de277ab21b10f"
  from: "0x2e652f84c4826df6030363b7a0a3e46c60fa7127"
  is: "0x"
  says: "the owner of the route 0x516e156e names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0xe5a2ccf532919f93855f324c1f8a7996065f53da"
  data: "0x0e72cc060000000000000000000000006a59e9cd52006ed0fe622c6c817de277ab21b10f"
  from: "0x1c5f2949c55890f776f7441dfefc00534508e194"
  is: "0x"
  says: "the owner of the route 0xe5a2ccf5 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000000000000000000000000000516e156e987175d74614cc2bc960f148a610f0b30000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000000000000000000000000000e5a2ccf532919f93855f324c1f8a7996065f53da0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000738bb9f27b5757797ba730390b4e43a9f4c2a0110000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000002e652f84c4826df6030363b7a0a3e46c60fa71270000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000001c5f2949c55890f776f7441dfefc00534508e194"
  says: "who controls one route of each owner: 3 reads, no two owners the same"
  for:
  - justification
  - action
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
  claims: "63a104bc229602f800438f4727c2fe91b33841a87cc62151afb8ecb4780a0d56"
- who: "siriusthemaster:reader-5374, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 29 of 29 checks re-ran ok at block 26700000: module verifies its validator quorum with ECDSA; route owners (three) can each switch their route to another module."
  claims: "2dec938c58249579e9aea26fdf5c4130a316a8df954781f41bbd21a9cd5d437e"
related:
- contract-6a59e9cd-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Aleo is genuine: three of its four validators must have signed it with ECDSA. Nine contracts trust it, and they hold about $916,000. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x6a59e9cd52006ed0fe622c6c817de277ab21b10f#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a) holds 513.4856 ETH and accepts messages from Aleo through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0x11f145b615f8f7854bdbe08727b7e90fcdf55bec) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 9 of them reach this module. Value basis escrow: what those routes hold in ETH and priced tokens (0x38d44769 513.4856 ETH; 0x20cdc857 2.3976 WBTC; 0x78ac7fec 93.82 USDC; 0x3c2064d7 33.53 USDT; 0x83cb5e57 0.0010 PAXG). 3 of them hold a token with no price here: 704,652.25 BAT, 181,042.55 USAD, 75,001.87 USDG. 1 of them mints a token on a message, which no price here counts: ALEO. An aggregation module wants one of two: this module or 0x11f145b6, with the same validators and the same threshold, so three keys are enough for the largest route. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Three independent owners would each have to act: 0x738bb9f2 (7 routes), 0x2e652f84, 0x1c5f2949. Hyperlane's Safe 0x562dfaac sets the Mailbox's default module, but it is outside the routes' administration and doesn't count.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x6a59e9cd52006ed0fe622c6c817de277ab21b10f: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
