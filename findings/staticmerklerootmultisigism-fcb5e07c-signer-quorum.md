---
id: staticmerklerootmultisigism-fcb5e07c-signer-quorum
format: 2
title: "Hyperlane module for six chains trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfcb5e07cb29ea6840ef01852113bfba6b556bbda#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 1076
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
  call: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x3af684f021e283fcdace9097180ed85bcf49064b", "0x4df6ab97d7757069a03684cf09f5d1f2e5857278", "0x51e4a13dd12c94fec9ca72203f08db158de57c79"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  has: "0000000000000000000000003af684f021e283fcdace9097180ed85bcf49064b0000000000000000000000004df6ab97d7757069a03684cf09f5d1f2e585727800000000000000000000000051e4a13dd12c94fec9ca72203f08db158de57c79"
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
- id: "real"
  call: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000007947b7fe737b4bd1d3387153f32148974066e59100000ee209391e19430f3948536def5ddc4b707c4daaf213837c01a6430ff923faad3adf0000000000000000000000000000000000000000000000000000000000000000154aaf1275891bb29fa8e9fe436585794571728f15040f3bad25cef4fd60af3cb4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba85e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a19344f7ec73173d30cb2a7aec1cb80b1e1c203bddc9fd38df864e303a660262d1001a1dcd1aaae4409ecd4a5c2d2d48995b54df9e78afccc2259aae664d9f4b77d3a2dc44d44360fc7fa1dfbbb79c2408e3d8f27175ac7f2dd2d56aad0c68d88c5e409867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756af09825fe8e3ed589a52012cbcc042930ad9a4471d8c86ddb15aa7e2baf73533df040e4bbada99cfd8ccb102587e39141047ace67b83defa90ee5ee24da07e98402fbafbe5ae51b0bbf04ca3b41f8be7d85e34d76615e28c807818cc7116fa742d3490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900000ee262df02687d0970bd1bda16d3944f28ceb299d959d36efa7be41773f2cb3a05082a21b3dc43bfc224916db6641a0d60f83621c95cd7acc4861a927806b5f17cf71b63a2d675fea9aee9e05a2e23876e9d9d5997c7f6725823c8e492a5c57f6e73a673b241a9fcbbdda32f8a6033ef4444ff8ed5bbcb88481ef4e45effda3e3ab28a1b", "0x0300000ee200005e250000000000000000000000003e425317db7bac8077093117081b40d9b46f29cb00000001000000000000000000000000accd04ac22bddc7e262d507d6f2ffca540dadd42000000000000000000000000d309640ee42761e6d28625d7022f20d010fdd4e1000000000000000000000000000000000000000000000000002386f26fc10000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - evidence-3
- id: "altered"
  call: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000007947b7fe737b4bd1d3387153f32148974066e59100000ee209391e19430f3948536def5ddc4b707c4daaf213837c01a6430ff923faad3adf0000000000000000000000000000000000000000000000000000000000000000154aaf1275891bb29fa8e9fe436585794571728f15040f3bad25cef4fd60af3cb4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba85e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a19344f7ec73173d30cb2a7aec1cb80b1e1c203bddc9fd38df864e303a660262d1001a1dcd1aaae4409ecd4a5c2d2d48995b54df9e78afccc2259aae664d9f4b77d3a2dc44d44360fc7fa1dfbbb79c2408e3d8f27175ac7f2dd2d56aad0c68d88c5e409867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756af09825fe8e3ed589a52012cbcc042930ad9a4471d8c86ddb15aa7e2baf73533df040e4bbada99cfd8ccb102587e39141047ace67b83defa90ee5ee24da07e98402fbafbe5ae51b0bbf04ca3b41f8be7d85e34d76615e28c807818cc7116fa742d3490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900000ee262df02687d0970bd1bda16d3944f28ceb299d959d36efa7be41773f2cb3a05082a21b3dc43bfc224906db6641a0d60f83621c95cd7acc4861a927806b5f17cf71b63a2d675fea9aee9e05a2e23876e9d9d5997c7f6725823c8e492a5c57f6e73a673b241a9fcbbdda32f8a6033ef4444ff8ed5bbcb88481ef4e45effda3e3ab28a1b", "0x0300000ee200005e250000000000000000000000003e425317db7bac8077093117081b40d9b46f29cb00000001000000000000000000000000accd04ac22bddc7e262d507d6f2ffca540dadd42000000000000000000000000d309640ee42761e6d28625d7022f20d010fdd4e1000000000000000000000000000000000000000000000000002386f26fc10000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - evidence-3
- id: "delivery"
  tx: "0xbaa515d591b9b49a4cc1a655f22d3eece102eef6700fadea02a6e3e42431bdc1"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-3
