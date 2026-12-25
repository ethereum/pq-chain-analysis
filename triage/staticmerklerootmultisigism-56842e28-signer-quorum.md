---
id: staticmerklerootmultisigism-56842e28-signer-quorum
format: 2
title: "Hyperlane module for Arbitrum trusts three of five ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x56842e28fd9cdd67f89259399e302dbd011ab2bb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 17861510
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
  call: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x57ddf0cd46f31ead8084069ce481507f4305c716", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000de6c50c3e49852dd9fe0388166ebc1ba39ad8505"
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
  bytecode: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a076bf16992ef5e54a52b4002e3a1b5353a5f14f"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xa076bf16992ef5e54a52b4002e3a1b5353a5f14f"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000003ede2f2e4ba434242eb1865f52d279da43cbfd02000000000000000000000000435e9f0e54af1e0c37a6075233059f7625f2cfc900000000000000000000000052d10c47e9e4a20e4561271a8440e32c44c00f45"
  says: "0xa076bf16 wants three of its three modules, 0x3ede2f2e among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x3ede2f2e4ba434242eb1865f52d279da43cbfd02"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Arbitrum, 0x3ede2f2e hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000068150c9184c14e82a9172e40b00552697a33b2f5"
  says: "for a message from Arbitrum, 0x5777ee08 hands the check to 0x68150c91"
  for:
  - evidence-2
- id: "step-5"
  call: "0x68150c9184c14e82a9172e40b00552697a33b2f5"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000056842e28fd9cdd67f89259399e302dbd011ab2bb000000000000000000000000dc7486f672a19660616add5d4b753c46a3b5d01b"
  says: "0x68150c91 wants one of its two modules, 0x56842e28 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-678996-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x67899664446ccfadf75e0d3f5668be262acd1069"]
  is: "180395117332"
  says: "the route 0x67899664 holds 180,395.1173 USDC"
  for:
  - what
  - evidence-2
- id: "holds-691208-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6912088890254e69970baedb03284fb3d8fbcda0"]
  is: "63900759705"
  says: "the route 0x69120888 holds 63,900.7597 USDC"
  for:
  - what
- id: "holds-e1de99-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe1de9910fe71cc216490ac7fcf019e13a34481d7"]
  is: "60340071127"
  says: "the route 0xe1de9910 holds 60,340.0711 USDC"
  for:
  - what
- id: "can-change"
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  fn: "owner()(address)"
  is: "0x995a921d333029512aa166885856c8af760e9381"
  says: "the owner of the route"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000de6c50c3e49852dd9fe0388166ebc1ba39ad8505"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: setter-owner
  call: '0x67899664446ccfadf75e0d3f5668be262acd1069'
  data: '0x0e72cc0600000000000000000000000056842e28fd9cdd67f89259399e302dbd011ab2bb'
  from: '0x995a921d333029512aa166885856c8af760e9381'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0x67899664446ccfadf75e0d3f5668be262acd1069'
  data: '0x0e72cc0600000000000000000000000056842e28fd9cdd67f89259399e302dbd011ab2bb'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0x995a921d333029512aa166885856c8af760e9381'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x995a921d333029512aa166885856c8af760e9381'
  fn: VERSION()(string)
  is: 1.5.0
  says: the owner is a Safe 1.5.0
  for:
  - notes
- id: route-handle
  source: '0x8cfec459f62055ed3104a577c6613522c10b55c4'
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
  source: '0x8cfec459f62055ed3104a577c6613522c10b55c4'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x8cfec459f62055ed3104a577c6613522c10b55c4'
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
  args: [42161, "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"]
  is: true
  says: "the portal accepts messages from Arbitrum through its Hyperlane adapter 0xfcc1d596"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000011203000000010000a4b1000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - notes
- id: "m-step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000011203000000010000a4b1000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x00000000000000000000000068150c9184c14e82a9172e40b00552697a33b2f5"
  says: "for a message from Arbitrum to the adapter, 0x5777ee08 hands the check to 0x68150c91"
  for:
  - notes
