---
id: staticmessageidmultisigism-ce0f3b22-signer-quorum
format: 2
title: "Hyperlane module for Paradex trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; its routes have two owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xce0f3b2266b000b2f88a1917245bc91030c51049#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 63890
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
  call: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc36fe08e2c06ca51f6c3523e54e33505b7aaba37"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c36fe08e2c06ca51f6c3523e54e33505b7aaba37"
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
  bytecode: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xce0f3b2266b000b2f88a1917245bc91030c51049"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x6912088890254e69970baedb03284fb3d8fbcda0"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000011ea3cf320101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000011ea3cf320101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000b3e7472225b63556196af4bfb09fcdd4ce4953e2"
  says: "for a message from Paradex, 0x5777ee08 hands the check to 0xb3e74722"
  for:
  - evidence-2
- id: "step-3"
  call: "0xb3e7472225b63556196af4bfb09fcdd4ce4953e2"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000011ea3cf320101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ce0f3b2266b000b2f88a1917245bc91030c51049000000000000000000000000d3471cfef0b0ddaeef99eba7bd28defb1bef5fda"
  says: "0xb3e74722 wants one of its two modules, 0xce0f3b22 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-691208-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6912088890254e69970baedb03284fb3d8fbcda0"]
  is: "63900759705"
  says: "the route 0x69120888 holds 63,900.7597 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - notes
- id: "twin"
  call: "0xd3471cfef0b0ddaeef99eba7bd28defb1bef5fda"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c36fe08e2c06ca51f6c3523e54e33505b7aaba37"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
- id: safe-threshold
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: getThreshold()(uint256)
  is: '6'
  says: the owner is a Safe that needs six signatures
  for:
  - notes
- id: safe-version
  call: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner is a Safe 1.3.0
  for:
  - notes
- id: route-handle
  source: '0x905d9368cf8a337c420bfb87705d2cdbb4e1c26a'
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
  source: '0x905d9368cf8a337c420bfb87705d2cdbb4e1c26a'
  file: contracts/client/Router.sol
  line: 102
  has: require(_router == _sender, "Enrolled router does not match sender");
  says: the route accepts a message only from its Mailbox and the enrolled sender
  for:
  - what
  - evidence-2
- id: route-pay
  source: '0x905d9368cf8a337c420bfb87705d2cdbb4e1c26a'
  file: contracts/token/HypERC20Collateral.sol
  has: wrappedToken.safeTransfer(_recipient, _amount);
  says: a delivered message pays the recipient from the route's balance
  for:
  - what
  - evidence-2
  line: 100
- id: mailbox-process
  source: '0x7b4d881c122a5e61adcffb56a2e3ce9927d53455'
  file: Mailbox.sol
  line: 13150
  has: ism.verify(_metadata, _message),
  says: the Mailbox delivers a message only after the recipient's module verifies it
  for:
  - what
  - evidence-2
- id: owner-5777ee08
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  fn: owner()(address)
  is: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  says: the routing module 0x5777ee08 on the route's path is owned by 0x562dfaac
  for:
  - notes
- id: setter-5777ee08-owner
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000001ea3cf32000000000000000000000000d3471cfef0b0ddaeef99eba7bd28defb1bef5fda'
  from: '0x562dfaac27a84be6c96273f5c9594da1681c0da7'
  is: 0x
  says: the routing module's owner can switch the route to another module with one call
  for:
  - notes
- id: setter-5777ee08-other
  call: '0x5777ee08c03e71a7381166d263bd67319a323adf'
  data: '0x4c0a2ffc000000000000000000000000000000000000000000000000000000001ea3cf32000000000000000000000000d3471cfef0b0ddaeef99eba7bd28defb1bef5fda'
  from: '0x2222222222222222222222222222222222222222'
  reverts: true
  says: another account cannot change it
  for:
  - notes
- id: "sw-1"
  call: "0x6912088890254e69970baedb03284fb3d8fbcda0"
  data: "0x0e72cc06000000000000000000000000ce0f3b2266b000b2f88a1917245bc91030c51049"
  from: "0xff57a3bb6465501c993acf8f3b29125a862661c0"
  is: "0x"
  says: "the owner of the route 0x69120888 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x6912088890254e69970baedb03284fb3d8fbcda0"
  data: "0x0e72cc06000000000000000000000000ce0f3b2266b000b2f88a1917245bc91030c51049"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x489386485fe9c79a3624ba5e46ae2852e7985b6e"
  data: "0x0e72cc06000000000000000000000000ce0f3b2266b000b2f88a1917245bc91030c51049"
  from: "0xcdc981ee32c3306f116e196c009152b6d0cea09a"
  is: "0x"
  says: "the owner of the route 0x48938648 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000006912088890254e69970baedb03284fb3d8fbcda00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000000000000000000000000000489386485fe9c79a3624ba5e46ae2852e7985b6e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000ff57a3bb6465501c993acf8f3b29125a862661c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000cdc981ee32c3306f116e196c009152b6d0cea09a"
  says: "who controls one route of each owner: 2 reads, no two owners the same"
  for:
  - justification
  - action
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
  claims: "870b3f3998809e48f8acce693d604c378a3731ebed2705d726514931195c0680"
- who: "siriusthemaster:reader-5374, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 26/26 checks ok at block 26700000: 0xce0f3b22 fixes 2 of 3 ECDSA validators; 2 independent route owners (MEDIUM)."
  claims: "07da2970723bd1436ffbc18519d6240cf2af129f00ad73cf89829c2fae49e64e"
related:
- contract-ce0f3b22-fixed-signer
---
## What happens

This Hyperlane module decides whether a message from Paradex is genuine: two of its three validators must have signed it with ECDSA. Four contracts trust it, and they hold about $63,900. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xce0f3b2266b000b2f88a1917245bc91030c51049#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x6912088890254e69970baedb03284fb3d8fbcda0) holds 63,900.76 USDC and accepts messages from Paradex through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0xd3471cfef0b0ddaeef99eba7bd28defb1bef5fda) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 4 of them reach this module. Value basis escrow: what those routes hold in ETH and priced tokens (0x69120888 63,900.76 USDC). 1 of them holds a token with no price here: 253,222.05 DIME. An aggregation module wants one of two: this module or 0xd3471cfe, with the same validators and the same threshold, so two keys are enough for the largest route. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Two independent owners would each have to act: 0xff57a3bb (3 routes), 0xcdc981ee. Hyperlane's Safe 0x562dfaac sets the Mailbox's default module, but it is outside the routes' administration and doesn't count.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xce0f3b2266b000b2f88a1917245bc91030c51049: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