- id: "clone"
  bytecode: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xfcb5e07cb29ea6840ef01852113bfba6b556bbda"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x8918b0186136130fe8e02bfb221f23cbbbcdde07"
  data: "0xde523cf3"
  is: "0x000000000000000000000000b94e8e80cf43429fb0857037c4d6de6f3be77458"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xb94e8e80cf43429fb0857037c4d6de6f3be77458"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000000a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000008918b0186136130fe8e02bfb221f23cbbbcdde0700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda000000000000000000000000f9fc8804062c3b0ab37fb99646c6bed1c19fa0c8"
  says: "0xb94e8e80 wants two of its two modules, 0xfcb5e07c among them"
  for:
  - evidence-2
- id: "holds-8918b0-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x8918b0186136130fe8e02bfb221f23cbbbcdde07"]
  is: "4842817"
  says: "the route 0x8918b018 holds 4.8428 USDC"
  for:
  - what
  - evidence-2
- id: "holds-7a1e02-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x7a1e026306164e22e0746d0097b92afcfcc45ba6"]
  is: "3002578"
  says: "the route 0x7a1e0263 holds 3.0026 USDT"
  for:
  - what
- id: "can-change"
  call: "0x8918b0186136130fe8e02bfb221f23cbbbcdde07"
  fn: "owner()(address)"
  is: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "r1-vault"
  call: "0x04da4b99ffc82f0e44ded14c3539a6fdad08e2fe"
  fn: "maxWithdraw(address)(uint256)"
  args: ["0x7a1e026306164e22e0746d0097b92afcfcc45ba6"]
  is: "621404631"
  says: "the route 0x7a1e0263 can withdraw 621.40 USDT from the vault 0x04da4b99"
  for:
  - what
  - evidence-2
  - notes
- id: "r2-vault"
  call: "0xb1ea329f0b79d0b213957569594ca2a9de637215"
  fn: "maxWithdraw(address)(uint256)"
  args: ["0xaccd04ac22bddc7e262d507d6f2ffca540dadd42"]
  is: "287002763560055257"
  says: "the route 0xaccd04ac can withdraw 0.29 WETH from the vault 0xb1ea329f"
  for:
  - notes
- id: "r1-ism"
  call: "0x7a1e026306164e22e0746d0097b92afcfcc45ba6"
  fn: "interchainSecurityModule()(address)"
  is: "0xb94e8e80cf43429fb0857037c4d6de6f3be77458"
  says: "the route 0x7a1e0263 names its own module"
  for:
  - notes
- id: "r1-step-1"
  call: "0xb94e8e80cf43429fb0857037c4d6de6f3be77458"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100005e250101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007a1e026306164e22e0746d0097b92afcfcc45ba6000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda000000000000000000000000f9fc8804062c3b0ab37fb99646c6bed1c19fa0c8"
  says: "0xb94e8e80 wants two of its two modules, 0xfcb5e07c among them"
  for:
  - notes
- id: "sw-1"
  call: "0x6cfc3e0579f3706e6f2e4bc039e8372b868f3ca5"
  data: "0x0e72cc06000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda"
  from: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  is: "0x"
  says: "the owner of the route 0x6cfc3e05 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x6cfc3e0579f3706e6f2e4bc039e8372b868f3ca5"
  data: "0x0e72cc06000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x7a1e026306164e22e0746d0097b92afcfcc45ba6"
  data: "0x0e72cc06000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda"
  from: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  is: "0x"
  says: "the owner of the route 0x7a1e0263 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0x8918b0186136130fe8e02bfb221f23cbbbcdde07"
  data: "0x0e72cc06000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda"
  from: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  is: "0x"
  says: "the owner of the route 0x8918b018 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-4"
  call: "0xaccd04ac22bddc7e262d507d6f2ffca540dadd42"
  data: "0x0e72cc06000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda"
  from: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  is: "0x"
  says: "the owner of the route 0xaccd04ac names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-5"
  call: "0xbbde7efb7a1ab3ed9122a14b33dc5c07d982367e"
  data: "0x0e72cc06000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda"
  from: "0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2"
  is: "0x"
  says: "the owner of the route 0xbbde7efb names another module in one call"
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0x8918b0186136130fe8e02bfb221f23cbbbcdde07'
  data: '0x0e72cc06000000000000000000000000fcb5e07cb29ea6840ef01852113bfba6b556bbda'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs three signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x64f6c20eaeaf8418f73e1d399d8b86b9ea26e6f2'
  fn: VERSION()(string)
  is: 1.4.1
  says: the owner is a Safe 1.4.1
  for:
  - notes
