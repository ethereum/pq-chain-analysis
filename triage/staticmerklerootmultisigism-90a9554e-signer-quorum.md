---
id: staticmerklerootmultisigism-90a9554e-signer-quorum
format: 2
title: "Hyperlane module for Linea trusts four of six ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Four forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x90a9554e10fdc9569f1cbb4cda6b4f87cc814fa4"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x90a9554e10fdc9569f1cbb4cda6b4f87cc814fa4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 17111046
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
  call: "0x90a9554e10fdc9569f1cbb4cda6b4f87cc814fa4"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0c760f4bcb508db9144b0579e26f5ff8d94daf4d", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x6fbceb2680c8181acf3d1b5f0189e3beaa985338", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x90a9554e10fdc9569f1cbb4cda6b4f87cc814fa4"
  has: "0000000000000000000000000c760f4bcb508db9144b0579e26f5ff8d94daf4d0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000006fbceb2680c8181acf3d1b5f0189e3beaa985338000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  bytecode: "0x90a9554e10fdc9569f1cbb4cda6b4f87cc814fa4"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x90a9554e10fdc9569f1cbb4cda6b4f87cc814fa4"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "0xa6ee6d81 wants one of its two modules, 0x7ff375ef among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Linea, 0x7ff375ef hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000007b1dd32f04fa09bd4913d77fb2ca124c159f461"
  says: "for a message from Linea, 0x5777ee08 hands the check to 0x07b1dd32"
  for:
  - evidence-2
- id: "step-5"
  call: "0x07b1dd32f04fa09bd4913d77fb2ca124c159f461"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000020962487898611373d7bc7382d5f44a8c8f9856600000000000000000000000090a9554e10fdc9569f1cbb4cda6b4f87cc814fa4"
  says: "0x07b1dd32 wants one of its two modules, 0x90a9554e among them"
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
- id: "holds-91f822-weth"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x91f822fafc1db552e78f49941776acb2a78fd422"]
  is: "368531100000000000"
  says: "the route 0x91f822fa holds 0.3685 WETH"
  for:
  - what
- id: "holds-dbd060-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xdbd0609c918154c1fabda5ee74d8e0aef95eea9c"]
  is: "239677989813686670"
  says: "the route 0xdbd0609c holds 0.2397 ETH"
  for:
  - what
- id: "can-change"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000c760f4bcb508db9144b0579e26f5ff8d94daf4d0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000006fbceb2680c8181acf3d1b5f0189e3beaa985338000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: setter-owner
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  data: '0x0e72cc0600000000000000000000000090a9554e10fdc9569f1cbb4cda6b4f87cc814fa4'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  data: '0x0e72cc0600000000000000000000000090a9554e10fdc9569f1cbb4cda6b4f87cc814fa4'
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
- id: "m-adapter"
  call: "0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"
  fn: "supportedBridgeAdapter(uint32,address)(bool)"
  args: [59144, "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"]
  is: true
  says: "the portal accepts messages from Linea through its Hyperlane adapter 0xfcc1d596"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000011203000000010000e708000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - notes
- id: "m-step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000011203000000010000e708000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x00000000000000000000000007b1dd32f04fa09bd4913d77fb2ca124c159f461"
  says: "for a message from Linea to the adapter, 0x5777ee08 hands the check to 0x07b1dd32"
  for:
  - notes
- id: "m-step-3"
  call: "0x07b1dd32f04fa09bd4913d77fb2ca124c159f461"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000011203000000010000e708000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000020962487898611373d7bc7382d5f44a8c8f9856600000000000000000000000090a9554e10fdc9569f1cbb4cda6b4f87cc814fa4"
  says: "0x07b1dd32 wants one of its two modules, 0x90a9554e among them"
  for:
  - notes
- id: "m-forged"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000e708000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from Linea has the portal pay 156,312,609.51 M to an address it names"
  for:
  - what
  - evidence-2
  - notes
- id: "m-over"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000e708000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5e28e3fa000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  reverts_with: "0xdb42144d"
  says: "the same message for 10 M more is refused, so the M paid is the portal's own"
  for:
  - notes
- id: ezeth-route-lockbox
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: lockbox()(address)
  is: '0xc8140da31e6bca19b287cc35531c2212763c2059'
  says: the route releases through the ezETH lockbox 0xc8140da3
  for:
  - notes
- id: ezeth-route-token
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: wrappedToken()(address)
  is: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  says: the route's token is ezETH
  for:
  - notes
- id: ezeth-lockbox
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc8140da31e6bca19b287cc35531c2212763c2059'
  is: '10109017316157729672114'
  says: the ezETH lockbox holds 10,109.02 ezETH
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
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000e70800000000000000000000000020962487898611373d7bc7382d5f44a8c8f98566'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-7ff375ef-other
  call: '0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000e70800000000000000000000000020962487898611373d7bc7382d5f44a8c8f98566'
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
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000e70800000000000000000000000020962487898611373d7bc7382d5f44a8c8f98566'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000e70800000000000000000000000020962487898611373d7bc7382d5f44a8c8f98566'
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
- contract-90a9554e-fixed-signer
---

## What happens

This Hyperlane module checks messages from Linea: four of its six validators must sign each with ECDSA. 19 contracts trust it, with about $17.1 million. It also guards M0's portal, which holds 156.3 million M. A quantum attacker with four keys can fake a message and take it all.

## Evidence

- [The module](https://etherscan.io/address/0x90a9554e10fdc9569f1cbb4cda6b4f87cc814fa4#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xe1de9910fe71cc216490ac7fcf019e13a34481d7) holds 60,340.07 USDC. [M0's portal](https://etherscan.io/address/0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd) holds 156,312,609.51 M and pays it out on a message from Linea that this module passes.
- [A second module](https://etherscan.io/address/0x20962487898611373d7bc7382d5f44a8c8f98566) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 19 of them reach this module, 6 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xe1de9910 60,340.07 USDC; 0x91f822fa 0.3685 WETH; 0xdbd0609c 0.2397 ETH; 0x04c26a1e 9.01 USDC; 0x7dac480d 0.0028 ETH). 3 of them hold a token with no price here: 100 TURTLE, 48,388,301.84 LITKEY, 2,111 deUSD. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 4 of them mint a token on a message, which no price here counts: xUltraETHs, hMERK, hMERK, HyperlaneRun. An aggregation module wants one of two: this module or 0x20962487, with the same validators and the same threshold, so four keys are enough for the largest route. 3 of the route and chain pairs also want a second committee (0x33e58b3d, 0x56bf9ee7, 0xff127407); there five keys are needed in all. M0's HubPortal (0xd925c84b) holds 156,312,609.51 M and pays it out on a message through its Hyperlane adapter 0xfcc1d596, which holds nothing and follows the default module. For Linea the portal sets no limit, so one forged message takes all of it. M has no price in the repository's token list, so value.usd leaves it out. The ezETH route 0xc59336d8 mints bridged ezETH and exchanges it at lockbox 0xc8140da3, which holds 10,109.02 ezETH. The route can be switched to another module with one setter call by the route's owner 0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6 (also owner of the routing module 0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b) or by 0x562dfaac27a84be6c96273f5c9594da1681c0da7, owner of the routing module 0x5777ee08c03e71a7381166d263bd67319a323adf.

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x90a9554e10fdc9569f1cbb4cda6b4f87cc814fa4: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rating left open: the owner count is being finalized.

### Questions

- Rating open: the fewest owners who can switch all routes is being counted; the final list is pending.
