---
id: contract-5a3f49e0-signer-quorum
format: 2
title: "Hyperlane module for Celo trusts four of six ECDSA validator keys"
status: candidate
severity: LOW
justification: "Four forged keys pass any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5a3f49e0cbd9dee2987b59beace227a11100bf0f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5a3f49e0cbd9dee2987b59beace227a11100bf0f#code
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
  call: "0x5a3f49e0cbd9dee2987b59beace227a11100bf0f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x1f20274b1210046769d48174c2f0e7c25ca7d5c5", "0x3bc014bafa43f93d534aed34f750997cdffcf007", "0x6aea63b0be4679c1385c26a92a3ff8aa6a8379f2", "0xc0085e1a49bcc69e534272adb82c74c0e007e1ca", "0xd79d506d741fa735938f7b7847a926e34a6fe6b0", "0xe4a258bc61e65914c2a477b2a8a433ab4ebdf44b"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x5a3f49e0cbd9dee2987b59beace227a11100bf0f"
  has: "0000000000000000000000001f20274b1210046769d48174c2f0e7c25ca7d5c50000000000000000000000003bc014bafa43f93d534aed34f750997cdffcf0070000000000000000000000006aea63b0be4679c1385c26a92a3ff8aa6a8379f2000000000000000000000000c0085e1a49bcc69e534272adb82c74c0e007e1ca000000000000000000000000d79d506d741fa735938f7b7847a926e34a6fe6b0000000000000000000000000e4a258bc61e65914c2a477b2a8a433ab4ebdf44b"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x545c89c388e557114b743b4e04a803f9097d3174"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x5a3f49e0cbd9dee2987b59beace227a11100bf0f"
  has: "73545c89c388e557114b743b4e04a803f9097d3174"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x5a3f49e0cbd9dee2987b59beace227a11100bf0f"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  data: "0xde523cf3"
  is: "0x0000000000000000000000003ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x3ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4ec0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000b0a3826eac95e557f9137ed84a5489c574d30a47"
  says: "for a message from Celo, 0x3ef03aef hands the check to 0xb0a3826e"
  for:
  - evidence-2
- id: "step-2"
  call: "0xb0a3826eac95e557f9137ed84a5489c574d30a47"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4ec0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000002b867d8b9bd0155f991aa87bbfedd03768deca9f0000000000000000000000005a3f49e0cbd9dee2987b59beace227a11100bf0f"
  says: "0xb0a3826e wants one of its two modules, 0x5a3f49e0 among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  fn: "owner()(address)"
  is: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x2b867d8b9bd0155f991aa87bbfedd03768deca9f"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000001f20274b1210046769d48174c2f0e7c25ca7d5c50000000000000000000000003bc014bafa43f93d534aed34f750997cdffcf0070000000000000000000000006aea63b0be4679c1385c26a92a3ff8aa6a8379f2000000000000000000000000c0085e1a49bcc69e534272adb82c74c0e007e1ca000000000000000000000000d79d506d741fa735938f7b7847a926e34a6fe6b0000000000000000000000000e4a258bc61e65914c2a477b2a8a433ab4ebdf44b"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x3ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000a4ec0000000000000000000000005a3f49e0cbd9dee2987b59beace227a11100bf0f"
  from: "0x12c5ab61fe17df9c65739dba73df294708f78d23"
  is: "0x"
  says: "the owner of the routing module 0x3ef03aef names another module there for Celo in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x3ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  data: "0x4c0a2ffc000000000000000000000000000000000000000000000000000000000000a4ec0000000000000000000000005a3f49e0cbd9dee2987b59beace227a11100bf0f"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  fn: "interchainSecurityModule()(address)"
  is: "0x3ef03aef1392e5e0c16fd4d22c3c3b4f81c8af0c"
  says: "the route 0x9311cee5 names its own module"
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

This Hyperlane module decides whether a message from Celo is genuine: four of its six validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives four keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x5a3f49e0cbd9dee2987b59beace227a11100bf0f#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x9311cee522a7c122b843b66cc31c6a63e2f92641) accepts messages from Celo through this module.
- [A second module](https://etherscan.io/address/0x2b867d8b9bd0155f991aa87bbfedd03768deca9f) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0x2b867d8b, with the same validators and the same threshold, so four validator keys are enough for the route. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x12c5ab61, controls (set on the routing module 0x3ef03aef), also for the routes that name their own module.

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x5a3f49e0cbd9dee2987b59beace227a11100bf0f: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