- id: route-handle
  source: '0x9c5a42cba06d818945df8d798c98f41ea1d88bda'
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
  source: '0x9c5a42cba06d818945df8d798c98f41ea1d88bda'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x9c5a42cba06d818945df8d798c98f41ea1d88bda'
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
- id: usdt-vault-route
  call: '0x7a1e026306164e22e0746d0097b92afcfcc45ba6'
  fn: vault()(address)
  is: '0x04da4b99ffc82f0e44ded14c3539a6fdad08e2fe'
  says: the route holds shares of the USDT vault 0x04da4b99
  for:
  - notes
- id: usdt-vault-asset
  call: '0x04da4b99ffc82f0e44ded14c3539a6fdad08e2fe'
  fn: asset()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the vault's asset is USDT
  for:
  - notes
- id: usdt-vault-shares
  call: '0x04da4b99ffc82f0e44ded14c3539a6fdad08e2fe'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7a1e026306164e22e0746d0097b92afcfcc45ba6'
  is: '601025776'
  says: the route's USDT vault share balance
  for:
  - notes
- id: usdt-vault-value
  call: '0x04da4b99ffc82f0e44ded14c3539a6fdad08e2fe'
  fn: convertToAssets(uint256)(uint256)
  args:
  - '601025776'
  is: '621404631'
  says: the route's USDT vault shares are worth 621.40 USDT
  for:
  - notes
- id: weth-vault-route
  call: '0xaccd04ac22bddc7e262d507d6f2ffca540dadd42'
  fn: vault()(address)
  is: '0xb1ea329f0b79d0b213957569594ca2a9de637215'
  says: the route holds shares of the WETH vault 0xb1ea329f
  for:
  - notes
- id: weth-vault-asset
  call: '0xb1ea329f0b79d0b213957569594ca2a9de637215'
  fn: asset()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the vault's asset is WETH
  for:
  - notes
- id: weth-vault-shares
  call: '0xb1ea329f0b79d0b213957569594ca2a9de637215'
  fn: balanceOf(address)(uint256)
  args:
  - '0xaccd04ac22bddc7e262d507d6f2ffca540dadd42'
  is: '281978488992073691'
  says: the route's WETH vault share balance
  for:
  - notes
- id: weth-vault-value
  call: '0xb1ea329f0b79d0b213957569594ca2a9de637215'
  fn: convertToAssets(uint256)(uint256)
  args:
  - '281978488992073691'
  is: '287002763560055257'
  says: the route's WETH vault shares are worth 0.2870 WETH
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
  claims: "ffc97c9b06a0ce6da88c102caedad8f0d4db81d9308d7d4e90376f2a298951b8"
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, the routes resolve to it, and owner 0x64f6c20e can switch all 5 (step 3, LOW)."
  claims: "708172d08880c55cbbe73629c1c48591ad5dd27ae2ad1e9244eab56dedbff772"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x64f6c20e, controls (setInterchainSecurityModule on its 5 routes)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "0ead04aba158718301d87d878f9020a349ca73ea9b85f5fc30317849c3798f6b"
related:
- contract-fcb5e07c-fixed-signer
---
## What happens

This Hyperlane module checks messages from six chains: two of its three validators must sign each with ECDSA. Five contracts trust it, and about $1,080 stands behind them, most of it USDT in a vault. A quantum attacker with two keys can fake a message and take it.

## Evidence

- [The module](https://etherscan.io/address/0xfcb5e07cb29ea6840ef01852113bfba6b556bbda#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x7a1e026306164e22e0746d0097b92afcfcc45ba6) takes its tokens from [a vault](https://etherscan.io/address/0x04da4b99ffc82f0e44ded14c3539a6fdad08e2fe), where it has 621.40 USDT, on a message from Incentiv that this module passes.
- [A delivered message](https://etherscan.io/tx/0xbaa515d591b9b49a4cc1a655f22d3eece102eef6700fadea02a6e3e42431bdc1) passes its check at the block; with one digit of a signature changed, it is refused.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 5 of them reach this module, 5 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x8918b018 4.84 USDC; 0x7a1e0263 3 USDT). 1 of them mints a token on a message, which no price here counts: CENT. No second module can pass the same messages, so the threshold that counts for the route is two. The value also counts what routes release from elsewhere: 0x7a1e0263 takes tokens from the vault 0x04da4b99 (621.40 USDT); 0xaccd04ac takes tokens from the vault 0xb1ea329f (0.29 WETH). Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x64f6c20e, controls (setInterchainSecurityModule on its 5 routes). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xfcb5e07cb29ea6840ef01852113bfba6b556bbda: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
