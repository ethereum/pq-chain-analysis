---
id: contract-205c1935-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of three fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If two of three validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x205c1935e36df95319698b923c434d1632365294"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x205c1935e36df95319698b923c434d1632365294#code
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
  args: ['0x205c1935e36df95319698b923c434d1632365294']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor-proposer
  call: '0x4b21438ffff0f0b938ad64cd44b8c6ebb78ba56e'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1', '0x67ec3bb25a5db6eb7ba74f6c0b2ba193a3983fb8']
  is: 'true'
  at: 26700000
  says: "a Safe may schedule the change in the timelock that owns the route"
  for: [justification, action, notes]
- id: actor-executor
  call: '0x4b21438ffff0f0b938ad64cd44b8c6ebb78ba56e'
  fn: hasRole(bytes32,address)(bool)
  args: ['0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63', '0x0000000000000000000000000000000000000000']
  is: 'true'
  at: 26700000
  says: "anyone may execute it after the delay"
  for: [justification, action, notes]
- id: actor-delay
  call: '0x4b21438ffff0f0b938ad64cd44b8c6ebb78ba56e'
  fn: getMinDelay()(uint256)
  is: '86400'
  at: 26700000
  says: "the timelock's delay, 24 hours"
  for: [justification, action, notes]
- id: actor-safe-threshold
  call: '0x67ec3bb25a5db6eb7ba74f6c0b2ba193a3983fb8'
  fn: getThreshold()(uint256)
  is: '2'
  at: 26700000
  says: "the proposer is a Safe that acts on 2 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-safe-owners
  call: '0x67ec3bb25a5db6eb7ba74f6c0b2ba193a3983fb8'
  fn: getOwners()(address[])
  is: ["0xdf3d7daa6b4332ce3fb10f73f5f27287ea155a9b", "0x935adc18b69e10242af27e72c077ff8f1fe9a0ce", "0xdc956b7135aa7a99f8080e54def4148f8e54bca4", "0x551b8c62f961640278506b408a751cc29a3f4471"]
  at: 26700000
  says: "the Safe has 4 owners"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x91f822fafc1db552e78f49941776acb2a78fd422"
  data: "0xde523cf3"
  reverts: true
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e3101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000091f822fafc1db552e78f49941776acb2a78fd42200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e3101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000091f822fafc1db552e78f49941776acb2a78fd42200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000605c6c9c95f7cb12e4f9a61d29ed7cb11b53b912"
  at: 26700000
  says: "for a message from Blast, 0x5777ee08 hands the check to 0x605c6c9c"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x605c6c9c95f7cb12e4f9a61d29ed7cb11b53b912"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e3101010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000091f822fafc1db552e78f49941776acb2a78fd42200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000205c1935e36df95319698b923c434d16323652940000000000000000000000006976391cd50cceb8de4e46bedb226762a86bf780"
  at: 26700000
  says: "0x605c6c9c wants one of its two modules, 0x205c1935 among them"
  for: [evidence-3, what, justification]
- id: money-holds-91f822-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x91f822fafc1db552e78f49941776acb2a78fd422"]
  is: "368531100000000000"
  at: 26700000
  says: "the route 0x91f822fa holds 0.3685 WETH"
  for: [what, justification, notes]
