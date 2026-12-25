---
id: staticmessageidmultisigism-fea1594b-signer-quorum
format: 2
title: "Hyperlane module for Sonic trusts four of six ECDSA validator keys"
status: confirmed
severity: LOW
justification: "Four forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfea1594bca6a3a73f1721bb33276ae2707d04ee1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "vt"
  call: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4e3d1c926843dcc8ff47061bbd7143a2755899f3", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x7f0e75c5151d0938eaa9ab8a30f9ddbd74c4ebef", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  has: "0000000000000000000000004e3d1c926843dcc8ff47061bbd7143a2755899f30000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000007f0e75c5151d0938eaa9ab8a30f9ddbd74c4ebef000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  bytecode: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xfea1594bca6a3a73f1721bb33276ae2707d04ee1"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  data: "0xde523cf3"
  is: "0x0000000000000000000000001adc1a2e95342a6d5ce16cc6da42a9681edeb686"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x1adc1a2e95342a6d5ce16cc6da42a9681edeb686"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000920101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b1a9acc818d937a01eefaf9568bb8c71b9f6a007000000000000000000000000de43714400a92f6d9895f6aee5fa24b6de7b9a05"
  says: "0x1adc1a2e wants one of its two modules, 0xde437144 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xde43714400a92f6d9895f6aee5fa24b6de7b9a05"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000920101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Sonic, 0xde437144 hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000920101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000920101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000fd9ec80e89fbaaa1a7c6821e87da88161e7545be"
  says: "for a message from Sonic, 0x5777ee08 hands the check to 0xfd9ec80e"
  for:
  - evidence-2
- id: "step-5"
  call: "0xfd9ec80e89fbaaa1a7c6821e87da88161e7545be"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000920101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b600000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000001c8a2768a58e9761a6b45b7f771502588557301e000000000000000000000000fea1594bca6a3a73f1721bb33276ae2707d04ee1"
  says: "0xfd9ec80e wants one of its two modules, 0xfea1594b among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  fn: "owner()(address)"
  is: "0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x1c8a2768a58e9761a6b45b7f771502588557301e"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000004e3d1c926843dcc8ff47061bbd7143a2755899f30000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc0000000000000000000000007f0e75c5151d0938eaa9ab8a30f9ddbd74c4ebef000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a000000000000000000000000fea1594bca6a3a73f1721bb33276ae2707d04ee1"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0xf794687a000000000000000000000000fea1594bca6a3a73f1721bb33276ae2707d04ee1"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x0720747cfc571579f4d182c394dea62fc16914b6"
  fn: "interchainSecurityModule()(address)"
  is: "0x1adc1a2e95342a6d5ce16cc6da42a9681edeb686"
  says: "the route 0x0720747c names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0x1adc1a2e95342a6d5ce16cc6da42a9681edeb686"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000009200000000000000000000000072659380a4e247fd14a0694f4144d099831e499e000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b6000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b1a9acc818d937a01eefaf9568bb8c71b9f6a007000000000000000000000000de43714400a92f6d9895f6aee5fa24b6de7b9a05"
  says: "for a message from Sonic to it, 0x1adc1a2e passes the check on to 0xde437144"
  for:
  - notes
- id: "sw-path-2"
  call: "0xde43714400a92f6d9895f6aee5fa24b6de7b9a05"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000009200000000000000000000000072659380a4e247fd14a0694f4144d099831e499e000000010000000000000000000000000720747cfc571579f4d182c394dea62fc16914b6000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Sonic to it, 0xde437144 passes the check on to 0x9890de74, the Mailbox's default module"
  for:
  - notes
- id: setter-owner
  call: '0x0720747cfc571579f4d182c394dea62fc16914b6'
  data: '0x0e72cc06000000000000000000000000fea1594bca6a3a73f1721bb33276ae2707d04ee1'
  from: '0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd'
  is: 0x
  says: the owner can point the route at another module
  for:
  - justification
  - action
  - notes
- id: setter-other
  call: '0x0720747cfc571579f4d182c394dea62fc16914b6'
  data: '0x0e72cc06000000000000000000000000fea1594bca6a3a73f1721bb33276ae2707d04ee1'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: owner-code
  code: '0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-sent
  nonce: '0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: "relayer"
  call: "0xb1a9acc818d937a01eefaf9568bb8c71b9f6a007"
  fn: "trustedRelayer()(address)"
  is: "0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd"
  says: "the route's other module trusts one named relayer account"
  for:
  - notes
- id: owner-de437144
  call: '0xde43714400a92f6d9895f6aee5fa24b6de7b9a05'
  fn: owner()(address)
  is: '0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd'
  says: the routing module 0xde437144 on the route's path is owned by 0xaeaf0efb
  for:
  - notes
- id: setter-de437144-owner
  call: '0xde43714400a92f6d9895f6aee5fa24b6de7b9a05'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000920000000000000000000000001c8a2768a58e9761a6b45b7f771502588557301e'
  from: '0xaeaf0efbd23d02a8241d9c5e643222d2f730d6dd'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-de437144-other
  call: '0xde43714400a92f6d9895f6aee5fa24b6de7b9a05'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000920000000000000000000000001c8a2768a58e9761a6b45b7f771502588557301e'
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
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000920000000000000000000000001c8a2768a58e9761a6b45b7f771502588557301e'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - justification
  - action
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000920000000000000000000000001c8a2768a58e9761a6b45b7f771502588557301e'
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
  note: "tools/verify_card.py, another model, from --prepare: Re-run on the node at block 26,700,000: every check holds. The module fixes 4 of 6 validators in code, the route path resolves to it, and one owner can switch every route to another module with one call (step 3, LOW)."
  claims: "e3069f63718295a55e0ee3c0a0419beae0476c6db09d083d844dd3633f058cc0"
related:
- contract-fea1594b-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Sonic is genuine: four of its six validators must have signed it with ECDSA. Eleven contracts trust it. A quantum attacker who derives four keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xfea1594bca6a3a73f1721bb33276ae2707d04ee1#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0x0720747cfc571579f4d182c394dea62fc16914b6) accepts messages from Sonic through this module.
- [A second module](https://etherscan.io/address/0x1c8a2768a58e9761a6b45b7f771502588557301e) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 11 of them reach this module, 1 through a module of their own. They hold no priced token. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. An aggregation module wants one of two: this module or 0x1c8a2768, with the same validators and the same threshold, so one key are enough for the route named above. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x562dfaac, controls (setDefaultIsm on the Mailbox), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xfea1594bca6a3a73f1721bb33276ae2707d04ee1: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
