---
id: staticmessageidmultisigism-94a3c34c-signer-quorum
format: 2
title: "Hyperlane module for Base trusts one of two ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys of two committees pass a message; its routes have two owners, who must each switch."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x94a3c34c780c17b2437f34e9b9115989f639414c#code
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
  call: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x25ba4ee5268cbfb8d69bac531aa10368778702bd", "0x9ec803b503e9c7d2611e231521ef3fde73f7a21c"], 1]
  says: "the module names 2 validators and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  has: "00000000000000000000000025ba4ee5268cbfb8d69bac531aa10368778702bd0000000000000000000000009ec803b503e9c7d2611e231521ef3fde73f7a21c"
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
  bytecode: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x94a3c34c780c17b2437f34e9b9115989f639414c"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xc32848c38dd5a5098cd53d33e425c1013a4e06a8"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a09c22474a13b5299050b92d489fbc930954678c"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xa09c22474a13b5299050b92d489fbc930954678c"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f26ac5ddb952780bba074cd631daba765f4dfa300000000000000000000000030eb43ab6d2f47cf580bb5434dc72858adc85cd3"
  says: "0xa09c2247 wants two of its two modules, 0x30eb43ab among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x30eb43ab6d2f47cf580bb5434dc72858adc85cd3"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000021b95dd78589450712d1acf323f89d47c65dbdde"
  says: "for a message from Base, 0x30eb43ab hands the check to 0x21b95dd7"
  for:
  - evidence-2
- id: "step-3"
  call: "0x21b95dd78589450712d1acf323f89d47c65dbdde"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000094a3c34c780c17b2437f34e9b9115989f639414c000000000000000000000000ba901d36de0c5ee5baff3cf2e94c1d087b5bb675"
  says: "0x21b95dd7 wants one of its two modules, 0x94a3c34c among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xc32848c38dd5a5098cd53d33e425c1013a4e06a8"
  fn: "owner()(address)"
  is: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xba901d36de0c5ee5baff3cf2e94c1d087b5bb675"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000025ba4ee5268cbfb8d69bac531aa10368778702bd0000000000000000000000009ec803b503e9c7d2611e231521ef3fde73f7a21c"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x30eb43ab6d2f47cf580bb5434dc72858adc85cd3"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000210500000000000000000000000094a3c34c780c17b2437f34e9b9115989f639414c"
  from: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  is: "0x"
  says: "the owner of the routing module 0x30eb43ab names another module there for Base in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x30eb43ab6d2f47cf580bb5434dc72858adc85cd3"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000210500000000000000000000000094a3c34c780c17b2437f34e9b9115989f639414c"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x9c48903a8b95d7a208dc45a1905da271108dd56a"
  data: "0x0e72cc0600000000000000000000000094a3c34c780c17b2437f34e9b9115989f639414c"
  from: "0xa9421c6f339ec414b7e77449986be9c2ae430c25"
  is: "0x"
  says: "the owner of the route 0x9c48903a names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0xc0d005bf99d73daf5a093417ef4446abd939ef15"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000210500000000000000000000000094a3c34c780c17b2437f34e9b9115989f639414c"
  from: "0xa9421c6f339ec414b7e77449986be9c2ae430c25"
  is: "0x"
  says: "the owner of the routing module 0xc0d005bf names another module there for Base in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-ism"
  call: "0xdfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80"
  fn: "interchainSecurityModule()(address)"
  is: "0xa343c5c484b617f781a0c3fd32b510e0c2574f10"
  says: "the route 0xdfa407ed names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xa343c5c484b617f781a0c3fd32b510e0c2574f10"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105000000000000000000000000bbca34ff173339094cac51e33badee86aa2c35b500000001000000000000000000000000dfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000056957f8b03fec07fc3a3396727a4956665536680000000000000000000000000c0d005bf99d73daf5a093417ef4446abd939ef15"
  says: "for a message from Base to it, 0xa343c5c4 passes the check on to 0xc0d005bf"
  for:
  - notes
- id: "old-0b386c"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args: ["0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"]
  is: 0
  says: "Renzo's old route 0x0b386cae may mint nothing"
  for:
  - notes
- id: "old-dff621"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args: ["0xdff621f952c23972dfd3a9e5d7b9f6339e9c078b"]
  is: 0
  says: "Renzo's old route 0xdff621f9 may mint nothing"
  for:
  - notes
- id: setter-owner
  call: '0xc32848c38dd5a5098cd53d33e425c1013a4e06a8'
  data: '0x0e72cc0600000000000000000000000094a3c34c780c17b2437f34e9b9115989f639414c'
  from: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0xc32848c38dd5a5098cd53d33e425c1013a4e06a8'
  data: '0x0e72cc0600000000000000000000000094a3c34c780c17b2437f34e9b9115989f639414c'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs three signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0x7795bf0d03a8d65698d4bb7ce9f90f2015a71e7d'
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
  source: '0x7795bf0d03a8d65698d4bb7ce9f90f2015a71e7d'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x7795bf0d03a8d65698d4bb7ce9f90f2015a71e7d'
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
- id: owner-30eb43ab
  call: '0x30eb43ab6d2f47cf580bb5434dc72858adc85cd3'
  fn: owner()(address)
  is: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  says: the routing module 0x30eb43ab on the route's path is owned by 0xd1e66263
  for:
  - notes
- id: setter-30eb43ab-owner
  call: '0x30eb43ab6d2f47cf580bb5434dc72858adc85cd3'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000002105000000000000000000000000ba901d36de0c5ee5baff3cf2e94c1d087b5bb675'
  from: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-30eb43ab-other
  call: '0x30eb43ab6d2f47cf580bb5434dc72858adc85cd3'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000002105000000000000000000000000ba901d36de0c5ee5baff3cf2e94c1d087b5bb675'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 1 of 2 validators in code, the route path resolves to it, and two owners would each have to act to switch every route (step 3, MEDIUM)."
  claims: "39c7dd0926ee3c08c3f39e3848ae362babdec8adfd594add46f70929c9b5da1e"
related:
- contract-94a3c34c-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Base is genuine: one of its two validators must have signed it with ECDSA. Five contracts trust it, together with a second committee. A quantum attacker who derives four keys across both can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x94a3c34c780c17b2437f34e9b9115989f639414c#code) names its two validators and the threshold of one in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0xc32848c38dd5a5098cd53d33e425c1013a4e06a8) accepts messages from Base through this module.
- [A second module](https://etherscan.io/address/0xba901d36de0c5ee5baff3cf2e94c1d087b5bb675) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 5 of them reach this module, 5 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0xba901d36, with the same validators and the same threshold, so four keys are enough for the route named above. 5 of the route and chain pairs also want a second committee (0x5eb42b1b); there four keys are needed in all. Rated MEDIUM (exposure rubric, step 3): no single owner can switch every route. Two owners would each have to act: 0xa9421c6f (set on the routing module 0xc0d005bf and setInterchainSecurityModule on 0x9c48903a), 0xd1e66263 (set on the routing module 0x30eb43ab). Renzo's old routes 0x0b386cae and 0xdff621f9 aren't counted: the owner is address 1, so nobody can switch them, but the mint limit is 0 and nothing is released.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x94a3c34c780c17b2437f34e9b9115989f639414c: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
