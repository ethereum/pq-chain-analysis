---
id: staticmerklerootmultisigism-41d0b6d1-signer-quorum
format: 2
title: "Hyperlane module for Ink trusts three of five ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 67013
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
  call: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa40203b5301659f1e201848d92f5e81f64f206f5", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xff9c1e7b266a36eda0d9177d4236994d94819dc0"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a40203b5301659f1e201848d92f5e81f64f206f5000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000ff9c1e7b266a36eda0d9177d4236994d94819dc0"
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
  bytecode: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000def1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "0xa6ee6d81 wants one of its two modules, 0x7ff375ef among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000def1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from Ink, 0x7ff375ef hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000def1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000def1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000008faa65c1808e7dedccde0f482b939c4a39f8238e"
  says: "for a message from Ink, 0x5777ee08 hands the check to 0x8faa65c1"
  for:
  - evidence-2
- id: "step-5"
  call: "0x8faa65c1808e7dedccde0f482b939c4a39f8238e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000def1010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000041d0b6d171daacd35b65e7cfd37153f500aa9fd60000000000000000000000008d2a454c38599de222414ed73a8e207d0748cab1"
  says: "0x8faa65c1 wants one of its two modules, 0x41d0b6d1 among them"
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
- id: "holds-c92776-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xc927767cf7bddc5e8b996a0f957e5f22250a2f67"]
  is: "5573869749"
  says: "the route 0xc927767c holds 5,573.8697 USDC"
  for:
  - what
- id: "holds-af4f33-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xaf4f3329d271655a4287882310de25fb77dc0a14"]
  is: "720847602"
  says: "the route 0xaf4f3329 holds 720.8476 USDC"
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
  call: "0x8d2a454c38599de222414ed73a8e207d0748cab1"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a40203b5301659f1e201848d92f5e81f64f206f5000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000ff9c1e7b266a36eda0d9177d4236994d94819dc0"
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
- contract-41d0b6d1-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Ink is genuine: three of its five validators must have signed it with ECDSA. 39 contracts trust it, and they hold about $67,000. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xe1de9910fe71cc216490ac7fcf019e13a34481d7) holds 60,340.07 USDC and accepts messages from Ink through this module.
- [A second module](https://etherscan.io/address/0x8d2a454c38599de222414ed73a8e207d0748cab1) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 39 of them reach this module, 9 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xe1de9910 60,340.07 USDC; 0xc927767c 5,573.87 USDC; 0xaf4f3329 720.85 USDC; 0xdbd0609c 0.2397 ETH; 0x04c26a1e 9.01 USDC; 0x7dac480d 0.0028 ETH). 1 of them holds a token with no price here: 1 USDT. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 6 of them mint a token on a message, which no price here counts: hMERK, hMERK, BRETT, BRETT, BRETT, BRETT. An aggregation module wants one of two: this module or 0x8d2a454c, with the same validators and the same threshold, so three keys are enough for the largest route. 2 of the route and chain pairs also want a second committee (0x359885d8); there four keys are needed in all. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x41d0b6d171daacd35b65e7cfd37153f500aa9fd6: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
