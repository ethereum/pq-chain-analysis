---
id: contract-cc71fb4d-signer-quorum
format: 2
title: "Hyperlane module for chain 870 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; its routes have two owners, who would each have to switch to another module."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xcc71fb4d26324dceb4597082bbf53421e2a93fbb"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcc71fb4d26324dceb4597082bbf53421e2a93fbb#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 34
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
  call: "0xcc71fb4d26324dceb4597082bbf53421e2a93fbb"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xfed6c35731104d9370ce5a2d7ec818a7feb0a6b6"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xcc71fb4d26324dceb4597082bbf53421e2a93fbb"
  has: "000000000000000000000000fed6c35731104d9370ce5a2d7ec818a7feb0a6b6"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x69712ce15197c92ce114a29a12dfc4c6cc0318e9"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xcc71fb4d26324dceb4597082bbf53421e2a93fbb"
  has: "7369712ce15197c92ce114a29a12dfc4c6cc0318e9"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xcc71fb4d26324dceb4597082bbf53421e2a93fbb"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xa4f50a4263706314131336f643699fd6fd97309f"
  data: "0xde523cf3"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the route names no module of its own, so the Mailbox default applies"
  for:
  - evidence-2
  - what
- id: "default-ism"
  call: "0xa1382a17c25eda9761a98fcfe82a105f337aeed2"
  data: "0x6e5f516e"
  is: "0x000000000000000000000000cc71fb4d26324dceb4597082bbf53421e2a93fbb"
  says: "the Mailbox's default module"
  for:
  - evidence-2
  - what
- id: "holds-a4f50a-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa4f50a4263706314131336f643699fd6fd97309f"]
  is: "20260000"
  says: "the route 0xa4f50a42 holds 20.2600 USDC"
  for:
  - what
  - evidence-2
- id: "holds-67051b-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x67051bb2602793e1b183bc414acdccebaa224433"]
  is: "8550000000000001"
  says: "the route 0x67051bb2 holds 0.0086 ETH"
  for:
  - what
- id: "can-change"
  call: "0xa1382a17c25eda9761a98fcfe82a105f337aeed2"
  fn: "owner()(address)"
  is: "0xdf1d4b4279f41b24925314e726152bb252040156"
  says: "the owner of the Mailbox, who sets its default module, a Safe that needs two signatures"
  for:
  - notes
- id: "sw-1"
  call: "0xa4f50a4263706314131336f643699fd6fd97309f"
  data: "0x0e72cc06000000000000000000000000cc71fb4d26324dceb4597082bbf53421e2a93fbb"
  from: "0xdf1d4b4279f41b24925314e726152bb252040156"
  is: "0x"
  says: "the owner of the route 0xa4f50a42 names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xa4f50a4263706314131336f643699fd6fd97309f"
  data: "0x0e72cc06000000000000000000000000cc71fb4d26324dceb4597082bbf53421e2a93fbb"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-2"
  call: "0x1930701d535aaad05b310fa00dcff9229c6b0db4"
  data: "0x0e72cc06000000000000000000000000cc71fb4d26324dceb4597082bbf53421e2a93fbb"
  from: "0xbc22b7d5864ea111fc8d15e80bc97dc09c9260b0"
  is: "0x"
  says: "the owner of the route 0x1930701d names another module for it in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-owners"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  data: "0x82ad56cb00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000a4f50a4263706314131336f643699fd6fd97309f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b000000000000000000000000000000000000000000000000000000000000000000000000000000001930701d535aaad05b310fa00dcff9229c6b0db40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000048da5cb5b00000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000df1d4b4279f41b24925314e726152bb252040156000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000bc22b7d5864ea111fc8d15e80bc97dc09c9260b0"
  says: "who controls one route of each owner: 2 reads, no two owners the same"
  for:
  - justification
  - action
  - notes
- id: "test-recipient"
  source: "0x1930701d535aaad05b310fa00dcff9229c6b0db4"
  file: "contracts/test/TestRecipient.sol"
  lines: [36, 37]
  has: "lastData = _data;"
  says: "the route 0x1930701d is a test recipient: a message it handles only stores its sender and data"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2ae57-fad2-72d3-88bd-3e7743a35c35, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; two owners each switch their routes by a setter call; the test route stores the last message (verified source), and counts as a route."
  claims: "3094f60e4e82a081197aeece6d65d311ef4d3f98febf147b1061fd8e167331bf"
related: []
---

## What happens

This Hyperlane module decides whether a message from chain 870 is genuine: its one validator must have signed it with ECDSA. Four contracts trust it, and they hold about $34. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xcc71fb4d26324dceb4597082bbf53421e2a93fbb#code) names its one validator in its own code, so nothing can change it.
- [The largest route](https://etherscan.io/address/0xa4f50a4263706314131336f643699fd6fd97309f) holds 20.26 USDC and accepts messages from chain 870 through this module, the Mailbox's default for that chain.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 4 of them reach this module. Value basis escrow: what those routes hold in ETH and priced tokens (0xa4f50a42 20.26 USDC; 0x67051bb2 0.0086 ETH). No module with an older card guards these routes. One of them mints a token on a message, which no price here counts: WAI3. No second module can pass the same messages, so the threshold that counts for the route is one. Rated MEDIUM (step 3 with R1/R2, the owner, 2026-12-25): no single owner can switch every route. Two independent owners would each have to act: 0xdf1d4b42 (3 routes), 0xbc22b7d5. The route 0x1930701d, which 0xbc22b7d5 owns, is a test contract that only stores the last message; it counts as a route all the same.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xcc71fb4d26324dceb4597082bbf53421e2a93fbb: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: LOW to MEDIUM (R1/R2 and the rules for many owners and mixed modules, the owner, 2026-12-25): Hyperlane's Safe is outside the routes' administration.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-25: the test route 0x1930701d counts as a route, as its owner already did (#5249).
