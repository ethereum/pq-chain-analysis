---
id: staticmerklerootmultisigism-4712e960-signer-quorum
format: 2
title: "Hyperlane module for Polygon trusts two of three ECDSA validator keys"
status: confirmed
severity: LOW
justification: "Two forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4712e96086e3f79da18c32425b2220e82ef9fe28#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 181891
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
  call: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x008f24cbb1cc30ad0f19f2516ca75730e37efb5f", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
  has: "000000000000000000000000008f24cbb1cc30ad0f19f2516ca75730e37efb5f0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  source: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  file: "contracts/isms/multisig/AbstractMultisigIsm.sol"
  lines: [86, 96]
  has: "address _signer = ECDSA.recover(_digest, signatureAt(_metadata, i));"
  says: "verify recovers one signature per threshold step and wants each to match a listed validator"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x4712e96086e3f79da18c32425b2220e82ef9fe28"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000089010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "0xa6ee6d81 wants one of its two modules, 0x7ff375ef among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000089010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Polygon, 0x7ff375ef hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000089010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000089010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000f31e242e0be22595a809086e8cb1d4e70fb7d2f9"
  says: "for a message from Polygon, 0x5777ee08 hands the check to 0xf31e242e"
  for:
  - evidence-2
- id: "step-5"
  call: "0xf31e242e0be22595a809086e8cb1d4e70fb7d2f9"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000089010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000004712e96086e3f79da18c32425b2220e82ef9fe280000000000000000000000006ff31fdea233b938f0dd8e6d16c8b8fb6bf03474"
  says: "0xf31e242e wants one of its two modules, 0x4712e960 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-e1de99-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe1de9910fe71cc216490ac7fcf019e13a34481d7"]
  is: "60340071127"
  says: "the route 0xe1de9910 holds 60,340.0711 USDC"
  for:
  - what
  - evidence-2
- id: "holds-3c43c4-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3c43c421f08e2a48889ea3f75a747b7a7a366a0b"]
  is: "45004664452"
  says: "the route 0x3c43c421 holds 45,004.6645 USDC"
  for:
  - what
- id: "holds-eb1b48-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xeb1b48b238e15a62e1858a601b6bffdf41163ae3"]
  is: "42949841135"
  says: "the route 0xeb1b48b2 holds 42,949.8411 USDT"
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
  call: "0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000008f24cbb1cc30ad0f19f2516ca75730e37efb5f0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a0000000000000000000000004712e96086e3f79da18c32425b2220e82ef9fe28"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a0000000000000000000000004712e96086e3f79da18c32425b2220e82ef9fe28"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000089000000000000000000000000cb9f833f4d6d9bb9767cdb25c487da54d67731d600000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d7000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "for a message from Polygon to it, 0xa6ee6d81 passes the check on to 0x7ff375ef"
  for:
  - notes
- id: "sw-path-2"
  call: "0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000089000000000000000000000000cb9f833f4d6d9bb9767cdb25c487da54d67731d600000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d7000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Polygon to it, 0x7ff375ef passes the check on to 0x9890de74, the Mailbox's default module"
  for:
  - notes
- id: setter-owner
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  data: '0x0e72cc060000000000000000000000004712e96086e3f79da18c32425b2220e82ef9fe28'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0xe1de9910fe71cc216490ac7fcf019e13a34481d7'
  data: '0x0e72cc060000000000000000000000004712e96086e3f79da18c32425b2220e82ef9fe28'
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
  has: token.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 60
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-7ff375ef
  call: '0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b'
  fn: owner()(address)
  is: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  says: the routing module 0x7ff375ef on the route's path is owned by 0x3965ac3d
  for:
  - notes
- id: setter-7ff375ef-owner
  call: '0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000890000000000000000000000006ff31fdea233b938f0dd8e6d16c8b8fb6bf03474'
  from: '0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-7ff375ef-other
  call: '0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000890000000000000000000000006ff31fdea233b938f0dd8e6d16c8b8fb6bf03474'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: owner-5777ee08
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing module 0x5777ee08 on the route's path is owned by 0x562dfaac
  for:
  - notes
- id: setter-5777ee08-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000890000000000000000000000006ff31fdea233b938f0dd8e6d16c8b8fb6bf03474'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000890000000000000000000000006ff31fdea233b938f0dd8e6d16c8b8fb6bf03474'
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
  claims: "bc3b849df581268043891c6259d1610733840f0a54521538356feae43ca4985e"
related:
- contract-4712e960-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Polygon is genuine: two of its three validators must have signed it with ECDSA. 60 contracts trust it, and they hold about $182,000. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x4712e96086e3f79da18c32425b2220e82ef9fe28#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xe1de9910fe71cc216490ac7fcf019e13a34481d7) holds 60,340.07 USDC and accepts messages from Polygon through this module.
- [A second module](https://etherscan.io/address/0x6ff31fdea233b938f0dd8e6d16c8b8fb6bf03474) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 60 of them reach this module, 6 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xe1de9910 60,340.07 USDC; 0x3c43c421 45,004.66 USDC; 0xeb1b48b2 42,949.84 USDT; 0xa9c9a8fb 23,995.88 USDC; 0xc3f8b345 7,293.92 USDC; 0x460c6e3d 2,049.41 USDC; 0xe0a5921b 0.0899 ETH). 5 of them hold a token with no price here: 435.30 FLT, 48,388,301.84 LITKEY, 31,180,916.32 deUSD, 110,251,007.79 UNDEAD. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 6 of them mint a token on a message, which no price here counts: hMERK, KII, KII, hMERK, HBTP, HyperlaneRun. An aggregation module wants one of two: this module or 0x6ff31fde, with the same validators and the same threshold, so two keys are enough for the largest route. 1 route also caps the amount with a rate limit (0xeec6574e). Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x562dfaac, controls (setDefaultIsm on the Mailbox), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x4712e96086e3f79da18c32425b2220e82ef9fe28: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
