---
id: staticmerklerootmultisigism-9e2da262-signer-quorum
format: 2
title: "Hyperlane module for Citrea trusts two of three ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 23993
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
  call: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xd2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000d2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"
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
  bytecode: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xa9c9a8fb36ce3e5ffbac3757da7141262723541f"
  data: "0xde523cf3"
  is: "0x000000000000000000000000d26e884f265f2b692cdfaf5ad42f37036b0d0b7e"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xd26e884f265f2b692cdfaf5ad42f37036b0d0b7e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000004efdf322edcb59cd1353fc86cf0bf0dafd4b11fb00000000000000000000000071224921af49e647aa7e9939c6e2fa2af9b1599b"
  says: "0xd26e884f wants one of its two modules, 0x4efdf322 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x4efdf322edcb59cd1353fc86cf0bf0dafd4b11fb"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Citrea, 0x4efdf322 hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000002a481c78331332c557a1b579e4d9ada50b906ca1"
  says: "for a message from Citrea, 0x5777ee08 hands the check to 0x2a481c78"
  for:
  - evidence-2
- id: "step-5"
  call: "0x2a481c78331332c557a1b579e4d9ada50b906ca1"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001012010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a9c9a8fb36ce3e5ffbac3757da7141262723541f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000009e2da262fe04b8f96ef3ef99ed9c00a48a690db5000000000000000000000000f63348536c1c02f614939156cafedefd86bca135"
  says: "0x2a481c78 wants one of its two modules, 0x9e2da262 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-a9c9a8-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa9c9a8fb36ce3e5ffbac3757da7141262723541f"]
  is: "23995884737"
  says: "the route 0xa9c9a8fb holds 23,995.8847 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xa9c9a8fb36ce3e5ffbac3757da7141262723541f"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xf63348536c1c02f614939156cafedefd86bca135"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000d2e26f9089e9ff6a1ea9f7e90575e985cfea7f03"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: setter-owner
  call: '0xa9c9a8fb36ce3e5ffbac3757da7141262723541f'
  data: '0x0e72cc060000000000000000000000009e2da262fe04b8f96ef3ef99ed9c00a48a690db5'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0xa9c9a8fb36ce3e5ffbac3757da7141262723541f'
  data: '0x0e72cc060000000000000000000000009e2da262fe04b8f96ef3ef99ed9c00a48a690db5'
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
  - justification
  - notes
- id: safe-version
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0xcaad30a0eed46e8803db01dc84643c4cb6839e9e'
  file: contracts/token/CrossCollateralRouter.sol
  has: if (msg.sender == address(mailbox)) {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 180
  - 193
- id: route-router
  source: '0xcaad30a0eed46e8803db01dc84643c4cb6839e9e'
  file: contracts/token/CrossCollateralRouter.sol
  line: 192
  has: _requireAuthorizedRouter(_origin, _sender);
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0xcaad30a0eed46e8803db01dc84643c4cb6839e9e'
  file: contracts/token/libs/TokenCollateral.sol
  has: token.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 60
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
  args: [4114, "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"]
  is: true
  says: "the portal accepts messages from Citrea through its Hyperlane adapter 0xfcc1d596"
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
  data: "0x6f72df7500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000112030000000100001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - notes
- id: "m-step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000112030000000100001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x0000000000000000000000002a481c78331332c557a1b579e4d9ada50b906ca1"
  says: "for a message from Citrea to the adapter, 0x5777ee08 hands the check to 0x2a481c78"
  for:
  - notes
- id: "m-step-3"
  call: "0x2a481c78331332c557a1b579e4d9ada50b906ca1"
  data: "0x6f72df7500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000112030000000100001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000009e2da262fe04b8f96ef3ef99ed9c00a48a690db5000000000000000000000000f63348536c1c02f614939156cafedefd86bca135"
  says: "0x2a481c78 wants one of its two modules, 0x9e2da262 among them"
  for:
  - notes
- id: "m-forged"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000000000814c6088000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from Citrea has the portal pay 2,169.27 M to an address it names"
  for:
  - notes
- id: "m-over"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000001012000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c00000000000000000000000081e4f709000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  reverts_with: "0x1a2d9e02"
  says: "the same message for 10 M more is refused, the portal's limit for Citrea"
  for:
  - notes
- id: owner-4efdf322
  call: '0x4efdf322edcb59cd1353fc86cf0bf0dafd4b11fb'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the routing module 0x4efdf322 on the route's path is owned by 0x3965ac3d
  for:
  - notes
- id: setter-4efdf322-owner
  call: '0x4efdf322edcb59cd1353fc86cf0bf0dafd4b11fb'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001012000000000000000000000000f63348536c1c02f614939156cafedefd86bca135'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-4efdf322-other
  call: '0x4efdf322edcb59cd1353fc86cf0bf0dafd4b11fb'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001012000000000000000000000000f63348536c1c02f614939156cafedefd86bca135'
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
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001012000000000000000000000000f63348536c1c02f614939156cafedefd86bca135'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001012000000000000000000000000f63348536c1c02f614939156cafedefd86bca135'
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
- contract-9e2da262-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Citrea is genuine: two of its three validators must have signed it with ECDSA. Seven contracts trust it, and they hold about $24,000. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xa9c9a8fb36ce3e5ffbac3757da7141262723541f) holds 23,995.88 USDC and accepts messages from Citrea through this module.
- [A second module](https://etherscan.io/address/0xf63348536c1c02f614939156cafedefd86bca135) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 7 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xa9c9a8fb 23,995.88 USDC). Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 1 of them mints a token on a message, which no price here counts: sUSN. An aggregation module wants one of two: this module or 0xf6334853, with the same validators and the same threshold, so two keys are enough for the largest route. M0's HubPortal (0xd925c84b) holds 156,312,609.51 M and pays it out on a message through its Hyperlane adapter 0xfcc1d596, which holds nothing and follows the default module. The portal limits Citrea to what was bridged there, 2,169.27 M. M has no price in the repository's token list, so value.usd leaves it out. The route can be switched to another module with one setter call by the route's owner 0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6 (also owner of the routing module 0x4efdf322edcb59cd1353fc86cf0bf0dafd4b11fb) or by 0x562dfaac27a84be6c96273f5c9594da1681c0da7, owner of the routing module 0x5777ee08c03e71a7381166d263bd67319a323adf.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- meta-proxy: the runtime pushes the implementation address in its code and delegatecalls it; the validators and threshold stand in its own code, so it is not upgradeable
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x9e2da262fe04b8f96ef3ef99ed9c00a48a690db5: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rating left open: the owner count is being finalized.

### Questions

- Rating open: the fewest owners who can switch all routes is being counted; the final list is pending.
