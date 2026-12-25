---
id: staticmessageidmultisigism-95d6f544-signer-quorum
format: 2
title: "Hyperlane module for World Chain trusts three of five ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; each route's owner can name another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x95d6f544c89d4ee713a0397a7f46570d96c8fa11#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 60717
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
  call: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0x698810f8ae471f7e34860b465aeeb03df407be47", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03", "0xc1545f9fe903736b2e438b733740bd3516486da5", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  has: "0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000698810f8ae471f7e34860b465aeeb03df407be47000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c1545f9fe903736b2e438b733740bd3516486da5000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
  bytecode: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x95d6f544c89d4ee713a0397a7f46570d96c8fa11"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000001e0010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ff375ef23c1e6e4a46c53766d2eed62ceffe54b000000000000000000000000a61604fb6a247dd5c1f8395c81f104b1a72bf61d"
  says: "0xa6ee6d81 wants one of its two modules, 0x7ff375ef among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7ff375ef23c1e6e4a46c53766d2eed62ceffe54b"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000001e0010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000009890de74337228ffbef0a4d512ea1e77d8e97d61"
  says: "for a message from World Chain, 0x7ff375ef hands the check to 0x9890de74"
  for:
  - evidence-2
- id: "step-3"
  call: "0x9890de74337228ffbef0a4d512ea1e77d8e97d61"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000001e0010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-4"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000001e0010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000d61aa10bc5070962e679fc10bfd9b4b315f9cb0e"
  says: "for a message from World Chain, 0x5777ee08 hands the check to 0xd61aa10b"
  for:
  - evidence-2
- id: "step-5"
  call: "0xd61aa10bc5070962e679fc10bfd9b4b315f9cb0e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000001e0010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e1de9910fe71cc216490ac7fcf019e13a34481d700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000095d6f544c89d4ee713a0397a7f46570d96c8fa11000000000000000000000000afdc0567489621eb5a8efb665e7fd5260e0fbd17"
  says: "0xd61aa10b wants one of its two modules, 0x95d6f544 among them"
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
- id: "holds-dbd060-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xdbd0609c918154c1fabda5ee74d8e0aef95eea9c"]
  is: "239677989813686670"
  says: "the route 0xdbd0609c holds 0.2397 ETH"
  for:
  - what
- id: "holds-04c26a-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x04c26a1efb87d5ac9ee6179754b4cddc61fc11d5"]
  is: "9006271"
  says: "the route 0x04c26a1e holds 9.0063 USDC"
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
  call: "0xafdc0567489621eb5a8efb665e7fd5260e0fbd17"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000698810f8ae471f7e34860b465aeeb03df407be47000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03000000000000000000000000c1545f9fe903736b2e438b733740bd3516486da5000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f"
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
- contract-95d6f544-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from World Chain is genuine: three of its five validators must have signed it with ECDSA. 17 contracts trust it, and they hold about $60,700. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x95d6f544c89d4ee713a0397a7f46570d96c8fa11#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xe1de9910fe71cc216490ac7fcf019e13a34481d7) holds 60,340.07 USDC and accepts messages from World Chain through this module.
- [A second module](https://etherscan.io/address/0xafdc0567489621eb5a8efb665e7fd5260e0fbd17) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 17 of them reach this module, 4 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xe1de9910 60,340.07 USDC; 0xdbd0609c 0.2397 ETH; 0x04c26a1e 9.01 USDC; 0x7dac480d 0.0028 ETH). 1 of them holds a token with no price here: 235,338.52 deUSD. Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. 2 of them mint a token on a message, which no price here counts: hMERK, hMERK. An aggregation module wants one of two: this module or 0xafdc0567, with the same validators and the same threshold, so three keys are enough for the largest route. 3 of the route and chain pairs also want a second committee (0x56394539); there four keys are needed in all. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x95d6f544c89d4ee713a0397a7f46570d96c8fa11: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
