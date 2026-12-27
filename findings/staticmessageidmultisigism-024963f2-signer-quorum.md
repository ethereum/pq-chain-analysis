---
id: staticmessageidmultisigism-024963f2-signer-quorum
format: 2
title: "Hyperlane module for Arbitrum trusts three of five ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have three owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x024963f240efd2dc17260e987142dc10ec5d40ff#code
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
evidence_level: source
checks:
- id: "vt"
  call: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4d966438fe9e2b1e7124c87bbb90cb4f0f6c59a1", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x57ddf0cd46f31ead8084069ce481507f4305c716", "0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  has: "0000000000000000000000004d966438fe9e2b1e7124c87bbb90cb4f0f6c59a10000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000de6c50c3e49852dd9fe0388166ebc1ba39ad8505"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x024963f240efd2dc17260e987142dc10ec5d40ff"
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
  says: "0xcd3441e6 wants one of its two modules, 0x024963f2 among them"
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
  call: "0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000004d966438fe9e2b1e7124c87bbb90cb4f0f6c59a10000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000de6c50c3e49852dd9fe0388166ebc1ba39ad8505"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: setter-owner
  call: '0xba18df45758a09647f1902a06807844ea5dd47b4'
  data: '0x0e72cc06000000000000000000000000024963f240efd2dc17260e987142dc10ec5d40ff'
  from: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  is: 0x
  says: the owner can point the route at another module
  for:
  - notes
- id: setter-other
  call: '0xba18df45758a09647f1902a06807844ea5dd47b4'
  data: '0x0e72cc06000000000000000000000000024963f240efd2dc17260e987142dc10ec5d40ff'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: timelock-delay
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: getMinDelay()(uint256)
  is: '86400'
  says: the owner is a TimelockController with a one-day delay
  for:
  - notes
- id: timelock-proposer
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  is: true
  says: the Safe holds the proposer role
  for:
  - notes
- id: timelock-executor
  call: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: the executor role is open to all accounts after the delay
  for:
  - notes
- id: proposer-safe-threshold
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: getThreshold()(uint256)
  is: '2'
  says: the proposer is a Safe that needs two signatures
  for:
  - notes
- id: proposer-safe-version
  call: '0xd9f45537829d8475893fc71ce7a95e63fc98cc7b'
  fn: VERSION()(string)
  is: 1.3.0
  says: the proposer is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0x736f1150203e88e6aba183f216a4a51b6ca12156'
  file: contracts/client/Router.sol
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 96
  - 109
- id: route-router
  source: '0x736f1150203e88e6aba183f216a4a51b6ca12156'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x736f1150203e88e6aba183f216a4a51b6ca12156'
  file: contracts/token/HypERC20Collateral.sol
  has: wrappedToken.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 78
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-cb0407ec
  call: '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
  fn: owner()(address)
  is: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  says: the routing module 0xcb0407ec on the route's path is owned by 0xa72f2eac
  for:
  - notes
- id: setter-cb0407ec-owner
  call: '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee'
  from: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-cb0407ec-other
  call: '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0x0e72cc06000000000000000000000000024963f240efd2dc17260e987142dc10ec5d40ff"
  from: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  is: "0x"
  says: "the owner of the route 0xba18df45 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0x0e72cc06000000000000000000000000024963f240efd2dc17260e987142dc10ec5d40ff"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc06000000000000000000000000024963f240efd2dc17260e987142dc10ec5d40ff"
  from: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  is: "0x"
  says: "the owner of the route 0x6e34d5f4 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0xe0d19eb19dbefe967a41ff7b650434b1c85011fc"
  data: "0x0e72cc06000000000000000000000000024963f240efd2dc17260e987142dc10ec5d40ff"
  from: "0xaced1b5e8b5ffe49b74e93b2c5ff1504558b7fd9"
  is: "0x"
  says: "the owner of the route 0xe0d19eb1 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b000000000000000000000000000000000000000000000000000000000000000000000000000000006e34d5f4e90ac603e4d832282a4696219e7424800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fc0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a72f2eac9e63fa5789dd46871dcce70459e63a9c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dbf7e43f1dbde40a67d80658ed4d53b809b5d43b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000aced1b5e8b5ffe49b74e93b2c5ff1504558b7fd9"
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 5 validators in code, the route path resolves to it, and two owners would each have to act to switch every route (step 3, MEDIUM)."
  claims: "d0e780cd46a36f771225fa7d76ee5472eacb7a6e2cfe0c75b9981db734455ab1"
- who: "siriusthemaster:reader-5374, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 32/32 checks ok at block 26700000: 0x024963f2 fixes 3 of 5 ECDSA validators; 3 independent route owners (MEDIUM)."
  claims: "89eb40fbef1078b98674f4405ea46cdfc09a831205456c1bab0e1f88ab56f53b"
related:
- contract-024963f2-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Arbitrum is genuine: three of its five validators must have signed it with ECDSA. Four contracts trust it, and they hold about $90,700. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x024963f240efd2dc17260e987142dc10ec5d40ff#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xba18df45758a09647f1902a06807844ea5dd47b4) holds 90,147.59 USDT and accepts messages from Arbitrum through this module.
- [A second module](https://etherscan.io/address/0x406f0bd6e5bc9e66990a610f1bc21d4ace2ac0ee) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 4 of them reach this module, 4 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xba18df45 90,147.59 USDT; 0x424712be 661.41 USDC). An aggregation module wants one of two: this module or 0x406f0bd6, with the same validators and the same threshold, so three keys are enough for the largest route. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Three independent owners would each have to act: 0xa72f2eac (2 routes), 0xdbf7e43f, 0xaced1b5e.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x024963f240efd2dc17260e987142dc10ec5d40ff: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM kept (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
