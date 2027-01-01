---
id: contract-95d6f544-fixed-signer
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
  address: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x95d6f544c89d4ee713a0397a7f46570d96c8fa11#code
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
  args: ['0x95d6f544c89d4ee713a0397a7f46570d96c8fa11']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-threshold
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26700000
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: getOwners()(address[])
  is: ["0x0241e41c3a6e1c7e322b976db22a3eb2adef4bcc", "0xec8f3975cf04eba38bcf51f3297667abc992c40e", "0x7111434ab5018d4db90e8b1e214d44ad537e5870", "0xa724796812276dddf1dc65df91e11c1933a72371", "0xfaff23c643c89f6c8f2abe3d08e207591af93d1c"]
  at: 26700000
  says: "the Safe has 5 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0xde523cf3"
  is: "0x0000000000000000000000003883cfdba5458475440da5968a564e4bdea86f78"
  at: 26700000
  says: "the contract names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x3883cfdba5458475440da5968a564e4bdea86f78"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000001e0010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004e00ed1498093c53dfb41f8343c5954e3b20a2ff00000000000000000000000099fe35ffb3548a676168d47c1ec0dbe450959eab"
  at: 26700000
  says: "0x3883cfdb wants two of its two modules, 0x4e00ed14 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000001e0010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "for a message from World Chain, 0x4e00ed14 hands the check to 0x9890de74"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000001e0010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-4
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000001e0010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d61aa10bc5070962e679fc10bfd9b4b315f9cb0e"
  at: 26700000
  says: "for a message from World Chain, 0x5777ee08 hands the check to 0xd61aa10b"
  for: [evidence-3, what, justification]
- id: path-step-5
  call: "0xd61aa10bc5070962e679fc10bfd9b4b315f9cb0e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000001e0010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000095d6f544c89d4ee713a0397a7f46570d96c8fa11000000000000000000000000afdc0567489621eb5a8efb665e7fd5260e0fbd17"
  at: 26700000
  says: "0xd61aa10b wants one of its two modules, 0x95d6f544 among them"
  for: [evidence-3, what, justification]
- id: money-holds-dbd060-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xdbd0609c918154c1fabda5ee74d8e0aef95eea9c"]
  is: "239677989813686670"
  at: 26700000
  says: "the route 0xdbd0609c holds 0.2397 ETH"
  for: [what, justification, notes]
- id: money-holds-04c26a-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x04c26a1efb87d5ac9ee6179754b4cddc61fc11d5"]
  is: "9006271"
  at: 26700000
  says: "the route 0x04c26a1e holds 9.0063 USDC"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x0e72cc0600000000000000000000000095d6f544c89d4ee713a0397a7f46570d96c8fa11"
  from: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x0e72cc0600000000000000000000000095d6f544c89d4ee713a0397a7f46570d96c8fa11"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x698810f8ae471f7e34860b465aeeb03df407be47", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc1545f9fe903736b2e438b733740bd3516486da5", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  has: "0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000698810f8ae471f7e34860b465aeeb03df407be47000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c1545f9fe903736b2e438b733740bd3516486da5000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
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
  call: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000000054d19613f20dd72721a146ed408971a2cca9bd104466f91dc7ba4d2a7ceaa18d69d95b611d519b397db45bd59d513782e6296a00002bb32f3842171662219f9622ff3e3e15c100e37de6ffd3210a47a50eb543a97b4e5d243a1dd425ebef338bf266b077ff288539967808adf5ad914da140feb41e30cd1b09c79d43ff56ea7ca6b6d88a1095ec54dfbfee2c5e7555ea3d3190c064857da225f225668bb7d589d5aaa2dbbf98066c0abfeb7543870c51af558c1288e66d3c1b9888ccce4509ce618d1a989afa6447be6ef19d0a84261b4dc9f8fe7ee92e0d905dbaf0a14b4e764d17aaaf14cb83fa1123512f052f69b4aa1f43ac038fc91a7b1c", "0x0300002bb3000001e0000000000000000000000000ea0ad8fc869f5ab97a859c3af110367865699a8d000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000f21b1bd048d77c39259201881f0e8b55a82505630000000000000000000000000000000000000000000000000000000000019855"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000000054d19613f20dd72721a146ed408971a2cca9bd104466f91dc7ba4d2a7ceaa18d69d95b611d519b397db45bd59d513782e6296a00002bb32f3842171662219f9622ff3e3e15c100e37de6ffd3210a47a50eb543a97b4e5d243a1dd425ebef338af266b077ff288539967808adf5ad914da140feb41e30cd1b09c79d43ff56ea7ca6b6d88a1095ec54dfbfee2c5e7555ea3d3190c064857da225f225668bb7d589d5aaa2dbbf98066c0abfeb7543870c51af558c1288e66d3c1b9888ccce4509ce618d1a989afa6447be6ef19d0a84261b4dc9f8fe7ee92e0d905dbaf0a14b4e764d17aaaf14cb83fa1123512f052f69b4aa1f43ac038fc91a7b1c", "0x0300002bb3000001e0000000000000000000000000ea0ad8fc869f5ab97a859c3af110367865699a8d000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000f21b1bd048d77c39259201881f0e8b55a82505630000000000000000000000000000000000000000000000000000000000019855"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x81b20e578be465e00c7165aad5b6cebbba46b94637cac33d9da79cc9da8f35f2"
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
  code: "0x5450447aee7b544c462c9352bef7cad049b0c2dc"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x698810f8ae471f7e34860b465aeeb03df407be47"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xc1545f9fe903736b2e438b733740bd3516486da5"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  call: '0xc005dc82818d67af737725bd4bf75435d065d239'
  fn: defaultIsm()(address)
  is: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  says: the route sets no module of its own, so the Mailbox default applies
  for:
  - notes
