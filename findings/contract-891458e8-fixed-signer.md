---
id: contract-891458e8-fixed-signer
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
  address: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x891458e81a164d83932b9f9487211e336fdc2f8b#code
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
  args: ['0x891458e81a164d83932b9f9487211e336fdc2f8b']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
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
  call: "0x647c621ceb36853ef6a907e397adf18568e70543"
  data: "0xde523cf3"
  is: "0x000000000000000000000000be7612b23a793f5802b6da5f863275ce5b102298"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xbe7612b23a793f5802b6da5f863275ce5b102298"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000012b6653dc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000300000000000000000000000050723e9e809398deacb4f170b09978c2681bec9b0000000000000000000000007b39b0faa261185682411155894562e4e7ce0ecf000000000000000000000000ced5c5a62ff8dadcf2885a0a42b12684df03d628"
  at: 26700000
  says: "0xbe7612b2 wants three of its three modules, 0x7b39b0fa among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x7b39b0faa261185682411155894562e4e7ce0ecf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000012b6653dc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "for a message from Tron, 0x7b39b0fa hands the check to 0x9890de74"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000012b6653dc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-4
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000012b6653dc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e864bff963aca51004bcfafedbca309a655e006f"
  at: 26700000
  says: "for a message from Tron, 0x5777ee08 hands the check to 0xe864bff9"
  for: [evidence-3, what, justification]
- id: path-step-5
  call: "0xe864bff963aca51004bcfafedbca309a655e006f"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000012b6653dc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000662770e39bd9023c4a8f6b999b38812ac52993e1000000000000000000000000891458e81a164d83932b9f9487211e336fdc2f8b"
  at: 26700000
  says: "0xe864bff9 wants one of its two modules, 0x891458e8 among them"
  for: [evidence-3, what, justification]
- id: money-holds-647c62-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x647c621ceb36853ef6a907e397adf18568e70543"]
  is: "17358401627"
  at: 26700000
  says: "the route 0x647c621c holds 17,358.4016 USDT"
  for: [what, justification, notes]
- id: money-r1-release
  call: "0x88ac0fc430130983c0ddeb4c22574056d8340ca8"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000002b6653dc000000000000000000000000123ea3dc00a2799ff04c6d0f8dcafe56fa1ca9fe00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000045f6b80b00"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  at: 26700000
  says: "delivered by the Mailbox, a made-up message from Tron takes 300,492 USDT out of that lockbox"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x647c621ceb36853ef6a907e397adf18568e70543"
  data: "0x0e72cc06000000000000000000000000891458e81a164d83932b9f9487211e336fdc2f8b"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x647c621ceb36853ef6a907e397adf18568e70543"
  data: "0x0e72cc06000000000000000000000000891458e81a164d83932b9f9487211e336fdc2f8b"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x28e00979336d4faef1eed9ac35ad3adc5e5ec5bd", "0x3c9a49f0e601c186e134aee2c75c482869dc0dc6", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  has: "00000000000000000000000028e00979336d4faef1eed9ac35ad3adc5e5ec5bd0000000000000000000000003c9a49f0e601c186e134aee2c75c482869dc0dc60000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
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
  call: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000d0d6fe6f7a9c6cd1dd6d370267f2a650cd1c08d4afee231cdef74199ae907928db5422ef096f7064adb6c7f5ca61d5a34878af300000004278d9fcd7fd81eae33827ffda46dcffe01c4202d8f120d2653cd76e93dfab62eb0259cd4e5184059730badda250c3f5b98cd671d6bbba468bd5a4a60cbbf2fa761c37901056033d52a1f76c49a3d00c9f318dfdb8debb8c3fd5cd43ebcdd85eac48245a1ca28a72632af1096edd58d8ce1097e0d1591fc0be8ac14d2b739fd8fe061c2c3dfb6abae99b502be1d7ea3846a31d38dabaac1bfb1cbe2c8777f360ccac284b9d1df89f42076ca51e35c6f5e6920728819d7bcc9262124ed73e44f836f2271b", "0x030000004f2b6653dc00000000000000000000000032fc841db3cebb8b1d3b70966ec5d17fa4b1959100000001000000000000000000000000ec03abb6de97b153cc31724cd8da9aa897d1b075000000002b6653dc55b1da73d5eb2545c79d3d07646e34198c213ea27ec060fb4e1e1a899b7846df000000000000000000000000256b70644f5d77bc8e2bb82c731ddf747ecb1471"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000d0d6fe6f7a9c6cd1dd6d370267f2a650cd1c08d4afee231cdef74199ae907928db5422ef096f7064adb6c7f5ca61d5a34878af300000004278d9fcd7fd81eae33827ffda46dcffe01c4202d8f120d2653cd76e93dfab62eb0259cd4e5184059731badda250c3f5b98cd671d6bbba468bd5a4a60cbbf2fa761c37901056033d52a1f76c49a3d00c9f318dfdb8debb8c3fd5cd43ebcdd85eac48245a1ca28a72632af1096edd58d8ce1097e0d1591fc0be8ac14d2b739fd8fe061c2c3dfb6abae99b502be1d7ea3846a31d38dabaac1bfb1cbe2c8777f360ccac284b9d1df89f42076ca51e35c6f5e6920728819d7bcc9262124ed73e44f836f2271b", "0x030000004f2b6653dc00000000000000000000000032fc841db3cebb8b1d3b70966ec5d17fa4b1959100000001000000000000000000000000ec03abb6de97b153cc31724cd8da9aa897d1b075000000002b6653dc55b1da73d5eb2545c79d3d07646e34198c213ea27ec060fb4e1e1a899b7846df000000000000000000000000256b70644f5d77bc8e2bb82c731ddf747ecb1471"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x165aa5dc1cd7a9bf881e09ea62fb2f4d2a1e9aefdb9f8cd548924627a4d6142c"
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
  code: "0x28e00979336d4faef1eed9ac35ad3adc5e5ec5bd"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x3c9a49f0e601c186e134aee2c75c482869dc0dc6"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36"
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
  claims: "a679da04148783e9abfb010b3f0af842130fc35068c0d737b0848f5d1a0520de"
- who: "skylenet:T-01a2bed1-b697-7384-8082-a2de7777a176, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 19 folder 04 on #6034 (comment 8167365860), for claims 7797ec117987; the census (CPerezz:census-01a28342) ran the node part. The reader: vt returns 4 validators/threshold 3; path reaches 0x891458e8; replay, owner-only switch and counts match."
  claims: "d1092157d9922695397a57e127613c229d7d6559d7536db78408af8994d788d6"
---

## What happens

This Hyperlane module passes messages from Tron only when three of its four fixed validators sign. Eight token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x891458e81a164d83932b9f9487211e336fdc2f8b#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x165aa5dc1cd7a9bf881e09ea62fb2f4d2a1e9aefdb9f8cd548924627a4d6142c) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x647c621ceb36853ef6a907e397adf18568e70543#code) accepts no message from Tron that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 728126428 for recipient 0xec03abb6de97b153cc31724cd8da9aa897d1b075. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 11 reach this module. 8 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 8 by a setting of the owner's. 3 more rely on it alone and are other kinds of contract, 1 of them provers that pay solvers back: 1 by a setting of the owner's, 2 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Routes at block 26,690,000: 0x647c621ceb36853ef6a907e397adf18568e70543, 0x88ac0fc430130983c0ddeb4c22574056d8340ca8, 0xec03abb6de97b153cc31724cd8da9aa897d1b075, 0xe2d6a63d4f932a47aad0b1fcbcd7baf541410d5a name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
