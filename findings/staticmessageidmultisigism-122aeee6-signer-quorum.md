---
id: staticmessageidmultisigism-122aeee6-signer-quorum
format: 2
title: "Hyperlane module for Binance Smart Chain trusts four of six ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys pass any message; its routes have two owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x122aeee6f2118bebdb1f862b9b7eaaf72444f016#code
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
evidence_level: source
checks:
- id: "vt"
  call: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x24c1506142b2c859aee36474e59ace09784f71e8", "0x2d74f6edfd08261c927ddb6cb37af57ab89f0eff", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x570af9b7b36568c8877eebba6c6727aa9dab7268", "0xc67789546a7a983bf06453425231ab71c119153f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca400000000000000000000000024c1506142b2c859aee36474e59ace09784f71e80000000000000000000000002d74f6edfd08261c927ddb6cb37af57ab89f0eff0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000570af9b7b36568c8877eebba6c6727aa9dab7268000000000000000000000000c67789546a7a983bf06453425231ab71c119153f"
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
  bytecode: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8"
  data: "0xde523cf3"
  is: "0x000000000000000000000000e6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000003801010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cb0407ec7004e9017ead0975d2358c7acb862a0800000000000000000000000099e055700c437d2127b7b0dd9fb96119a7cd021a"
  says: "0xe6896bbb wants two of its two modules, 0xcb0407ec among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xcb0407ec7004e9017ead0975d2358c7acb862a08"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000003801010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000f02aa0f41fbdbfef1bc6fc668ef8cd187eba4eb8"
  says: "for a message from Binance Smart Chain, 0xcb0407ec hands the check to 0xf02aa0f4"
  for:
  - evidence-2
- id: "step-3"
  call: "0xf02aa0f41fbdbfef1bc6fc668ef8cd187eba4eb8"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000003801010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000122aeee6f2118bebdb1f862b9b7eaaf72444f016000000000000000000000000d40819044ccc8e70b1631bfd7e587c966c7cb49d"
  says: "0xf02aa0f4 wants one of its two modules, 0x122aeee6 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-25c147"
  call: "0xfc82bb4ba86045af6f327323a46e80412b91b27d"
  fn: "balanceOf(address)(uint256)"
  args: ["0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8"]
  is: "13050260693049253952"
  says: "the route 0x25c147bd holds 13.05 PROM"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8"
  fn: "owner()(address)"
  is: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  says: "the owner of the route, a contract"
  for:
  - notes
- id: "twin"
  call: "0xd40819044ccc8e70b1631bfd7e587c966c7cb49d"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca400000000000000000000000024c1506142b2c859aee36474e59ace09784f71e80000000000000000000000002d74f6edfd08261c927ddb6cb37af57ab89f0eff0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000570af9b7b36568c8877eebba6c6727aa9dab7268000000000000000000000000c67789546a7a983bf06453425231ab71c119153f"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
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
  source: '0x05e686491506b3ee761b09afad8272764031a612'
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
  source: '0x05e686491506b3ee761b09afad8272764031a612'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x05e686491506b3ee761b09afad8272764031a612'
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
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000038000000000000000000000000d40819044ccc8e70b1631bfd7e587c966c7cb49d'
  from: '0xa72f2eac9e63fa5789dd46871dcce70459e63a9c'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-cb0407ec-other
  call: '0xcb0407ec7004e9017ead0975d2358c7acb862a08'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000000038000000000000000000000000d40819044ccc8e70b1631bfd7e587c966c7cb49d'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8"
  data: "0x0e72cc06000000000000000000000000122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  from: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  is: "0x"
  says: "the owner of the route 0x25c147bd names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8"
  data: "0x0e72cc06000000000000000000000000122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  data: "0x0e72cc06000000000000000000000000122aeee6f2118bebdb1f862b9b7eaaf72444f016"
  from: "0xdbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  is: "0x"
  says: "the owner of the route 0x6e34d5f4 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000025c147bd61bdab6ce5a1ae4939d2765092e0e2f80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b000000000000000000000000000000000000000000000000000000000000000000000000000000006e34d5f4e90ac603e4d832282a4696219e7424800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a72f2eac9e63fa5789dd46871dcce70459e63a9c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000dbf7e43f1dbde40a67d80658ed4d53b809b5d43b"
  says: "who controls one route of each owner: 2 reads, no two owners the same"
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 4 of 6 validators in code, the route path resolves to it, and two owners would each have to act to switch every route (step 3, MEDIUM)."
  claims: "62004d5cd6b730f8632c4767a7f9e61521bdfddce7e582d3dba4207b33c53b57"
- who: "siriusthemaster:reader-5374, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 28/28 checks ok at block 26700000: 0x122aeee6 fixes 4 of 6 ECDSA validators; 2 independent route owners (MEDIUM)."
  claims: "d3f65f7b5d29226b0b40d4b770e377767b32f570b6cd759a011de98f95286c9e"
related:
- contract-122aeee6-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Binance Smart Chain is genuine: four of its six validators must have signed it with ECDSA. Two contracts trust it. A quantum attacker who derives four keys can fake a message and take what they hold.

## Evidence

- [The module](https://etherscan.io/address/0x122aeee6f2118bebdb1f862b9b7eaaf72444f016#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0x25c147bd61bdab6ce5a1ae4939d2765092e0e2f8) holds 13.05 PROM and accepts messages from Binance Smart Chain through this module.
- [A second module](https://etherscan.io/address/0xd40819044ccc8e70b1631bfd7e587c966c7cb49d) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. They hold no priced token. 1 of them holds a token with no price here: 13.05 PROM. An aggregation module wants one of two: this module or 0xd4081904, with the same validators and the same threshold, so four keys are enough for the route named above. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Two independent owners would each have to act: 0xa72f2eac, 0xdbf7e43f.

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x122aeee6f2118bebdb1f862b9b7eaaf72444f016: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM kept (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
