---
id: boursemessageidmultisigism-fa51bda8-signer-quorum
format: 2
title: "Bourse's Hyperlane module trusts one ECDSA validator key"
status: candidate
severity: LOW
justification: "One forged key passes any message; one owner can switch both tokens to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfa51bda89bcaac9eb3e115254953310331e3bc1e"
  name: "BourseMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfa51bda89bcaac9eb3e115254953310331e3bc1e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose:
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point both tokens to a module that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "vt"
  call: "0xfa51bda89bcaac9eb3e115254953310331e3bc1e"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x343518d9f82e2aae0285253bd14a2a7e4c90fcc8"], 1]
  says: "the module names one validator and a threshold of one"
  for:
  - what
  - evidence-1
  - justification
- id: "no-owner"
  call: "0xfa51bda89bcaac9eb3e115254953310331e3bc1e"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the module has no owner, so nobody can use its setter"
  for:
  - evidence-1
  - admin
  - upgradeable
  - notes
- id: "contract"
  source: "0xfa51bda89bcaac9eb3e115254953310331e3bc1e"
  file: "src/BourseMessageIdMultisigIsm.sol"
  lines: [13, 16]
  has: "StorageMessageIdMultisigIsm(_validators, _threshold)"
  says: "the contract is Hyperlane's storage multisig module, filled once by its constructor"
  for:
  - what
  - evidence-1
- id: "recover"
  bytecode: "0xfa51bda89bcaac9eb3e115254953310331e3bc1e"
  has: "6020604051602081039080840390855afa"
  says: "the module calls ecrecover with all remaining gas"
  for:
  - what
  - evidence-1
- id: "route-1"
  call: "0x84bac179d97b411223d119a81136a67b28c71d3c"
  fn: "interchainSecurityModule()(address)"
  is: "0xfa51bda89bcaac9eb3e115254953310331e3bc1e"
  says: "the token 0x84bac179 names this module"
  for:
  - what
  - evidence-2
- id: "route-2"
  call: "0xf7b64f88838d0595b0551ab04532a1cbd00bbd49"
  fn: "interchainSecurityModule()(address)"
  is: "0xfa51bda89bcaac9eb3e115254953310331e3bc1e"
  says: "the token 0xf7b64f88 names this module"
  for:
  - what
- id: "mint"
  call: "0x84bac179d97b411223d119a81136a67b28c71d3c"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000000089000000000000000000000000f84354ff045ab38c5adce408baa2a6d4950c872000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000040000000000000000000000000bebebebebebebebebebebebebebebebebebebebe0000000000000000000000000000000000000000000000056bc75e2d63100000"
  from: "0xc005dc82818d67af737725bd4bf75435d065d239"
  is: "0x"
  says: "delivered by the Mailbox, a made-up message from Polygon mints 100 of the first token"
  for:
  - what
  - evidence-2
  - notes
- id: "sw-1"
  call: "0x84bac179d97b411223d119a81136a67b28c71d3c"
  data: "0x0e72cc06000000000000000000000000fa51bda89bcaac9eb3e115254953310331e3bc1e"
  from: "0x343d6a582ee6430da8a63909aef66735dda0ef6f"
  is: "0x"
  says: "the owner of the token 0x84bac179 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-2"
  call: "0xf7b64f88838d0595b0551ab04532a1cbd00bbd49"
  data: "0x0e72cc06000000000000000000000000fa51bda89bcaac9eb3e115254953310331e3bc1e"
  from: "0x343d6a582ee6430da8a63909aef66735dda0ef6f"
  is: "0x"
  says: "the same owner does so for the token 0xf7b64f88"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x84bac179d97b411223d119a81136a67b28c71d3c"
  data: "0x0e72cc06000000000000000000000000fa51bda89bcaac9eb3e115254953310331e3bc1e"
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

This Hyperlane module decides whether a message to two Bourse tokens is genuine: its one validator must have signed it with ECDSA. A quantum attacker who derives that key can fake a message and mint either token.

## Evidence

- [The module](https://etherscan.io/address/0xfa51bda89bcaac9eb3e115254953310331e3bc1e#code) stores one validator, set when it was deployed. It has no owner, so nobody can change that.
- [The first token](https://etherscan.io/address/0x84bac179d97b411223d119a81136a67b28c71d3c) names this module and mints on a message that passes it: a made-up one from Polygon mints 100 tokens.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants the stored validator 0x343518d9. The constructor sets validator and threshold; the setter is for the owner, and the owner is address 0. Two tokens name the module: 0x84bac179 for messages from Polygon, Arbitrum and chain 343, and 0xf7b64f88 (WBOURSE) for messages from chain 343. Both mint what an accepted message says. The tokens have no price here, so value.usd is 0. No second module can pass these messages. Rated LOW (exposure rubric, step 3): both tokens answer to one owner, the account 0x343d6a58, who can name another module by a setter call.

### Checks

- eth_getCode at block 26,700,000: 9,406 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xfa51bda89bcaac9eb3e115254953310331e3bc1e: verified, name BourseMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a rate limit: the tokens mint the amount the message names.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
