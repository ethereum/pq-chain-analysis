---
id: staticmessageidmultisigism-93c14683-signer-quorum
format: 2
title: "Hyperlane module for Solana trusts three of five ECDSA validator keys"
status: confirmed
severity: LOW
justification: "Three forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x93c1468366e5901c0fb8fc6b52a75a5484d3c448#code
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
  call: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x28464752829b3ea59a497fca0bdff575c534c3ff", "0x2b7514a2f77bd86bbf093fe6bb67d8611f51c659", "0x38c7a4ca1273ead2e867d096adbcdd0e2acb21d8", "0xcb6bcbd0de155072a7ff486d9d7286b0f71dcc2d", "0xd90ea26ff731d967c5ea660851f7d63cb04ab820"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  has: "00000000000000000000000028464752829b3ea59a497fca0bdff575c534c3ff0000000000000000000000002b7514a2f77bd86bbf093fe6bb67d8611f51c65900000000000000000000000038c7a4ca1273ead2e867d096adbcdd0e2acb21d8000000000000000000000000cb6bcbd0de155072a7ff486d9d7286b0f71dcc2d000000000000000000000000d90ea26ff731d967c5ea660851f7d63cb04ab820"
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
  bytecode: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  data: "0xde523cf3"
  is: "0x00000000000000000000000069d39cd0b60d47460f30f0bd5200f9c46e924ce1"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x69d39cd0b60d47460f30f0bd5200f9c46e924ce1"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000002ea653968633b1c91d35f62821fc019158b214dc000000000000000000000000ccbc73c251bccaa5fef457bdd404b0fb2a776b33"
  says: "0x69d39cd0 wants two of its two modules, 0x2ea65396 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x2ea653968633b1c91d35f62821fc019158b214dc"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000060b377233ed3ea030f4d8cc1209aae46c493c8fb"
  says: "for a message from Solana, 0x2ea65396 hands the check to 0x60b37723"
  for:
  - evidence-2
- id: "step-3"
  call: "0x60b377233ed3ea030f4d8cc1209aae46c493c8fb"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000093c1468366e5901c0fb8fc6b52a75a5484d3c448000000000000000000000000f7537f8eacfb0f90e403ef526a0f4c4daeaf1762"
  says: "0x60b37723 wants one of its two modules, 0x93c14683 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-261a17"
  call: "0xe0b7ad7f8f26e2b00c8b47b5df370f15f90fcf48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x261a172eb72d8d32837d123e8acc4d2e44117195"]
  is: "3160606435762155941249271952"
  says: "the route 0x261a172e holds 3,160,606,435.76 SOLX"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  fn: "owner()(address)"
  is: "0xbd7d967514272c6f8f712e68814cb9a96b1c7bf9"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xf7537f8eacfb0f90e403ef526a0f4c4daeaf1762"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000500000000000000000000000028464752829b3ea59a497fca0bdff575c534c3ff0000000000000000000000002b7514a2f77bd86bbf093fe6bb67d8611f51c65900000000000000000000000038c7a4ca1273ead2e867d096adbcdd0e2acb21d8000000000000000000000000cb6bcbd0de155072a7ff486d9d7286b0f71dcc2d000000000000000000000000d90ea26ff731d967c5ea660851f7d63cb04ab820"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x2ea653968633b1c91d35f62821fc019158b214dc"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000536f6c4d00000000000000000000000093c1468366e5901c0fb8fc6b52a75a5484d3c448"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the routing module 0x2ea65396 names another module there for Solana in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x2ea653968633b1c91d35f62821fc019158b214dc"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000536f6c4d00000000000000000000000093c1468366e5901c0fb8fc6b52a75a5484d3c448"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  fn: "interchainSecurityModule()(address)"
  is: "0x69d39cd0b60d47460f30f0bd5200f9c46e924ce1"
  says: "the route 0x261a172e names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x69d39cd0b60d47460f30f0bd5200f9c46e924ce1"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4dbad0506ac845d49a34d26dfae1d0a2ec5927a008acc29d58091b4fc8369ed62500000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e44117195000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000002ea653968633b1c91d35f62821fc019158b214dc000000000000000000000000ccbc73c251bccaa5fef457bdd404b0fb2a776b33"
  says: "for a message from Solana to it, 0x69d39cd0 passes the check on to 0x2ea65396"
  for:
  - notes
- id: setter-owner
  call: '0x261a172eb72d8d32837d123e8acc4d2e44117195'
  data: '0x0e72cc0600000000000000000000000093c1468366e5901c0fb8fc6b52a75a5484d3c448'
  from: '0xbd7d967514272c6f8f712e68814cb9a96b1c7bf9'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0x261a172eb72d8d32837d123e8acc4d2e44117195'
  data: '0x0e72cc0600000000000000000000000093c1468366e5901c0fb8fc6b52a75a5484d3c448'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: owner-code
  code: '0xbd7d967514272c6f8f712e68814cb9a96b1c7bf9'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-sent
  nonce: '0xbd7d967514272c6f8f712e68814cb9a96b1c7bf9'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: route-handle
  source: '0xcc340d5448521a8fa67dd02fa031734a88823b15'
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
  source: '0xcc340d5448521a8fa67dd02fa031734a88823b15'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0xcc340d5448521a8fa67dd02fa031734a88823b15'
  file: contracts/token/HypERC20Collateral.sol
  has: wrappedToken.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 100
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-2ea65396
  call: '0x2ea653968633b1c91d35f62821fc019158b214dc'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing module 0x2ea65396 on the route's path is owned by 0x562dfaac
  for:
  - notes
- id: setter-2ea65396-owner
  call: '0x2ea653968633b1c91d35f62821fc019158b214dc'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000536f6c4d000000000000000000000000f7537f8eacfb0f90e403ef526a0f4c4daeaf1762'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-2ea65396-other
  call: '0x2ea653968633b1c91d35f62821fc019158b214dc'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000536f6c4d000000000000000000000000f7537f8eacfb0f90e403ef526a0f4c4daeaf1762'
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 5 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "9ee0734dc4a87cf496727264b16d3a8cd3258e64e6f35f4f07e9ce3b51cca3a3"
related:
- contract-93c14683-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Solana is genuine: three of its five validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives three keys can fake a message and take what they hold.

## Evidence

- [The module](https://etherscan.io/address/0x93c1468366e5901c0fb8fc6b52a75a5484d3c448#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x261a172eb72d8d32837d123e8acc4d2e44117195) holds 3,160,606,435.76 SOLX and accepts messages from Solana through this module.
- [A second module](https://etherscan.io/address/0xf7537f8eacfb0f90e403ef526a0f4c4daeaf1762) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. They hold no priced token. 1 of them holds a token with no price here: 3,160,606,435.76 SOLX. An aggregation module wants one of two: this module or 0xf7537f8e, with the same validators and the same threshold, so three keys are enough for the route. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x562dfaac, controls (set on the routing module 0x2ea65396), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x93c1468366e5901c0fb8fc6b52a75a5484d3c448: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
