---
id: contract-fea1594b-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of six fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of six validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfea1594bca6a3a73f1721bb33276ae2707d04ee1#code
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
  args: ['0xfea1594bca6a3a73f1721bb33276ae2707d04ee1']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/a1fcd51bcb1eaa72a80526e87ab157d94b43aac9/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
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
- id: actor-threshold
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getOwners()(address[])
  is: ["0x47bbac4147c330c8fad542d1a52f1bb97716826b", "0x852d3d5dc1b8c8cff3bebd033025e54fa366fa94", "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba", "0x5b73a98165778bcce72979b4ee3facdb31728b8e", "0xc3e966e79ef1aa4751221f55fb8a36589c24c0ca", "0x003ddd9eeab62013b7332ab4cc6b10077a8ca961", "0xd7c3cc05e4311286e8e837ef6a8add9a54488b1e"]
  at: 26700000
  says: "the Safe has 7 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x36273ed64ef47e59addaf9c811372a89dfd951ca"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  at: 26700000
  says: "the contract names no module of its own, so the Mailbox's default applies"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000009201010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000036273ed64ef47e59addaf9c811372a89dfd951ca00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000009201010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000036273ed64ef47e59addaf9c811372a89dfd951ca00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000fd9ec80e89fbaaa1a7c6821e87da88161e7545be"
  at: 26700000
  says: "for a message from Sonic, 0x5777ee08 hands the check to 0xfd9ec80e"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xfd9ec80e89fbaaa1a7c6821e87da88161e7545be"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000009201010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000036273ed64ef47e59addaf9c811372a89dfd951ca00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001c8a2768a58e9761a6b45b7f771502588557301e000000000000000000000000fea1594bca6a3a73f1721bb33276ae2707d04ee1"
  at: 26700000
  says: "0xfd9ec80e wants one of its two modules, 0xfea1594b among them"
  for: [evidence-3, what, justification]
- id: route-switch
  call: "0x36273ed64ef47e59addaf9c811372a89dfd951ca"
  data: "0x0e72cc06000000000000000000000000fea1594bca6a3a73f1721bb33276ae2707d04ee1"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x36273ed64ef47e59addaf9c811372a89dfd951ca"
  data: "0x0e72cc06000000000000000000000000fea1594bca6a3a73f1721bb33276ae2707d04ee1"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: "vt"
  call: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4e3d1c926843dcc8ff47061bbd7143a2755899f3", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x7f0e75c5151d0938eaa9ab8a30f9ddbd74c4ebef", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  has: "0000000000000000000000004e3d1c926843dcc8ff47061bbd7143a2755899f30000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000007f0e75c5151d0938eaa9ab8a30f9ddbd74c4ebef000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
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
  call: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000dc1508844b99c606e16c2ae87f33c373edd4b0f64c195de3e65f328fd595a26ce33e04b78c2384feba342232d53f28f9940314620000107849abc86a12d20be1dded75c365a551b3bfde39db57e14b1633a1f77f61b936c47b6b0b6dfe3f4bbe1b646985d8797295b905027d0f86500c183aa41ed478f3d41cc88318c1853e1cdbf1e6925e298bacedb96821001aabb19527c6a6ef317e7a4421e11c2ec5c6b168c72c92616136f6a897334d62799b2e239e33761e0b87f96b1b42f3335dc1e5a3581322d2f9d314cae9c4d6bdd710939694804d5157f38ebe894025c51e4d2ef7e31a061ffacb02d09176424780f51f56ec69b8395583d452201c14eb9cae3d382de4b97a8ae3a3c9d0d19b08b64fc677fcac7528de62301ababa0a96bf507b296ca071a9e5dda83dcd0f0d80ad22c4a8401be20b91da4c5db5e11c", "0x030000107c0000009200000000000000000000000072659380a4e247fd14a0694f4144d099831e499e000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b60000000000000000000000000458bc3d88ba8c8bb82c9bbdc69d2d77500fdef10000000000000000000000000000000000000000000000a79dc88f7fb0de7479"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000dc1508844b99c606e16c2ae87f33c373edd4b0f64c195de3e65f328fd595a26ce33e04b78c2384feba342232d53f28f9940314620000107849abc86a12d20be1dded75c365a551b3bfde39db57e14b1633a1f77f61b936c47b6b0b6dfe3f4bbe1a646985d8797295b905027d0f86500c183aa41ed478f3d41cc88318c1853e1cdbf1e6925e298bacedb96821001aabb19527c6a6ef317e7a4421e11c2ec5c6b168c72c92616136f6a897334d62799b2e239e33761e0b87f96b1b42f3335dc1e5a3581322d2f9d314cae9c4d6bdd710939694804d5157f38ebe894025c51e4d2ef7e31a061ffacb02d09176424780f51f56ec69b8395583d452201c14eb9cae3d382de4b97a8ae3a3c9d0d19b08b64fc677fcac7528de62301ababa0a96bf507b296ca071a9e5dda83dcd0f0d80ad22c4a8401be20b91da4c5db5e11c", "0x030000107c0000009200000000000000000000000072659380a4e247fd14a0694f4144d099831e499e000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b60000000000000000000000000458bc3d88ba8c8bb82c9bbdc69d2d77500fdef10000000000000000000000000000000000000000000000a79dc88f7fb0de7479"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xfe409f4d153901ead2f8f388b5c39a1ae38a4d58dae5f6679d6b0913e4754047"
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
  code: "0x4e3d1c926843dcc8ff47061bbd7143a2755899f3"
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
  code: "0x7f0e75c5151d0938eaa9ab8a30f9ddbd74c4ebef"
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
  code: "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0x0720747cfc571579f4d182c394dea62fc16914b6'
  fn: interchainSecurityModule()(address)
  is: '0x1adc1a2e95342a6d5ce16cc6da42a9681edeb686'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0x1adc1a2e95342a6d5ce16cc6da42a9681edeb686'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000107c0000009200000000000000000000000072659380a4e247fd14a0694f4144d099831e499e000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b60000000000000000000000000458bc3d88ba8c8bb82c9bbdc69d2d77500fdef10000000000000000000000000000000000000000000000a79dc88f7fb0de7479'
  is:
  - - '0xb1a9acc818d937a01eefaf9568bb8c71b9f6a007'
    - '0xde43714400a92f6d9895f6aee5fa24b6de7b9a05'
  - 1
  says: the module's tree includes 0xde43714400a92f6d9895f6aee5fa24b6de7b9a05 for this origin
  for:
  - notes
