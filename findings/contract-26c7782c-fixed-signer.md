---
id: contract-26c7782c-fixed-signer
format: 2
title: "Hyperlane transfers are stuck if three of seven fixed validators take real code"
status: confirmed
severity: HIGH
justification: "If three of seven validators take real code, users' transfers are stuck unless each route's live owner switches modules."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  name: StaticMessageIdMultisigIsm
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26c7782c8c1b8ebea034d8c4187a4198b64df08c#code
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
  args: ['0x26c7782c8c1b8ebea034d8c4187a4198b64df08c']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/6beb819cd450e54b23c6e3532ff151d4e80eae27/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: actor
  code: '0xe15c7747a2b978f46d73794c1eefd575f93c0b7d'
  is: empty
  at: 26700000
  says: "the account that can make this change is a plain key"
  for: [justification, action, notes]
- id: path-route-ism
  call: "0xa0407f73c16776ca60584cca9a4b15d96376e188"
  data: "0xde523cf3"
  is: "0x000000000000000000000000ff22cc0771bc3d734a897f250e2bfb82ed0160d5"
  at: 26700000
  says: "the route names its own module"
  for: [evidence-3, what, justification]
- id: path-step-1
  call: "0xff22cc0771bc3d734a897f250e2bfb82ed0160d5"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100066c9a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a0407f73c16776ca60584cca9a4b15d96376e18800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000026c7782c8c1b8ebea034d8c4187a4198b64df08c"
  at: 26700000
  says: "for a message from chain 421018, 0xff22cc07 hands the check to 0x26c7782c"
  for: [evidence-3, what, justification]
- id: money-holds-a0407f-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa0407f73c16776ca60584cca9a4b15d96376e188"]
  is: "3956302418"
  at: 26700000
  says: "the route 0xa0407f73 holds 3,956.3024 USDT"
  for: [what, justification, notes]
- id: routes-list
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/95092ddc986d54c17f293503d10e172ed4bc4a65/hyperlane-routes/README.md"
  says: "the contracts that reach this module, what they pay out, and who can switch each"
  for: [what, justification, notes]
- id: route-switch
  call: "0xa0407f73c16776ca60584cca9a4b15d96376e188"
  data: "0x0e72cc0600000000000000000000000026c7782c8c1b8ebea034d8c4187a4198b64df08c"
  from: "0xe15c7747a2b978f46d73794c1eefd575f93c0b7d"
  is: "0x"
  at: 26700000
  says: "the owner of this contract can name a module for it in one call"
  for: [evidence-3, what, justification, action, notes]
- id: route-switch-other
  call: "0xa0407f73c16776ca60584cca9a4b15d96376e188"
  data: "0x0e72cc0600000000000000000000000026c7782c8c1b8ebea034d8c4187a4198b64df08c"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  at: 26700000
  says: "another account cannot"
  for: [evidence-3, what, justification, action, notes]
- id: "vt"
  call: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xa773550da5c6dff9d6ab5d6252e1a2cea2f26d50", "0xe20df20636c9c864f4204d00ff9cb9957ad3d1cf", "0x41c7af706ca8f2fb32e2e38ec89e5677e1f3ce7e", "0xba97ec22cc54bfb61d67bef000c2fc103879fe37", "0xd8369f322f00ab9b9af56aea40f2dd884a8f0e9c", "0x41ac68990758828feb8566a529c0abcb7a592757", "0x6e07f37383fed959d7542be20ceab4eb68bd8bf6"], 5]
  says: "the module names 7 validators and a threshold of 5"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "clone"
  bytecode: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - evidence-1
  - upgradeable
  - notes
- id: "set-in-code"
  bytecode: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  has: "000000000000000000000000a773550da5c6dff9d6ab5d6252e1a2cea2f26d50000000000000000000000000e20df20636c9c864f4204d00ff9cb9957ad3d1cf00000000000000000000000041c7af706ca8f2fb32e2e38ec89e5677e1f3ce7e000000000000000000000000ba97ec22cc54bfb61d67bef000c2fc103879fe37000000000000000000000000d8369f322f00ab9b9af56aea40f2dd884a8f0e9c00000000000000000000000041ac68990758828feb8566a529c0abcb7a5927570000000000000000000000006e07f37383fed959d7542be20ceab4eb68bd8bf6"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - what
  - evidence-1
  - justification
  - action
  - upgradeable
