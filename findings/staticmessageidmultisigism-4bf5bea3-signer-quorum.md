---
id: staticmessageidmultisigism-4bf5bea3-signer-quorum
format: 2
title: "Hyperlane module for four chains trusts two of three ECDSA validator keys"
status: confirmed
severity: LOW
justification: "Two forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4bf5bea3fea4444649319fadc8c1112e1b892acf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 17118112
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
  call: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  bytecode: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x4bf5bea3fea4444649319fadc8c1112e1b892acf"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x6de5fabc6b4663bd6bdbc064bbb183e61af1dade"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100282b340101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006de5fabc6b4663bd6bdbc064bbb183e61af1dade00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100282b340101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006de5fabc6b4663bd6bdbc064bbb183e61af1dade00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000052f66868cd110dee92a35eab6e474e24a6407588"
  says: "for a message from Coti, 0x5777ee08 hands the check to 0x52f66868"
  for:
  - evidence-2
- id: "step-3"
  call: "0x52f66868cd110dee92a35eab6e474e24a6407588"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100282b340101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006de5fabc6b4663bd6bdbc064bbb183e61af1dade00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000004bf5bea3fea4444649319fadc8c1112e1b892acf0000000000000000000000005d9244ec6d4f6b748fdafe17fd2971098f74a329"
  says: "0x52f66868 wants one of its two modules, 0x4bf5bea3 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-6de5fa-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6de5fabc6b4663bd6bdbc064bbb183e61af1dade"]
  is: "65556188540"
  says: "the route 0x6de5fabc holds 65,556.1885 USDC"
  for:
  - what
  - evidence-2
- id: "holds-5c43f0-wbtc"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5c43f06ef93bb0a2cd3c0f7b832aba1f4d6575ea"]
  is: "4925876"
  says: "the route 0x5c43f06e holds 0.0493 WBTC"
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
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x5d9244ec6d4f6b748fdafe17fd2971098f74a329"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: "r1-lockbox"
  call: "0xbf5495efe5db9ce00f80364c8b423567e58d2110"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc8140da31e6bca19b287cc35531c2212763c2059"]
  is: "10109017316157729672114"
  says: "the lockbox 0xc8140da3 holds 10,109.02 ezETH"
  for:
  - what
  - evidence-2
  - notes
- id: "r1-release"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d47500000000000000000000000000000000000000000000000000000000000000c4000000000000000000000000b0a73dba15454b3f84cec0f88cfc7d88b6de59b300000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003635c9adc5dea00000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from XLayer takes 1,000 ezETH out of that lockbox"
  for:
  - what
  - evidence-2
  - notes
- id: "r1-limit"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d47500000000000000000000000000000000000000000000000000000000000000c4000000000000000000000000b0a73dba15454b3f84cec0f88cfc7d88b6de59b300000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003643aa647986040000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  reverts_with: "0x0b6842aa"
  says: "the same message for 1,001 ezETH is refused"
  for:
  - notes
- id: "r1-ism"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  fn: "interchainSecurityModule()(address)"
  is: "0x3883cfdba5458475440da5968a564e4bdea86f78"
  says: "the route 0xc59336d8 names its own module"
  for:
  - notes
- id: "r1-step-1"
  call: "0x3883cfdba5458475440da5968a564e4bdea86f78"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000c4000000000000000000000000b0a73dba15454b3f84cec0f88cfc7d88b6de59b300000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004e00ed1498093c53dfb41f8343c5954e3b20a2ff00000000000000000000000099fe35ffb3548a676168d47c1ec0dbe450959eab"
  says: "0x3883cfdb wants two of its two modules, 0x4e00ed14 among them"
  for:
  - notes
- id: "r1-step-2"
  call: "0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000c4000000000000000000000000b0a73dba15454b3f84cec0f88cfc7d88b6de59b300000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from XLayer to that route, 0x4e00ed14 hands the check to 0x9890de74"
  for:
  - notes
- id: "r1-step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000c4000000000000000000000000b0a73dba15454b3f84cec0f88cfc7d88b6de59b300000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - notes
- id: "r1-step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000c4000000000000000000000000b0a73dba15454b3f84cec0f88cfc7d88b6de59b300000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x00000000000000000000000052f66868cd110dee92a35eab6e474e24a6407588"
  says: "for a message from XLayer to that route, 0x5777ee08 hands the check to 0x52f66868"
  for:
  - notes
