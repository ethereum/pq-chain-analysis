---
id: contract-20962487-fixed-signer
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
  address: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x20962487898611373d7bc7382d5f44a8c8f98566#code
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
  args: ['0x20962487898611373d7bc7382d5f44a8c8f98566']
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004e00ed1498093c53dfb41f8343c5954e3b20a2ff00000000000000000000000099fe35ffb3548a676168d47c1ec0dbe450959eab"
  at: 26700000
  says: "0x3883cfdb wants two of its two modules, 0x4e00ed14 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x4e00ed1498093c53dfb41f8343c5954e3b20a2ff"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "for a message from Linea, 0x4e00ed14 hands the check to 0x9890de74"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-4
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000007b1dd32f04fa09bd4913d77fb2ca124c159f461"
  at: 26700000
  says: "for a message from Linea, 0x5777ee08 hands the check to 0x07b1dd32"
  for: [evidence-3, what, justification]
- id: path-step-5
  call: "0x07b1dd32f04fa09bd4913d77fb2ca124c159f461"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000e708010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000020962487898611373d7bc7382d5f44a8c8f9856600000000000000000000000090a9554e10fdc9569f1cbb4cda6b4f87cc814fa4"
  at: 26700000
  says: "0x07b1dd32 wants one of its two modules, 0x20962487 among them"
  for: [evidence-3, what, justification]
- id: money-holds-91f822-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x91f822fafc1db552e78f49941776acb2a78fd422"]
  is: "368531100000000000"
  at: 26700000
  says: "the route 0x91f822fa holds 0.3685 WETH"
  for: [what, justification, notes]
- id: money-holds-dbd060-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xdbd0609c918154c1fabda5ee74d8e0aef95eea9c"]
  is: "239677989813686670"
  at: 26700000
  says: "the route 0xdbd0609c holds 0.2397 ETH"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x0e72cc0600000000000000000000000020962487898611373d7bc7382d5f44a8c8f98566"
  from: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x0e72cc0600000000000000000000000020962487898611373d7bc7382d5f44a8c8f98566"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0c760f4bcb508db9144b0579e26f5ff8d94daf4d", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x6fbceb2680c8181acf3d1b5f0189e3beaa985338", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  has: "0000000000000000000000000c760f4bcb508db9144b0579e26f5ff8d94daf4d0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000006fbceb2680c8181acf3d1b5f0189e3beaa985338000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x20962487898611373d7bc7382d5f44a8c8f98566"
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
  call: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c077a0cc408173349b1c9870c667b40fe3c01dd748e3402297adc1d24a543d22303ba9fb59ea1a8639a838d29ac9b097c181d2cc0004e0ae08764feb1305c76dccf6190887f422297ee4884d9a36080e02a913bc4a3a982666ce2d83cd1339ca167265142d292f906b2e34baee960a77e7b8778362f3dcb31ba7137b9c9b1f97db3a9839d0021538d0a5ae588d460c955e3daf02090dee1a7f44b619b8ec9a2e87b98c0bf1ff5b97e2c8411114ddb8de672ec6c9183d6491d51b3661ded34d580fabcf24d1d93a6f622f435fdbcc8bdcbb8c1da207b58956353c180077668a66066043a976d0462336e18d8d167edc4bc4b5f29312eaef03ca191b0b89300bbd6d1d3600a06d139a11bf51a2e46fabdeadb6c678e36f2aaff0477e37e226052f4fa3fb7535a3e3453514d39a8eb711c4c6fb18ecc2fd166c0fa2f21c", "0x030004e0ae0000e708000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000e37ef305844d71d67b75b2c364b70a802fec9e5d000000000000000000000000000000000000000000000000797197f47d2752bc"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x20962487898611373d7bc7382d5f44a8c8f98566"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c077a0cc408173349b1c9870c667b40fe3c01dd748e3402297adc1d24a543d22303ba9fb59ea1a8639a838d29ac9b097c181d2cc0004e0ae08764feb1305c76dccf6190887f422297ee4884d9a36080e02a913bc4a3a982666ce2d83cd1339ca177265142d292f906b2e34baee960a77e7b8778362f3dcb31ba7137b9c9b1f97db3a9839d0021538d0a5ae588d460c955e3daf02090dee1a7f44b619b8ec9a2e87b98c0bf1ff5b97e2c8411114ddb8de672ec6c9183d6491d51b3661ded34d580fabcf24d1d93a6f622f435fdbcc8bdcbb8c1da207b58956353c180077668a66066043a976d0462336e18d8d167edc4bc4b5f29312eaef03ca191b0b89300bbd6d1d3600a06d139a11bf51a2e46fabdeadb6c678e36f2aaff0477e37e226052f4fa3fb7535a3e3453514d39a8eb711c4c6fb18ecc2fd166c0fa2f21c", "0x030004e0ae0000e708000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000e37ef305844d71d67b75b2c364b70a802fec9e5d000000000000000000000000000000000000000000000000797197f47d2752bc"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xca6b3afd795f6c47f534b599261c748549af912693931aad823d1645a52ea640"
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
  code: "0x0c760f4bcb508db9144b0579e26f5ff8d94daf4d"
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
  code: "0x6fbceb2680c8181acf3d1b5f0189e3beaa985338"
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
  claims: "d9568055bb53aab72a6b79f7145bf3ac1e7419b2d59485b907828ae8e545624c"
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 10 folder 04 on #6034 (comment 8165540534), for claims 14d382550e7b; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match 4/6 threshold, 27 routes, owner switch and delivered message."
  claims: "4a7e4394297f18b3c7b39c4a0d864f7d19c94fa3286a8f814445a24cb08a0ff2"
---

## What happens

This Hyperlane module passes messages from Linea only when four of its six fixed validators sign. 27 token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x20962487898611373d7bc7382d5f44a8c8f98566#code) returns six validators and a threshold of four, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xca6b3afd795f6c47f534b599261c748549af912693931aad823d1645a52ea640) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xc59336d8edda9722b4f1ec104007191ec16f7087#code) accepts no message from Linea that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers four signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 59144 for recipient 0xc59336d8edda9722b4f1ec104007191ec16f7087. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 36 reach this module. 27 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 27 by a setting of the owner's. 6 more rely on it alone and are other kinds of contract: 2 by a setting of the owner's, 1 by an upgrade, 3 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 3 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Routes at block 26,690,000: 0xfcc1d596ad6cab0b5394eaa447d8626813180f32, 0xc59336d8edda9722b4f1ec104007191ec16f7087, 0x91f822fafc1db552e78f49941776acb2a78fd422 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