- id: money-r1-release
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003635c9adc5dea00000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  at: 26700000
  says: "delivered by the Mailbox, a made-up message from Blast takes 1,000 ezETH out of that lockbox"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xacc0f2455293793cec7f484254fdd0e0736040dd"
  data: "0x9623609d00000000000000000000000091f822fafc1db552e78f49941776acb2a78fd422000000000000000000000000b954d805aaf2a2c4fce83325fc4c785def4a6e9400000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4b21438ffff0f0b938ad64cd44b8c6ebb78ba56e"
  is: "0x"
  at: 26700000
  says: "the owner of the route 0x91f822fa's proxy admin can upgrade it"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xacc0f2455293793cec7f484254fdd0e0736040dd"
  data: "0x9623609d00000000000000000000000091f822fafc1db552e78f49941776acb2a78fd422000000000000000000000000b954d805aaf2a2c4fce83325fc4c785def4a6e9400000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x205c1935e36df95319698b923c434d1632365294"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x54bb0036f777202371429e062fe6aee0d59442f9", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x205c1935e36df95319698b923c434d1632365294"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x205c1935e36df95319698b923c434d1632365294"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000054bb0036f777202371429e062fe6aee0d59442f9000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x205c1935e36df95319698b923c434d1632365294"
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
  call: "0x205c1935e36df95319698b923c434d1632365294"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c9b8ea6230d6687a4b13fd3c0b8f0ec607b26465bf0ccf4582790ad10c3a980107d7f758f0dc298b8c197c8d0861f13740b916fc00010cb13ba01487ed469a4ce7e0a031fe1a214f19228c4a8a36f57ff221812e355b508d60dc07b631222c0d3809e8cd686c599223fc588fc28007da6e154a9af180842f1caf41a49e8538256205bf765b7af61203e6ace315085d5b3a2b47c40abe8e206724ff9755e6615955bd35bca997776f799de78b2c0b245658673fa71bd7c28ad21c", "0x0300010cb100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f70870000000000000000000000007dba01408c95e6da9417d10caaca9c778134dc110000000000000000000000000000000000000000000000001358459746588638"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x205c1935e36df95319698b923c434d1632365294"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000c9b8ea6230d6687a4b13fd3c0b8f0ec607b26465bf0ccf4582790ad10c3a980107d7f758f0dc298b8c197c8d0861f13740b916fc00010cb13ba01487ed469a4ce7e0a031fe1a214f19228c4a8a36f57ff221812e355b508d60dc07b631222c0d3909e8cd686c599223fc588fc28007da6e154a9af180842f1caf41a49e8538256205bf765b7af61203e6ace315085d5b3a2b47c40abe8e206724ff9755e6615955bd35bca997776f799de78b2c0b245658673fa71bd7c28ad21c", "0x0300010cb100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f70870000000000000000000000007dba01408c95e6da9417d10caaca9c778134dc110000000000000000000000000000000000000000000000001358459746588638"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x5bdd63a607dfce08175a76dabf4e8c192eeee0c567430970bf16bb17a6f267bd"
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
  code: "0x54bb0036f777202371429e062fe6aee0d59442f9"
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
  claims: "34dfcd10c60127787848d1f620e1b8fab528f2b9af30df55bd8ed700c79f5340"
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 10 folder 03 on #6034 (comment 8165540534), for claims bc7787fbefbf; the census (CPerezz:census-01a28342) ran the node part. The reader: Checks match 2/3 threshold, route path, timelock upgrade and delivered message."
  claims: "cab1f6a11cc322bbb2a13a9eb2d5581dea5976617e7d34fd027ffdf3fb9dc547"
---

## What happens

This Hyperlane module passes messages from Blast only when two of its three fixed validators sign. 17 token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x205c1935e36df95319698b923c434d1632365294#code) returns three validators and a threshold of two, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x5bdd63a607dfce08175a76dabf4e8c192eeee0c567430970bf16bb17a6f267bd) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x91f822fafc1db552e78f49941776acb2a78fd422#code) accepts no message from Blast that this module's validators have not signed; its admin can upgrade it.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers two signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 81457 for recipient 0xc59336d8edda9722b4f1ec104007191ec16f7087. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. The routes of `hypxerc20lockbox-c59336d8-multisig-ism-validators` name this module. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 24 reach this module. 17 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 17 by a setting of the owner's. 7 more rely on it alone and are other kinds of contract: 2 by a setting of the owner's, 2 by an upgrade, 3 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,298,065.
- Routes at block 26,690,000: 0xc59336d8edda9722b4f1ec104007191ec16f7087 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
