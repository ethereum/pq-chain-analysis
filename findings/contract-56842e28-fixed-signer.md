---
id: contract-56842e28-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  name: StaticMerkleRootMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x56842e28fd9cdd67f89259399e302dbd011ab2bb#code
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
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x56842e28fd9cdd67f89259399e302dbd011ab2bb']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x995a921d333029512aa166885856c8af760e9381'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x995a921d333029512aa166885856c8af760e9381'
  fn: getOwners()(address[])
  is: ["0xf834b606657f775ed603bd32ef8507505c3d1dd6", "0x4489f440220e196c7790f1ed873d1c0a8dc8e09d", "0xb2fb5d71ea173f59af5ffdc1e4b6c8a6e6f578ac"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: routing-owner
  call: "0x95606143065a1c8fb68040961926a1fd744a3ec1"
  fn: owner()(address)
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  at: 26700000
  says: "Hyperlane's Safe owns the default routing that the coins' messages pass through"
  for: [justification, notes]
- id: path-route-ism
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a076bf16992ef5e54a52b4002e3a1b5353a5f14f"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xa076bf16992ef5e54a52b4002e3a1b5353a5f14f"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000030000000000000000000000003ede2f2e4ba434242eb1865f52d279da43cbfd02000000000000000000000000435e9f0e54af1e0c37a6075233059f7625f2cfc900000000000000000000000052d10c47e9e4a20e4561271a8440e32c44c00f45"
  at: 26700000
  says: "0xa076bf16 wants three of its three modules, 0x3ede2f2e among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x3ede2f2e4ba434242eb1865f52d279da43cbfd02"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "for a message from Arbitrum, 0x3ede2f2e hands the check to 0x9890de74"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-4
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000068150c9184c14e82a9172e40b00552697a33b2f5"
  at: 26700000
  says: "for a message from Arbitrum, 0x5777ee08 hands the check to 0x68150c91"
  for: [evidence-3, what, justification]
- id: path-step-5
  call: "0x68150c9184c14e82a9172e40b00552697a33b2f5"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000067899664446ccfadf75e0d3f5668be262acd106900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000056842e28fd9cdd67f89259399e302dbd011ab2bb000000000000000000000000dc7486f672a19660616add5d4b753c46a3b5d01b"
  at: 26700000
  says: "0x68150c91 wants one of its two modules, 0x56842e28 among them"
  for: [evidence-3, what, justification]
- id: money-holds-678996-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x67899664446ccfadf75e0d3f5668be262acd1069"]
  is: "180395117332"
  at: 26700000
  says: "the route 0x67899664 holds 180,395.1173 USDC"
  for: [what, justification, notes]
- id: money-r1-release
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003635c9adc5dea00000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  at: 26700000
  says: "delivered by the Mailbox, a made-up message from Arbitrum takes 1,000 ezETH out of that lockbox"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  data: "0x0e72cc0600000000000000000000000056842e28fd9cdd67f89259399e302dbd011ab2bb"
  from: "0x995a921d333029512aa166885856c8af760e9381"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  data: "0x0e72cc0600000000000000000000000056842e28fd9cdd67f89259399e302dbd011ab2bb"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x57ddf0cd46f31ead8084069ce481507f4305c716", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000de6c50c3e49852dd9fe0388166ebc1ba39ad8505"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - what
  - evidence-1
  - admin
  - upgradeable
- id: "args"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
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
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - what
  - notes
  - justification
- id: "zero"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "../node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  lines: [152, 153]
  has: "if (signer == address(0)) {"
  says: "an empty answer from ecrecover is an invalid signature"
  for:
  - what
  - justification
- id: "real"
  call: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000748040afb89b8fdbb992799808215419d36a09300026d1824f2e20e4464bc19dadc5fdee4a74ebad6659332ae0d80175937a46e4773ac01700000000000000000000000000000000000000000000000000000000000000002e31f5802df825468cb5cdb132a596803e07ab656c43dace42b9bbf80bb3025db4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba85e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a193440eb01ebfc9ed27500cd4dfc979272d1f0913cc9f66540d7e8005811109e1cf2d887c22bd8750d34016ac3c66b5ff102dacdd73f6b014e710b51e8022af9a1968846a50880b845f682dd034df94379d7e64029d27a19b27a41b04659b5037aa1745c94f7519ad05f9561fe83ff28a81664ea5130c7e61b7f5c4ea7203b23cd088cefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5f8b13a49e282f609c317a833fb8d976d11517c571d1221a265d25af778ecf8927d7baf40c0edbfbb7a82049c7859b540e213b43a738d62fdc45f4a91bb5e5e7ec1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bbd10d56ed33c85b7b1584b3f502ab2261e95e7a2e7a4884c79d3ae88c39d1642f396c00303c43f468c4fc1d52dc34f08ad9ed03164ea743c05cf6ee85fb9f37612733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fa28fb8fb94c02cc2abde60ec0c28c3cfacdabb272b1c52023228d94ca4ca164430fefe866222db1248c9ac7f1044eff40043a0e0981f524adc99376ee9036aefb46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e29f0857d247a9e8ad849788f49fc397ae9a51867abb37bd82513948f698cddd5a5a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a90026d18255364625a9f58cc4dda055eb2d55e1c113c3802f15c5d85b7a4ab36ebe64e8e33bf164092aef8db944e14c3e222c0d3bdfab060bd1604601912487255b407afb1bb7a01f7193e184b4f31da8e3dadef58a6d95e62be89e0ef39e17f4f46397a8856862001e7947fdff00c8824dbe343e06c5c54d75c6318f731b2a8ac4fa4527ae1be05154e1838500556cc51a2172041436d44e1b2f42bc8f7dc16f2f11c31025b44771bd1fc4fdc831dfa90b0924f1e22eafefadab19754d2af683da08cfe9639e1c", "0x030026d1b30000a4b1000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc5000000000000a4b15b27c79c6bb75999c1e9765446c26c13893bdf9526c0dba57bfe30ff40e714550000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x56842e28fd9cdd67f89259399e302dbd011ab2bb"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000748040afb89b8fdbb992799808215419d36a09300026d1824f2e20e4464bc19dadc5fdee4a74ebad6659332ae0d80175937a46e4773ac01700000000000000000000000000000000000000000000000000000000000000002e31f5802df825468cb5cdb132a596803e07ab656c43dace42b9bbf80bb3025db4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba85e58769b32a1beaf1ea27375a44095a0d1fb664ce2dd358e7fcbfb78c26a193440eb01ebfc9ed27500cd4dfc979272d1f0913cc9f66540d7e8005811109e1cf2d887c22bd8750d34016ac3c66b5ff102dacdd73f6b014e710b51e8022af9a1968846a50880b845f682dd034df94379d7e64029d27a19b27a41b04659b5037aa1745c94f7519ad05f9561fe83ff28a81664ea5130c7e61b7f5c4ea7203b23cd088cefad4e508c098b9a7e1d8feb19955fb02ba9675585078710969d3440f5054e0f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a5f8b13a49e282f609c317a833fb8d976d11517c571d1221a265d25af778ecf8927d7baf40c0edbfbb7a82049c7859b540e213b43a738d62fdc45f4a91bb5e5e7ec1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bbd10d56ed33c85b7b1584b3f502ab2261e95e7a2e7a4884c79d3ae88c39d1642f396c00303c43f468c4fc1d52dc34f08ad9ed03164ea743c05cf6ee85fb9f37612733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fa28fb8fb94c02cc2abde60ec0c28c3cfacdabb272b1c52023228d94ca4ca164430fefe866222db1248c9ac7f1044eff40043a0e0981f524adc99376ee9036aefb46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e29f0857d247a9e8ad849788f49fc397ae9a51867abb37bd82513948f698cddd5a5a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a90026d18255364625a9f58cc4dda055eb2d55e1c113c3802f15c5d85b7a4ab36ebe64e8e33bf164092aef8db945e14c3e222c0d3bdfab060bd1604601912487255b407afb1bb7a01f7193e184b4f31da8e3dadef58a6d95e62be89e0ef39e17f4f46397a8856862001e7947fdff00c8824dbe343e06c5c54d75c6318f731b2a8ac4fa4527ae1be05154e1838500556cc51a2172041436d44e1b2f42bc8f7dc16f2f11c31025b44771bd1fc4fdc831dfa90b0924f1e22eafefadab19754d2af683da08cfe9639e1c", "0x030026d1b30000a4b1000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc5000000000000a4b15b27c79c6bb75999c1e9765446c26c13893bdf9526c0dba57bfe30ff40e714550000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x5b1370de2a8d09115298f094bda150037362f44696eb73f252f3551075bae96a"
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
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x57ddf0cd46f31ead8084069ce481507f4305c716"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xde6c50c3e49852dd9fe0388166ebc1ba39ad8505"
  is: "empty"
  says: "validator 5 has no code at the block"
  for:
  - notes
- id: "change"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 returns nothing for an account with real code unless that code vouches; an EIP-7702 delegation still recovers"
  for:
  - what
  - justification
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
  claims: "ec80604cb16c75401d237b0001e58c9a8efbc559121981dc7d82bd1873464d80"
- who: "skylenet:T-01a2bed1-c898-7628-a788-198220f4ba92, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 20 folder 05 on #6034 (comment 8167329807), for claims bae886824ed8; the census (CPerezz:census-01a28342) ran the node part. The reader: Text, checks, numbers and HIGH rating all match."
  claims: "ea02b6bacb317b4083a05b2d08f1f26445f25eeb197826b5d669dc6c85e3d81c"
---

## What happens

This Hyperlane module passes messages from Arbitrum only when three of its five fixed validators sign. 99 token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x56842e28fd9cdd67f89259399e302dbd011ab2bb#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x5b1370de2a8d09115298f094bda150037362f44696eb73f252f3551075bae96a) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x67899664446ccfadf75e0d3f5668be262acd1069#code) accepts no message from Arbitrum that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 42161 for recipient 0xec08fb4647f3f50d1162a578d481266687c60fc5. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 190 reach this module. 99 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 99 by a setting of the owner's. 76 more rely on it alone and are other kinds of contract, 26 of them provers that pay solvers back: 29 by a setting of the owner's, 47 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 15 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds nothing itself.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,672,065.
- Routes at block 26,690,000: 0xec08fb4647f3f50d1162a578d481266687c60fc5, 0x647c621ceb36853ef6a907e397adf18568e70543 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