- id: "no-owner"
  call: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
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
  call: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000836d231be7a35a6e867a93f484c79460b6076e3ceafa8afb2874697d834510de633582f06f68f1b85ac1c4cf089ad374e3799ee60000037ce23f55881a8ff25ed7bbc0f88d3ab62d14de865dccd714211944ffe9363c0d2a74c22c4653cd43acba90891bfd24222b617d72f72d5cc7de54081a16cd6f22ca1cda9c25447769058b7dbbb710bd88416b2841a2a8d4a88699f861cc277a9e69ae4a067b86f439bd77adf267026c5a87193c02b61e1653b67f41663ded54799acd1ce5d2aa00426e201a1179965586018c23dede016ee80b3989155cf28b116e14c17f69450de843717f3693d53c97cb6e5dfd538c467b094f733e73fee6056850681b9046d37bf36019e2344ade5a09f6028f2142c2c5239c2f957e92e79f38e7ef104fce9f410225d185b1d64746545d6ba27b38563f6c7f0e76b76933ce9cf862de1c172e54bd1f4177954a13a4985cc25991d82ed80616b29d0f17964dffc156b826386780f4314457f2343c91878e0d6ed7fafd86b1254f591907b8bf4ba8e7447b1c", "0x03000001be00066c9a000000000000000000000000af16100c917a221a786c5b3dc2cb270f9dcfd44700000001000000000000000000000000a0407f73c16776ca60584cca9a4b15d96376e188000000000000000000000000a7640c77cdbc8c8a57909546717204237e7ba34c000000000000000000000000000000000000000000000029ae5a7e4c96580000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - what
  - evidence-2
- id: "altered"
  call: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000836d231be7a35a6e867a93f484c79460b6076e3ceafa8afb2874697d834510de633582f06f68f1b85ac1c4cf089ad374e3799ee60000037ce23f55881a8ff25ed7bbc0f88d3ab62d14de865dccd714211944ffe9363c0d2a74c22c4653cd43acbb90891bfd24222b617d72f72d5cc7de54081a16cd6f22ca1cda9c25447769058b7dbbb710bd88416b2841a2a8d4a88699f861cc277a9e69ae4a067b86f439bd77adf267026c5a87193c02b61e1653b67f41663ded54799acd1ce5d2aa00426e201a1179965586018c23dede016ee80b3989155cf28b116e14c17f69450de843717f3693d53c97cb6e5dfd538c467b094f733e73fee6056850681b9046d37bf36019e2344ade5a09f6028f2142c2c5239c2f957e92e79f38e7ef104fce9f410225d185b1d64746545d6ba27b38563f6c7f0e76b76933ce9cf862de1c172e54bd1f4177954a13a4985cc25991d82ed80616b29d0f17964dffc156b826386780f4314457f2343c91878e0d6ed7fafd86b1254f591907b8bf4ba8e7447b1c", "0x03000001be00066c9a000000000000000000000000af16100c917a221a786c5b3dc2cb270f9dcfd44700000001000000000000000000000000a0407f73c16776ca60584cca9a4b15d96376e188000000000000000000000000a7640c77cdbc8c8a57909546717204237e7ba34c000000000000000000000000000000000000000000000029ae5a7e4c96580000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - what
  - evidence-2
  - justification
- id: "delivery"
  tx: "0xbc12cf8d7f081ef900fe27d79de5f18515a635ab3e965be43bc2808743758c70"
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
  code: "0xa773550da5c6dff9d6ab5d6252e1a2cea2f26d50"
  is: "empty"
  says: "validator 1 has no code at the block"
  for:
  - notes
- id: "validator-2"
  code: "0xe20df20636c9c864f4204d00ff9cb9957ad3d1cf"
  is: "empty"
  says: "validator 2 has no code at the block"
  for:
  - notes
- id: "validator-3"
  code: "0x41c7af706ca8f2fb32e2e38ec89e5677e1f3ce7e"
  is: "empty"
  says: "validator 3 has no code at the block"
  for:
  - notes
- id: "validator-4"
  code: "0xba97ec22cc54bfb61d67bef000c2fc103879fe37"
  is: "empty"
  says: "validator 4 has no code at the block"
  for:
  - notes
- id: "validator-5"
  code: "0xd8369f322f00ab9b9af56aea40f2dd884a8f0e9c"
  is: "empty"
  says: "validator 5 has no code at the block"
  for:
  - notes
- id: "validator-6"
  code: "0x41ac68990758828feb8566a529c0abcb7a592757"
  is: "empty"
  says: "validator 6 has no code at the block"
  for:
  - notes
