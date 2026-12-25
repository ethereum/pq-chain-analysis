---
id: staticmessageidmultisigism-6f66b63a-signer-quorum
format: 2
title: "Hyperlane module for 0G trusts four of six ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Four forged keys pass any message; the Mailbox's owner can change the default module, and a route can name its own."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6f66b63afbf50766fb40fac0e432cae8bab4f419#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 300124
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
  call: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x25c5fc524ac7ef5e7868644fbe68793e5eb179ea", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x782ac2b5244b69779bd7214a2d60212fb35c3ae7", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xd3e6a4e61b5d902a63df6dac9db5585d9f319b09"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  has: "00000000000000000000000025c5fc524ac7ef5e7868644fbe68793e5eb179ea0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000782ac2b5244b69779bd7214a2d60212fb35c3ae7000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000d3e6a4e61b5d902a63df6dac9db5585d9f319b09"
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
  bytecode: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100004115010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100004115010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000409f28aa7949412aac9cc0f8bcea04a1296b9139"
  says: "for a message from 0G, 0x5777ee08 hands the check to 0x409f28aa"
  for:
  - evidence-2
- id: "step-3"
  call: "0x409f28aa7949412aac9cc0f8bcea04a1296b9139"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100004115010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000020f47986f1bb870e61f0a206a1055bca93451a5c0000000000000000000000006f66b63afbf50766fb40fac0e432cae8bab4f419"
  says: "0x409f28aa wants one of its two modules, 0x6f66b63a among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x20f47986f1bb870e61f0a206a1055bca93451a5c"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000025c5fc524ac7ef5e7868644fbe68793e5eb179ea0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000782ac2b5244b69779bd7214a2d60212fb35c3ae7000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000d3e6a4e61b5d902a63df6dac9db5585d9f319b09"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: setter-owner
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  data: '0xf794687a0000000000000000000000006f66b63afbf50766fb40fac0e432cae8bab4f419'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the Mailbox owner can change its default module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  data: '0xf794687a0000000000000000000000006f66b63afbf50766fb40fac0e432cae8bab4f419'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  says: the owner is a Safe that needs six signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0x23b7fd5ad5e4fdce30796e887086bcc749da421a'
  file: lib/m-portal-v2/evm/src/bridgeAdapters/hyperlane/HyperlaneBridgeAdapter.sol
  has: if (msg.sender != mailbox) revert NotMailbox();
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 69
  - 82
- id: route-router
  source: '0x23b7fd5ad5e4fdce30796e887086bcc749da421a'
  file: lib/m-portal-v2/evm/src/bridgeAdapters/hyperlane/HyperlaneBridgeAdapter.sol
  line: 73
  has: if (sender != _getPeerOrRevert(sourceChainId)) revert UnsupportedSender(sender);
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x23b7fd5ad5e4fdce30796e887086bcc749da421a'
  file: lib/m-portal-v2/evm/src/bridgeAdapters/hyperlane/HyperlaneBridgeAdapter.sol
  has: IPortal(portal).receiveMessage(sourceChainId, payload);
  says: a delivered message passes the payload to the portal
  for:
  - what
  - evidence-2
  line: 75
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: "m-held"
  call: "0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"]
  is: "156312609508730"
  says: "M0's HubPortal holds 156,312,609.51 M"
  for:
  - notes
- id: "m-adapter"
  call: "0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"
  fn: "supportedBridgeAdapter(uint32,address)(bool)"
  args: [16661, "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"]
  is: true
  says: "the portal accepts messages from 0G through its Hyperlane adapter 0xfcc1d596"
  for:
  - notes
- id: "m-default"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  fn: "interchainSecurityModule()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the adapter names no module, so the Mailbox's default applies"
  for:
  - notes
- id: "m-default-ism"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "defaultIsm()(address)"
  is: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "the Mailbox's default module"
  for:
  - notes
- id: "m-step-1"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df7500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000112030000000100004115000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - notes
- id: "m-step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000112030000000100004115000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x000000000000000000000000409f28aa7949412aac9cc0f8bcea04a1296b9139"
  says: "for a message from 0G to the adapter, 0x5777ee08 hands the check to 0x409f28aa"
  for:
  - notes
- id: "m-step-3"
  call: "0x409f28aa7949412aac9cc0f8bcea04a1296b9139"
  data: "0x6f72df7500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000112030000000100004115000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000020f47986f1bb870e61f0a206a1055bca93451a5c0000000000000000000000006f66b63afbf50766fb40fac0e432cae8bab4f419"
  says: "0x409f28aa wants one of its two modules, 0x6f66b63a among them"
  for:
  - notes
- id: "m-forged"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000004115000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000000000008dff80000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from 0G has the portal pay 9.31 M to an address it names"
  for:
  - notes
- id: "m-over"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000004115000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c00000000000000000000000001269601000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  reverts_with: "0x1a2d9e02"
  says: "the same message for 10 M more is refused, the portal's limit for 0G"
  for:
  - notes
- id: usdt-route-lockbox
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: lockbox()(address)
  is: '0x6d265c7dd8d76f25155f1a7687c693fdc1220d12'
  says: the route releases through the USDT lockbox 0x6d265c7d
  for:
  - notes
- id: usdt-route-token
  call: '0x88ac0fc430130983c0ddeb4c22574056d8340ca8'
  fn: wrappedToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the route's token is USDT
  for:
  - notes
- id: usdt-lockbox
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6d265c7dd8d76f25155f1a7687c693fdc1220d12'
  is: '300492782170'
  says: the USDT lockbox holds 300,492.78 USDT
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
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000411500000000000000000000000020f47986f1bb870e61f0a206a1055bca93451a5c'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000411500000000000000000000000020f47986f1bb870e61f0a206a1055bca93451a5c'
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
reviews: []
related:
- contract-6f66b63a-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from 0G is genuine: four of its six validators must have signed it with ECDSA. Four contracts trust it. A quantum attacker who derives four keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x6f66b63afbf50766fb40fac0e432cae8bab4f419#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0xfcc1d596ad6cab0b5394eaa447d8626813180f32) accepts messages from 0G through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0x20f47986f1bb870e61f0a206a1055bca93451a5c) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 4 of them reach this module, 2 through a module of their own. They hold no priced token. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. An aggregation module wants one of two: this module or 0x20f47986, with the same validators and the same threshold, so four keys are enough for the route named above. M0's HubPortal (0xd925c84b) holds 156,312,609.51 M and pays it out on a message through its Hyperlane adapter 0xfcc1d596, which holds nothing and follows the default module. The portal limits 0G to what was bridged there, 9.31 M. M has no price in the repository's token list, so value.usd leaves it out. The USDT route 0x88ac0fc4 releases through lockbox 0x6d265c7d, which holds 300,492.78 USDT. The route can be switched to another module with one setter call by the Mailbox owner 0x562dfaac27a84be6c96273f5c9594da1681c0da7 (also owner of the routing module 0x5777ee08c03e71a7381166d263bd67319a323adf).

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- meta-proxy: the runtime pushes the implementation address in its code and delegatecalls it; the validators and threshold stand in its own code, so it is not upgradeable
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x6f66b63afbf50766fb40fac0e432cae8bab4f419: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rating left open: the owner count is being finalized.

### Questions

- Rating open: the fewest owners who can switch all routes is being counted; the final list is pending.
