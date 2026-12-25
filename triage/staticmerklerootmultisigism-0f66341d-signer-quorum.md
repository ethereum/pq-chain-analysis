---
id: staticmerklerootmultisigism-0f66341d-signer-quorum
format: 2
title: "Hyperlane module for chain 626 trusts three of three ECDSA validator keys"
status: candidate
severity: LOW
justification: "Three forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0f66341da0e5ff2959c0877b14f4c34b0d32dfcb"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0f66341da0e5ff2959c0877b14f4c34b0d32dfcb#code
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
  call: "0x0f66341da0e5ff2959c0877b14f4c34b0d32dfcb"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x19f8d12896cc59fe8b8a22eaee30dd41eed29b65", "0x31d0aa53e7ed9f22b4adfdaa35d2ee0f87f525bf", "0xd0580422b83e07ab502f79736bd2e62a8e9f5b06"], 3]
  says: "the module names 3 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x0f66341da0e5ff2959c0877b14f4c34b0d32dfcb"
  has: "00000000000000000000000019f8d12896cc59fe8b8a22eaee30dd41eed29b6500000000000000000000000031d0aa53e7ed9f22b4adfdaa35d2ee0f87f525bf000000000000000000000000d0580422b83e07ab502f79736bd2e62a8e9f5b06"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x0f66341da0e5ff2959c0877b14f4c34b0d32dfcb"
  has: "733904bcf13fcba7c8d0849cf344d453fc0f53cb02"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x0f66341da0e5ff2959c0877b14f4c34b0d32dfcb"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xdd81a215d65120e783528dec7d784b3f72d9ef87"
  data: "0xde523cf3"
  is: "0x000000000000000000000000f5f5c3b93fd14557b687f67a0e33cebbcea9be2e"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xf5f5c3b93fd14557b687f67a0e33cebbcea9be2e"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000272010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000dd81a215d65120e783528dec7d784b3f72d9ef8700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000f66341da0e5ff2959c0877b14f4c34b0d32dfcb00000000000000000000000032f364e6a2eb45007935acd5d2dd0091d23c8297"
  says: "0xf5f5c3b9 wants two of its two modules, 0x0f66341d among them"
  for:
  - evidence-2
- id: "mints"
  call: "0xdd81a215d65120e783528dec7d784b3f72d9ef87"
  fn: "symbol()(string)"
  is: "kb-KDA"
  says: "the token the route mints"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xdd81a215d65120e783528dec7d784b3f72d9ef87"
  fn: "owner()(address)"
  is: "0x731aa99431a5a69a80a264fc91bd0693aed60166"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0xdd81a215d65120e783528dec7d784b3f72d9ef87"
  data: "0x0e72cc060000000000000000000000000f66341da0e5ff2959c0877b14f4c34b0d32dfcb"
  from: "0x731aa99431a5a69a80a264fc91bd0693aed60166"
  is: "0x"
  says: "the owner of the route 0xdd81a215 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xdd81a215d65120e783528dec7d784b3f72d9ef87"
  data: "0x0e72cc060000000000000000000000000f66341da0e5ff2959c0877b14f4c34b0d32dfcb"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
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

This Hyperlane module decides whether a message from chain 626 is genuine: all three of its validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives three keys can fake a message and mint kb-KDA.

## Evidence

- [The module](https://etherscan.io/address/0x0f66341da0e5ff2959c0877b14f4c34b0d32dfcb#code) names its three validators and the threshold of three in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0xdd81a215d65120e783528dec7d784b3f72d9ef87) mints kb-KDA and accepts messages from chain 626 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. One of them mints a token on a message, which no price here counts: kb-KDA. No second module can pass the same messages, so the threshold that counts for the route is three. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x731aa994, controls (setInterchainSecurityModule on 0xdd81a215).

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x0f66341da0e5ff2959c0877b14f4c34b0d32dfcb: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