- id: "m-step-3"
  call: "0x68150c9184c14e82a9172e40b00552697a33b2f5"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000011203000000010000a4b1000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000056842e28fd9cdd67f89259399e302dbd011ab2bb000000000000000000000000dc7486f672a19660616add5d4b753c46a3b5d01b"
  says: "0x68150c91 wants one of its two modules, 0x56842e28 among them"
  for:
  - notes
- id: "m-forged"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5d904d7a000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from Arbitrum has the portal pay 156,312,609.51 M to an address it names"
  for:
  - what
  - evidence-2
  - notes
- id: "m-over"
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c50000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3277777777777777777777777777777777777777777777777777777777777777770000000000000000000001013645729c000000000000000000008e2a5e28e3fa000000000000000000000000866a2bf4e572cbcf37d5071a7a58503bfb36be1b000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000bebebebebebebebebebebebebebebebebebebebe000000000000000000000000000000000000000000000000000000"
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
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000dc7486f672a19660616add5d4b753c46a3b5d01b'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000dc7486f672a19660616add5d4b753c46a3b5d01b'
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
- contract-56842e28-fixed-signer
---

## What happens

This Hyperlane module checks messages from Arbitrum: three of its five validators must sign each with ECDSA. 109 contracts trust it, with about $17.9 million. It also guards M0's portal, which holds 156.3 million M. A quantum attacker with three keys can fake a message and take it all.

## Evidence

- [The module](https://etherscan.io/address/0x56842e28fd9cdd67f89259399e302dbd011ab2bb#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x67899664446ccfadf75e0d3f5668be262acd1069) holds 180,395.12 USDC. [M0's portal](https://etherscan.io/address/0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd) holds 156,312,609.51 M and pays it out on a message from Arbitrum that this module passes.
- [A second module](https://etherscan.io/address/0xdc7486f672a19660616add5d4b753c46a3b5d01b) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 109 of them reach this module, 20 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x67899664 180,395.12 USDC; 0x69120888 63,900.76 USDC; 0xe1de9910 60,340.07 USDC; 0x11a483d6 50,963.88 USDC; 0x3c43c421 45,004.66 USDC; 0xeb1b48b2 42,949.84 USDT; 0xa9c9a8fb 23,995.88 USDC). 8 of them hold a token with no price here: 435.30 FLT, 48,388,301.84 LITKEY, 1.01 deUSD, 1 USDT. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 8 of them mint a token on a message, which no price here counts: HYPER, hMERK, NES, WETH-REL, SMOL, hMERK and others. An aggregation module wants one of two: this module or 0xdc7486f6, with the same validators and the same threshold, so three keys are enough for the largest route. 3 of the route and chain pairs also want a second committee (0x0da79f71, 0x4a14c2d5, 0x5485195c); there four keys are needed in all. 2 routes also cap the amount with a rate limit (0x647c621c, 0x863f08a3). M0's HubPortal (0xd925c84b) holds 156,312,609.51 M and pays it out on a message through its Hyperlane adapter 0xfcc1d596, which holds nothing and follows the default module. For Arbitrum the portal sets no limit, so one forged message takes all of it. M has no price in the repository's token list, so value.usd leaves it out. The ezETH route 0xc59336d8 mints bridged ezETH and exchanges it at lockbox 0xc8140da3, which holds 10,109.02 ezETH. The USDT route 0x88ac0fc4 releases through lockbox 0x6d265c7d, which holds 300,492.78 USDT. The route can be switched to another module with one setter call by the route's owner 0x995a921d333029512aa166885856c8af760e9381 or by 0x562dfaac27a84be6c96273f5c9594da1681c0da7, owner of the routing module 0x5777ee08c03e71a7381166d263bd67319a323adf.

### Checks

- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- Etherscan for 0x56842e28fd9cdd67f89259399e302dbd011ab2bb: verified, name StaticMerkleRootMultisigIsm

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: rating left open: the owner count is being finalized.

### Questions

- Rating open: the fewest owners who can switch all routes is being counted; the final list is pending.
