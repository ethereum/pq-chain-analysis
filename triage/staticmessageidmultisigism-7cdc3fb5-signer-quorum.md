---
id: staticmessageidmultisigism-7cdc3fb5-signer-quorum
format: 2
title: "Hyperlane module for Mode trusts three of five ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; the Mailbox's owner can change the default module, and a route can name its own."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7cdc3fb5b7b96a8b42855a0e5e698a6c827ef6ab"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7cdc3fb5b7b96a8b42855a0e5e698a6c827ef6ab#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 64282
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
  call: "0x7cdc3fb5b7b96a8b42855a0e5e698a6c827ef6ab"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x485a4f0009d9afbbf44521016f9b8cdd718e36ea", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x65c140e3a05f33192384affef985696fe3cdde42", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x7cdc3fb5b7b96a8b42855a0e5e698a6c827ef6ab"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca4000000000000000000000000485a4f0009d9afbbf44521016f9b8cdd718e36ea0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000065c140e3a05f33192384affef985696fe3cdde42000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  bytecode: "0x7cdc3fb5b7b96a8b42855a0e5e698a6c827ef6ab"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x7cdc3fb5b7b96a8b42855a0e5e698a6c827ef6ab"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000868b0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000868b0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d927917eb30ac4be2555ebaf57330e74e702bd0a"
  says: "for a message from Mode, 0x5777ee08 hands the check to 0xd927917e"
  for:
  - evidence-2
- id: "step-3"
  call: "0xd927917eb30ac4be2555ebaf57330e74e702bd0a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000868b0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000006912088890254e69970baedb03284fb3d8fbcda000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007cdc3fb5b7b96a8b42855a0e5e698a6c827ef6ab000000000000000000000000ff3798c3a8478f1f16f4f23ea46927a3dfc0f9db"
  says: "0xd927917e wants one of its two modules, 0x7cdc3fb5 among them"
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
- id: "holds-dbd060-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xdbd0609c918154c1fabda5ee74d8e0aef95eea9c"]
  is: "239677989813686670"
  says: "the route 0xdbd0609c holds 0.2397 ETH"
  for:
  - what
- id: "holds-d17c7e-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xd17c7e32a2d3bb76234925bee159ac18a43e8322"]
  is: "6000000000000000"
  says: "the route 0xd17c7e32 holds 0.0060 ETH"
  for:
  - what
- id: "can-change"
  call: "0xc005dc82818d67af737725bd4bf75435d065d239"
  fn: "owner()(address)"
  is: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs six signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xff3798c3a8478f1f16f4f23ea46927a3dfc0f9db"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca4000000000000000000000000485a4f0009d9afbbf44521016f9b8cdd718e36ea0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc00000000000000000000000065c140e3a05f33192384affef985696fe3cdde42000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-7cdc3fb5-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Mode is genuine: three of its five validators must have signed it with ECDSA. 23 contracts trust it, and they hold about $64,300. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x7cdc3fb5b7b96a8b42855a0e5e698a6c827ef6ab#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x6912088890254e69970baedb03284fb3d8fbcda0) holds 63,900.76 USDC and accepts messages from Mode through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0xff3798c3a8478f1f16f4f23ea46927a3dfc0f9db) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 23 of them reach this module, 7 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x69120888 63,900.76 USDC; 0xdbd0609c 0.2397 ETH; 0xd17c7e32 0.0060 ETH; 0x7dac480d 0.0028 ETH; 0x4f7635a2 3.38 USDT). 1 of them holds a token with no price here: 253,222.05 DIME. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 2 of them mint a token on a message, which no price here counts: hMERK, hMERK. An aggregation module wants one of two: this module or 0xff3798c3, with the same validators and the same threshold, so three keys are enough for the largest route. 3 of the route and chain pairs also want a second committee (0x50fa00d5, 0x60b1d58b, 0x942451c3); there four keys are needed in all. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x7cdc3fb5b7b96a8b42855a0e5e698a6c827ef6ab: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