- id: "validator-7"
  code: "0x6e07f37383fed959d7542be20ceab4eb68bd8bf6"
  is: "empty"
  says: "validator 7 has no code at the block"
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
  claims: "6873df4be337ce5cf02d8c000d49aed66371c774ba97b007b1e05e3cf0f3b239"
- who: "skylenet:T-01a2bed1-a3ef-76ec-9a5d-55e8a5555859, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DeepSeek V4.1 Flash, batch 18 folder 15 on #6034 (comment 8167293496), for claims 724b7ffc2503; the census (CPerezz:census-01a28342) ran the node part. The reader: vt 7/threshold 5, path check to 0x26c7782c, route switch by plain key 0xe15c\u2026, money check match."
  claims: "0497c263915ae700207cdf5f0a3e22d9804c1c1e10e6b5382b4634d408f51269"
---

## What happens

This Hyperlane module passes messages from chain 421018 only when five of its seven fixed validators sign. Three token routes rely on it alone. If three take real code, tokens sent there are stuck, and users can't make one vouch. Only a live owner can switch modules.

## Evidence

- [The module](https://etherscan.io/address/0x26c7782c8c1b8ebea034d8c4187a4198b64df08c#code) returns seven validators and a threshold of five, which it reads from its own code; it has no owner.
- [A delivered message](https://etherscan.io/tx/0xbc12cf8d7f081ef900fe27d79de5f18515a635ab3e965be43bc2808743758c70) passes its check again at the block; with one digit of one signature changed, it is refused.
- [A contract that relies on it](https://etherscan.io/address/0xa0407f73c16776ca60584cca9a4b15d96376e188#code) accepts no message from chain 421018 that this module's validators have not signed; its owner can name another module in one call.

## Reviewer notes

### Mechanism

The address runs Hyperlane's meta-proxy: small code that forwards to 0x5371942d3ed75b10d77f0f4184ddc85cc35a1420 (StaticMessageIdMultisigIsm, verified) and appends its own tail, which holds the validators and the threshold. verify(metadata, message) checks a checkpoint by message id: it recovers five signatures with ecrecover, all remaining gas forwarded, and AbstractMultisigIsm.sol lines 86-96 want each to match the next listed validator, else it refuses with "!threshold". An empty answer from ecrecover is refused as an invalid signature. Who sends: the Mailbox's process is open to any account, and a relayer sends it; the recipient is who loses. The message re-run here came from domain 421018 for recipient 0xa0407f73c16776ca60584cca9a4b15d96376e188. Under the amended text a vouch needs the validator's own code to run in the relayer's transaction, which neither the relayer nor the recipient can bring about: unfixed third-party (patterns.md PQ-17). A validator with an EIP-7702 delegation still counts. Where a route asks for one of two modules, the other one may still pass the message.

Who relies on it, at block 26,700,000 (list: check routes-list). Searched: every address that had used one of Ethereum's Hyperlane Mailboxes, and every contract with a Mailbox's address in its code or storage, or a proxy of one. 3 reach this module. 3 are token routes that can't pass a message once these validators are gone, counted by design, empty or not. Each can get another module: 3 by a setting of the owner's. Rated HIGH by most of its token routes (the census on #6011 and #6098): users' transfers are stuck unless a live owner, whom users can't make act, switches the module. The module holds no ETH and was never sent a token.

### Checks

- owner() and admin() at block 26,690,000: no answer
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: ERC-1271: verify only calls ecrecover.
- Ruled out: a setter, an owner or an upgrade: the validators and the implementation address stand in the module's own code.
- Ruled out: an idle module: XATU's traces show it in use between blocks 26,046,000 and 26,696,000, last in block 26,685,729.
- Routes at block 26,690,000: 0xa0407f73c16776ca60584cca9a4b15d96376e188, 0x4ad2d363bce045a7df7c9069cb517cc803409bea name it for the origin of the re-run message (XATU's calls in blocks 26,046,000–26,690,000 show these recipients; each route's ISM at the block reaches the module for that origin).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: confirmed; the routes that name it at block 26,690,000 are in Checks.
- 2026-12-28: #6071: re-rated from INFORMATIONAL to HIGH by the contracts that rely on it, and moved back to triage/ as a candidate, without its old reviews.
- 2026-12-28: #6071: the contracts are counted by design, empty ones too, and who can switch each was read again (the census on #6118).
