---
id: contract-e2422941-signer-quorum
format: 2
title: "Hyperlane module for Avalanche trusts four of six ECDSA validator keys"
status: confirmed
severity: LOW
justification: "Four forged keys pass any message; the route's owner can switch it to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xe2422941ac74b328d8a6b8580653077e63314ebc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe2422941ac74b328d8a6b8580653077e63314ebc#code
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
  call: "0xe2422941ac74b328d8a6b8580653077e63314ebc"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x1418126f944a44dad9edbab32294a8c890e7a9e3", "0x73853ed9a5f6f2e4c521970a94d43469e3cdaea6", "0xa07e213e0985b21a6128e6c22ab5fb73948b0cc2", "0xa7aa52623fe3d78c343008c95894be669e218b8d", "0xb6004433fb04f643e2d48ae765c0e7f890f0bc0c", "0xbd2e136cda02ba627ca882e49b184cbe976081c8"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xe2422941ac74b328d8a6b8580653077e63314ebc"
  has: "0000000000000000000000001418126f944a44dad9edbab32294a8c890e7a9e300000000000000000000000073853ed9a5f6f2e4c521970a94d43469e3cdaea6000000000000000000000000a07e213e0985b21a6128e6c22ab5fb73948b0cc2000000000000000000000000a7aa52623fe3d78c343008c95894be669e218b8d000000000000000000000000b6004433fb04f643e2d48ae765c0e7f890f0bc0c000000000000000000000000bd2e136cda02ba627ca882e49b184cbe976081c8"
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
  bytecode: "0xe2422941ac74b328d8a6b8580653077e63314ebc"
  has: "73545c89c388e557114b743b4e04a803f9097d3174"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xe2422941ac74b328d8a6b8580653077e63314ebc"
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
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000007e7017164f5198b49f0053b3c0a2794a803e3d81"
  says: "for a message from Avalanche, 0x3ef03aef hands the check to 0x7e701716"
  for:
  - evidence-2
- id: "step-2"
  call: "0x7e7017164f5198b49f0053b3c0a2794a803e3d81"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000a86a0101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000097bf2601a8d114f55c9c1ac11f01c64f4ffc240d000000000000000000000000e2422941ac74b328d8a6b8580653077e63314ebc"
  says: "0x7e701716 wants one of its two modules, 0xe2422941 among them"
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
  call: "0x97bf2601a8d114f55c9c1ac11f01c64f4ffc240d"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000001418126f944a44dad9edbab32294a8c890e7a9e300000000000000000000000073853ed9a5f6f2e4c521970a94d43469e3cdaea6000000000000000000000000a07e213e0985b21a6128e6c22ab5fb73948b0cc2000000000000000000000000a7aa52623fe3d78c343008c95894be669e218b8d000000000000000000000000b6004433fb04f643e2d48ae765c0e7f890f0bc0c000000000000000000000000bd2e136cda02ba627ca882e49b184cbe976081c8"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  data: "0x0e72cc06000000000000000000000000e2422941ac74b328d8a6b8580653077e63314ebc"
  is: "0x"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "the owner of the route 0x9311cee5 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  data: "0x0e72cc06000000000000000000000000e2422941ac74b328d8a6b8580653077e63314ebc"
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
  claims: "1c708c644e47999da9b1e00e23476dbf5a21789af29193304b7634e986a2db09"
related: []
---

## What happens

This Hyperlane module decides whether a message from Avalanche is genuine: four of its six validators must have signed it with ECDSA. One route trusts it; it holds no funds and mints no token. A quantum attacker who derives four keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xe2422941ac74b328d8a6b8580653077e63314ebc#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x9311cee522a7c122b843b66cc31c6a63e2f92641) accepts messages from Avalanche through this module; it holds no funds, mints no token, and counts the messages it receives.
- [A second module](https://etherscan.io/address/0x97bf2601a8d114f55c9c1ac11f01c64f4ffc240d) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module through a module of its own. The route is a message counter: it holds no funds, mints no token, and its handle only counts a message the Mailbox hands it. An aggregation module wants one of two: this module or 0x97bf2601, with the same validators and the same threshold, so four validator keys are enough for the route. Rated LOW (exposure rubric, step 3): the route's own owner, 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, can name another module for it with one setter call (setInterchainSecurityModule on 0x9311cee522a7c122b843b66cc31c6a63e2f92641).

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xe2422941ac74b328d8a6b8580653077e63314ebc: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- the route 0x9311cee522a7c122b843b66cc31c6a63e2f92641: owner 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, an account that delegates its code to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b; it holds no funds, mints no token, received 1,143 messages and sent 1,181; its handle only counts messages the Mailbox hands it

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): the route's own owner, 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, can switch it to another module with a setting.
- 2026-12-25: confirmed by a second reader (#5309): checks re-run at the block; LOW by the route owner's setter (#5229).
- 2026-12-25: stands under the owner's answers of 2026-12-25: one owner, no route left unfixed.
