---
id: contract-dc324f45-signer-quorum
format: 2
title: "Hyperlane module for chain 3501 trusts one ECDSA validator key"
status: candidate
severity: LOW
justification: "One forged key passes any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdc324f45868e3d94fa04928baf881ff79427274f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdc324f45868e3d94fa04928baf881ff79427274f#code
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
  call: "0xdc324f45868e3d94fa04928baf881ff79427274f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x1cca27fedd2c53b0c109218f06f8c8193fd64db4"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xdc324f45868e3d94fa04928baf881ff79427274f"
  has: "0000000000000000000000001cca27fedd2c53b0c109218f06f8c8193fd64db4"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x40ede763d71f41ef148745095a55c0500a73d3ac"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xdc324f45868e3d94fa04928baf881ff79427274f"
  has: "7340ede763d71f41ef148745095a55c0500a73d3ac"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xdc324f45868e3d94fa04928baf881ff79427274f"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x29ebf8d8b218ec47b9935b9ea77fb00899f8ab5e"
  data: "0xde523cf3"
  is: "0x0000000000000000000000009693a3153bf6249d010f7b21805eff2c792cac82"
  says: "the route names a module itself, and it is the Mailbox's default one"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0x87873514fae1f5dc0b59d858882dc308d0ef66eb"
  data: "0x6e5f516e"
  is: "0x0000000000000000000000009693a3153bf6249d010f7b21805eff2c792cac82"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x9693a3153bf6249d010f7b21805eff2c792cac82"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000dad01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000029ebf8d8b218ec47b9935b9ea77fb00899f8ab5e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000eda379661cf9535910679f6285d4e6ff2a259a3a"
  says: "for a message from chain 3501, 0x9693a315 hands the check to 0xeda37966"
  for:
  - evidence-2
- id: "step-2"
  call: "0xeda379661cf9535910679f6285d4e6ff2a259a3a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100000dad01010101010101010101010101010101010101010101010101010101010101010000000100000000000000000000000029ebf8d8b218ec47b9935b9ea77fb00899f8ab5e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000097add996dc6978892369f39898ac1d6785208eac000000000000000000000000dc324f45868e3d94fa04928baf881ff79427274f"
  says: "0xeda37966 wants one of its two modules, 0xdc324f45 among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-29ebf8"
  call: "0x940bdcb99a0ee5fb008a606778ae87ed9789f257"
  fn: "balanceOf(address)(uint256)"
  args: ["0x29ebf8d8b218ec47b9935b9ea77fb00899f8ab5e"]
  is: "10226076400000000000000"
  says: "the route 0x29ebf8d8 holds 10,226.08 JFIN"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x87873514fae1f5dc0b59d858882dc308d0ef66eb"
  fn: "owner()(address)"
  is: "0x124f5438467d5d685bf3c54ecf13b1a535062f72"
  says: "the owner of the Mailbox, who sets its default module, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0x97add996dc6978892369f39898ac1d6785208eac"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000001cca27fedd2c53b0c109218f06f8c8193fd64db4"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x29ebf8d8b218ec47b9935b9ea77fb00899f8ab5e"
  data: "0x0e72cc06000000000000000000000000dc324f45868e3d94fa04928baf881ff79427274f"
  from: "0x124f5438467d5d685bf3c54ecf13b1a535062f72"
  is: "0x"
  says: "the owner of the route 0x29ebf8d8 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x29ebf8d8b218ec47b9935b9ea77fb00899f8ab5e"
  data: "0x0e72cc06000000000000000000000000dc324f45868e3d94fa04928baf881ff79427274f"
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

This Hyperlane module decides whether a message from chain 3501 is genuine: its one validator must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives one key can fake a message and take what they hold.

## Evidence

- [The module](https://etherscan.io/address/0xdc324f45868e3d94fa04928baf881ff79427274f#code) names its one validator in its own code, so nothing can change it.
- [One route](https://etherscan.io/address/0x29ebf8d8b218ec47b9935b9ea77fb00899f8ab5e) holds 10,226.08 JFIN and accepts messages from chain 3501 through this module. It names the Mailbox's default module itself.
- [A second module](https://etherscan.io/address/0x97add996dc6978892369f39898ac1d6785208eac) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, by naming a module itself. They hold no priced token. One of them holds a token with no price here: 10,226.08 JFIN. An aggregation module wants one of two: this module or 0x97add996, with the same validators and the same threshold, so one validator key is enough for the route. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0x124f5438, controls (setInterchainSecurityModule on 0x29ebf8d8).

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan (a Similar Match only) for 0xdc324f45868e3d94fa04928baf881ff79427274f: not verified; Etherscan shows only a Similar Match of 0x3904bcf13fcba7c8d0849cf344d453fc0f53cb02, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
