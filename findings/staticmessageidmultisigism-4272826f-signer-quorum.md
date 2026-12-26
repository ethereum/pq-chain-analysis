---
id: staticmessageidmultisigism-4272826f-signer-quorum
format: 2
title: "Hyperlane module for Subtensor trusts three of four ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Three forged keys pass any message; its routes have three owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 47583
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
  call: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  bytecode: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c40101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003c43c421f08e2a48889ea3f75a747b7a7a366a0b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c40101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003c43c421f08e2a48889ea3f75a747b7a7a366a0b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000059ba623f3f89ad94c879430bf9d9edd0c3d04cfa"
  says: "for a message from Subtensor, 0x5777ee08 hands the check to 0x59ba623f"
  for:
  - evidence-2
- id: "step-3"
  call: "0x59ba623f3f89ad94c879430bf9d9edd0c3d04cfa"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c40101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000003c43c421f08e2a48889ea3f75a747b7a7a366a0b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001b8074c672552fd1f9b1ac6a39561fd85ea15dbb0000000000000000000000004272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  says: "0x59ba623f wants one of its two modules, 0x4272826f among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-3c43c4-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b"]
  is: "45004664452"
  says: "the route 0x3c43c421 holds 45,004.6645 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - notes
- id: "twin"
  call: "0x1b8074c672552fd1f9b1ac6a39561fd85ea15dbb"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "r1-vault"
  call: "0x46e9893422b9ae9246793489433f72c548cb2455"
  fn: "maxWithdraw(address)(uint256)"
  args: ["0xfdf0ce858765429a63119b4abf5aa05e893e34c5"]
  is: "2585587376"
  says: "the route 0xfdf0ce85 can withdraw 2,585.59 USDC from the vault 0x46e98934"
  for:
  - notes
- id: "r2-vault"
  call: "0x46e9893422b9ae9246793489433f72c548cb2455"
  fn: "maxWithdraw(address)(uint256)"
  args: ["0xe33dd4059335cc811c047780340bc9c08f586420"]
  is: "1100000"
  says: "the route 0xe33dd405 can withdraw 1.10 USDC from the vault 0x46e98934"
  for:
  - notes
- id: "r1-ism"
  call: "0xfdf0ce858765429a63119b4abf5aa05e893e34c5"
  fn: "interchainSecurityModule()(address)"
  is: "0xfef0d2d41fb70cd34c653eb64f901ed610addac3"
  says: "the route 0xfdf0ce85 names its own module"
  for:
  - notes
- id: "r1-step-1"
  call: "0xfef0d2d41fb70cd34c653eb64f901ed610addac3"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c4010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fdf0ce858765429a63119b4abf5aa05e893e34c5000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b1cab59ed920c6eeb508be90498b33efe9a3ca96000000000000000000000000ee34e47e6e5cccbca3e98e8a46d251c8a6108e2b"
  says: "0xfef0d2d4 wants one of its two modules, 0xb1cab59e among them"
  for:
  - notes
- id: "r1-step-2"
  call: "0xb1cab59ed920c6eeb508be90498b33efe9a3ca96"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c4010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fdf0ce858765429a63119b4abf5aa05e893e34c5000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Subtensor to that route, 0xb1cab59e hands the check to 0x9890de74"
  for:
  - notes
- id: "r1-step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c4010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fdf0ce858765429a63119b4abf5aa05e893e34c5000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - notes
- id: "r1-step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c4010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fdf0ce858765429a63119b4abf5aa05e893e34c5000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x00000000000000000000000059ba623f3f89ad94c879430bf9d9edd0c3d04cfa"
  says: "for a message from Subtensor to that route, 0x5777ee08 hands the check to 0x59ba623f"
  for:
  - notes
- id: "r1-step-5"
  call: "0x59ba623f3f89ad94c879430bf9d9edd0c3d04cfa"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003c4010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fdf0ce858765429a63119b4abf5aa05e893e34c5000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001b8074c672552fd1f9b1ac6a39561fd85ea15dbb0000000000000000000000004272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  says: "0x59ba623f wants one of its two modules, 0x4272826f among them"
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
  source: '0x5c4afb7e23b1dc1b409dc1702f89c64527b25975'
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
  source: '0x5c4afb7e23b1dc1b409dc1702f89c64527b25975'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x5c4afb7e23b1dc1b409dc1702f89c64527b25975'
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
- id: usdc-vault-route
  call: '0xfdf0ce858765429a63119b4abf5aa05e893e34c5'
  fn: vault()(address)
  is: '0x46e9893422b9ae9246793489433f72c548cb2455'
  says: the route holds shares of the USDC vault 0x46e98934
  for:
  - notes
