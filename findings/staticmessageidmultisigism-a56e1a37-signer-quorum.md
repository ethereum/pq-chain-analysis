---
id: staticmessageidmultisigism-a56e1a37-signer-quorum
format: 2
title: "Hyperlane module for Robinhood Chain trusts three of four ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have three owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 5279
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
  call: "0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc9ec22da8648563a42882dfe3dcfc004e2d1e842"], 3]
  says: "the clone's fixed set is 4 validators with a threshold of 3"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers threshold ECDSA signatures and matches them to validators in order"
  for:
  - evidence-1
  - what
- id: "noowner"
  call: "0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  fn: "owner()(address)"
  reverts: true
  says: "the clone has no owner function"
  for:
  - notes
- id: "route-ism"
  call: "0x7dca030594c6695fc24b874917d0beaa38715639"
  data: "0xde523cf3"
  is: "0x0000000000000000000000004426dcb597f11fd958db6f03097f631a78ae5fc4"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x4426dcb597f11fd958db6f03097f631a78ae5fc4"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dca030594c6695fc24b874917d0beaa3871563900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ddd1e8ae84f84183ff3a660b2c40698760344fa000000000000000000000000bd578c902625406cd301a4cd2ad1e51df7a04b11"
  says: "0x4426dcb5 wants one of its two modules, 0xbd578c90 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xbd578c902625406cd301a4cd2ad1e51df7a04b11"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dca030594c6695fc24b874917d0beaa3871563900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Robinhood Chain, 0xbd578c90 hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dca030594c6695fc24b874917d0beaa3871563900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dca030594c6695fc24b874917d0beaa3871563900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000085769885e029a990fd682573fc1e5f97621ea0d4"
  says: "for a message from Robinhood Chain, 0x5777ee08 hands the check to 0x85769885"
  for:
  - evidence-2
- id: "step-5"
  call: "0x85769885e029a990fd682573fc1e5f97621ea0d4"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000012370101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dca030594c6695fc24b874917d0beaa3871563900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000080406aac6283b86e441007d58a472ebbf813a8a3000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  says: "0x85769885 wants one of its two modules, 0xa56e1a37 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-7dca03-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7dca030594c6695fc24b874917d0beaa38715639"]
  is: "3347087137108878302"
  says: "the route 0x7dca0305 holds 3.3471 ETH"
  for:
  - what
  - evidence-2
- id: "holds-07c747-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x07c747b0d99abe8132f771cf6d2365d19ed1ffba"]
  is: "38023244970415762"
  says: "the route 0x07c747b0 holds 0.0380 ETH"
  for:
  - what
- id: "can-change"
  call: "0x7dca030594c6695fc24b874917d0beaa38715639"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - notes
- id: "twin"
  call: "0x80406aac6283b86e441007d58a472ebbf813a8a3"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c9ec22da8648563a42882dfe3dcfc004e2d1e842"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: clone
  bytecode: "0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: set-in-code
  bytecode: "0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a2adc5fb1ecdbb65a4ffdc92a6fb6210a5181eee000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c9ec22da8648563a42882dfe3dcfc004e2d1e842"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: setter-owner
  call: '0x7dca030594c6695fc24b874917d0beaa38715639'
  data: '0x0e72cc06000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the owner can point the route at another module
  for:
  - notes
- id: setter-other
  call: '0x7dca030594c6695fc24b874917d0beaa38715639'
  data: '0x0e72cc06000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner of the route is a Safe that needs three signatures
  for:
  - notes
- id: safe-version
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner of the route is a Safe 1.3.0
  for:
  - notes
- id: route-07c747-ism
  call: '0x07c747b0d99abe8132f771cf6d2365d19ed1ffba'
  data: '0xde523cf3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the second route names no module of its own, so the Mailbox default applies
  for:
  - what
- id: route-07c747-owner
  call: '0x07c747b0d99abe8132f771cf6d2365d19ed1ffba'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the second route has the same owner
  for:
  - notes
- id: route-07c747-setter-owner
  call: '0x07c747b0d99abe8132f771cf6d2365d19ed1ffba'
  data: '0x0e72cc06000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the same owner can point the second route at another module
  for:
  - notes
- id: route-07c747-setter-other
  call: '0x07c747b0d99abe8132f771cf6d2365d19ed1ffba'
  data: '0x0e72cc06000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: default-ism
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  data: '0x6e5f516e'
  is: '0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the Mailbox default module is the aggregation module 0x9890de74
  for:
  - what
- id: mailbox-owner
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the Mailbox owner is a Safe that needs six signatures
  for:
  - notes
