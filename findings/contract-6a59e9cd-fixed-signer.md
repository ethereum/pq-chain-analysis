---
id: contract-6a59e9cd-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of four fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of four validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  name: StaticMerkleRootMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6a59e9cd52006ed0fe622c6c817de277ab21b10f#code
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
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x6a59e9cd52006ed0fe622c6c817de277ab21b10f']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x738bb9f27b5757797ba730390b4e43a9f4c2a011'
  fn: getOwners()(address[])
  is: ["0x48eb956fb314382db8d5a697dadfea3d13ec23a6", "0x773f76da6009922be1115d9fc4083cbedfca2869", "0xe3a6cbd386532cba94ab6422303d3cf7188241b6"]
  at: 26700000
  says: "the Safe has 3 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001616c656f01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001616c656f01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000b357df70cc6ece91d012b9c028a5dafbc767fa71"
  at: 26700000
  says: "for a message from Aleo, 0x5777ee08 hands the check to 0xb357df70"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xb357df70cc6ece91d012b9c028a5dafbc767fa71"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001616c656f01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000011f145b615f8f7854bdbe08727b7e90fcdf55bec0000000000000000000000006a59e9cd52006ed0fe622c6c817de277ab21b10f"
  at: 26700000
  says: "0xb357df70 wants one of its two modules, 0x6a59e9cd among them"
  for: [evidence-3, what, justification]
