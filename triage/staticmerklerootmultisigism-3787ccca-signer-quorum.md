---
id: staticmerklerootmultisigism-3787ccca-signer-quorum
format: 2
title: "Hyperlane module for Fraxtal trusts three of four ECDSA validator keys"
status: candidate
severity: MEDIUM
justification: "Three forged keys pass any message; the Mailbox's owner can change the default module, and a route can name its own."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3787cccaece8c3272e961c73fead2e36573d7fad"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3787cccaece8c3272e961c73fead2e36573d7fad#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 378
  whose: users
  basis: "escrow"
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the routes to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x3787cccaece8c3272e961c73fead2e36573d7fad"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x0d4c1394a255568ec0ecd11795b28d1bda183ca4", "0x1c3c3013b863cf666499da1a61949ae396e3ab82", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xa5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"], 3]
  says: "the module names 4 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x3787cccaece8c3272e961c73fead2e36573d7fad"
  has: "0000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000001c3c3013b863cf666499da1a61949ae396e3ab820000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x3787cccaece8c3272e961c73fead2e36573d7fad"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x3787cccaece8c3272e961c73fead2e36573d7fad"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xdbd0609c918154c1fabda5ee74d8e0aef95eea9c"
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
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000fc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dbd0609c918154c1fabda5ee74d8e0aef95eea9c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000123039db6c480f8383e2c6bc6e164233aac94f880000000000000000000000005777ee08c03e71a7381166d263bd67319a323adf"
  says: "0x9890de74 wants two of its two modules, 0x5777ee08 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5777ee08c03e71a7381166d263bd67319a323adf"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000fc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dbd0609c918154c1fabda5ee74d8e0aef95eea9c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000df49e296a14ab72ebc3aca7d37102e7b117ffb5d"
  says: "for a message from Fraxtal, 0x5777ee08 hands the check to 0xdf49e296"
  for:
  - evidence-2
- id: "step-3"
  call: "0xdf49e296a14ab72ebc3aca7d37102e7b117ffb5d"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000fc010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dbd0609c918154c1fabda5ee74d8e0aef95eea9c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000003787cccaece8c3272e961c73fead2e36573d7fad000000000000000000000000b40c52ccd1f4dd19b681afecbe28e79ac541e313"
  says: "0xdf49e296 wants one of its two modules, 0x3787ccca among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-dbd060-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xdbd0609c918154c1fabda5ee74d8e0aef95eea9c"]
  is: "239677989813686670"
  says: "the route 0xdbd0609c holds 0.2397 ETH"
  for:
  - what
  - evidence-2
- id: "holds-7dac48-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7dac480d20f322d2ef108a59a465ccb5749371c4"]
  is: "2790000000000000"
  says: "the route 0x7dac480d holds 0.0028 ETH"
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
  call: "0xb40c52ccd1f4dd19b681afecbe28e79ac541e313"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000040000000000000000000000000d4c1394a255568ec0ecd11795b28d1bda183ca40000000000000000000000001c3c3013b863cf666499da1a61949ae396e3ab820000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000a5962efa3ec138bf7ca8f7fde86b7ee32e24bf03"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Hyperlane module decides whether a message from Fraxtal is genuine: three of its four validators must have signed it with ECDSA. Ten contracts trust it, and they hold about $378. A quantum attacker who derives three keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x3787cccaece8c3272e961c73fead2e36573d7fad#code) names its four validators and the threshold of three in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xdbd0609c918154c1fabda5ee74d8e0aef95eea9c) holds 0.2397 ETH and accepts messages from Fraxtal through this module, the Mailbox's default for that chain.
- [A second module](https://etherscan.io/address/0xb40c52ccd1f4dd19b681afecbe28e79ac541e313) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 10 of them reach this module, 6 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xdbd0609c 0.2397 ETH; 0x7dac480d 0.0028 ETH). Hyperlane's interchain account routers follow the same default module, so a faked message can also act for the accounts they made here; those aren't counted. Don't add this value to others: the same routes already stand behind contract-eb2a48dd-hyperlane-multisig-ism-validators. The card of 0xb40c52cc counts the same routes. 3 of them mint a token on a message, which no price here counts: hMERK, hMERK, HyperlaneRun. An aggregation module wants one of two: this module or 0xb40c52cc, with the same validators and the same threshold, so three validator keys are enough for the largest route. 4 of the route and chain pairs also want a second committee (0x675d4117, 0x7499dbb1); there four keys are needed in all. Rated MEDIUM (exposure rubric, step 3): the routes' owners or the Mailbox's owner can switch to another module.

### Checks

- eth_getCode at block 26,700,000: 310 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x3787cccaece8c3272e961c73fead2e36573d7fad: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