- id: "r1-step-5"
  call: "0x52f66868cd110dee92a35eab6e474e24a6407588"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000c4000000000000000000000000b0a73dba15454b3f84cec0f88cfc7d88b6de59b300000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000004bf5bea3fea4444649319fadc8c1112e1b892acf0000000000000000000000005d9244ec6d4f6b748fdafe17fd2971098f74a329"
  says: "0x52f66868 wants one of its two modules, 0x4bf5bea3 among them"
  for:
  - notes
- id: "sw-1"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a0000000000000000000000004bf5bea3fea4444649319fadc8c1112e1b892acf"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a0000000000000000000000004bf5bea3fea4444649319fadc8c1112e1b892acf"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0xd090a082a0f6859acbaec1c6e7bb0b4d5a2dec23"
  fn: "interchainSecurityModule()(address)"
  is: "0x6912d467fb123425045f9e967efd7ade19695739"
  says: "the route 0xd090a082 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x6912d467fb123425045f9e967efd7ade19695739"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000c40000000000000000000000006642d0e1d28c337305a99d91e528d6b155becbe100000001000000000000000000000000d090a082a0f6859acbaec1c6e7bb0b4d5a2dec23000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000001f5698eec9f954dc342057796108232c51dfe622000000000000000000000000f052e414b46b8162df2eb126702dde5152461add"
  says: "for a message from XLayer to it, 0x6912d467 passes the check on to 0x1f5698ee"
  for:
  - notes
- id: "sw-path-2"
  call: "0x1f5698eec9f954dc342057796108232c51dfe622"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000c40000000000000000000000006642d0e1d28c337305a99d91e528d6b155becbe100000001000000000000000000000000d090a082a0f6859acbaec1c6e7bb0b4d5a2dec23000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from XLayer to it, 0x1f5698ee passes the check on to 0x9890de74, the Mailbox's default module"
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
  source: '0x631953e16e8a57fc159e1fb1d92443c981b00770'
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
  source: '0x631953e16e8a57fc159e1fb1d92443c981b00770'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x631953e16e8a57fc159e1fb1d92443c981b00770'
  file: contracts/token/HypERC20Collateral.sol
  has: wrappedToken.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 83
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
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
- id: owner-5777ee08
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing module 0x5777ee08 on the route's path is owned by 0x562dfaac
  for:
  - notes
- id: setter-5777ee08-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000282b340000000000000000000000005d9244ec6d4f6b748fdafe17fd2971098f74a329'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000282b340000000000000000000000005d9244ec6d4f6b748fdafe17fd2971098f74a329'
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "aa94d549f3e37ad3191f88e7c2ab0126495f404a2485e4594d0dbe95ab341670"
related:
- contract-4bf5bea3-fixed-signer
---
## What happens

This Hyperlane module checks messages from four chains: two of its three validators must sign each with ECDSA. 19 contracts trust it, and about $17.1 million stands behind them, most of it ezETH in a lockbox. An attacker with two keys can fake a message and take it; the ezETH needs three keys.

## Evidence

- [The module](https://etherscan.io/address/0x4bf5bea3fea4444649319fadc8c1112e1b892acf#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0xc59336d8edda9722b4f1ec104007191ec16f7087) pays from [a lockbox](https://etherscan.io/address/0xc8140da31e6bca19b287cc35531c2212763c2059) that holds 10,109.02 ezETH, at most 1,000 at a time, on a message from XLayer that this module passes.
- [A second module](https://etherscan.io/address/0x5d9244ec6d4f6b748fdafe17fd2971098f74a329) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 19 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x6de5fabc 65,556.19 USDC; 0x5c43f06e 0.0493 WBTC; 0xdbd0609c 0.2397 ETH; 0x07c747b0 0.0380 ETH; 0x7dac480d 0.0028 ETH). 1 of them holds a token with no price here: 110,251,007.79 UNDEAD. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 4 of them mint a token on a message, which no price here counts: hMERK, SMOL, hMERK, relayWETH. An aggregation module wants one of two: this module or 0x5d9244ec, with the same validators and the same threshold, so two keys are enough for the largest route. 2 of the route and chain pairs also want a second committee (0xccc1c0f7); there three keys are needed in all. The value also counts what routes release from elsewhere: 0xc59336d8 takes tokens from the lockbox 0xc8140da3 (10,109.02 ezETH, at most 1,000 at a time, a limit that refills). The first of these also wants a second committee, 0xccc1c0f7, so it takes three keys in all. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x562dfaac, controls (setDefaultIsm on the Mailbox), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x4bf5bea3fea4444649319fadc8c1112e1b892acf: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
