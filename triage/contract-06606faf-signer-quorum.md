---
id: contract-06606faf-signer-quorum
format: 2
title: "Hyperlane module for six chains trusts one ECDSA validator key"
status: candidate
severity: LOW
justification: "One forged key passes any message; one owner can switch every route to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x06606faf4fbdc854603127a5047285228b71c493"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x06606faf4fbdc854603127a5047285228b71c493#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 193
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
  call: "0x06606faf4fbdc854603127a5047285228b71c493"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x06606faf4fbdc854603127a5047285228b71c493"
  has: "000000000000000000000000c04d2e2e09e0e5abebb4555aff21b998ddee4f57"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x541de914f186ef9eb3c1a6679e4eaa22b8867dab"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x06606faf4fbdc854603127a5047285228b71c493"
  has: "73541de914f186ef9eb3c1a6679e4eaa22b8867dab"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x06606faf4fbdc854603127a5047285228b71c493"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xb54a497145a0521db3783b0f1c68af84bd42664f"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0"
  data: "0x6e5f516e"
  is: "0x00000000000000000000000006606faf4fbdc854603127a5047285228b71c493"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "holds-b54a49-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb54a497145a0521db3783b0f1c68af84bd42664f"]
  is: "125348418"
  says: "the route 0xb54a4971 holds 125.3484 USDC"
  for:
  - what
  - evidence-2
- id: "holds-b54a49-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb54a497145a0521db3783b0f1c68af84bd42664f"]
  is: "51779007"
  says: "the route 0xb54a4971 holds 51.7790 USDT"
  for:
  - what
  - evidence-2
- id: "holds-b54a49-weth"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xb54a497145a0521db3783b0f1c68af84bd42664f"]
  is: "10420418121804555"
  says: "the route 0xb54a4971 holds 0.0104 WETH"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0"
  fn: "owner()(address)"
  is: "0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57"
  says: "the owner of the Mailbox, who sets its default module, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0"
  data: "0xf794687a00000000000000000000000006606faf4fbdc854603127a5047285228b71c493"
  from: "0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57"
  is: "0x"
  says: "the owner of the Mailbox names another default module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x9c8242c156aa755b3fce7f8d7f278a0942f90ca0"
  data: "0xf794687a00000000000000000000000006606faf4fbdc854603127a5047285228b71c493"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0xf5d6c2614ec2e98328f08ea989735057f0538f3e"
  data: "0x0e72cc0600000000000000000000000006606faf4fbdc854603127a5047285228b71c493"
  from: "0xc04d2e2e09e0e5abebb4555aff21b998ddee4f57"
  is: "0x"
  says: "the owner of the route 0xf5d6c261 names another module in one call"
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

This Hyperlane module decides whether messages from six chains are genuine: its one validator must have signed each with ECDSA. Three contracts trust it, and they hold about $193. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x06606faf4fbdc854603127a5047285228b71c493#code) names its one validator in its own code, so nothing can change it.
- [The largest route](https://etherscan.io/address/0xb54a497145a0521db3783b0f1c68af84bd42664f) holds 125.35 USDC and 51.78 USDT and accepts messages from Base through this module, the Mailbox's default for that chain.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 3 of them reach this module. Value basis escrow: what those routes hold in ETH and priced tokens (0xb54a4971 125.35 USDC and 51.78 USDT). No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is one. Rated LOW (exposure rubric, step 3): every route's check runs through a setting that one owner, 0xc04d2e2e, controls (setDefaultIsm on the Mailbox and setInterchainSecurityModule on 0xf5d6c261).

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x06606faf4fbdc854603127a5047285228b71c493: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
