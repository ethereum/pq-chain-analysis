---
id: staticmerklerootmultisigism-03532f62-signer-quorum
format: 2
title: "Hyperlane module for Arbitrum trusts one of two ECDSA validator keys"
status: candidate
severity: LOW
justification: "Four forged keys pass a message, but it mints nothing; Renzo's Safe, the token's owner, holds the limit at zero."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x03532f6265fdfc0c641e3d62c5522870a216bec0"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03532f6265fdfc0c641e3d62c5522870a216bec0#code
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
action: "Keep the old routes' mint limit at zero; new routes should use a module that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x03532f6265fdfc0c641e3d62c5522870a216bec0"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xc27032c6bbd48c20005f552af3aaa0dbf14260f3", "0x9bccfad3bd12ef0ee8ae839dd9ed7835bccadc9d"], 1]
  says: "the module names 2 validators and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x03532f6265fdfc0c641e3d62c5522870a216bec0"
  has: "000000000000000000000000c27032c6bbd48c20005f552af3aaa0dbf14260f30000000000000000000000009bccfad3bd12ef0ee8ae839dd9ed7835bccadc9d"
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
  bytecode: "0x03532f6265fdfc0c641e3d62c5522870a216bec0"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x03532f6265fdfc0c641e3d62c5522870a216bec0"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"
  data: "0xde523cf3"
  is: "0x000000000000000000000000a1cd40aeb1f4c0f8f4be5bd0c11edc18d7156a62"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xa1cd40aeb1f4c0f8f4be5bd0c11edc18d7156a62"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b10101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000b386cae2851e954b52d10aee4ba8ccdc11463e100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000068c2181ecc6c64a0ed6cfddd356b173be20234e0000000000000000000000002377f54245e42901051d7621dbc2112ba5fc29cb"
  says: "0xa1cd40ae wants two of its two modules, 0x068c2181 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x068c2181ecc6c64a0ed6cfddd356b173be20234e"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b10101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000b386cae2851e954b52d10aee4ba8ccdc11463e100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000f92209d195a2a630dd0e251c4fd45197b75a66d"
  says: "for a message from Arbitrum, 0x068c2181 hands the check to 0x0f92209d"
  for:
  - evidence-2
- id: "step-3"
  call: "0x0f92209d195a2a630dd0e251c4fd45197b75a66d"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b10101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000000b386cae2851e954b52d10aee4ba8ccdc11463e100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000000da79f71664342b9855d758eaf18f359f92c75f100000000000000000000000003532f6265fdfc0c641e3d62c5522870a216bec0"
  says: "0x0f92209d wants one of its two modules, 0x03532f62 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000001"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x0da79f71664342b9855d758eaf18f359f92c75f1"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000c27032c6bbd48c20005f552af3aaa0dbf14260f30000000000000000000000009bccfad3bd12ef0ee8ae839dd9ed7835bccadc9d"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "mint-limit-1"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args: ["0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"]
  is: 0
  says: "the route 0x0b386cae may mint nothing"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: "dead-owner-1"
  call: "0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000001"
  says: "the route 0x0b386cae's owner is address 1, so nobody can name another module"
  for:
  - notes
- id: "mint-limit-2"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  fn: "mintingMaxLimitOf(address)(uint256)"
  args: ["0xdff621f952c23972dfd3a9e5d7b9f6339e9c078b"]
  is: 0
  says: "the route 0xdff621f9 may mint nothing"
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: "dead-owner-2"
  call: "0xdff621f952c23972dfd3a9e5d7b9f6339e9c078b"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000001"
  says: "the route 0xdff621f9's owner is address 1, so nobody can name another module"
  for:
  - notes
- id: "refused"
  call: "0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"
  data: "0x56d5d475000000000000000000000000000000000000000000000000000000000000a4b10000000000000000000000001217441e6e8e960d065698317fe13594a5704f6900000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  reverts_with: "0x0b6842aa"
  says: "delivered by the Mailbox, a made-up message from Arbitrum for the smallest amount is refused"
  for:
  - what
  - evidence-2
  - notes
