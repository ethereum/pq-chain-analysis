---
id: staticmessageidmultisigism-26c7782c-signer-quorum
format: 2
title: "Hyperlane module for chain 421018 trusts five of seven ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Five forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x26c7782c8c1b8ebea034d8c4187a4198b64df08c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 4652
  whose: users
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "vt"
  call: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xa773550da5c6dff9d6ab5d6252e1a2cea2f26d50", "0xe20df20636c9c864f4204d00ff9cb9957ad3d1cf", "0x41c7af706ca8f2fb32e2e38ec89e5677e1f3ce7e", "0xba97ec22cc54bfb61d67bef000c2fc103879fe37", "0xd8369f322f00ab9b9af56aea40f2dd884a8f0e9c", "0x41ac68990758828feb8566a529c0abcb7a592757", "0x6e07f37383fed959d7542be20ceab4eb68bd8bf6"], 5]
  says: "the module names 7 validators and a threshold of 5"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  has: "000000000000000000000000a773550da5c6dff9d6ab5d6252e1a2cea2f26d50000000000000000000000000e20df20636c9c864f4204d00ff9cb9957ad3d1cf00000000000000000000000041c7af706ca8f2fb32e2e38ec89e5677e1f3ce7e000000000000000000000000ba97ec22cc54bfb61d67bef000c2fc103879fe37000000000000000000000000d8369f322f00ab9b9af56aea40f2dd884a8f0e9c00000000000000000000000041ac68990758828feb8566a529c0abcb7a5927570000000000000000000000006e07f37383fed959d7542be20ceab4eb68bd8bf6"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  source: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - evidence-1
  - what
- id: "real"
  call: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000836d231be7a35a6e867a93f484c79460b6076e3ceafa8afb2874697d834510de633582f06f68f1b85ac1c4cf089ad374e3799ee60000037ce23f55881a8ff25ed7bbc0f88d3ab62d14de865dccd714211944ffe9363c0d2a74c22c4653cd43acba90891bfd24222b617d72f72d5cc7de54081a16cd6f22ca1cda9c25447769058b7dbbb710bd88416b2841a2a8d4a88699f861cc277a9e69ae4a067b86f439bd77adf267026c5a87193c02b61e1653b67f41663ded54799acd1ce5d2aa00426e201a1179965586018c23dede016ee80b3989155cf28b116e14c17f69450de843717f3693d53c97cb6e5dfd538c467b094f733e73fee6056850681b9046d37bf36019e2344ade5a09f6028f2142c2c5239c2f957e92e79f38e7ef104fce9f410225d185b1d64746545d6ba27b38563f6c7f0e76b76933ce9cf862de1c172e54bd1f4177954a13a4985cc25991d82ed80616b29d0f17964dffc156b826386780f4314457f2343c91878e0d6ed7fafd86b1254f591907b8bf4ba8e7447b1c", "0x03000001be00066c9a000000000000000000000000af16100c917a221a786c5b3dc2cb270f9dcfd44700000001000000000000000000000000a0407f73c16776ca60584cca9a4b15d96376e188000000000000000000000000a7640c77cdbc8c8a57909546717204237e7ba34c000000000000000000000000000000000000000000000029ae5a7e4c96580000"]
  is: true
  says: "the signatures of a delivered message pass at the block, called by anyone"
  for:
  - evidence-3
- id: "altered"
  call: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  fn: "verify(bytes,bytes)(bool)"
  args: ["0x000000000000000000000000836d231be7a35a6e867a93f484c79460b6076e3ceafa8afb2874697d834510de633582f06f68f1b85ac1c4cf089ad374e3799ee60000037ce23f55881a8ff25ed7bbc0f88d3ab62d14de865dccd714211944ffe9363c0d2a74c22c4653cd43acbb90891bfd24222b617d72f72d5cc7de54081a16cd6f22ca1cda9c25447769058b7dbbb710bd88416b2841a2a8d4a88699f861cc277a9e69ae4a067b86f439bd77adf267026c5a87193c02b61e1653b67f41663ded54799acd1ce5d2aa00426e201a1179965586018c23dede016ee80b3989155cf28b116e14c17f69450de843717f3693d53c97cb6e5dfd538c467b094f733e73fee6056850681b9046d37bf36019e2344ade5a09f6028f2142c2c5239c2f957e92e79f38e7ef104fce9f410225d185b1d64746545d6ba27b38563f6c7f0e76b76933ce9cf862de1c172e54bd1f4177954a13a4985cc25991d82ed80616b29d0f17964dffc156b826386780f4314457f2343c91878e0d6ed7fafd86b1254f591907b8bf4ba8e7447b1c", "0x03000001be00066c9a000000000000000000000000af16100c917a221a786c5b3dc2cb270f9dcfd44700000001000000000000000000000000a0407f73c16776ca60584cca9a4b15d96376e188000000000000000000000000a7640c77cdbc8c8a57909546717204237e7ba34c000000000000000000000000000000000000000000000029ae5a7e4c96580000"]
  reverts: true
  says: "with one digit of one signature changed, the message is refused"
  for:
  - evidence-3
- id: "delivery"
  tx: "0xbc12cf8d7f081ef900fe27d79de5f18515a635ab3e965be43bc2808743758c70"
  to: "0xc005dc82818d67af737725bd4bf75435d065d239"
  ok: true
  says: "the transaction that delivered the message succeeded"
  for:
  - evidence-3
