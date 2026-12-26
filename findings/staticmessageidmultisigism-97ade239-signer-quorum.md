---
id: staticmessageidmultisigism-97ade239-signer-quorum
format: 2
title: "Hyperlane module for Blast trusts one of two ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys of two committees pass a message; its routes have two owners, who must each switch."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x97ade239a47f1f960231fe139ec1699a48efa06b"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x97ade239a47f1f960231fe139ec1699a48efa06b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 17049754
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
  call: "0x97ade239a47f1f960231fe139ec1699a48efa06b"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x1652d8ba766821cf01aeea34306dfc1cab964a32", "0x54bb0036f777202371429e062fe6aee0d59442f9"], 1]
  says: "the module names 2 validators and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x97ade239a47f1f960231fe139ec1699a48efa06b"
  has: "0000000000000000000000001652d8ba766821cf01aeea34306dfc1cab964a3200000000000000000000000054bb0036f777202371429e062fe6aee0d59442f9"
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
  bytecode: "0x97ade239a47f1f960231fe139ec1699a48efa06b"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x97ade239a47f1f960231fe139ec1699a48efa06b"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0xde523cf3"
  is: "0x0000000000000000000000003883cfdba5458475440da5968a564e4bdea86f78"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x3883cfdba5458475440da5968a564e4bdea86f78"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e31010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004e00ed1498093c53dfb41f8343c5954e3b20a2ff00000000000000000000000099fe35ffb3548a676168d47c1ec0dbe450959eab"
  says: "0x3883cfdb wants two of its two modules, 0x99fe35ff among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x99fe35ffb3548a676168d47c1ec0dbe450959eab"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e31010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000142823256cf5cc7ad79cd76e04245f87cfa6d9ff"
  says: "for a message from Blast, 0x99fe35ff hands the check to 0x14282325"
  for:
  - evidence-2
- id: "step-3"
  call: "0x142823256cf5cc7ad79cd76e04245f87cfa6d9ff"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e31010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f708700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000097ade239a47f1f960231fe139ec1699a48efa06b000000000000000000000000e7763267b07832de37e4239f27be237ae8135352"
  says: "0x14282325 wants one of its two modules, 0x97ade239 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  fn: "owner()(address)"
  is: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xe7763267b07832de37e4239f27be237ae8135352"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001652d8ba766821cf01aeea34306dfc1cab964a3200000000000000000000000054bb0036f777202371429e062fe6aee0d59442f9"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "r1-lockbox"
  call: "0xbf5495efe5db9ce00f80364c8b423567e58d2110"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc8140da31e6bca19b287cc35531c2212763c2059"]
  is: "10109017316157729672114"
  says: "the lockbox 0xc8140da3 holds 10,109.02 ezETH"
  for:
  - what
  - evidence-2
  - notes
- id: "r1-release"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003635c9adc5dea00000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from Blast takes 1,000 ezETH out of that lockbox"
  for:
  - what
  - evidence-2
  - notes
- id: "r1-limit"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000003643aa647986040000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  reverts_with: "0x0b6842aa"
  says: "the same message for 1,001 ezETH is refused"
  for:
  - notes
- id: "r1-ism"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  fn: "interchainSecurityModule()(address)"
  is: "0x3883cfdba5458475440da5968a564e4bdea86f78"
  says: "the route 0xc59336d8 names its own module"
  for:
  - notes
- id: "r1-step-1"
  call: "0x3883cfdba5458475440da5968a564e4bdea86f78"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004e00ed1498093c53dfb41f8343c5954e3b20a2ff00000000000000000000000099fe35ffb3548a676168d47c1ec0dbe450959eab"
  says: "0x3883cfdb wants two of its two modules, 0x99fe35ff among them"
  for:
  - notes
- id: "r1-step-2"
  call: "0x99fe35ffb3548a676168d47c1ec0dbe450959eab"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000142823256cf5cc7ad79cd76e04245f87cfa6d9ff"
  says: "for a message from Blast to that route, 0x99fe35ff hands the check to 0x14282325"
  for:
  - notes
- id: "r1-step-3"
  call: "0x142823256cf5cc7ad79cd76e04245f87cfa6d9ff"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e31000000000000000000000000486b39378f99f073a3043c6aabe8666876a8f3c500000001000000000000000000000000c59336d8edda9722b4f1ec104007191ec16f7087000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000097ade239a47f1f960231fe139ec1699a48efa06b000000000000000000000000e7763267b07832de37e4239f27be237ae8135352"
  says: "0x14282325 wants one of its two modules, 0x97ade239 among them"
  for:
  - notes