- id: safe2-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  says: the Mailbox owner is a Safe that needs six signatures
  for:
  - notes
- id: safe2-version
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: VERSION()(string)
  is: 1.3.0
  says: the Mailbox owner is a Safe 1.3.0
  for:
  - notes
- id: pulse-owner
  call: '0xff52c5736ad036d2a29712b0f5c12b75d7b241cf'
  fn: owner()(address)
  is: '0xc9227e195cfa9a474108f37053d3015e3039d68c'
  says: the PulseFactory route is owned by one account
  for:
  - notes
- id: pulse-ism
  call: '0xff52c5736ad036d2a29712b0f5c12b75d7b241cf'
  data: '0xde523cf3'
  is: '0x000000000000000000000000bba8ce5ae24d173135955890817c384dcb9ed5e0'
  says: the PulseFactory route names the routing module 0xbba8ce5a
  for:
  - what
- id: pulse-route
  call: '0xbba8ce5ae24d173135955890817c384dcb9ed5e0'
  data: '0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001237010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ff52c5736ad036d2a29712b0f5c12b75d7b241cf00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: for a message from Robinhood Chain, 0xbba8ce5a hands the check to 0x9890de74
  for:
  - evidence-2
  - what
- id: pulse-deployer
  call: '0xff52c5736ad036d2a29712b0f5c12b75d7b241cf'
  fn: coinDeployer()(address)
  is: '0x72b3288863ba7d39b329667baa4878a19d4db9f7'
  says: the PulseFactory route takes its module from the coin deployer
  for:
  - what
- id: pulse-binder
  call: '0x72b3288863ba7d39b329667baa4878a19d4db9f7'
  fn: binder()(address)
  is: '0xc9227e195cfa9a474108f37053d3015e3039d68c'
  says: the same account is the coin deployer's binder
  for:
  - notes
- id: pulse-ism-fixed
  call: '0x72b3288863ba7d39b329667baa4878a19d4db9f7'
  data: '0x2e779beb00000000000000000000000080406aac6283b86e441007d58a472ebbf813a8a3'
  from: '0xc9227e195cfa9a474108f37053d3015e3039d68c'
  reverts: true
  says: the coin deployer refuses to change the module once set
  for:
  - notes
- id: pulse-owner-code
  code: '0xc9227e195cfa9a474108f37053d3015e3039d68c'
  is: empty
  says: the PulseFactory owner is an account without code
  for:
  - notes
- id: pulse-owner-sent
  nonce: '0xc9227e195cfa9a474108f37053d3015e3039d68c'
  min: 1
  says: the PulseFactory owner has sent transactions
  for:
  - notes
- id: route-handle
  source: '0x8735c42efa4a9ff4e2b04a0df5aa425721cfadb6'
  file: contracts/client/Router.sol
  lines:
  - 97
  - 110
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-router
  source: '0x8735c42efa4a9ff4e2b04a0df5aa425721cfadb6'
  file: contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x8735c42efa4a9ff4e2b04a0df5aa425721cfadb6'
  file: contracts/token/libs/TokenCollateral.sol
  line: 21
  has: Address.sendValue(payable(_recipient), _amount);
  says: a delivered message sends the native token to the recipient
  for:
  - what
  - evidence-2
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: no-rate-limit-7dca
  call: '0x7dca030594c6695fc24b874917d0beaa38715639'
  data: '0xab99095d0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the route has no rate-limit function, so no daily limit applies
  for:
  - notes
- id: no-rate-limit-07c747
  call: '0x07c747b0d99abe8132f771cf6d2365d19ed1ffba'
  data: '0xab99095d0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the route has no rate-limit function, so no daily limit applies
  for:
  - notes
- id: owner-bd578c90
  call: '0xbd578c902625406cd301a4cd2ad1e51df7a04b11'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the routing module 0xbd578c90 on the route's path is owned by 0x3965ac3d
  for:
  - notes
