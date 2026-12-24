---
id: staticmessageidmultisigism-b206d4a2-signer-quorum
format: 2
title: "Hyperlane module for Avalanche trusts three of four ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 72225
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
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4488dbc191c39ae026b4a1fdb2aefe21960226d5", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x74de235ace64fa8a3d5e3d5e414360888e655c62", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  has: "0000000000000000000000004488dbc191c39ae026b4a1fdb2aefe21960226d50000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000074de235ace64fa8a3d5e3d5e414360888e655c62000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  bytecode: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "0xa6ee6d81 wants one of its two modules, 0x7ff375ef among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Avalanche, 0x7ff375ef hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000008ee4cf34afa7191841da1ae60fd51872afbc8546"
  says: "for a message from Avalanche, 0x5777ee08 hands the check to 0x8ee4cf34"
  for:
  - evidence-2
- id: "step-5"
  call: "0x8ee4cf34afa7191841da1ae60fd51872afbc8546"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000062750269c37cf8d71128723a14f79281b4ea12f000000000000000000000000b206d4a298abe1a27ac7e13876c6ebdc4c14bac8"
  says: "0x8ee4cf34 wants one of its two modules, 0xb206d4a2 among them"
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
- id: "holds-c3f8b3-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc3f8b34587eb403fc30a161d6a35cb724a3b273e"]
  is: "7293918734"
  says: "the route 0xc3f8b345 holds 7,293.9187 USDC"
  for:
  - what
- id: "holds-fc2944-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfc2944e9f1d57ce82aed05922887dd660404e50b"]
  is: "2363023564"
  says: "the route 0xfc2944e9 holds 2,363.0236 USDC"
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
  call: "0x062750269c37cf8d71128723a14f79281b4ea12f"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000004488dbc191c39ae026b4a1fdb2aefe21960226d50000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a3600000000000000000000000074de235ace64fa8a3d5e3d5e414360888e655c62000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
- contract-b206d4a2-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Avalanche is genuine: three of its four validators must have signed it with ECDSA. 24 contracts trust it, and they hold about $72,200. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xe1de9910fe71cc216490ac7fcf019e13a34481d7) holds 60,340.07 USDC and accepts messages from Avalanche through this module.
- [A second module](https://etherscan.io/address/0x062750269c37cf8d71128723a14f79281b4ea12f) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 24 of them reach this module, 3 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xe1de9910 60,340.07 USDC; 0xc3f8b345 7,293.92 USDC; 0xfc2944e9 2,363.02 USDC; 0x460c6e3d 2,049.41 USDC; 0x78ac7fec 93.82 USDC; 0x7e5db36f 83.09 USDC; 0x04c26a1e 9.01 USDC). 4 of them hold a token with no price here: 48,388,301.84 LITKEY, 31,180,916.32 deUSD, 110,251,007.79 UNDEAD, 2.03 LUMIA. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 3 of them mint a token on a message, which no price here counts: hMERK, hMERK, HyperlaneRun. An aggregation module wants one of two: this module or 0x06275026, with the same validators and the same threshold, so three keys are enough for the largest route. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xb206d4a298abe1a27ac7e13876c6ebdc4c14bac8: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