- id: "sw-1"
  call: "0x99fe35ffb3548a676168d47c1ec0dbe450959eab"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000013e3100000000000000000000000097ade239a47f1f960231fe139ec1699a48efa06b"
  from: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  is: "0x"
  says: "the owner of the routing module 0x99fe35ff names another module there for Blast in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x99fe35ffb3548a676168d47c1ec0dbe450959eab"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000013e3100000000000000000000000097ade239a47f1f960231fe139ec1699a48efa06b"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xc0d005bf99d73daf5a093417ef4446abd939ef15"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000013e3100000000000000000000000097ade239a47f1f960231fe139ec1699a48efa06b"
  from: "0xa9421c6f339ec414b7e77449986be9c2ae430c25"
  is: "0x"
  says: "the owner of the routing module 0xc0d005bf names another module there for Blast in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-3"
  call: "0xd090a082a0f6859acbaec1c6e7bb0b4d5a2dec23"
  data: "0x0e72cc0600000000000000000000000097ade239a47f1f960231fe139ec1699a48efa06b"
  from: "0xa9421c6f339ec414b7e77449986be9c2ae430c25"
  is: "0x"
  says: "the owner of the route 0xd090a082 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-ism"
  call: "0xdfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80"
  fn: "interchainSecurityModule()(address)"
  is: "0xa343c5c484b617f781a0c3fd32b510e0c2574f10"
  says: "the route 0xdfa407ed names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xa343c5c484b617f781a0c3fd32b510e0c2574f10"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100013e3100000000000000000000000089e3530137ad51743536443a3ec838b502e72eb700000001000000000000000000000000dfa407edf065b7ecfd95c3c5f4c32f9f34a5fe80000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000056957f8b03fec07fc3a3396727a4956665536680000000000000000000000000c0d005bf99d73daf5a093417ef4446abd939ef15"
  says: "for a message from Blast to it, 0xa343c5c4 passes the check on to 0xc0d005bf"
  for:
  - notes
- id: setter-owner
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  data: '0x0e72cc0600000000000000000000000097ade239a47f1f960231fe139ec1699a48efa06b'
  from: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  data: '0x0e72cc0600000000000000000000000097ade239a47f1f960231fe139ec1699a48efa06b'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: safe-threshold
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe that needs three signatures
  for:
  - justification
  - notes
- id: safe-version
  call: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0x2289b07f486347a5ddd53954c36b87b7ad280261'
  file: contracts/client/Router.sol
  has: ) external payable virtual override onlyMailbox {
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
  lines:
  - 96
  - 109
- id: route-router
  source: '0x2289b07f486347a5ddd53954c36b87b7ad280261'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x2289b07f486347a5ddd53954c36b87b7ad280261'
  file: contracts/token/HypERC20Collateral.sol
  has: wrappedToken.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 62
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: ezeth-route-lockbox
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: lockbox()(address)
  is: '0xc8140da31e6bca19b287cc35531c2212763c2059'
  says: the route releases through the ezETH lockbox 0xc8140da3
  for:
  - notes
- id: ezeth-route-token
  call: '0xc59336d8edda9722b4f1ec104007191ec16f7087'
  fn: wrappedToken()(address)
  is: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  says: the route's token is ezETH
  for:
  - notes
- id: owner-99fe35ff
  call: '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  fn: owner()(address)
  is: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  says: the routing module 0x99fe35ff on the route's path is owned by 0xd1e66263
  for:
  - notes
- id: setter-99fe35ff-owner
  call: '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000013e31000000000000000000000000e7763267b07832de37e4239f27be237ae8135352'
  from: '0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-99fe35ff-other
  call: '0x99fe35ffb3548a676168d47c1ec0dbe450959eab'
  data: '0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000013e31000000000000000000000000e7763267b07832de37e4239f27be237ae8135352'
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 1 of 2 validators in code, the route path resolves to it, and two owners would each have to act to switch every route (step 3, MEDIUM)."
  claims: "04b89a701a1f9fdb941c67a6b50722e77da7f0e18f0c036e0b1c23481ad2f0c2"
related:
- contract-97ade239-fixed-signer
---
## What happens

This Hyperlane module checks messages from Blast: one of its two validators must sign each with ECDSA. Three contracts trust it together with a second committee, and about $17.0 million stands behind them, most of it ezETH in a lockbox. An attacker with two keys can take it, 1,000 at a time.

## Evidence

- [The module](https://etherscan.io/address/0x97ade239a47f1f960231fe139ec1699a48efa06b#code) names its two validators and the threshold of one in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0xc59336d8edda9722b4f1ec104007191ec16f7087) pays from [a lockbox](https://etherscan.io/address/0xc8140da31e6bca19b287cc35531c2212763c2059) that holds 10,109.02 ezETH, at most 1,000 at a time, on a message from Blast that this module passes.
- [A second module](https://etherscan.io/address/0xe7763267b07832de37e4239f27be237ae8135352) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module, 3 through a module of their own. An aggregation module wants one of two: this module or 0xe7763267, with the same validators and the same threshold, so two keys are enough for the route named above. 3 of the route and chain pairs also want a second committee (0x205c1935); there two keys are needed in all. The value also counts what routes release from elsewhere: 0xc59336d8 takes tokens from the lockbox 0xc8140da3 (10,109.02 ezETH, at most 1,000 at a time, a limit that refills). The first of these also wants that second committee, so it takes two keys in all. Rated MEDIUM (exposure rubric, step 3): no single owner can switch every route. Two owners would each have to act: 0xa9421c6f (set on the routing module 0xc0d005bf and setInterchainSecurityModule on 0xd090a082), 0xd1e66263 (set on the routing module 0x99fe35ff).

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x97ade239a47f1f960231fe139ec1699a48efa06b: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