- id: money-holds-38d447-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"]
  is: "513485582361178691217"
  at: 26700000
  says: "the route 0x38d44769 holds 513.4856 ETH"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
  data: "0x0e72cc060000000000000000000000006a59e9cd52006ed0fe622c6c817de277ab21b10f"
  from: "0x738bb9f27b5757797ba730390b4e43a9f4c2a011"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
  data: "0x0e72cc060000000000000000000000006a59e9cd52006ed0fe622c6c817de277ab21b10f"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x98ea4149045841d5d0423198bc3ad754227e8185", "0x9a400971b5ae35bafb9d0bfaba49b45cdac6e8ef", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000098ea4149045841d5d0423198bc3ad754227e81850000000000000000000000009a400971b5ae35bafb9d0bfaba49b45cdac6e8ef000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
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
  call: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x21b2cb9408366f995752f33990fdd2c052d4efea6cb31c92bcb0ad3379c2ec1000000a720c2b454362347315abcad43a470b46c248b62edb34f21fa099fa6cb314b24ad20000000000000000000000000000000000000000000000000000000000000000920a9d6e05efd9f25cd03ef1946e14ade26d1c7723c30f3f42bf1567e3518b09b4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba855b1db7ccbd9b420c0b9a75339d3699c659cc65c37268813ac4f4d79a667f59b4f0318b837ae099a37d214a11b32cc87e76e841ceb825c77c9854b220cc9d47367de054899b601d75a98734c2e52b4e575eb5d3da971e26a2583c9eda41cb5f36ffd70157e48063fc33c97a050f7f640233bf646cc98d9524c6b92bcf3ab56f839867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756af65fa0df7e6deee62a5bd57d9ee4fb6c97ee73a8fcef67bb9ab4782f8ff0e04e7f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a50dbce785a5e66e5fa3787ac402ba2106a6f3a4507ca9ff88112c925c1ca34e953490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900000a726a0a8b1d1f35c359f54248a9071aa65e69bdedaf749ee34d3b2020cccaf1376f1a1895087d652bd733e6121c5e2a863d9da96ce72738c63cfa659690051346661c0cf3c7156c09c8be67f1b5a6351dbfb3a33a77f6c8819574a657730de78aafda08b365d70e6d5e075dceb20f00cc60cc5751c0cb6822879fc2be962a008aab301c34a2fd4164781449baf52f567efeb263ab7739a6422eab858a08a3037c78186c15edcbe995b9f9c785b4c5384afdc2c93557aba136eb3f44f3736dbcad7baa6d1b", "0x0300000a72616c656f0740c5275b9aaa6e27b47b69e2c1411fa9df9b02c3bea416a9eb2f27b71279000000000100000000000000000000000033fbc08bd84e61e04e51ea0f32885aa77f7d5eca000000000000000000000000203f6c61440dc84876060598b0e9cf86a48282ee00000000000000000000000000000000000000000000000000000006b7981080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x6a59e9cd52006ed0fe622c6c817de277ab21b10f"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x21b2cb9408366f995752f33990fdd2c052d4efea6cb31c92bcb0ad3379c2ec1000000a720c2b454362347315abcad43a470b46c248b62edb34f21fa099fa6cb314b24ad20000000000000000000000000000000000000000000000000000000000000000920a9d6e05efd9f25cd03ef1946e14ade26d1c7723c30f3f42bf1567e3518b09b4c11951957c6f8f642c4af61cd6b24640fec6dc7fc607ee8206a99e92410d3021ddb9a356815c3fac1026b6dec5df3124afbadb485c9ba5a3e3398a04b7ba855b1db7ccbd9b420c0b9a75339d3699c659cc65c37268813ac4f4d79a667f59b4f0318b837ae099a37d214a11b32cc87e76e841ceb825c77c9854b220cc9d47367de054899b601d75a98734c2e52b4e575eb5d3da971e26a2583c9eda41cb5f36ffd70157e48063fc33c97a050f7f640233bf646cc98d9524c6b92bcf3ab56f839867cc5f7f196b93bae1e27e6320742445d290f2263827498b54fec539f756af65fa0df7e6deee62a5bd57d9ee4fb6c97ee73a8fcef67bb9ab4782f8ff0e04e7f9dc3e7fe016e050eff260334f18a5d4fe391d82092319f5964f2e2eb7c1c3a50dbce785a5e66e5fa3787ac402ba2106a6f3a4507ca9ff88112c925c1ca34e953490c6ceeb450aecdc82e28293031d10c7d73bf85e57bf041a97360aa2c5d99cc1df82d9c4b87413eae2ef048f94b4d3554cea73d92b0f7af96e0271c691e2bb5c67add7c6caf302256adedf7ab114da0acfe870d449a3a489f781d659e8beccda7bce9f4e8618b6bd2f4132ce798cdc7a60e7e1460a7299e3c6342a579626d22733e50f526ec2fa19a22b31e8ed50f23cd1fdf94c9154ed3a7609a2f1ff981fe1d3b5c807b281e4683cc6d6315cf95b9ade8641defcb32372f1c126e398ef7a5a2dce0a8a7f68bb74560f8f71837c2c2ebbcbf7fffb42ae1896f13f7c7479a0b46a28b6f55540f89444f63de0378e3d121be09e06cc9ded1c20e65876d36aa0c65e9645644786b620e2dd2ad648ddfcbf4a7e5b1a3a4ecfe7f64667a3f0b7e2f4418588ed35a2458cffeb39b93d26f18d2ab13bdce6aee58e7b99359ec2dfd95a9c16dc00d6ef18b7933a6f8dc65ccb55667138776f7dea101070dc8796e3774df84f40ae0c8229d0d6069e5c8f39a7c299677a09d367fc7b05e3bc380ee652cdc72595f74c7b1043d0e1ffbab734648c838dfb0527d971b602bc216c9619ef0abf5ac974a1ed57f4050aa510dd9c74f508277b39d7973bb2dfccc5eeb0618db8cd74046ff337f0a7bf2c8e03e10f642c1886798d71806ab1e888d9e5ee87d0838c5655cb21c6cb83313b5a631175dff4963772cce9108188b34ac87c81c41e662ee4dd2dd7b2bc707961b1e646c4047669dcb6584f0d8d770daf5d7e7deb2e388ab20e2573d171a88108e79d820e98f26c0b84aa8b2f4aa4968dbb818ea32293237c50ba75ee485f4c22adf2f741400bdf8d6a9cc7df7ecae576221665d7358448818bb4ae4562849e949e17ac16e0be16688e156b5cf15e098c627c0056a900000a726a0a8b1d1f35c359f54248a9071aa65e69bdedaf749ee34d3b2020cccaf1376f1a1895087d652bd732e6121c5e2a863d9da96ce72738c63cfa659690051346661c0cf3c7156c09c8be67f1b5a6351dbfb3a33a77f6c8819574a657730de78aafda08b365d70e6d5e075dceb20f00cc60cc5751c0cb6822879fc2be962a008aab301c34a2fd4164781449baf52f567efeb263ab7739a6422eab858a08a3037c78186c15edcbe995b9f9c785b4c5384afdc2c93557aba136eb3f44f3736dbcad7baa6d1b", "0x0300000a72616c656f0740c5275b9aaa6e27b47b69e2c1411fa9df9b02c3bea416a9eb2f27b71279000000000100000000000000000000000033fbc08bd84e61e04e51ea0f32885aa77f7d5eca000000000000000000000000203f6c61440dc84876060598b0e9cf86a48282ee00000000000000000000000000000000000000000000000000000006b7981080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xed7f831bbeadb66df0dce3fc7aeb2254d374f31f13d26a52824186a00f0c4475"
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
  code: "0x98ea4149045841d5d0423198bc3ad754227e8185"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x9a400971b5ae35bafb9d0bfaba49b45cdac6e8ef"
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
  claims: "44cf0bc4633a0d873eed4d4017c030ce084ba9a2c28281dd61e2d56e35a10f8b"
- who: "skylenet:T-01a2bed1-b697-7384-8082-a2de7777a176, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 19 folder 10 on #6034 (comment 8167365860), for claims ba504b93a756; the census (CPerezz:census-01a28342) ran the node part. The reader: vt returns 4 validators/threshold 3; path reaches 0x6a59e9cd; replay, owner-only switch and counts match."
  claims: "50ad609cab78c61e38362679ab42c8fcebf867f117005e85c0d99c3836e6a439"
---

## What happens

This Hyperlane module passes messages from Aleo only when three of its four fixed validators sign. Ten token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x6a59e9cd52006ed0fe622c6c817de277ab21b10f#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xed7f831bbeadb66df0dce3fc7aeb2254d374f31f13d26a52824186a00f0c4475) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a#code) accepts no message from Aleo that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0xd4dacca08737d2a910b4ad401f805f83d0c170f3 (StaticMerkleRootMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by merkle root: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1634493807 for recipient 0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hyperc20collateral-20cdc857-multisig-ism-validators`, `hypnative-38d44769-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 12 reach this module. 10 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 10 by a setting of the owner's. 2 more rely on it alone and are other kinds of contract: 2 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,629,938.
- Routes at block 26,690,000: 0x33fbc08bd84e61e04e51ea0f32885aa77f7d5eca, 0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