- id: route-step-1
  call: '0x9890de74337228ffbef0a4d512ea1e77d8e97d61'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300002bb3000001e0000000000000000000000000ea0ad8fc869f5ab97a859c3af110367865699a8d000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000f21b1bd048d77c39259201881f0e8b55a82505630000000000000000000000000000000000000000000000000000000000019855'
  is:
  - - '0x123039db6c480f8383e2c6bc6e164233aac94f88'
    - '0x5777ee08c03e71a7381166d263bd67319a323adf'
  - 2
  says: the module's tree includes 0x5777ee08c03e71a7381166d263bd67319a323adf for this origin
  for:
  - notes
- id: route-step-2
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: route(bytes)(address)
  args:
  - '0x0300002bb3000001e0000000000000000000000000ea0ad8fc869f5ab97a859c3af110367865699a8d000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000f21b1bd048d77c39259201881f0e8b55a82505630000000000000000000000000000000000000000000000000000000000019855'
  is: '0xd61aa10bc5070962e679fc10bfd9b4b315f9cb0e'
  says: the routing module sends this origin to 0xd61aa10bc5070962e679fc10bfd9b4b315f9cb0e
  for:
  - notes
- id: route-step-3
  call: '0xd61aa10bc5070962e679fc10bfd9b4b315f9cb0e'
  fn: modulesAndThreshold(bytes)(address[],uint8)
  args:
  - '0x0300002bb3000001e0000000000000000000000000ea0ad8fc869f5ab97a859c3af110367865699a8d000000010000000000000000000000009a9c33115455a929d3d821cee4a01e38241bf375000000000000000000000000f21b1bd048d77c39259201881f0e8b55a82505630000000000000000000000000000000000000000000000000000000000019855'
  is:
  - - '0x95d6f544c89d4ee713a0397a7f46570d96c8fa11'
    - '0xafdc0567489621eb5a8efb665e7fd5260e0fbd17'
  - 1
  says: the module's tree includes 0x95d6f544c89d4ee713a0397a7f46570d96c8fa11 for this origin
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
  claims: "1daf1e4da7dab7ad03bbfade4212f64b94c4dadd29e25e1ed53becd499840594"
- who: "skylenet:T-01a2bf21-c5ae-76ea-aa91-eafe6e56c8b3, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Three of five validators are fixed in code; verify recovers three ECDSA signatures on an open Mailbox path, so three taking code locks transfers; unfixed third-party; the PQ-5 card is key forgery."
  claims: "680f5a210ab0303dac8db0a06d79c504f09cbafab95df4393b76b63cedb63219"
---

## What happens

This Hyperlane module passes messages from World Chain only when three of its five fixed validators sign. 16 token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x95d6f544c89d4ee713a0397a7f46570d96c8fa11#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x81b20e578be465e00c7165aad5b6cebbba46b94637cac33d9da79cc9da8f35f2) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xc59336d8edda9722b4f1ec104007191ec16f7087#code) accepts no message from World Chain that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 480 for recipient 0x9a9c33115455a929d3d821cee4a01e38241bf375. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 24 reach this module. 16 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 16 by a setting of the owner's. 7 more rely on it alone and are other kinds of contract, 5 of them provers that pay solvers back: 2 by a setting of the owner's, 5 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 1 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks


- Route check: Routes naming it at the block: hypxerc20lockbox-9a9c3311-multisig-ism-validators; hyperc20collateral-e1de9910-multisig-ism-validators; 0xec03abb6de97b153cc31724cd8da9aa897d1b075; and 1 more in the referenced record. The list comes from the messages the module verified in blocks 26,046,000-26,696,000 and the recipients' ISM trees at the block (the referenced record); the checks above read one path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: a line on the routes' teams dropped (#6034).
