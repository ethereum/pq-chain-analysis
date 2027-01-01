---
id: contract-7f348403-fixed-signer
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
  address: "0x7f3484031676dee95956db3f215475971b2417a2"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7f3484031676dee95956db3f215475971b2417a2#code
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
  args: ['0x7f3484031676dee95956db3f215475971b2417a2']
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
  call: "0xc32848c38dd5a5098cd53d33e425c1013a4e06a8"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a09c22474a13b5299050b92d489fbc930954678c"
  at: 26700000
  says: "the contract names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xa09c22474a13b5299050b92d489fbc930954678c"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000082010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f26ac5ddb952780bba074cd631daba765f4dfa300000000000000000000000030eb43ab6d2f47cf580bb5434dc72858adc85cd3"
  at: 26700000
  says: "0xa09c2247 wants two of its two modules, 0x0f26ac5d among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x0f26ac5ddb952780bba074cd631daba765f4dfa3"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000082010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "for a message from Unichain, 0x0f26ac5d hands the check to 0x9890de74"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000082010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-4
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000082010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000001ca2acb8ebaf41e480c2d4e95dabd96f8b580fd2"
  at: 26700000
  says: "for a message from Unichain, 0x5777ee08 hands the check to 0x1ca2acb8"
  for: [evidence-3, what, justification]
- id: path-step-5
  call: "0x1ca2acb8ebaf41e480c2d4e95dabd96f8b580fd2"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000082010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c32848c38dd5a5098cd53d33e425c1013a4e06a800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000006e4fa5121860c6b38a252e299a58e1f054df1f320000000000000000000000007f3484031676dee95956db3f215475971b2417a2"
  at: 26700000
  says: "0x1ca2acb8 wants one of its two modules, 0x7f348403 among them"
  for: [evidence-3, what, justification]
- id: money-lockbox
  call: "0x3b50805453023a91a8bf641e279401a0b23fa6f9"
  fn: "balanceOf(address)(uint256)"
  args: ["0xd8b543feac4eecef5a46a926e10d6f4a72de6fe0"]
  is: "7648642075673971560629039"
  at: 26700000
  says: "the lockbox this contract pays from holds 7.6 million REZ"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xc32848c38dd5a5098cd53d33e425c1013a4e06a8"
  data: "0x0e72cc060000000000000000000000007f3484031676dee95956db3f215475971b2417a2"
  from: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xc32848c38dd5a5098cd53d33e425c1013a4e06a8"
  data: "0x0e72cc060000000000000000000000007f3484031676dee95956db3f215475971b2417a2"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x7f3484031676dee95956db3f215475971b2417a2"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xbcbed4d11e946844162cd92c6d09d1cf146b4006"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x7f3484031676dee95956db3f215475971b2417a2"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x7f3484031676dee95956db3f215475971b2417a2"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000bcbed4d11e946844162cd92c6d09d1cf146b4006"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x7f3484031676dee95956db3f215475971b2417a2"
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
  call: "0x7f3484031676dee95956db3f215475971b2417a2"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000009eaac366bfd70430cfee6e70265fefff1cfc9e47dd0496be8c7f555bbd9d3c59b5dcb361b261c78e2994dea59cdb87be855a84130001dcb8b55176901b523de1c196f81b5aa492a172f42b3708ff26c0678fe87640222a603fbc836aa3ef45e5d009c4b87459238f3bde806fed8f1937bf7c0d846939e6641c5aa2be9af3a162223641688f521fab136e3a406b76d305ca65ae586a74e41daa24eae9bdefdab1152fd57ebc5d49540524b3cd70c392dfba43bb15359aeacb701cbf7c6cec2c44bfb23208cc8ab992f13872cc1202a8c7528fd0de3586dfc737d0695f96486a1a1dc7c57f3e7e99ed9e6f80c4c742fa1538356db2fe742466d0361c", "0x030001dcbd00000082000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000000823a6f89fa6c625b69b77130b506571c1d4dffde61d54f3a30ba899b6bf62434c40000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x7f3484031676dee95956db3f215475971b2417a2"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x0000000000000000000000009eaac366bfd70430cfee6e70265fefff1cfc9e47dd0496be8c7f555bbd9d3c59b5dcb361b261c78e2994dea59cdb87be855a84130001dcb8b55176901b523de1c196f81b5aa492a172f42b3708ff26c0678fe87640222a603fbc836aa3ef45e5d109c4b87459238f3bde806fed8f1937bf7c0d846939e6641c5aa2be9af3a162223641688f521fab136e3a406b76d305ca65ae586a74e41daa24eae9bdefdab1152fd57ebc5d49540524b3cd70c392dfba43bb15359aeacb701cbf7c6cec2c44bfb23208cc8ab992f13872cc1202a8c7528fd0de3586dfc737d0695f96486a1a1dc7c57f3e7e99ed9e6f80c4c742fa1538356db2fe742466d0361c", "0x030001dcbd00000082000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000001000000000000000000000000ec08fb4647f3f50d1162a578d481266687c60fc500000000000000823a6f89fa6c625b69b77130b506571c1d4dffde61d54f3a30ba899b6bf62434c40000000000000000000000001da38a31f369343bdd33ccc48e89d165e8ab3450"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x073f4f23c10c56b8a2d4975c1e2a4fb0fcfc0508416e7e070aa349bb2354f0a5"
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
  code: "0x0d4c1394a255568ec0ecd11795b28d1bda183ca4"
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
  code: "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xbcbed4d11e946844162cd92c6d09d1cf146b4006"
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
  claims: "11c060c03c04d148518080a115c08ea14dc0c4506cc6de44c7c12c347d2a3dd1"
- who: "skylenet:T-01a2bed1-a3ef-76ec-9a5d-55e8a5555859, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 18 folder 14 on #6034 (comment 8167293496), for claims 1ce765c0c22a; the census (CPerezz:census-01a28342) ran the node part. The reader: vt 4/threshold 3, path checks, route switch by Safe 3/5 and Hyperlane Safe 6/10, money checks match."
  claims: "d36cba2e0dc9a29ede8c69211c58e3948b0199c72f0f318dbf2d1523c4dd14cc"
---

## What happens

This Hyperlane module passes messages from Unichain only when three of its four fixed validators sign. 28 token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x7f3484031676dee95956db3f215475971b2417a2#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x073f4f23c10c56b8a2d4975c1e2a4fb0fcfc0508416e7e070aa349bb2354f0a5) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xc32848c38dd5a5098cd53d33e425c1013a4e06a8#code) accepts no message from Unichain that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 130 for recipient 0xec08fb4647f3f50d1162a578d481266687c60fc5. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 54 reach this module. 28 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 28 by a setting of the owner's. 24 more rely on it alone and are other kinds of contract, 15 of them provers that pay solvers back: 5 by a setting of the owner's, 1 by an upgrade, 18 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 2 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Routes at block 26,690,000: 0xec08fb4647f3f50d1162a578d481266687c60fc5, 0xec03abb6de97b153cc31724cd8da9aa897d1b075 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
