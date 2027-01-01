---
id: contract-724ebee6-fixed-signer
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
  address: "0x724ebee61777f7836a5f806f253a9224bba60161"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x724ebee61777f7836a5f806f253a9224bba60161#code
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
  args: ['0x724ebee61777f7836a5f806f253a9224bba60161']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0xe584b655a6d3d818998670f73c9c0702b66498e2'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0x7dac480d20f322d2ef108a59a465ccb5749371c4"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000074c0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  at: 26700000
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for: [evidence-3, what, justification]
- id: path-step-2
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000074c0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000ee93a55405e906e6398bea531a03d50f471c2c4b"
  at: 26700000
  says: "for a message from Soneium, 0x5777ee08 hands the check to 0xee93a554"
  for: [evidence-3, what, justification]
- id: path-step-3
  call: "0xee93a55405e906e6398bea531a03d50f471c2c4b"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000074c0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000007dac480d20f322d2ef108a59a465ccb5749371c400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001df08ab637fbcdb37bee4f325f82aee6684ec5b2000000000000000000000000724ebee61777f7836a5f806f253a9224bba60161"
  at: 26700000
  says: "0xee93a554 wants one of its two modules, 0x724ebee6 among them"
  for: [evidence-3, what, justification]
- id: money-holds-7dac48-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7dac480d20f322d2ef108a59a465ccb5749371c4"]
  is: "2790000000000000"
  at: 26700000
  says: "the route 0x7dac480d holds 0.0028 ETH"
  for: [what, justification, notes]
- id: money-r1-release
  call: "0x88ac0fc430130983c0ddeb4c22574056d8340ca8"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000074c0000000000000000000000002dc335bdf489f8e978477ae53924324697e0f7bb00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000045f6b80b00"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  at: 26700000
  says: "delivered by the Mailbox, a made-up message from Soneium takes 300,492 USDT out of that lockbox"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0x7dac480d20f322d2ef108a59a465ccb5749371c4"
  data: "0x0e72cc06000000000000000000000000724ebee61777f7836a5f806f253a9224bba60161"
  from: "0xe584b655a6d3d818998670f73c9c0702b66498e2"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0x7dac480d20f322d2ef108a59a465ccb5749371c4"
  data: "0x0e72cc06000000000000000000000000724ebee61777f7836a5f806f253a9224bba60161"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x724ebee61777f7836a5f806f253a9224bba60161"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x6c5f6ab7a369222e6691218ad981fe08a5def094", "0x8d2f8ebd61d055d58768cf3b07cb2fb565d87716", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x724ebee61777f7836a5f806f253a9224bba60161"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x724ebee61777f7836a5f806f253a9224bba60161"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000006c5f6ab7a369222e6691218ad981fe08a5def0940000000000000000000000008d2f8ebd61d055d58768cf3b07cb2fb565d87716000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x724ebee61777f7836a5f806f253a9224bba60161"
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
  call: "0x724ebee61777f7836a5f806f253a9224bba60161"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000dc1508844b99c606e16c2ae87f33c373edd4b0f6e6b0ae3f326c713c8b21165fb95a421dd3bf0b06e6248ef4c2774b66dba467b700017aa0a78946a9edb866f55e83c83ed41523b840ecde7b9aec7819e344eb81eba1cbb2480b38a69fb9ba5d2a54b88a13589b80b77148be5e4284b92e6c5eab20dcd65a1cb87aa4780c8406a1502980426a51384e1aeab3bf3e4281a77149e9d043bfe9723ece88fff8e879882ac36ab2749e70beb4e986ecb1e74e54aa779b339b45f2de1bbf85e29d1f3e00e89af067be3c176ab38ffaacf1be40b792f05f7b5542a0b14962d97cadd5738a70ac0b78a9866d34e4848a89d9ba7b9e426f38cdca278aecfe1c", "0x0300017aa00000074c000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3237ea6ced9d03eb5a2636e82d9c3280f34c44ec9fab6aefb9e44d09e9ea7f40830000000000000000000001012fe2e3b100000000000000000000002235c42f700000000000000000000000003f99231dd03a9f0e7e3421c92b7b90fbe012985a000000000000000000000000b1eadaf5f8b23a27f17134ba681dcca0257c51b0000000000000000000000000b1eadaf5f8b23a27f17134ba681dcca0257c51b0"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x724ebee61777f7836a5f806f253a9224bba60161"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000dc1508844b99c606e16c2ae87f33c373edd4b0f6e6b0ae3f326c713c8b21165fb95a421dd3bf0b06e6248ef4c2774b66dba467b700017aa0a78946a9edb866f55e83c83ed41523b840ecde7b9aec7819e344eb81eba1cbb2480b38a69fb9ba5d2b54b88a13589b80b77148be5e4284b92e6c5eab20dcd65a1cb87aa4780c8406a1502980426a51384e1aeab3bf3e4281a77149e9d043bfe9723ece88fff8e879882ac36ab2749e70beb4e986ecb1e74e54aa779b339b45f2de1bbf85e29d1f3e00e89af067be3c176ab38ffaacf1be40b792f05f7b5542a0b14962d97cadd5738a70ac0b78a9866d34e4848a89d9ba7b9e426f38cdca278aecfe1c", "0x0300017aa00000074c000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3200000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f320000000001000000000000000000000000fcc1d596ad6cab0b5394eaa447d8626813180f3237ea6ced9d03eb5a2636e82d9c3280f34c44ec9fab6aefb9e44d09e9ea7f40830000000000000000000001012fe2e3b100000000000000000000002235c42f700000000000000000000000003f99231dd03a9f0e7e3421c92b7b90fbe012985a000000000000000000000000b1eadaf5f8b23a27f17134ba681dcca0257c51b0000000000000000000000000b1eadaf5f8b23a27f17134ba681dcca0257c51b0"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xcaa0a24d7b8569d5e9846b559a4dc5fe7ea069ac2786d97723982428414b80ba"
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
  code: "0x6c5f6ab7a369222e6691218ad981fe08a5def094"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0x8d2f8ebd61d055d58768cf3b07cb2fb565d87716"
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
  claims: "d49b5af6823b3049ab7c6a463b94f38a86411e8bcd799a6134537fa8b78336b3"
- who: "skylenet:T-01a2bed1-c898-7628-a788-198220f4ba92, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 20 folder 03 on #6034 (comment 8167329807), for claims b84dafe38866; the census (CPerezz:census-01a28342) ran the node part. The reader: Consistent; one `received` ref could not be fetched in the offline checkout, which is no ground to reject."
  claims: "fe99ba0303d3a9ca49c29b0e36a990eaebbeb153c8c9f6ca24c109eaea11ce14"
---

## What happens

This Hyperlane module passes messages from Soneium only when three of its five fixed validators sign. Seven token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x724ebee61777f7836a5f806f253a9224bba60161#code) returns five validators and a threshold of three, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xcaa0a24d7b8569d5e9846b559a4dc5fe7ea069ac2786d97723982428414b80ba) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0x7dac480d20f322d2ef108a59a465ccb5749371c4#code) accepts no message from Soneium that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers three signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 1868 for recipient 0xfcc1d596ad6cab0b5394eaa447d8626813180f32. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 15 reach this module. 7 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 7 by a setting of the owner's. 7 more rely on it alone and are other kinds of contract: 1 by a setting of the owner's, 6 only by Hyperlane's own Safe 0x562dfaac, which owns the default routing the message passes through. 1 can still pass a message through a module with other validators. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,692,597.
- Routes at block 26,690,000: 0xfcc1d596ad6cab0b5394eaa447d8626813180f32 name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
