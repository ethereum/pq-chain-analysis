---
id: contract-b9a1cd23-signer-quorum
format: 2
title: "Hyperlane module for Binance Smart Chain trusts four of six ECDSA validator keys"
status: confirmed
severity: LOW
justification: "Four forged keys pass any message; the route's owner can switch it to another module with a setting."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb9a1cd23ea8ca0ebb1974893b1000f199a803bb4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb9a1cd23ea8ca0ebb1974893b1000f199a803bb4#code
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
  call: "0xb9a1cd23ea8ca0ebb1974893b1000f199a803bb4"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x034c4924c30ec4aa1b7f3ad58548988f0971e1bf", "0x662674e80e189b0861d6835c287693f50ee0c2ff", "0x8a0f59075af466841808c529624807656309c9da", "0xcc84b1eb711e5076b2755cf4ad1d2b42c458a45e", "0xdd2ff046ccd748a456b4757a73d47f165469669f", "0xefe34eae2bca1846b895d2d0762ec21796aa196a"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xb9a1cd23ea8ca0ebb1974893b1000f199a803bb4"
  has: "000000000000000000000000034c4924c30ec4aa1b7f3ad58548988f0971e1bf000000000000000000000000662674e80e189b0861d6835c287693f50ee0c2ff0000000000000000000000008a0f59075af466841808c529624807656309c9da000000000000000000000000cc84b1eb711e5076b2755cf4ad1d2b42c458a45e000000000000000000000000dd2ff046ccd748a456b4757a73d47f165469669f000000000000000000000000efe34eae2bca1846b895d2d0762ec21796aa196a"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xbcdb5dc418c88b993e13bc83f74b4a5ca511dc64"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0xb9a1cd23ea8ca0ebb1974893b1000f199a803bb4"
  has: "73bcdb5dc418c88b993e13bc83f74b4a5ca511dc64"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xb9a1cd23ea8ca0ebb1974893b1000f199a803bb4"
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
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000380101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000c6e61d4d609ed85d9becf2ffb35b62ff321a5974"
  says: "for a message from Binance Smart Chain, 0x3ef03aef hands the check to 0xc6e61d4d"
  for:
  - evidence-2
- id: "step-2"
  call: "0xc6e61d4d609ed85d9becf2ffb35b62ff321a5974"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000380101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000009311cee522a7c122b843b66cc31c6a63e2f9264100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000007ad550f69c15cb2680f86475936ec3813e4a1220000000000000000000000000b9a1cd23ea8ca0ebb1974893b1000f199a803bb4"
  says: "0xc6e61d4d wants one of its two modules, 0xb9a1cd23 among them"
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
  call: "0x7ad550f69c15cb2680f86475936ec3813e4a1220"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000034c4924c30ec4aa1b7f3ad58548988f0971e1bf000000000000000000000000662674e80e189b0861d6835c287693f50ee0c2ff0000000000000000000000008a0f59075af466841808c529624807656309c9da000000000000000000000000cc84b1eb711e5076b2755cf4ad1d2b42c458a45e000000000000000000000000dd2ff046ccd748a456b4757a73d47f165469669f000000000000000000000000efe34eae2bca1846b895d2d0762ec21796aa196a"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  data: "0x0e72cc06000000000000000000000000b9a1cd23ea8ca0ebb1974893b1000f199a803bb4"
  is: "0x"
  from: "0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba"
  says: "the owner of the route 0x9311cee5 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x9311cee522a7c122b843b66cc31c6a63e2f92641"
  data: "0x0e72cc06000000000000000000000000b9a1cd23ea8ca0ebb1974893b1000f199a803bb4"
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
  claims: "8d1993935730c52f2ec0753a6cbf18071f2a9209fd76afca5f74074a5db17660"
related: []
---

## What happens

This Hyperlane module decides whether a message from Binance Smart Chain is genuine: four of its six validators must have signed it with ECDSA. One route trusts it; it holds no funds and mints no token. A quantum attacker who derives four keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0xb9a1cd23ea8ca0ebb1974893b1000f199a803bb4#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x9311cee522a7c122b843b66cc31c6a63e2f92641) accepts messages from Binance Smart Chain through this module; it holds no funds, mints no token, and counts the messages it receives.
- [A second module](https://etherscan.io/address/0x7ad550f69c15cb2680f86475936ec3813e4a1220) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module through a module of its own. The route is a message counter: it holds no funds, mints no token, and its handle only counts a message the Mailbox hands it. An aggregation module wants one of two: this module or 0x7ad550f6, with the same validators and the same threshold, so four validator keys are enough for the route. Rated LOW (exposure rubric, step 3): the route's own owner, 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, can name another module for it with one setter call (setInterchainSecurityModule on 0x9311cee522a7c122b843b66cc31c6a63e2f92641).

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0xb9a1cd23ea8ca0ebb1974893b1000f199a803bb4: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- the route 0x9311cee522a7c122b843b66cc31c6a63e2f92641: owner 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, an account that delegates its code to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b; it holds no funds, mints no token, received 1,143 messages and sent 1,181; its handle only counts messages the Mailbox hands it

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): the route's own owner, 0xa7eccdb9be08178f896c26b7bbd8c3d4e844d9ba, can switch it to another module with a setting.
- 2026-12-25: confirmed by a second reader (#5309): checks re-run at the block; LOW by the route owner's setter (#5229).
- 2026-12-25: stands under the owner's answers of 2026-12-25: one owner, no route left unfixed.
