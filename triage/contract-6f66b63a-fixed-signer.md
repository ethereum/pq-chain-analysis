---
id: contract-6f66b63a-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of six fixed validators take real code"
status: candidate
severity: HIGH
justification: "If three of six validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6f66b63afbf50766fb40fac0e432cae8bab4f419#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
unfixed: third-party
action: "Switch every contract that relies on this module to one with other validators before they move to real code."
evidence_level: source
checks:
- id: routing-safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  at: 26700000
  says: "Hyperlane's Safe acts on 6 of its owners' approvals"
  for: [notes]
- id: routing-safe-owners
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getOwners()(address[])
  is: ["0x67476b5f4f7a812b11d1b25d574376a24d3e9349", "0x3b548e88ba3259a6f45deea91449cdda5cf164b3", "0x861fc61a961f8afdf115b8de274101b9ecea2f26", "0x82950a6356316272df1928c72f5f0a44d9673c88", "0x8c9b09eb2312311bcabc4069ea2329c734e770cd", "0x29ff839f1e3322f8408a25ad29f5092d3a734779", "0x3247fc16763c340eefc1e60eda172ef9db7c96b6", "0x2f43ac3cd6a22e4ba20d3d18d116b1f9420ed84b", "0xc3e966e79ef1aa4751221f55fb8a36589c24c0ca", "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"]
  at: 26700000
  says: "that Safe has 10 owners"
  for: [notes]
- id: routing-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  at: 26700000
  says: "Hyperlane's Safe owns the default routing, so it can name another module there"
  for: [notes]
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x6f66b63afbf50766fb40fac0e432cae8bab4f419']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: path-route-ism
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the route names no module of its own, so the Mailbox default applies"
  for: [evidence-3, what, justification]
- id: path-default-ism
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "the Mailbox's default module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100004115010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100004115010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000409f28aa7949412aac9cc0f8bcea04a1296b9139"
  at: 26700000
  says: "for a message from 0G, 0x5777ee08 hands the check to 0x409f28aa"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x409f28aa7949412aac9cc0f8bcea04a1296b9139"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100004115010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000020f47986f1bb870e61f0a206a1055bca93451a5c0000000000000000000000006f66b63afbf50766fb40fac0e432cae8bab4f419"
  at: 26700000
  says: "0x409f28aa wants one of its two modules, 0x6f66b63a among them"
  for: [evidence-3, what, justification]
- id: money-r1-release
  call: "0x88ac0fc430130983c0ddeb4c22574056d8340ca8"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000004115000000000000000000000000c34ad1fb13a9ee1a0c0ab75ad9b9ceea0690cc7400000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000045f6b80b00"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  at: 26700000
  says: "delivered by the Mailbox, a made-up message from 0G takes 300,492 USDT out of that lockbox"
  for: [what, justification, notes]
- id: money-m-held
  call: "0x866a2bf4e572cbcf37d5071a7a58503bfb36be1b"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd925c84b55e4e44a53749ff5f2a5a13f63d128fd"]
  is: "156312609508730"
  at: 26700000
  says: "M0's HubPortal holds 156,312,609.51 M"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: "vt"
  call: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x25c5fc524ac7ef5e7868644fbe68793e5eb179ea", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x782ac2b5244b69779bd7214a2d60212fb35c3ae7", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xd3e6a4e61b5d902a63df6dac9db5585d9f319b09"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  has: "00000000000000000000000025c5fc524ac7ef5e7868644fbe68793e5eb179ea0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000782ac2b5244b69779bd7214a2d60212fb35c3ae7000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000d3e6a4e61b5d902a63df6dac9db5585d9f319b09"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/StaticMultisigIsm.sol"
  line: 25
  has: "return abi.decode(MetaProxy.metadata(), (address[], uint8));"
  says: "validators and threshold are read from the module's own code"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - notes
  - justification
