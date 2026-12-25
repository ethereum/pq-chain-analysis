---
id: staticmerklerootmultisigism-97c8e7f6-signer-quorum
format: 2
title: "Hyperlane module for Base trusts three of five ECDSA validator keys"
status: candidate
severity: LOW
justification: "Three forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x97c8e7f68a49960e0de50d4e6e808b95417a0715"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x97c8e7f68a49960e0de50d4e6e808b95417a0715#code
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
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x97c8e7f68a49960e0de50d4e6e808b95417a0715"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x34a14934d7c18a21440b59dfe9bf132ce601457d", "0x5450447aee7b544c462c9352bef7cad049b0c2dc", "0xb8cf45d7bab79c965843206d5f4d83bb866d6e86", "0xb9453d675e0fa3c178a17b4ce1ad5b1a279b3af9", "0xe957310e17730f29862e896709cce62d24e4b773"], 3]
  says: "the module names 5 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x97c8e7f68a49960e0de50d4e6e808b95417a0715"
  has: "00000000000000000000000034a14934d7c18a21440b59dfe9bf132ce601457d0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000b8cf45d7bab79c965843206d5f4d83bb866d6e86000000000000000000000000b9453d675e0fa3c178a17b4ce1ad5b1a279b3af9000000000000000000000000e957310e17730f29862e896709cce62d24e4b773"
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
  bytecode: "0x97c8e7f68a49960e0de50d4e6e808b95417a0715"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x97c8e7f68a49960e0de50d4e6e808b95417a0715"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xe0d19eb19dbefe967a41ff7b650434b1c85011fc"
  data: "0xde523cf3"
  is: "0x000000000000000000000000255e1b6eca490812331c1d836f37f21aa7be88c9"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x255e1b6eca490812331c1d836f37f21aa7be88c9"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000004fb30f7030876def7a0f57f816a5558a9e4ac4c6000000000000000000000000da27a1aa43333b1446d2d200ca31ce6b7ca442fe"
  says: "0x255e1b6e wants two of its two modules, 0xda27a1aa among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xda27a1aa43333b1446d2d200ca31ce6b7ca442fe"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e4e5b614046ea85ed04015756ef9cab876f4a0ef"
  says: "for a message from Base, 0xda27a1aa hands the check to 0xe4e5b614"
  for:
  - evidence-2
- id: "step-3"
  call: "0xe4e5b614046ea85ed04015756ef9cab876f4a0ef"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100002105010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000e0d19eb19dbefe967a41ff7b650434b1c85011fc00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000005bdfda33f5a1f81b6a526aeb2fc413a6523a116d00000000000000000000000097c8e7f68a49960e0de50d4e6e808b95417a0715"
  says: "0xe4e5b614 wants one of its two modules, 0x97c8e7f6 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0xe0d19eb19dbefe967a41ff7b650434b1c85011fc"
  fn: "owner()(address)"
  is: "0xaced1b5e8b5ffe49b74e93b2c5ff1504558b7fd9"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000500000000000000000000000034a14934d7c18a21440b59dfe9bf132ce601457d0000000000000000000000005450447aee7b544c462c9352bef7cad049b0c2dc000000000000000000000000b8cf45d7bab79c965843206d5f4d83bb866d6e86000000000000000000000000b9453d675e0fa3c178a17b4ce1ad5b1a279b3af9000000000000000000000000e957310e17730f29862e896709cce62d24e4b773"
  says: "the second module, with the same validators and a threshold of three"
  for:
  - evidence-3
- id: "sw-1"
  call: "0xda27a1aa43333b1446d2d200ca31ce6b7ca442fe"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000210500000000000000000000000097c8e7f68a49960e0de50d4e6e808b95417a0715"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the routing module 0xda27a1aa names another module there for Base in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xda27a1aa43333b1446d2d200ca31ce6b7ca442fe"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000210500000000000000000000000097c8e7f68a49960e0de50d4e6e808b95417a0715"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xff641195ef1a21784cc2346cce932ca3192a6a78"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000210500000000000000000000000097c8e7f68a49960e0de50d4e6e808b95417a0715"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the routing module 0xff641195 names another module there for Base in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-ism"
  call: "0x6e34d5f4e90ac603e4d832282a4696219e742480"
  fn: "interchainSecurityModule()(address)"
  is: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  says: "the route 0x6e34d5f4 names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xf5b0e5dbc75982a44025253612f98fbab146d161"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000021050000000000000000000000002e30e4c9bdb5a45e99b9cd9c9acdf11da55f95f4000000010000000000000000000000006e34d5f4e90ac603e4d832282a4696219e742480000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000162c202229268970f06480beed0e8a82725a5b60000000000000000000000000ff641195ef1a21784cc2346cce932ca3192a6a78"
  says: "for a message from Base to it, 0xf5b0e5db passes the check on to 0xff641195"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Hyperlane module decides whether a message from Base is genuine: three of its five validators must have signed it with ECDSA. Two contracts trust it. A quantum attacker who derives three keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x97c8e7f68a49960e0de50d4e6e808b95417a0715#code) names its five validators and the threshold of three in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0xe0d19eb19dbefe967a41ff7b650434b1c85011fc) accepts messages from Base through this module.
- [A second module](https://etherscan.io/address/0x5bdfda33f5a1f81b6a526aeb2fc413a6523a116d) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x5bdfda33, with the same validators and the same threshold, so three validator keys are enough for the route named above. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x562dfaac, controls (set on the routing modules 0xda27a1aa and 0xff641195), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x97c8e7f68a49960e0de50d4e6e808b95417a0715: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
