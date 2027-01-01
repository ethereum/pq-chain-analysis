---
id: contract-dc7486f6-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: candidate
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdc7486f672a19660616add5d4b753c46a3b5d01b#code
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
  args: ['0xdc7486f672a19660616add5d4b753c46a3b5d01b']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/da6e97948774f9eb803c6e96d821e4390f562a7a/holdings/README.md'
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
  says: "0x68150c91 wants one of its two modules, 0xdc7486f6 among them"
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
  data: "0x0e72cc06000000000000000000000000dc7486f672a19660616add5d4b753c46a3b5d01b"
  from: "0x995a921d333029512aa166885856c8af760e9381"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x67899664446ccfadf75e0d3f5668be262acd1069"
  data: "0x0e72cc06000000000000000000000000dc7486f672a19660616add5d4b753c46a3b5d01b"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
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
  bytecode: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000057ddf0cd46f31ead8084069ce481507f4305c716000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000de6c50c3e49852dd9fe0388166ebc1ba39ad8505"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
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
  call: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000748040afb89b8fdbb992799808215419d36a0930295085870c6aa2ecfc2802c17bd27b33f3008d153d749a04408c91b9313aca820026d4e0c59dfdfe592853d13d8a95f2cf76b73074013947f2f9f19886400654ea375e012dad767d12bbeb58ff72882175ca08270ec1adefafd1d7006efa94a9c9a1aa0b1b354e2d4bc301c75a3bcfd8aa36ff023b179883e7cc354b53937c1d800fe4334937a35b0df10b45c17e2c9e2cc7ae128b149851a1f6e35f19efc5034ecc9cfcfe1bcfe061299c126b84346206431d49f564a86a9dc28d13820d76682648bc9bcd8a1d596fc0411b0d894eb14f3e1624298dd20b3d21f0abd0261dfe5d02b9200ce41b", "0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0xdc7486f672a19660616add5d4b753c46a3b5d01b"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000748040afb89b8fdbb992799808215419d36a0930295085870c6aa2ecfc2802c17bd27b33f3008d153d749a04408c91b9313aca820026d4e0c59dfdfe592853d13d8a95f2cf76b73074013947f2f9f19886400654ea375e012dad767d12bbeb58fe72882175ca08270ec1adefafd1d7006efa94a9c9a1aa0b1b354e2d4bc301c75a3bcfd8aa36ff023b179883e7cc354b53937c1d800fe4334937a35b0df10b45c17e2c9e2cc7ae128b149851a1f6e35f19efc5034ecc9cfcfe1bcfe061299c126b84346206431d49f564a86a9dc28d13820d76682648bc9bcd8a1d596fc0411b0d894eb14f3e1624298dd20b3d21f0abd0261dfe5d02b9200ce41b", "0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x2dbe0bb252da33f7783ab342b7989a685033bc14802e51d00f6e33462761860f"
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
- id: route-scan
  ref: https://github.com/skylenet/pq-chain-analysis/blob/8ce174bbdb7ee78ae7527d79de1295b720f4abfa/routes-4983.json
  says: the recipients of this module's verified messages in blocks 26,046,000-26,696,000 and which of their ISM trees name
    it at block 26,690,000
  for:
  - notes
- id: route-ism
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: interchainSecurityModule()(address)
  is: '0x3883cfdba5458475440da5968a564e4bdea86f78'
  says: the route names its own security module
  for:
  - notes
- id: route-step-1
  call: '0x3883cfdba5458475440da5968a564e4bdea86f78'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5'
  is:
  - - '0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff'
    - '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  - 2
  says: the module's tree includes 0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff for this origin
  for:
  - notes
- id: route-step-2
  call: '0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff'
  fn: route(bytes)(address)
  args:
  - '0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5'
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the routing module sends this origin to 0x9890de74337228ffbef0a4d512ea1e77d8e97d61
  for:
  - notes
- id: route-step-3
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5'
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
  - '0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5'
  is: '0x68150c9184c14e82a9172e40b00552697a33b2f5'
  says: the routing module sends this origin to 0x68150c9184c14e82a9172e40b00552697a33b2f5
  for:
  - notes
- id: route-step-5
  call: '0x68150c9184c14e82a9172e40b00552697a33b2f5'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x030026d5110000a4b1000000000000000000000000b26bbfc6d1f469c821ea25099017862e7368f4e800000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000ca0a2515effdb383a572eea1edbb52b2d11a862c000000000000000000000000000000000000000000000000096a081b4ef56ca5'
  is:
  - - '0x56842e28fd9cdd67f89259399e302dbd011ab2bb'
    - '0xdc7486f672a19660616add5d4b753c46a3b5d01b'
  - 1
  says: the module's tree includes 0xdc7486f672a19660616add5d4b753c46a3b5d01b for this origin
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
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 5 validators and threshold 3 are fixed in the module's code, a delivered message passes and a one-digit change is refused, and the route checks name it at the block."
  claims: "d28e7eb63f6f0d6fc54d44a53a8437267af13671762014b4b69c1efe8c70e557"
---

## What happens

This Hyperlane module passes messages from Arbitrum only when three of its five fixed validators sign. 99 token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0xdc7486f672a19660616add5d4b753c46a3b5d01b#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x2dbe0bb252da33f7783ab342b7989a685033bc14802e51d00f6e33462761860f) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x67899664446ccfadf75e0d3f5668be262acd1069#code) accepts no message from Arbitrum that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 42161 for recipient 0xc59336d8edda9722b4f1ec104007191ec16f7087. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). The search is described there. 190 reach this module. 99 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 99 by a setting of the owner's. 76 more rely on it alone and are other kinds of contract, 26 of them provers that pay solvers back: 29 by a setting of the owner's, 47 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing. 15 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module.

### Checks


- Route check: Routes naming it at the block: hyperc20collateral-69120888-multisig-ism-validators; hypxerc20lockbox-88ac0fc4-multisig-ism-validators; hypertoken-93a2db22-signed-shortcut-lost; hypxerc20lockbox-c59336d8-multisig-ism-validators; hyperc20collateral-e1de9910-multisig-ism-validators; and 18 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: a line on the routes' teams dropped (#6034).