- id: "zero"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000005887bda66ec9e854b0da6bffe423511e69d327dca3e8d595fbbfa9fa1ddacd9364b75ded9be3d0e2b292c084df0efa154bda6a99000001e6ddf6acd00c8a2849dd499705afbd7f0b4908860e674e88c7b59355ad22d078cf3fd3a0615f5bf9de1e85fc15724955769ffbf897557500d9e329e627534e8ebf1caf18f4857df87788f149007156cadd750aca250e4f26ae7c0224e0c8af9b01180c3472a12db0c2e92e25c32a31e5c9d33afae87acc95e421af966cd2fbcf3f3d1b1176c285fd352b866786b509a9e807067c0b1122237ae71679b3140e04e95aef487e68e24dd7d40b7729fe7d3a2abe38feba2ddddbffe6f136b9a2472d3aa0511b20b1bc35019a40d6166bf38f518950c6b86e6cbf22ed6a1702575d1bb47431ed71db9802182fa546a13a0ce96f8aaa125e9567ef4ed24f0cfee08a533831b9911c", "0x03000001e600004115000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32c2d804897424b894a42994f04a3458c9c1e67aec906ea8c4adf603d5b68a1a0b000000000000000000000100d9d880705e1c5ed16a4a1d4e2cd4aff700fa7f0ca18e0d7670a1842413e934ea2cc4de6b000000000000000000000001fed0a83d000000000000000000000001fec783d300000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x6f66b63afbf50766fb40fac0e432cae8bab4f419"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000005887bda66ec9e854b0da6bffe423511e69d327dca3e8d595fbbfa9fa1ddacd9364b75ded9be3d0e2b292c084df0efa154bda6a99000001e6ddf6acd00c8a2849dd499705afbd7f0b4908860e674e88c7b59355ad22d078cf3fd3a0615f5bf9de1f85fc15724955769ffbf897557500d9e329e627534e8ebf1caf18f4857df87788f149007156cadd750aca250e4f26ae7c0224e0c8af9b01180c3472a12db0c2e92e25c32a31e5c9d33afae87acc95e421af966cd2fbcf3f3d1b1176c285fd352b866786b509a9e807067c0b1122237ae71679b3140e04e95aef487e68e24dd7d40b7729fe7d3a2abe38feba2ddddbffe6f136b9a2472d3aa0511b20b1bc35019a40d6166bf38f518950c6b86e6cbf22ed6a1702575d1bb47431ed71db9802182fa546a13a0ce96f8aaa125e9567ef4ed24f0cfee08a533831b9911c", "0x03000001e600004115000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320400000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f32c2d804897424b894a42994f04a3458c9c1e67aec906ea8c4adf603d5b68a1a0b000000000000000000000100d9d880705e1c5ed16a4a1d4e2cd4aff700fa7f0ca18e0d7670a1842413e934ea2cc4de6b000000000000000000000001fed0a83d000000000000000000000001fec783d300000000000000000000000071401fd427e2a525acff575294ab8af4721828c4000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xe7bb28492786e2e4b3d3e9c60c0e307fc1d7fab5d584326eab2d38d9a9ef085a"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-2
- id: "anyone-delivers"
  source: "0x7b4d881c122a5e61adcffb56a2e3ce9927d53455"
  file: "Mailbox.sol"
  lines: [13115, 13119]
  has: "function process(bytes calldata _metadata, bytes calldata _message)"
  says: "any account can deliver a message through the Mailbox; no validator sends it"
  for:
  - what
  - justification
- id: "validator-1"
  code: "0x25c5fc524ac7ef5e7868644fbe68793e5eb179ea"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x782ac2b5244b69779bd7214a2d60212fb35c3ae7"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 5 has no code at the block"
  for:
  - notes
- id: "validator-6"
  code: "0xd3e6a4e61b5d902a63df6dac9db5585d9f319b09"
  is: "empty"
  says: "validator 6 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
- id: actor-threshold
  call: '0x48670b46380fe1645f0e3e821a25162db2589d19'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x48670b46380fe1645f0e3e821a25162db2589d19'
  fn: getOwners()(address[])
  is: ["0x9ae9f1e2eb39604e77fc60b54646ab12b66b7fbb", "0xa00baef9adb918bf57a124ec0ca469b68362ee3a", "0xa10f81bcaa44135fd15f15446b4e7531b753e698", "0xcf4d90c0ce49e0db337b3bd8042916145d5387be", "0x9ced0724b8b93c2c7ce6c6c314d21cbf88d93687"]
  at: 26700000
  says: "the Safe has 5 owners"
  for: [justification, action, notes]
- id: route-switch
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x4f1ef28600000000000000000000000023b7fd5ad5e4fdce30796e887086bcc749da421a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x48670b46380fe1645f0e3e821a25162db2589d19"
  is: "0x"
  at: 26700000
  says: "the admin of the route 0xfcc1d596 can upgrade it"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xfcc1d596ad6cab0b5394eaa447d8626813180f32"
  data: "0x4f1ef28600000000000000000000000023b7fd5ad5e4fdce30796e887086bcc749da421a00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: token-1-switch
  call: "0x88ac0fc430130983c0ddeb4c22574056d8340ca8"
  data: "0x0e72cc060000000000000000000000006f66b63afbf50766fb40fac0e432cae8bab4f419"
  from: "0x469f45d05f8c3b3ce40d1640ffe66b795b1d2d22"
  is: "0x"
  at: 26700000
  says: "the timelock that owns the token route 0x88ac0fc4 can name a module for it"
  for: [what, justification, action, notes]
