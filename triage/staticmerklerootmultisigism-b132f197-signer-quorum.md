---
id: staticmerklerootmultisigism-b132f197-signer-quorum
format: 2
title: "Hyperlane module for HyperEVM trusts two of three ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Two forged keys pass any message; the Mailbox's owner can change the default module, and a route can name its own."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb132f197e02acf6f7654376856acdb680c4bc9b9"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb132f197e02acf6f7654376856acdb680c4bc9b9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 1063802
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
  call: "0xb132f197e02acf6f7654376856acdb680c4bc9b9"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x04d949c615c9976f89595ddcb9008c92f8ba7278", "0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xb132f197e02acf6f7654376856acdb680c4bc9b9"
  has: "00000000000000000000000004d949c615c9976f89595ddcb9008c92f8ba72780000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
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
  bytecode: "0xb132f197e02acf6f7654376856acdb680c4bc9b9"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xb132f197e02acf6f7654376856acdb680c4bc9b9"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003e701010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003e701010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000313230333b25ae66ad0299edff4b1487c5ee5267"
  says: "for a message from HyperEVM, 0x5777ee08 hands the check to 0x31323033"
  for:
  - evidence-2
- id: "step-3"
  call: "0x313230333b25ae66ad0299edff4b1487c5ee5267"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000003e701010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000038d447694f5c1f773ae3132cf93bf30b7ec1fa5a00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b132f197e02acf6f7654376856acdb680c4bc9b9000000000000000000000000c81a345004b8d3d681b271bf0f5b37a2ae99123e"
  says: "0x31323033 wants one of its two modules, 0xb132f197 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-38d447-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a"]
  is: "513485582361178691217"
  says: "the route 0x38d44769 holds 513.4856 ETH"
  for:
  - what
  - evidence-2
- id: "holds-20cdc8-wbtc"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x20cdc85778b732073f7eecef3df25c0d310f8772"]
  is: "239755562"
  says: "the route 0x20cdc857 holds 2.3976 WBTC"
  for:
  - what
- id: "holds-691208-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x6912088890254e69970baedb03284fb3d8fbcda0"]
  is: "63900759705"
  says: "the route 0x69120888 holds 63,900.7597 USDC"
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
  call: "0xc81a345004b8d3d681b271bf0f5b37a2ae99123e"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000004d949c615c9976f89595ddcb9008c92f8ba72780000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a36000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of two"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-b132f197-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from HyperEVM is genuine: two of its three validators must have signed it with ECDSA. 32 contracts trust it, and they hold about $1,060,000. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xb132f197e02acf6f7654376856acdb680c4bc9b9#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0x38d447694f5c1f773ae3132cf93bf30b7ec1fa5a) holds 513.4856 ETH and accepts messages from HyperEVM through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0xc81a345004b8d3d681b271bf0f5b37a2ae99123e) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 32 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x38d44769 513.4856 ETH; 0x20cdc857 2.3976 WBTC; 0x69120888 63,900.76 USDC; 0xe1de9910 60,340.07 USDC; 0x9a3beed3 10.5088 ETH; 0xf6ff77f2 6,395.85 USDT; 0xdbd0609c 0.2397 ETH). 1 of them holds a token with no price here: 253,222.05 DIME. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 3 of them mint a token on a message, which no price here counts: ALEO, NES, sUSN. An aggregation module wants one of two: this module or 0xc81a3450, with the same validators and the same threshold, so two keys are enough for the largest route. 1 route also caps the amount with a rate limit (0x863f08a3). Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xb132f197e02acf6f7654376856acdb680c4bc9b9: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
