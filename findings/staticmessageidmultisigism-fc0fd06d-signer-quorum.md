---
id: staticmessageidmultisigism-fc0fd06d-signer-quorum
format: 2
title: "Hyperlane module for Base and Arbitrum trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 65549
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
  call: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x93911a19cd8914220f6287d515187e7751817683", "0xee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3", "0xf9c6519dbd9a42bc6a60ea8daec3fa3830f40241"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  has: "00000000000000000000000093911a19cd8914220f6287d515187e7751817683000000000000000000000000ee56ba244c9e9bbead3a30c3d51a93d8da4ad7f3000000000000000000000000f9c6519dbd9a42bc6a60ea8daec3fa3830f40241"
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
- id: "clone"
  bytecode: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a6ee6d81d31f202b1ded93b22c031998e6aecbb5"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "0xa6ee6d81 wants one of its two modules, 0xa61604fb among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000fc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  says: "for a message from Base, 0xa61604fb hands the check to 0xfc0fd06d"
  for:
  - evidence-2
- id: "holds-e1de99-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe1de9910fe71cc216490ac7fcf019e13a34481d7"]
  is: "60340071127"
  says: "the route 0xe1de9910 holds 60,340.0711 USDC"
  for:
  - what
  - evidence-2
- id: "holds-7dca03-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7dca030594c6695fc24b874917d0beaa38715639"]
  is: "3347087137108878302"
  says: "the route 0x7dca0305 holds 3.3471 ETH"
  for:
  - what
- id: "can-change"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000500000000000000000000000034a14934d7c18a21440b59dfe9bf132ce601457d0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000b8cf45d7bab79c965843206d5f4d83bb866d6e86000000000000000000000000e957310e17730f29862e896709cce62d24e4b773"
  says: "the second module, with a threshold of three"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x0ddd1e8ae84f84183ff3a660b2c40698760344fa"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000002105000000000000000000000000fc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the routing module 0x0ddd1e8a names another module there for Base in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x0ddd1e8ae84f84183ff3a660b2c40698760344fa"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000002105000000000000000000000000fc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000002105000000000000000000000000fc0fd06da7c556d2d9957aa734ff5f4ed55abcd3"
  from: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  is: "0x"
  says: "the owner of the routing module 0xa61604fb names another module there for Base in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-ism"
  call: "0xe1de9910fe71cc216490ac7fcf019e13a34481d7"
  fn: "interchainSecurityModule()(address)"
  is: "0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5"
  says: "the route 0xe1de9910 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xa6ee6d81d31f202b1ded93b22c031998e6aecbb5"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000210500000000000000000000000037e637891a558b5b621723cbf8fc771525f280c100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d7000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "for a message from Base to it, 0xa6ee6d81 passes the check on to 0xa61604fb"
  for:
  - notes
- id: setter-owner
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  data: '0x0e72cc06000000000000000000000000fc0fd06da7c556d2d9957aa734ff5f4ed55abcd3'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  data: '0x0e72cc06000000000000000000000000fc0fd06da7c556d2d9957aa734ff5f4ed55abcd3'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs three signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
  file: contracts/client/Router.sol
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 97
  - 110
- id: route-router
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
  file: contracts/client/Router.sol
  line: 103
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x81622ed0711b6a3800eae7005a22cdc9e0d7b454'
  file: contracts/token/libs/TokenCollateral.sol
  has: Address.sendValue(payable(_recipient), _amount);
  says: a delivered message sends the native token to the recipient
  for:
  - what
  - evidence-2
  line: 21
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-a61604fb
  call: '0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the routing module 0xa61604fb on the route's path is owned by 0x3965ac3d
  for:
  - notes
- id: setter-a61604fb-owner
  call: '0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000021050000000000000000000000005eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-a61604fb-other
  call: '0xa61604fb6a247dd5c1f8395c81f104b1a72bf61d'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000021050000000000000000000000005eb42b1b45c70b56a4d5f4d7cd874b5863933bd5'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 2 of 3 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "90e41315d09210d8aa8fd05ef36d031b90a5416bfa81165a735326ecdc0a4abb"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x3965ac3d, controls (set on the routing modules 0x0ddd1e8a and 0xa61604fb), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "9630e953622bad02addf542fc1caa9d1ece91389c6732c11ae98bd28e8672c27"
related:
- contract-fc0fd06d-fixed-signer
---
## What happens

This Hyperlane module decides whether messages from Base and Arbitrum are genuine: two of its three validators must have signed each with ECDSA. Two contracts trust it, and they hold about $65,500. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xe1de9910fe71cc216490ac7fcf019e13a34481d7) holds 60,340.07 USDC and accepts messages from Base through this module.
- [A second module](https://etherscan.io/address/0x5eb42b1b45c70b56a4d5f4d7cd874b5863933bd5) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xe1de9910 60,340.07 USDC; 0x7dca0305 3.3471 ETH). An aggregation module wants one of two: this module or 0x5eb42b1b, with a threshold of three, so two keys are enough for the largest route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x3965ac3d, controls (set on the routing modules 0x0ddd1e8a and 0xa61604fb), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xfc0fd06da7c556d2d9957aa734ff5f4ed55abcd3: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
