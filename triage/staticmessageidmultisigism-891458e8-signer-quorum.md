---
id: staticmessageidmultisigism-891458e8-signer-quorum
format: 2
title: "Hyperlane module for Tron trusts three of four ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x891458e81a164d83932b9f9487211e336fdc2f8b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 17343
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
  call: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x28e00979336d4faef1eed9ac35ad3adc5e5ec5bd", "0x3c9a49f0e601c186e134aee2c75c482869dc0dc6", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  has: "00000000000000000000000028e00979336d4faef1eed9ac35ad3adc5e5ec5bd0000000000000000000000003c9a49f0e601c186e134aee2c75c482869dc0dc60000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  bytecode: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x891458e81a164d83932b9f9487211e336fdc2f8b"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x647c621ceb36853ef6a907e397adf18568e70543"
  data: "0xde523cf3"
  is: "0x000000000000000000000000be7612b23a793f5802b6da5f863275ce5b102298"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xbe7612b23a793f5802b6da5f863275ce5b102298"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000012b6653dc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000300000000000000000000000050723e9e809398deacb4f170b09978c2681bec9b0000000000000000000000007b39b0faa261185682411155894562e4e7ce0ecf000000000000000000000000ced5c5a62ff8dadcf2885a0a42b12684df03d628"
  says: "0xbe7612b2 wants three of its three modules, 0x7b39b0fa among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7b39b0faa261185682411155894562e4e7ce0ecf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000012b6653dc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Tron, 0x7b39b0fa hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000012b6653dc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000012b6653dc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e864bff963aca51004bcfafedbca309a655e006f"
  says: "for a message from Tron, 0x5777ee08 hands the check to 0xe864bff9"
  for:
  - evidence-2
- id: "step-5"
  call: "0xe864bff963aca51004bcfafedbca309a655e006f"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000012b6653dc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000647c621ceb36853ef6a907e397adf18568e7054300000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000662770e39bd9023c4a8f6b999b38812ac52993e1000000000000000000000000891458e81a164d83932b9f9487211e336fdc2f8b"
  says: "0xe864bff9 wants one of its two modules, 0x891458e8 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-647c62-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x647c621ceb36853ef6a907e397adf18568e70543"]
  is: "17358401627"
  says: "the route 0x647c621c holds 17,358.4016 USDT"
  for:
  - what
  - evidence-2
- id: "holds-4f7635-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4f7635a2f9795c10df260c2fc0a23e0f60b4829c"]
  is: "3378455"
  says: "the route 0x4f7635a2 holds 3.3785 USDT"
  for:
  - what
- id: "holds-db5a42-wbtc"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0xdb5a42547f91d94aeb54c8bfab8b99d1003ac3fe"]
  is: "4000"
  says: "the route 0xdb5a4254 holds 0.0000 WBTC"
  for:
  - what
- id: "can-change"
  call: "0x647c621ceb36853ef6a907e397adf18568e70543"
  fn: "owner()(address)"
  is: "0x3965ac3d295641e452e0ea896a086a9cd7c6c5b6"
  says: "the owner of the route, a Safe that needs three signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x662770e39bd9023c4a8f6b999b38812ac52993e1"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000028e00979336d4faef1eed9ac35ad3adc5e5ec5bd0000000000000000000000003c9a49f0e601c186e134aee2c75c482869dc0dc60000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
- contract-891458e8-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Tron is genuine: three of its four validators must have signed it with ECDSA. Nine contracts trust it, and they hold about $17,300. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x891458e81a164d83932b9f9487211e336fdc2f8b#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x647c621ceb36853ef6a907e397adf18568e70543) holds 17,358.40 USDT and accepts messages from Tron through this module.
- [A second module](https://etherscan.io/address/0x662770e39bd9023c4a8f6b999b38812ac52993e1) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 9 of them reach this module, 3 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x647c621c 17,358.40 USDT; 0x4f7635a2 3.38 USDT; 0xdb5a4254 0.0000 WBTC). 1 of them holds a token with no price here: 678,646.99 WILC. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. An aggregation module wants one of two: this module or 0x662770e3, with the same validators and the same threshold, so three keys are enough for the largest route. 1 route also caps the amount with a rate limit (0x647c621c). Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x891458e81a164d83932b9f9487211e336fdc2f8b: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