- id: route-step-2
  call: '0xde43714400a92f6d9895f6aee5fa24b6de7b9a05'
  fn: route(bytes)(address)
  args:
  - '0x030000107c0000009200000000000000000000000072659380a4e247fd14a0694f4144d099831e499e000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b60000000000000000000000000458bc3d88ba8c8bb82c9bbdc69d2d77500fdef10000000000000000000000000000000000000000000000a79dc88f7fb0de7479'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the routing module sends this origin to 0x9890de74337228ffbef0a4d512ea1e77d8e97d61
  for:
  - notes
- id: route-step-3
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000107c0000009200000000000000000000000072659380a4e247fd14a0694f4144d099831e499e000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b60000000000000000000000000458bc3d88ba8c8bb82c9bbdc69d2d77500fdef10000000000000000000000000000000000000000000000a79dc88f7fb0de7479'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-4
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x030000107c0000009200000000000000000000000072659380a4e247fd14a0694f4144d099831e499e000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b60000000000000000000000000458bc3d88ba8c8bb82c9bbdc69d2d77500fdef10000000000000000000000000000000000000000000000a79dc88f7fb0de7479'
  is: '0xfd9ec80e89fbaaa1a7c6821e87da88161e7545be'
  says: the routing module sends this origin to 0xfd9ec80e89fbaaa1a7c6821e87da88161e7545be
  for:
  - notes
- id: route-step-5
  call: '0xfd9ec80e89fbaaa1a7c6821e87da88161e7545be'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030000107c0000009200000000000000000000000072659380a4e247fd14a0694f4144d099831e499e000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b60000000000000000000000000458bc3d88ba8c8bb82c9bbdc69d2d77500fdef10000000000000000000000000000000000000000000000a79dc88f7fb0de7479'
  is:
  - - '0x1c8a2768a58e9761a6b45b7f771502588557301e'
    - '0xfea1594bca6a3a73f1721bb33276ae2707d04ee1'
  - 1
  says: the module's tree includes 0xfea1594bca6a3a73f1721bb33276ae2707d04ee1 for this origin
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "skylenet:T-01a2a5c3-1cb5-7452-89e3-032accb68578, Ergo"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 6 validators and threshold 4 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "6642292f0fe9a1be5d9fda4b53d4964470fc95ac8a062c146980109ea7494d29"
- who: "skylenet:T-01a2be64-ca43-7321-ba2f-02cd1f35788a, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 9b folder 11 on #6034 (comment 8164149126), for claims 4ff845a1e17c; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match: 4-of-6 validators, ECDSA-only verify, Sonic route reaches it, owner Safe can switch."
  claims: "505d044225b6acfa05fb8fcb94bfce9c42f62d6e1a9ab97a5e840c2b520bb3b3"
---

## What happens

This Hyperlane module passes messages from Sonic only when four of its six fixed validators sign. Eight token routes rely on it alone. If three take real code, tokens sent through them are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xfea1594bca6a3a73f1721bb33276ae2707d04ee1#code) returns six validators and a threshold of four, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xfe409f4d153901ead2f8f388b5c39a1ae38a4d58dae5f6679d6b0913e4754047) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A token route that relies on it](https://etherscan.io/address/0x36273ed64ef47e59addaf9c811372a89dfd951ca#code) accepts no message from Sonic that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers four signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 146 for recipient 0x0720747cfc571579f4d182c394dea62fc16914b6. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 19 reach this module. 8 are token routes that can't pass a message once these validators are gone, counted by design, empty or not: 0x09aad9e4, 0x15e897a4, 0x263a3c11, 0x36273ed6, 0x4222d96f, 0x4fd420c9, 0x8ff345d9, 0xaa4bf06d. The owner of each can name another module in one call. 10 more rely on it alone, 8 of them provers that pay solvers back: for 9, Hyperlane's Safe 0x562dfaac can, which owns the default routing; 1 can switch by its own setting. So most can be switched only by a live owner whom users can't make act: HIGH (the census on #6011 and #6118). The module holds no ETH or token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,382,360.

- Route check: Routes naming it at the block: 0x0720747cfc571579f4d182c394dea62fc16914b6. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path. The teams behind the routes are not established here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: second reading: routes named at block 26,690,000; confirmed.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by who can switch the contracts that rely on it (the census on #6118), and moved to triage/ as a candidate, without its old reviews.
