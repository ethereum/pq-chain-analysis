---
id: contract-93c14683-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of five fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of five validators take real code, users' transfers are stuck unless the route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x93c1468366e5901c0fb8fc6b52a75a5484d3c448#code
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
  args: ['0x93c1468366e5901c0fb8fc6b52a75a5484d3c448']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0xbd7d967514272c6f8f712e68814cb9a96b1c7bf9'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  data: "0xde523cf3"
  is: "0x00000000000000000000000069d39cd0b60d47460f30f0bd5200f9c46e924ce1"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0x69d39cd0b60d47460f30f0bd5200f9c46e924ce1"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000002ea653968633b1c91d35f62821fc019158b214dc000000000000000000000000ccbc73c251bccaa5fef457bdd404b0fb2a776b33"
  at: 26700000
  says: "0x69d39cd0 wants two of its two modules, 0x2ea65396 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x2ea653968633b1c91d35f62821fc019158b214dc"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000060b377233ed3ea030f4d8cc1209aae46c493c8fb"
  at: 26700000
  says: "for a message from Solana, 0x2ea65396 hands the check to 0x60b37723"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x60b377233ed3ea030f4d8cc1209aae46c493c8fb"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001536f6c4d010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000093c1468366e5901c0fb8fc6b52a75a5484d3c448000000000000000000000000f7537f8eacfb0f90e403ef526a0f4c4daeaf1762"
  at: 26700000
  says: "0x60b37723 wants one of its two modules, 0x93c14683 among them"
  for: [evidence-3, what, justification]
- id: money-holds-261a17
  call: "0xe0b7ad7f8f26e2b00c8b47b5df370f15f90fcf48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x261a172eb72d8d32837d123e8acc4d2e44117195"]
  is: "3160606435762155941249271952"
  at: 26700000
  says: "the route 0x261a172e holds 3,160,606,435.76 SOLX"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  data: "0x0e72cc0600000000000000000000000093c1468366e5901c0fb8fc6b52a75a5484d3c448"
  from: "0xbd7d967514272c6f8f712e68814cb9a96b1c7bf9"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x261a172eb72d8d32837d123e8acc4d2e44117195"
  data: "0x0e72cc0600000000000000000000000093c1468366e5901c0fb8fc6b52a75a5484d3c448"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x28464752829b3ea59a497fca0bdff575c534c3ff", "0x2b7514a2f77bd86bbf093fe6bb67d8611f51c659", "0x38c7a4ca1273ead2e867d096adbcdd0e2acb21d8", "0xcb6bcbd0de155072a7ff486d9d7286b0f71dcc2d", "0xd90ea26ff731d967c5ea660851f7d63cb04ab820"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  has: "00000000000000000000000028464752829b3ea59a497fca0bdff575c534c3ff0000000000000000000000002b7514a2f77bd86bbf093fe6bb67d8611f51c65900000000000000000000000038c7a4ca1273ead2e867d096adbcdd0e2acb21d8000000000000000000000000cb6bcbd0de155072a7ff486d9d7286b0f71dcc2d000000000000000000000000d90ea26ff731d967c5ea660851f7d63cb04ab820"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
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
  call: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5e7ba39820ea7c1b719899679ec1c428ead1b3c950b6c13f63bc1795c611850f200066af7a30b59f6880b477e302f16b1b3201bc9c937d24ddf933dcb138e62d1d02c926c37d494c99cad84124e5197be9fc69bb37fccb451c9861cdaa43e22b19c5bda471b62441757c63eec3326c9798020660f7e7adb821f78d48dd7e1141011976433e87c2f865822809aed3fef4581aac3e102df16068fc536b4fe87712cfe2df445c71bf7c93b8a1c6f939eda2376ea3abccb32c84ec854004d6fa78ce5579e487437b109512b7e9619c09e5fbdcb056544959522eafc549f6e526416e03c7f451731a51b", "0x0300066af7536f6c4dbad0506ac845d49a34d26dfae1d0a2ec5927a008acc29d58091b4fc8369ed62500000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000099e06797c9feb52391e2c14718f001be71ec15190000000000000000000000000000000000000000002bb376810847fcad110000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x93c1468366e5901c0fb8fc6b52a75a5484d3c448"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xc236500cf10c409df566b1415b99679c9285072bf856fe311b3cc1bb946279a5e7ba39820ea7c1b719899679ec1c428ead1b3c950b6c13f63bc1795c611850f200066af7a30b59f6880b477e302f16b1b3201bc9c937d24ddf933dcb138e62d1d02c926c37d494c99cad84124f5197be9fc69bb37fccb451c9861cdaa43e22b19c5bda471b62441757c63eec3326c9798020660f7e7adb821f78d48dd7e1141011976433e87c2f865822809aed3fef4581aac3e102df16068fc536b4fe87712cfe2df445c71bf7c93b8a1c6f939eda2376ea3abccb32c84ec854004d6fa78ce5579e487437b109512b7e9619c09e5fbdcb056544959522eafc549f6e526416e03c7f451731a51b", "0x0300066af7536f6c4dbad0506ac845d49a34d26dfae1d0a2ec5927a008acc29d58091b4fc8369ed62500000001000000000000000000000000261a172eb72d8d32837d123e8acc4d2e4411719500000000000000000000000099e06797c9feb52391e2c14718f001be71ec15190000000000000000000000000000000000000000002bb376810847fcad110000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x668a3300e60d369f1b51923e018e897b0cc72a331331026da00c9325f766c5dc"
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
  code: "0x28464752829b3ea59a497fca0bdff575c534c3ff"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x2b7514a2f77bd86bbf093fe6bb67d8611f51c659"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x38c7a4ca1273ead2e867d096adbcdd0e2acb21d8"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xcb6bcbd0de155072a7ff486d9d7286b0f71dcc2d"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xd90ea26ff731d967c5ea660851f7d63cb04ab820"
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
  claims: "011f08288da14ff0f2a2509b411d47788237304cc97ae42f21359f97cba02a34"
- who: "skylenet:T-01a2bed1-a3ef-76ec-9a5d-55e8a5555859, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 18 folder 09 on #6034 (comment 8167293496), for claims 4494df096e5a; the census (CPerezz:census-01a28342) ran the node part. The reader: vt 5/threshold 3, path checks, route switch by plain key 0xbd7d\u2026 and Hyperlane Safe 6/10, money check match."
  claims: "c0fa6e7ff3a3a6b60e0a71feccd7dc3ff3166602a9d910581a33c1b1d89fbc30"
---

## What happens

This Hyperlane module passes messages from Solana only when three of its five fixed validators sign. One token route relies on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x93c1468366e5901c0fb8fc6b52a75a5484d3c448#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x668a3300e60d369f1b51923e018e897b0cc72a331331026da00c9325f766c5dc) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x261a172eb72d8d32837d123e8acc4d2e44117195#code) accepts no message from Solana that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1399811149 for recipient 0x261a172eb72d8d32837d123e8acc4d2e44117195. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 4 reach this module. 1 is a token route that can't pass a message once these validators are gone, counted by design, empty or not. It can get another module: 1 by a setting of the owner's. 3 more rely on it alone and are other kinds of contract: 3 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,693,082.
- Routes at block 26,690,000: 0x261a172eb72d8d32837d123e8acc4d2e44117195 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