- id: token-1-switch-other
  call: "0x88ac0fc430130983c0ddeb4c22574056d8340ca8"
  data: "0x0e72cc060000000000000000000000006f66b63afbf50766fb40fac0e432cae8bab4f419"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [what, justification, action, notes]
- id: token-1-proposer
  call: "0x469f45d05f8c3b3ce40d1640ffe66b795b1d2d22"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"]
  is: "true"
  at: 26700000
  says: "a Safe may schedule that change"
  for: [what, justification, action, notes]
- id: token-1-executor
  call: "0x469f45d05f8c3b3ce40d1640ffe66b795b1d2d22"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000000000000000000000000000000000"]
  is: "true"
  at: 26700000
  says: "anyone may execute it after the delay"
  for: [what, justification, action, notes]
- id: token-1-delay
  call: "0x469f45d05f8c3b3ce40d1640ffe66b795b1d2d22"
  fn: getMinDelay()(uint256)
  is: 86400
  at: 26700000
  says: "that timelock's delay, 24 hours"
  for: [what, justification, action, notes]
- id: token-1-safe
  call: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  fn: getThreshold()(uint256)
  is: 3
  at: 26700000
  says: "that Safe acts on 3 of its owners' approvals"
  for: [what, justification, action, notes]
- id: token-2-switch
  call: "0x8a60e4ac11c2fac40dc936e048e05145547a4356"
  data: "0x0e72cc060000000000000000000000006f66b63afbf50766fb40fac0e432cae8bab4f419"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  is: "0x"
  at: 26700000
  says: "the owner of the token route 0x8a60e4ac can name a module for it"
  for: [what, justification, action, notes]
- id: token-2-switch-other
  call: "0x8a60e4ac11c2fac40dc936e048e05145547a4356"
  data: "0x0e72cc060000000000000000000000006f66b63afbf50766fb40fac0e432cae8bab4f419"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [what, justification, action, notes]
- id: token-2-owner
  code: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  is: delegation
  at: 26700000
  says: "that owner is an account with an EIP-7702 delegation, which keeps its key"
  for: [what, justification, action, notes]
- id: token-1-safe-owners
  call: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  fn: getOwners()(address[])
  is: ["0x47bbac4147c330c8fad542d1a52f1bb97716826b", "0x852d3d5dc1b8c8cff3bebd033025e54fa366fa94", "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba", "0x5b73a98165778bcce72979b4ee3facdb31728b8e", "0xc3e966e79ef1aa4751221f55fb8a36589c24c0ca", "0x003ddd9eeab62013b7332ab4cc6b10077a8ca961", "0xd7c3cc05e4311286e8e837ef6a8add9a54488b1e"]
  at: 26700000
  says: "that Safe has seven owners"
  for: [justification, action, notes]
- id: path-other-module
  call: "0x20f47986f1bb870e61f0a206a1055bca93451a5c"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args: ["0x"]
  is: [["0x25c5fc524ac7ef5e7868644fbe68793e5eb179ea", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x782ac2b5244b69779bd7214a2d60212fb35c3ae7", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xd3e6a4e61b5d902a63df6dac9db5585d9f319b09"], 4]
  at: 26700000
  says: "0x409f28aa's other module names the same six validators and the same threshold, so it stops with this one"
  for: [evidence-3, what, justification, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-139a-74a1-97d4-4b4f0916af8e, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at the block: the validators and threshold are fixed in the module's code, the re-run message passes and an altered signature is refused, and the third-party reading follows; no other finding covers it."
  claims: "981da1b062ea57ffdec119957d89314596f4ec4844c1cde0a8843863c99ec67d"
---

## What happens

This Hyperlane module passes messages from 0G only when four of its six fixed validators sign. Two token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x6f66b63afbf50766fb40fac0e432cae8bab4f419#code) returns six validators and a threshold of four, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xe7bb28492786e2e4b3d3e9c60c0e307fc1d7fab5d584326eab2d38d9a9ef085a) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xfcc1d596ad6cab0b5394eaa447d8626813180f32#code) accepts no message from 0G without these validators: the other module it allows names the same six. Its admin can upgrade it.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers four signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 16661 for recipient 0xfcc1d596ad6cab0b5394eaa447d8626813180f32. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where this path asks for one of two modules, the other names the same validators.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 5 reach this module. 2 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 2 by a setting of the owner's. 3 more rely on it alone and are other kinds of contract: 1 by a setting of the owner's, 2 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,591,901.
- Routes at block 26,690,000: 0xfcc1d596ad6cab0b5394eaa447d8626813180f32 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it; back in triage/, old reviews dropped.
- 2026-12-28: who can switch each route was read, and on 2026-12-29 the owners of the last Safe (#6034).
- 2026-12-29: the second module on the route was read (#6034).
