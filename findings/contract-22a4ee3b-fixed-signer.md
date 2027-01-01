---
id: contract-22a4ee3b-fixed-signer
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
  address: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497#code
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
  args: ['0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497']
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
  says: "the contract names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xbe7612b23a793f5802b6da5f863275ce5b102298"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000153f990bd010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000300000000000000000000000050723e9e809398deacb4f170b09978c2681bec9b0000000000000000000000007b39b0faa261185682411155894562e4e7ce0ecf000000000000000000000000ced5c5a62ff8dadcf2885a0a42b12684df03d628"
  at: 26700000
  says: "0xbe7612b2 wants three of its three modules, 0x7b39b0fa among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x7b39b0faa261185682411155894562e4e7ce0ecf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000153f990bd010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  at: 26700000
  says: "for a message from Eclipse, 0x7b39b0fa hands the check to 0x9890de74"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000153f990bd010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-4
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000153f990bd010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000003bb2f54d35c001e14e72d855c7cae1e01a437d0c"
  at: 26700000
  says: "for a message from Eclipse, 0x5777ee08 hands the check to 0x3bb2f54d"
  for: [evidence-3, what, justification]
- id: path-step-5
  call: "0x3bb2f54d35c001e14e72d855c7cae1e01a437d0c"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000153f990bd010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001def2b7ed8fbdedfcc041ef88d4646e9f51acc8d00000000000000000000000022a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  at: 26700000
  says: "0x3bb2f54d wants one of its two modules, 0x22a4ee3b among them"
  for: [evidence-3, what, justification]
- id: money-holds-647c62-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x647c621ceb36853ef6a907e397adf18568e70543"]
  is: "17358401627"
  at: 26700000
  says: "the route 0x647c621c holds 17,358.4016 USDT"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x647c621ceb36853ef6a907e397adf18568e70543"
  data: "0x0e72cc0600000000000000000000000022a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x647c621ceb36853ef6a907e397adf18568e70543"
  data: "0x0e72cc0600000000000000000000000022a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x3571223e745dc0fcbdefa164c9b826b90c0d2dac", "0x4d4629f5bfeabe66edc7a78da26ef5273c266f97", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  has: "0000000000000000000000003571223e745dc0fcbdefa164c9b826b90c0d2dac0000000000000000000000004d4629f5bfeabe66edc7a78da26ef5273c266f970000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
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
  call: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xcbe37cc23094cb46b8fe04baf652dac1ee7693067b7ad3d8e212a19aef5712e3f2e80827e8bae99c4238b9b455ac29aa6a0845d0533266dea10760756a41e99c0004ff4ca904a2818839c1d64ed59c2d670ba2038ae2270d24bbcb0d86daca06d23ebece70a93e3bb63ba9c72179c532af8f27c921b1fe36255e09072dae1c659e023bb61bd3e26838df1a28625d455000b71b517f561f2cb87ff82b54458c1505fbe246ef643508c7d334342fda4944c40a90fdec70d20c329434c24d1f526db93e4869ec1cbe6f6a2fb723bcc99cc3b58c0dc606e503cb155a255aac3f552efc0bc443bfae7b5582504bc6294865b3b9cc41898b879770ed6ee1651f3cb60ad875d8c789e11c", "0x030004ff4c53f990bd4e38e43e87ba8942a6c5cfa81445cde1a08400a8d6cb5850f40135aed1ba1c1100000001000000000000000000000000c2495f3183f043627caecd56daaa726e3b2d9c0900000000000000000000000018c449e8be17bd57e4d20dbc936ca1cd2554e56d000000000000000000000000000000000000000000000000005344e435090400"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0xcbe37cc23094cb46b8fe04baf652dac1ee7693067b7ad3d8e212a19aef5712e3f2e80827e8bae99c4238b9b455ac29aa6a0845d0533266dea10760756a41e99c0004ff4ca904a2818839c1d64ed59c2d670ba2038ae2270d24bbcb0d86daca06d23ebece70a93e3bb63ba9c72079c532af8f27c921b1fe36255e09072dae1c659e023bb61bd3e26838df1a28625d455000b71b517f561f2cb87ff82b54458c1505fbe246ef643508c7d334342fda4944c40a90fdec70d20c329434c24d1f526db93e4869ec1cbe6f6a2fb723bcc99cc3b58c0dc606e503cb155a255aac3f552efc0bc443bfae7b5582504bc6294865b3b9cc41898b879770ed6ee1651f3cb60ad875d8c789e11c", "0x030004ff4c53f990bd4e38e43e87ba8942a6c5cfa81445cde1a08400a8d6cb5850f40135aed1ba1c1100000001000000000000000000000000c2495f3183f043627caecd56daaa726e3b2d9c0900000000000000000000000018c449e8be17bd57e4d20dbc936ca1cd2554e56d000000000000000000000000000000000000000000000000005344e435090400"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0x4158f944c4ae878803ca8070bf34db8c5b247e9a2b2f34e5f6ca2cf99aaf6aab"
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
  code: "0x3571223e745dc0fcbdefa164c9b826b90c0d2dac"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0x4d4629f5bfeabe66edc7a78da26ef5273c266f97"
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
  claims: "408106baf78a4455be3aa656406e6e879eded73b1ce8f72de450de2aa8148574"
- who: "skylenet:T-01a2bed1-b697-7384-8082-a2de7777a176, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 19 folder 15 on #6034 (comment 8167365860), for claims eeb781900141; the census (CPerezz:census-01a28342) ran the node part. The reader: vt returns 4 validators/threshold 3; path reaches 0x22a4ee3b; replay, owner switch and counts match."
  claims: "5fb861d03444f068f1ed9ed48eff9d283646edf8d94c20cef2523dc8f53d0651"
---

## What happens

This Hyperlane module passes messages from Eclipse only when three of its four fixed validators sign. 11 token routes rely on it alone. If two take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x22a4ee3b0e7ecfc4e0fcb12a979ce365532de497#code) returns four validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0x4158f944c4ae878803ca8070bf34db8c5b247e9a2b2f34e5f6ca2cf99aaf6aab) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x647c621ceb36853ef6a907e397adf18568e70543#code) accepts no message from Eclipse that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1408864445 for recipient 0xc2495f3183f043627caecd56daaa726e3b2d9c09. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 13 reach this module. 11 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 11 by a setting of the owner's. 1 more rely on it alone and are other kinds of contract: 1 by a setting of the owner's. 1 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Routes at block 26,690,000: 0xc2495f3183f043627caecd56daaa726e3b2d9c09, 0xe1de9910fe71cc216490ac7fcf019e13a34481d7, 0x69b1a59e98d94e1b9647c08cb295fc52597d20f0, 0x3ee1bea3a10f7508b76219f109ebe19419b3dd85, 0x647c621ceb36853ef6a907e397adf18568e70543, 0xef899e92da472e014be795ecce948308958e25a2 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
