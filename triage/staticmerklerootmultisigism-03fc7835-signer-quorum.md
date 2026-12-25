---
id: staticmerklerootmultisigism-03fc7835-signer-quorum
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
  address: "0x03fc7835f94198c84b0312d5e1db338c2a182315"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x03fc7835f94198c84b0312d5e1db338c2a182315#code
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
  call: "0x03fc7835f94198c84b0312d5e1db338c2a182315"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x2537f57506dbd9ca103fbbb5b57f314839aa0a75", "0x365820383ccc64e5499b0b3643de4fa980c589d0", "0x691204e3ebed5cc33726950b8a6007dcc55d7be3"], 3]
  says: "the module names 3 validators and a threshold of 3"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x03fc7835f94198c84b0312d5e1db338c2a182315"
  has: "0000000000000000000000002537f57506dbd9ca103fbbb5b57f314839aa0a75000000000000000000000000365820383ccc64e5499b0b3643de4fa980c589d0000000000000000000000000691204e3ebed5cc33726950b8a6007dcc55d7be3"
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
  bytecode: "0x03fc7835f94198c84b0312d5e1db338c2a182315"
  has: "733904bcf13fcba7c8d0849cf344d453fc0f53cb02"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x03fc7835f94198c84b0312d5e1db338c2a182315"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xbe385a6ce63c4f626664bb19277ac519d812983d"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000b932453c295c1d2d0b55e5597c6bf6096d3627b"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x0b932453c295c1d2d0b55e5597c6bf6096d3627b"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000272010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000be385a6ce63c4f626664bb19277ac519d812983d00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000003fc7835f94198c84b0312d5e1db338c2a182315000000000000000000000000588412c6d426ad67704ce83e588085572d93a74f"
  says: "0x0b932453 wants two of its two modules, 0x03fc7835 among them"
  for:
  - evidence-2
- id: "holds-be385a"
  call: "0x4cda244c7e93045c88f86e6ec571c223bec2fc70"
  fn: "balanceOf(address)(uint256)"
  args: ["0xbe385a6ce63c4f626664bb19277ac519d812983d"]
  is: "52103700000000000000000"
  says: "the route 0xbe385a6c holds 52,103.70 VATRENI"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xbe385a6ce63c4f626664bb19277ac519d812983d"
  fn: "owner()(address)"
  is: "0x580f227d5b868cdb00dd15baa69cb9201da0e7e9"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x82d5fe7b5dcc86e9579497c78210b31eb51bee72"
  data: "0x0e72cc0600000000000000000000000003fc7835f94198c84b0312d5e1db338c2a182315"
  from: "0x580f227d5b868cdb00dd15baa69cb9201da0e7e9"
  is: "0x"
  says: "the owner of the route 0x82d5fe7b names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x82d5fe7b5dcc86e9579497c78210b31eb51bee72"
  data: "0x0e72cc0600000000000000000000000003fc7835f94198c84b0312d5e1db338c2a182315"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xbe385a6ce63c4f626664bb19277ac519d812983d"
  data: "0x0e72cc0600000000000000000000000003fc7835f94198c84b0312d5e1db338c2a182315"
  from: "0x580f227d5b868cdb00dd15baa69cb9201da0e7e9"
  is: "0x"
  says: "the owner of the route 0xbe385a6c names another module in one call"
  for:
  - justification
  - action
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

This Hyperlane module decides whether a message from chain 626 is genuine: all three of its validators must have signed it with ECDSA. Two contracts trust it. A quantum attacker who derives three keys can fake a message and take what they hold.

## Evidence

- [The module](https://etherscan.io/address/0x03fc7835f94198c84b0312d5e1db338c2a182315#code) names its three validators and the threshold of three in its own code, so nothing can change them.
- [One of them](https://etherscan.io/address/0xbe385a6ce63c4f626664bb19277ac519d812983d) holds 52,103.70 VATRENI and accepts messages from chain 626 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers three signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. They hold no priced token. One of them holds a token with no price here: 52,103.70 VATRENI. One of them mints a token on a message, which no price here counts: kb-UNITT. No second module can pass the same messages, so the threshold that counts for the route is three. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x580f227d, controls (setInterchainSecurityModule on 0x82d5fe7b and 0xbe385a6c).

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x03fc7835f94198c84b0312d5e1db338c2a182315: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
