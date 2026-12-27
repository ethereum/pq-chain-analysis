---
id: staticmessageidmultisigism-062e4f7e-signer-quorum
format: 2
title: "Hyperlane module for Fluent trusts three of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; the route's own owner has to upgrade it to use another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 748647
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
  call: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x6a07e3406536d3a117f41850e69c70961d002efe", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 3 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000006a07e3406536d3a117f41850e69c70961d002efe000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  bytecode: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100006313010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100006313010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009c3ad71fdc00c359f95dad734e390384785281a0"
  says: "for a message from Fluent, 0x5777ee08 hands the check to 0x9c3ad71f"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9c3ad71fdc00c359f95dad734e390384785281a0"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100006313010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e071700000000000000000000000008d3c8c05e16e0f88b02d043768fd80056e654d2"
  says: "0x9c3ad71f wants one of its two modules, 0x062e4f7e among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - notes
- id: "twin"
  call: "0x08d3c8c05e16e0f88b02d043768fd80056e654d2"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000006a07e3406536d3a117f41850e69c70961d002efe000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "m-held"
  call: "0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"]
  is: "156312609508730"
  says: "M0's HubPortal holds 156,312,609.51 M"
  for:
  - what
  - evidence-2
  - notes
  - whose
- id: "m-adapter"
  call: "0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"
  fn: "supportedBridgeAdapter(uint32,address)(bool)"
  args: [25363, "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"]
  is: true
  says: "the portal accepts messages from Fluent through its Hyperlane adapter 0xfcc1d596"
  for:
  - what
  - evidence-2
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
  data: "0x6f72df7500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000112030000000100006313000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - notes
- id: "m-step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000112030000000100006313000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x0000000000000000000000009c3ad71fdc00c359f95dad734e390384785281a0"
  says: "for a message from Fluent to the adapter, 0x5777ee08 hands the check to 0x9c3ad71f"
  for:
  - notes
- id: "m-step-3"
  call: "0x9c3ad71fdc00c359f95dad734e390384785281a0"
  data: "0x6f72df7500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000112030000000100006313000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e071700000000000000000000000008d3c8c05e16e0f88b02d043768fd80056e654d2"
  says: "0x9c3ad71f wants one of its two modules, 0x062e4f7e among them"
  for:
  - notes
- id: "m-forged"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000006313000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c0000000000000000000000ae4ed996ea000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from Fluent has the portal pay 748,647.19 M to an address it names"
  for:
  - what
  - evidence-2
  - notes
- id: "m-over"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000006313000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c0000000000000000000000ae4f722d6b000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  reverts_with: "0x1a2d9e02"
  says: "the same message for 10 M more is refused, the portal's limit for Fluent"
  for:
  - notes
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
- id: owner-5777ee08
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing module 0x5777ee08 on the route's path is owned by 0x562dfaac
  for:
  - notes
- id: setter-5777ee08-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000631300000000000000000000000008d3c8c05e16e0f88b02d043768fd80056e654d2'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000631300000000000000000000000008d3c8c05e16e0f88b02d043768fd80056e654d2'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x4f1ef28600000000000000000000000023b7fd5ad5e4fdce30796e887086bcc749da421a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  is: "0x"
  says: "the admin of the route 0xfcc1d596 can upgrade it"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x4f1ef28600000000000000000000000023b7fd5ad5e4fdce30796e887086bcc749da421a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 3 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "7ca47e14a4b32681b829e2159a6e9ac3a27ea6688dc00aa7773a58d9a47b5d36"
- who: "siriusthemaster:reader-5374, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 32/32 checks ok at block 26700000: 0x062e4f7e fixes 3 of 3 ECDSA validators; the route admin can upgrade it; another account cannot (MEDIUM)."
  claims: "9c08350bb59173cafdc63a43970f8397fd08b2bb6f5a9ea6740beea519c455ea"
related:
- contract-062e4f7e-fixed-signer
---
## What happens

This Hyperlane module checks messages from Fluent: all three of its validators must sign each with ECDSA. It guards M0's portal, which holds 156.3 million M. A quantum attacker with three keys can fake a message and take up to 749,000 M.

## Evidence

- [The module](https://etherscan.io/address/0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717#code) names its three validators and the threshold of three in its own code, so nothing can change them.
- [M0's portal](https://etherscan.io/address/0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd) holds 156,312,609.51 M and pays it out on a message from Fluent that this module passes, up to 748,647.19 M.
- [A second module](https://etherscan.io/address/0x08d3c8c05e16e0f88b02d043768fd80056e654d2) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module. The route itself holds no token. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. An aggregation module wants one of two: this module or 0x08d3c8c0, with the same validators and the same threshold, so three keys are enough for the route. M0's HubPortal (0xd925c84b) holds 156,312,609.51 M and pays it out on a message through its Hyperlane adapter 0xfcc1d596, which holds nothing and follows the default module. The portal limits Fluent to what was bridged there, 748,647.19 M. value.usd counts these 748,647.19 M at M's $1 peg. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): the route takes the Mailbox's default module and has no setting for another, so its owner, M0's admin Safe 0x48670b46, has to upgrade it. Hyperlane's Safe 0x562dfaac sets the Mailbox's default module, but it is outside the routes' administration and doesn't count.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x062e4f7e9fd43cd6c2e6cf544c3d7c8bf40e0717: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration. Value 0 to 748,647: M counted at its $1 peg.