- id: usdc-vault-asset
  call: '0x46e9893422b9ae9246793489433f72c548cb2455'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - notes
- id: usdc-vault-shares
  call: '0x46e9893422b9ae9246793489433f72c548cb2455'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfdf0ce858765429a63119b4abf5aa05e893e34c5'
  is: '2585587376'
  says: the route's USDC vault share balance
  for:
  - notes
- id: usdc-vault-value
  call: '0x46e9893422b9ae9246793489433f72c548cb2455'
  fn: convertToAssets(uint256)(uint256)
  args:
  - '2585587376'
  is: '2585587376'
  says: the route's USDC vault shares are worth 2,585.59 USDC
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
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000003c40000000000000000000000001b8074c672552fd1f9b1ac6a39561fd85ea15dbb'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000003c40000000000000000000000001b8074c672552fd1f9b1ac6a39561fd85ea15dbb'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b"
  data: "0x0e72cc060000000000000000000000004272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the route 0x3c43c421 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b"
  data: "0x0e72cc060000000000000000000000004272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x22531b5f566975f39cb43b9ef554fff29cd630d8"
  data: "0x0e72cc060000000000000000000000004272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  from: "0x526a9ea036fb26f9d8b88236df49c55ef9756b32"
  is: "0x"
  says: "the owner of the route 0x22531b5f names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0xfdf0ce858765429a63119b4abf5aa05e893e34c5"
  data: "0x0e72cc060000000000000000000000004272826fbec1bb0c1addffb7c2d056ae5ab9acf0"
  from: "0xfe6de700427cc0f964aa6ce15df2bb56c7efdd60"
  is: "0x"
  says: "the owner of the route 0xfdf0ce85 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000003c43c421f08e2a48889ea3f75a747b7a7a366a0b0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b0000000000000000000000000000000000000000000000000000000000000000000000000000000022531b5f566975f39cb43b9ef554fff29cd630d80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000000000000000000000000000fdf0ce858765429a63119b4abf5aa05e893e34c50000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000003965ac3d295641e452e0ea896a086a9cd7c6c5b6000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000526a9ea036fb26f9d8b88236df49c55ef9756b32000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000fe6de700427cc0f964aa6ce15df2bb56c7efdd60"
  says: "who controls one route of each owner: 3 reads, no two owners the same"
  for:
  - justification
  - action
  - notes
- id: "team"
  call: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  fn: "isOwner(address)(bool)"
  args: ["0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"]
  is: true
  says: "the account 0xa7eccdb9 signs for the Safe 0x3965ac3d, so the two count as one owner"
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 4 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "0eedb83182c8ea23edde141df0934d6ddaf04fbba1fbf587433cc04203d9fc95"
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 3 of 4 validators in code, the path resolves to it via 0x5777ee08, and owner 0x562dfaac can switch it (step 3, LOW)."
  claims: "bd90ba33907614f5d0a11abb33a7a929f7e71010f8ca94eb9b73eca991708e9f"
- who: "siriusthemaster:reader-5374, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 40/40 checks ok at block 26700000: 0x4272826f fixes 3 of 4 ECDSA validators; 3 independent route owners (MEDIUM)."
  claims: "7648952f23e597a5b6687303a8b56714b29f7d101551f9d01bb936ee4c072185"
related:
- contract-4272826f-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Subtensor is genuine: three of its four validators must have signed it with ECDSA. Seven contracts trust it, and they hold about $47,600. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b) holds 45,004.66 USDC and accepts messages from Subtensor through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0x1b8074c672552fd1f9b1ac6a39561fd85ea15dbb) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 7 of them reach this module, 4 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x3c43c421 45,004.66 USDC). Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 2 of them mint a token on a message, which no price here counts: TAO, sTAO. An aggregation module wants one of two: this module or 0x1b8074c6, with the same validators and the same threshold, so three keys are enough for the largest route. The value also counts what routes release from elsewhere: 0xfdf0ce85 takes tokens from the vault 0x46e98934 (2,585.59 USDC); 0xe33dd405 takes tokens from the vault 0x46e98934 (1.10 USDC). Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Three independent owners would each have to act: 0x526a9ea0 (4 routes), 0x3965ac3d (2 routes), 0xfe6de700. Accounts that share a Safe signer count as one. Hyperlane's Safe 0x562dfaac sets the Mailbox's default module, but it is outside the routes' administration and doesn't count.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x4272826fbec1bb0c1addffb7c2d056ae5ab9acf0: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
