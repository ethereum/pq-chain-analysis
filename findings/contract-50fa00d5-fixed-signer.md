---
id: contract-50fa00d5-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if two of two fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If both validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x50fa00d5b639ad82947f7c9eb567e638f1653180"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x50fa00d5b639ad82947f7c9eb567e638f1653180#code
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
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x50fa00d5b639ad82947f7c9eb567e638f1653180']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: path-route-ism
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0xde523cf3"
  is: "0x0000000000000000000000003883cfdba5458475440da5968a564e4bdea86f78"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x3883cfdba5458475440da5968a564e4bdea86f78"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000868b010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004e00ed1498093c53dfb41f8343c5954e3b20a2ff00000000000000000000000099fe35ffb3548a676168d47c1ec0dbe450959eab"
  at: 26700000
  says: "0x3883cfdb wants two of its two modules, 0x99fe35ff among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x99fe35ffb3548a676168d47c1ec0dbe450959eab"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000868b010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000f198aa67648670da7af46af6540b99d3180d8ede"
  at: 26700000
  says: "for a message from Mode, 0x99fe35ff hands the check to 0xf198aa67"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xf198aa67648670da7af46af6540b99d3180d8ede"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000868b010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000050fa00d5b639ad82947f7c9eb567e638f165318000000000000000000000000078329f77209873c2236096cf99552029c4a1ad2d"
  at: 26700000
  says: "0xf198aa67 wants one of its two modules, 0x50fa00d5 among them"
  for: [evidence-3, what, justification]
- id: money-r1-release
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000868b000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003635c9adc5dea00000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  at: 26700000
  says: "delivered by the Mailbox, a made-up message from Mode takes 1,000 ezETH out of that lockbox"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x0e72cc0600000000000000000000000050fa00d5b639ad82947f7c9eb567e638f1653180"
  from: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x0e72cc0600000000000000000000000050fa00d5b639ad82947f7c9eb567e638f1653180"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x50fa00d5b639ad82947f7c9eb567e638f1653180"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x485a4f0009d9afbbf44521016f9b8cdd718e36ea", "0x7e29608c6e5792bbf9128599ca309be0728af7b4"], 1]
  says: "the module names 2 validators and a threshold of 1"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x50fa00d5b639ad82947f7c9eb567e638f1653180"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x50fa00d5b639ad82947f7c9eb567e638f1653180"
  has: "000000000000000000000000485a4f0009d9afbbf44521016f9b8cdd718e36ea0000000000000000000000007e29608c6e5792bbf9128599ca309be0728af7b4"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x50fa00d5b639ad82947f7c9eb567e638f1653180"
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
  call: "0x50fa00d5b639ad82947f7c9eb567e638f1653180"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000e2ee936bea8e42671c400ac96de198e06f2ba2a6f9c3b5b309db7aca8c55ccc97a37f2550adb33ebc6ad69e460f37f8c770bf216000129095d4e8c0ea616c7952c25b4955d549c8b7d5a8157a5f8394201af3625e55b41eb4f0e91fc226a4b921b649043bd45deab971b2a58cc1954b2099783bc5a31be6f1b", "0x03000129090000868b000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000f33030adb6503d58a3f946b1553c298504aed495000000000000000000000000000000000000000000000000022e217824e85b71"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x50fa00d5b639ad82947f7c9eb567e638f1653180"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000e2ee936bea8e42671c400ac96de198e06f2ba2a6f9c3b5b309db7aca8c55ccc97a37f2550adb33ebc6ad69e460f37f8c770bf216000129095d4e8c0ea616c7952c25b4955d549c8b7d5a8157a5f8394201af3625e55b41eb4f0e91fc226a4b921a649043bd45deab971b2a58cc1954b2099783bc5a31be6f1b", "0x03000129090000868b000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000f33030adb6503d58a3f946b1553c298504aed495000000000000000000000000000000000000000000000000022e217824e85b71"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x8d1959e328bdda79abf5bd0bf94ff235973893340b53920bfa5a25f7779f9d1b"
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
  code: "0x485a4f0009d9afbbf44521016f9b8cdd718e36ea"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x7e29608c6e5792bbf9128599ca309be0728af7b4"
  is: "empty"
  says: "validator 2 has no code at the block"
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
  claims: "c563e6020a211542aa0fb81ed7d8dae1bd7353e373f16c7718a29293ba37f3aa"
- who: "skylenet:T-01a2bed1-b697-7384-8082-a2de7777a176, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 19 folder 08 on #6034 (comment 8167365860), for claims fcdf2bd1235a; the census (CPerezz:census-01a28342) ran the node part. The reader: vt returns 2 validators/threshold 1; path reaches 0x50fa00d5; replay, owner-only switch and counts match."
  claims: "33450b906d3ef631da4a7a25a5aad71007013fb4ffb1429b92bf1466d9ce181f"
---

## What happens

This Hyperlane module passes messages from Mode only when one of its two fixed validators signs. Two token routes rely on it alone. If both take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x50fa00d5b639ad82947f7c9eb567e638f1653180#code) returns two validators and a threshold of one, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x8d1959e328bdda79abf5bd0bf94ff235973893340b53920bfa5a25f7779f9d1b) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xc59336d8edda9722b4f1ec104007191ec16f7087#code) accepts no message from Mode that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers one signature with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 34443 for recipient 0xc59336d8edda9722b4f1ec104007191ec16f7087. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 2 reach this module. 2 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 2 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module.

### Checks

- Holds at the block: no ETH; no token was ever sent to it.
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Routescan for 0x50fa00d5b639ad82947f7c9eb567e638f1653180: not verified
- Ruled out: ERC-1271: only ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,691,796.
- Routes at block 26,690,000: 0xc59336d8edda9722b4f1ec104007191ec16f7087 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
- 2026-12-28: #6034: a check reads what it holds.