- id: "clone"
  bytecode: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x26c7782c8c1b8ebea034d8c4187a4198b64df08c"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xa0407f73c16776ca60584cca9a4b15d96376e188"
  data: "0xde523cf3"
  is: "0x000000000000000000000000ff22cc0771bc3d734a897f250e2bfb82ed0160d5"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xff22cc0771bc3d734a897f250e2bfb82ed0160d5"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100066c9a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000a0407f73c16776ca60584cca9a4b15d96376e18800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000026c7782c8c1b8ebea034d8c4187a4198b64df08c"
  says: "for a message from chain 421018, 0xff22cc07 hands the check to 0x26c7782c"
  for:
  - evidence-2
- id: "holds-a0407f-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa0407f73c16776ca60584cca9a4b15d96376e188"]
  is: "3956302418"
  says: "the route 0xa0407f73 holds 3,956.3024 USDT"
  for:
  - what
  - evidence-2
- id: "holds-4ad2d3-wbtc"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4ad2d363bce045a7df7c9069cb517cc803409bea"]
  is: "1450298"
  says: "the route 0x4ad2d363 holds 0.0145 WBTC"
  for:
  - what
- id: "holds-2f136b-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x2f136baa37eb5711483d295944eeda01c4142da0"]
  is: "1520003"
  says: "the route 0x2f136baa holds 1.5200 USDC"
  for:
  - what
- id: "can-change"
  call: "0xa0407f73c16776ca60584cca9a4b15d96376e188"
  fn: "owner()(address)"
  is: "0xe15c7747a2b978f46d73794c1eefd575f93c0b7d"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0xff22cc0771bc3d734a897f250e2bfb82ed0160d5"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000066c9a00000000000000000000000026c7782c8c1b8ebea034d8c4187a4198b64df08c"
  from: "0xe15c7747a2b978f46d73794c1eefd575f93c0b7d"
  is: "0x"
  says: "the owner of the routing module 0xff22cc07 names another module there for chain 421018 in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xff22cc0771bc3d734a897f250e2bfb82ed0160d5"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000066c9a00000000000000000000000026c7782c8c1b8ebea034d8c4187a4198b64df08c"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0xa0407f73c16776ca60584cca9a4b15d96376e188"
  fn: "interchainSecurityModule()(address)"
  is: "0xff22cc0771bc3d734a897f250e2bfb82ed0160d5"
  says: "the route 0xa0407f73 names its own module"
  for:
  - notes
- id: setter-owner
  call: '0xa0407f73c16776ca60584cca9a4b15d96376e188'
  data: '0x0e72cc0600000000000000000000000026c7782c8c1b8ebea034d8c4187a4198b64df08c'
  from: '0xe15c7747a2b978f46d73794c1eefd575f93c0b7d'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0xa0407f73c16776ca60584cca9a4b15d96376e188'
  data: '0x0e72cc0600000000000000000000000026c7782c8c1b8ebea034d8c4187a4198b64df08c'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: owner-code
  code: '0xe15c7747a2b978f46d73794c1eefd575f93c0b7d'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-sent
  nonce: '0xe15c7747a2b978f46d73794c1eefd575f93c0b7d'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: route-handle
  source: '0xa0407f73c16776ca60584cca9a4b15d96376e188'
  file: lib/hyperlane-monorepo/solidity/contracts/client/Router.sol
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 96
  - 109
- id: route-router
  source: '0xa0407f73c16776ca60584cca9a4b15d96376e188'
  file: lib/hyperlane-monorepo/solidity/contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0xa0407f73c16776ca60584cca9a4b15d96376e188'
  file: lib/hyperlane-monorepo/solidity/contracts/token/HypERC20Collateral.sol
  has: wrappedToken.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 78
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-ff22cc07
  call: '0xff22cc0771bc3d734a897f250e2bfb82ed0160d5'
  fn: owner()(address)
  is: '0xe15c7747a2b978f46d73794c1eefd575f93c0b7d'
  says: the routing module 0xff22cc07 on the route's path is owned by 0xe15c7747
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aab2-699a-75af-ad88-03f4a2f1762d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 5 of 7 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "cecd04331d37ed70fb0202a3abdd2cee05428cd3c62191d573d83139dc0f0342"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xe15c7747, controls (set on the routing module 0xff22cc07), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "a06e9510c2fbe333de04b9958574df6b6f20a5d86898ef1e3f0d65e4db0d7120"
related:
- contract-26c7782c-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from chain 421018 is genuine: five of its seven validators must have signed it with ECDSA. Three contracts trust it, and they hold about $4,650. A quantum attacker who derives five keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x26c7782c8c1b8ebea034d8c4187a4198b64df08c#code) names its seven validators and the threshold of five in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xa0407f73c16776ca60584cca9a4b15d96376e188) holds 3,956.30 USDT and accepts messages from chain 421018 through this module.
- [A delivered message](https://etherscan.io/tx/0xbc12cf8d7f081ef900fe27d79de5f18515a635ab3e965be43bc2808743758c70) passes its check at the block; with one digit of a signature changed, it is refused.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers five signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module, 3 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xa0407f73 3,956.30 USDT; 0x4ad2d363 0.0145 WBTC; 0x2f136baa 1.52 USDC). No second module can pass the same messages, so the threshold that counts for the route is five. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xe15c7747, controls (set on the routing module 0xff22cc07), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 406 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x26c7782c8c1b8ebea034d8c4187a4198b64df08c: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
