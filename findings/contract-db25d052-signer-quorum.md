---
id: contract-db25d052-signer-quorum
format: 2
title: "Hyperlane module for Arbitrum trusts four of six ECDSA validator keys"
status: confirmed
severity: LOW
justification: "Four forged keys pass any message; the route's owner can switch it to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xdb25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdb25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da#code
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
action: "Point the route to a module that checks post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0xdb25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x25c6779d4610f940bf2488732e10bcffb9d36f81", "0x505dff4e0827aa5065f5e001db888e0569d46490", "0x9856dcb10fd6e5407fa74b5ab1d3b96cc193e9b7", "0xb8085c954b75b7088bcce69e61d12fcef797cd8d", "0xbcb815f38d481a5eba4d7ac4c9e74d9d0fc2a7e7", "0xd839424e2e5ace0a81152298dc2b1e3bb3c7fb20"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xdb25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da"
  has: "00000000000000000000000025c6779d4610f940bf2488732e10bcffb9d36f81000000000000000000000000505dff4e0827aa5065f5e001db888e0569d464900000000000000000000000009856dcb10fd6e5407fa74b5ab1d3b96cc193e9b7000000000000000000000000b8085c954b75b7088bcce69e61d12fcef797cd8d000000000000000000000000bcb815f38d481a5eba4d7ac4c9e74d9d0fc2a7e7000000000000000000000000d839424e2e5ace0a81152298dc2b1e3bb3c7fb20"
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
  bytecode: "0xdb25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da"
  has: "73545c89c388e557114b743b4e04a803f9097d3174"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xdb25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da"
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
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b10101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000005641f7eb7f5d29b573af928b352b1de87ec798fd"
  says: "for a message from Arbitrum, 0x3ef03aef hands the check to 0x5641f7eb"
  for:
  - evidence-2
- id: "step-2"
  call: "0x5641f7eb7f5d29b573af928b352b1de87ec798fd"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a4b10101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000008c09811688af534b1b9b96c723dec2cc3f2facb8000000000000000000000000db25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da"
  says: "0x5641f7eb wants one of its two modules, 0xdb25d052 among them"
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
  call: "0x8c09811688af534b1b9b96c723dec2cc3f2facb8"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000600000000000000000000000025c6779d4610f940bf2488732e10bcffb9d36f81000000000000000000000000505dff4e0827aa5065f5e001db888e0569d464900000000000000000000000009856dcb10fd6e5407fa74b5ab1d3b96cc193e9b7000000000000000000000000b8085c954b75b7088bcce69e61d12fcef797cd8d000000000000000000000000bcb815f38d481a5eba4d7ac4c9e74d9d0fc2a7e7000000000000000000000000d839424e2e5ace0a81152298dc2b1e3bb3c7fb20"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  data: "0x0e72cc06000000000000000000000000db25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da"
  is: "0x"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "the owner of the route 0x9311cee5 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  data: "0x0e72cc06000000000000000000000000db25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da"
  reverts: true
  from: "0x2222222222222222222222222222222222222222"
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
- id: "deleg"
  code: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  is: "delegation"
  bytes: 23
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: "the route's owner is an account that delegates its code to 0x63c0c19a"
  for:
  - justification
  - notes
- id: "received"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  fn: "received()(uint256)"
  is: "1143"
  says: "the route has received 1,143 messages"
  for:
  - what
  - evidence-2
  - notes
- id: "sent"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  fn: "sent()(uint256)"
  is: "1181"
  says: "the route has sent 1,181 messages"
  for:
  - notes
- id: "handle"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  is: "0x"
  from: "0x35231d4c2d8b8adcb5617a638a0c4548684c7c70"
  says: "the route's Mailbox can hand it a made-up message"
  for:
  - what
  - evidence-2
  - notes
- id: "handle-other"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  data: "0x56d5d4750000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "!mailbox"
  from: "0x2222222222222222222222222222222222222222"
  says: "another account cannot hand it a message"
  for:
  - notes
- id: "no-mint"
  selector: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  fn: "mint(address,uint256)"
  absent: true
  says: "the route has no mint function"
  for:
  - what
  - evidence-2
  - notes
- id: "no-transfer"
  selector: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  fn: "transfer(address,uint256)"
  absent: true
  says: "the route has no token transfer function"
  for:
  - what
  - evidence-2
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2acae-3170-728f-930e-ac7887de72ce, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: the module names 6 validators with threshold 4; route 0x9311cee5 holds no funds and mints no token; the route's owner switches it with setInterchainSecurityModule."
  claims: "3dd2d828a503bed6e6b7ecc0813a033bb888db0d70c1e6fa2a9de96eea11cc71"
related: []
---

## What happens

This Hyperlane module decides whether a message from Arbitrum is genuine: four of its six validators must have signed it with ECDSA. One route trusts it; it holds no funds and mints no token. A quantum attacker who derives four keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xdb25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x9311cee522a7c122b843b66cc31c6a63e2f92641) accepts messages from Arbitrum through this module; it holds no funds, mints no token, and counts the messages it receives.
- [A second module](https://etherscan.io/address/0x8c09811688af534b1b9b96c723dec2cc3f2facb8) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module through a module of its own. The route is a message counter: it holds no funds, mints no token, and its handle only counts a message the Mailbox hands it. An aggregation module wants one of two: this module or 0x8c098116, with the same validators and the same threshold, so four validator keys are enough for the route. Rated LOW (exposure rubric, step 3): the route's own owner, 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, can name another module for it with one setter call (setInterchainSecurityModule on 0x9311cee522a7c122b843b66cc31c6a63e2f92641).

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xdb25d052eb2bfebbbf6e8e20ac8af8b4cf1d85da: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- the route 0x9311cee522a7c122b843b66cc31c6a63e2f92641: owner 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, an account that delegates its code to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b; it holds no funds, mints no token, received 1,143 messages and sent 1,181; its handle only counts messages the Mailbox hands it

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): the route's own owner, 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, can switch it to another module with a setting.
- 2026-12-25: confirmed by a second reader (#5309): checks re-run at the block; LOW by the route owner's setter (#5229).
- 2026-12-25: stands under the owner's answers of 2026-12-25: one owner, no route left unfixed.