- id: "limit-setter"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  data: "0xa08d56540000000000000000000000000b386cae2851e954b52d10aee4ba8ccdc11463e100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  is: "0x"
  says: "Renzo's Safe sets each route's mint limit in one call"
  for:
  - justification
  - action
  - notes
- id: "limit-other"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  data: "0xa08d56540000000000000000000000000b386cae2851e954b52d10aee4ba8ccdc11463e100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "live-route"
  call: "0xc59336d8edda9722b4f1ec104007191ec16f7087"
  fn: "domains()(uint32[])"
  is: [42161, 8453, 81457, 56, 252, 59144, 34443, 10, 143, 57073, 196, 9745, 130, 988, 480]
  says: "Renzo's live route, with the chains it serves"
  for:
  - notes
- id: "old-chains-1"
  call: "0x0b386cae2851e954b52d10aee4ba8ccdc11463e1"
  fn: "domains()(uint32[])"
  is: [42161, 8453, 81457, 56, 252, 59144, 34443, 10]
  says: "the chains of the old route 0x0b386cae, all served by the live one"
  for:
  - notes
- id: "old-chains-2"
  call: "0xdff621f952c23972dfd3a9e5d7b9f6339e9c078b"
  fn: "domains()(uint32[])"
  is: [42161, 8453, 81457, 56, 59144, 34443, 10]
  says: "the chains of the old route 0xdff621f9, all served by the live one"
  for:
  - notes
- id: "token-owner"
  call: "0x2416092f143378750bb29b79ed961ab195cceea5"
  fn: "owner()(address)"
  is: "0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a"
  says: "Renzo's Safe owns the ezETH token that sets each route's mint limit"
  for:
  - justification
  - action
  - notes
- id: "dead-admin-1"
  call: "0x477614191c3ccf8e10a6d1291dbaf098d17497be"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000001"
  says: "address 1 owns the proxy admin of 0x0b386cae, so nobody can upgrade it"
  for:
  - notes
- id: "dead-admin-2"
  call: "0x319f5a1da75f72ac10a87d45af4789d6fdb9f170"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000001"
  says: "address 1 owns the proxy admin of 0xdff621f9, so nobody can upgrade it"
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

This Hyperlane module checks messages from Arbitrum to two old ezETH routes of Renzo: one of its two validators must sign with ECDSA, as must a second committee. An attacker with four keys can fake one, but it pays nothing: both routes may mint 0. A higher limit would let fakes mint ezETH.

## Evidence

- [The module](https://etherscan.io/address/0x03532f6265fdfc0c641e3d62c5522870a216bec0#code) names its two validators and the threshold of one in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x0b386cae2851e954b52d10aee4ba8ccdc11463e1) follows this module for messages from Arbitrum, but [its token](https://etherscan.io/address/0x2416092f143378750bb29b79ed961ab195cceea5) lets it mint nothing, so a made-up message is refused.
- [A second module](https://etherscan.io/address/0x0da79f71664342b9855d758eaf18f359f92c75f1) can pass the same messages in its place.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x0da79f71, with the same validators and the same threshold, so one validator key is enough for the route named above. 2 of the route and chain pairs also want a second committee (0x56842e28); there four keys are needed in all. Both routes are retired: the owner is address 1, so nobody can name another module, and the token's mint limit for them is 0, so every message is refused. Rated LOW (step 3 with R1/R2, the owner, 2026-12-25; the lead, #5187, 13:18 UTC): nobody can switch or upgrade the routes themselves, but Renzo's Safe 0xd1e66263 owns the ezETH token 0x2416092f that trusts them, and its setLimits holds their mint limit at 0, so nothing can be taken ($0). A raised limit would make them forgeable again; the same owner can set it back. Renzo's live route 0xc59336d8 serves every chain these two did, so the zero limit strands nobody there. Messages still in flight on the old routes weren't checked.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x03532f6265fdfc0c641e3d62c5522870a216bec0: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: filed for #5187; the lead ruled LOW at 13:18 UTC.