- id: setter-bd578c90-owner
  call: '0xbd578c902625406cd301a4cd2ad1e51df7a04b11'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000123700000000000000000000000080406aac6283b86e441007d58a472ebbf813a8a3'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-bd578c90-other
  call: '0xbd578c902625406cd301a4cd2ad1e51df7a04b11'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000123700000000000000000000000080406aac6283b86e441007d58a472ebbf813a8a3'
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
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000123700000000000000000000000080406aac6283b86e441007d58a472ebbf813a8a3'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000123700000000000000000000000080406aac6283b86e441007d58a472ebbf813a8a3'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0x7dca030594c6695fc24b874917d0beaa38715639"
  data: "0x0e72cc06000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the route 0x7dca0305 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x7dca030594c6695fc24b874917d0beaa38715639"
  data: "0x0e72cc06000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xb76eaa8b8779f377248d1e9ca78550b156f5f7fb"
  data: "0x0e72cc06000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  from: "0x442f580802ada1b1e83dcaf103682c59daee904e"
  is: "0x"
  says: "the owner of the route 0xb76eaa8b names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000007dca030594c6695fc24b874917d0beaa387156390000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000000000000000000000000000b76eaa8b8779f377248d1e9ca78550b156f5f7fb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000003965ac3d295641e452e0ea896a086a9cd7c6c5b6000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000442f580802ada1b1e83dcaf103682c59daee904e"
  says: "who controls one route of two of the three owners: they are not the same"
  for:
  - justification
  - action
  - notes
- id: "deployer-432d"
  call: "0x432d6de4502bfe1c23ba3d920207f215944bb695"
  fn: "coinDeployer()(address)"
  is: "0xee3b825351e4c1ae629bccdce5253c91768a99f3"
  says: "the route 0x432d6de4 names this coin deployer"
  for: [justification, notes]
- id: "deployer-ism"
  call: "0xee3b825351e4c1ae629bccdce5253c91768a99f3"
  fn: "ism()(address)"
  is: "0x10668fd452d5b14fd3b7aa2db57e4a5bf7ebcdeb"
  says: "the deployer already holds a module, the one the route returns"
  for: [notes]
- id: "route-432d-ism"
  call: "0x432d6de4502bfe1c23ba3d920207f215944bb695"
  fn: "interchainSecurityModule()(address)"
  is: "0x10668fd452d5b14fd3b7aa2db57e4a5bf7ebcdeb"
  says: "the module the route returns"
  for: [notes]
- id: "sw-3"
  call: "0xee3b825351e4c1ae629bccdce5253c91768a99f3"
  data: "0x2e779beb000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  from: "0xc9227e195cfa9a474108f37053d3015e3039d68c"
  is: "0x"
  says: "the account 0xc9227e19 names another module for the route 0x432d6de4 in one call"
  for: [justification, action, notes]
- id: "sw-3-other"
  call: "0xee3b825351e4c1ae629bccdce5253c91768a99f3"
  data: "0x2e779beb000000000000000000000000a56e1a374bfe91885c53702d2f51ddba95f0ec5a"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x52324c6a"
  says: "another account is refused (NotBinder)"
  for: [notes]
- id: "sw-3-key"
  code: "0xc9227e195cfa9a474108f37053d3015e3039d68c"
  is: empty
  says: "0xc9227e19 is an account without code"
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 4 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "b62ca93372cf609dac41e26c786411e9cb8b2c19a4839f272fe30b5978348b4d"
- who: "siriusthemaster:reader-5374, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 57/57 checks ok at block 26700000: 0xa56e1a37 fixes 3 of 4 ECDSA validators; 3 independent route owners, including the coin deployer binder (MEDIUM)."
  claims: "2feb5fad6d223efc3028796117355f667ebc43c0fb54e7536d8b90fda521b1cd"
related:
- contract-a56e1a37-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Robinhood Chain is genuine: three of its four validators must have signed it with ECDSA. Five contracts trust it, and they hold about $5,280. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x7dca030594c6695fc24b874917d0beaa38715639) holds 3.3471 ETH and accepts messages from Robinhood Chain through this module.
- [A second module](https://etherscan.io/address/0x80406aac6283b86e441007d58a472ebbf813a8a3) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 5 of them reach this module, 3 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x7dca0305 3.3471 ETH; 0x07c747b0 0.0380 ETH). Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 1 of them mints a token on a message, which no price here counts: iKAS. An aggregation module wants one of two: this module or 0x80406aac, with the same validators and the same threshold, so three keys are enough for the largest route. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Three independent owners would each have to act: 0x3965ac3d (2 routes), 0x442f5808, and 0xc9227e19, which sets the module of 0x432d6de4 through its coin deployer 0xee3b8253. Nobody can fix 0xff52c573, whose module can be set only once; it releases nothing with a price ($0). Hyperlane's Safe 0x562dfaac sets the Mailbox's default module, but it is outside the routes' administration and doesn't count.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xa56e1a374bfe91885c53702d2f51ddba95f0ec5a: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
- 2026-12-26: two owners to three: 0xc9227e19 can switch 0x432d6de4 (#5330). MEDIUM kept.
