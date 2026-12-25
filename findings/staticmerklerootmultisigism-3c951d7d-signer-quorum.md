---
id: staticmerklerootmultisigism-3c951d7d-signer-quorum
format: 2
title: "Hyperlane module for Mantle trusts four of six ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Four forged keys pass any message; only an upgrade of its route, by the route's proxy admin, can switch it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3c951d7db3b9c9eb388f7e5fa8dd48e0554af847"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3c951d7db3b9c9eb388f7e5fa8dd48e0554af847#code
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
action: "Upgrade the route to check post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "vt"
  call: "0x3c951d7db3b9c9eb388f7e5fa8dd48e0554af847"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x4f977a59fdc2d9e39f6d780a84d5b4add1495a36", "0x5aed2fd5cc5f9749c455646c86b0db6126cafcbb", "0x6d113ae51bfea7b63a8828f97e9dce393b25c189", "0x761980c3debdc8ddb69a2713cf5126d4db900f0f", "0xcf0211fafbb91fd9d06d7e306b30032dc3a1934f", "0xf930636c5a1a8bf9302405f72e3af3c96ebe4a52"], 4]
  says: "the module names 6 validators and a threshold of 4"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x3c951d7db3b9c9eb388f7e5fa8dd48e0554af847"
  has: "0000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005aed2fd5cc5f9749c455646c86b0db6126cafcbb0000000000000000000000006d113ae51bfea7b63a8828f97e9dce393b25c189000000000000000000000000761980c3debdc8ddb69a2713cf5126d4db900f0f000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f000000000000000000000000f930636c5a1a8bf9302405f72e3af3c96ebe4a52"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0xd4dacca08737d2a910b4ad401f805f83d0c170f3"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x3c951d7db3b9c9eb388f7e5fa8dd48e0554af847"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x3c951d7db3b9c9eb388f7e5fa8dd48e0554af847"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x8fcfcd0b4fa2cc2965a3c7f27995b0a43f210db8"
  data: "0xde523cf3"
  is: "0x000000000000000000000000d56421450d656c0e9bdea3eedb29cee3d9c24751"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xd56421450d656c0e9bdea3eedb29cee3d9c24751"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013880101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000008fcfcd0b4fa2cc2965a3c7f27995b0a43f210db800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000630011a3e7dc73fe6aa9f95c7549f0baaaa46944000000000000000000000000b7d55490065c157352b2a560bb3eff5d5c548563"
  says: "0xd5642145 wants two of its two modules, 0x630011a3 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x630011a3e7dc73fe6aa9f95c7549f0baaaa46944"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013880101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000008fcfcd0b4fa2cc2965a3c7f27995b0a43f210db800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000a30e00d4f67a007707b7236c0d245c9d6ec0b130"
  says: "for a message from Mantle, 0x630011a3 hands the check to 0xa30e00d4"
  for:
  - evidence-2
- id: "step-3"
  call: "0xa30e00d4f67a007707b7236c0d245c9d6ec0b130"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013880101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000008fcfcd0b4fa2cc2965a3c7f27995b0a43f210db800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000020000000000000000000000003c951d7db3b9c9eb388f7e5fa8dd48e0554af847000000000000000000000000e435579a67aff52dc8fa2290f2f60a1c2d251912"
  says: "0xa30e00d4 wants one of its two modules, 0x3c951d7d among them"
  for:
  - evidence-2
  - evidence-3
- id: "can-change"
  call: "0x8fcfcd0b4fa2cc2965a3c7f27995b0a43f210db8"
  fn: "owner()(address)"
  is: "0xd09dd1126385877352d24b669fd68f462200756e"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xe435579a67aff52dc8fa2290f2f60a1c2d251912"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000004f977a59fdc2d9e39f6d780a84d5b4add1495a360000000000000000000000005aed2fd5cc5f9749c455646c86b0db6126cafcbb0000000000000000000000006d113ae51bfea7b63a8828f97e9dce393b25c189000000000000000000000000761980c3debdc8ddb69a2713cf5126d4db900f0f000000000000000000000000cf0211fafbb91fd9d06d7e306b30032dc3a1934f000000000000000000000000f930636c5a1a8bf9302405f72e3af3c96ebe4a52"
  says: "the second module, with the same validators and a threshold of four"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x630011a3e7dc73fe6aa9f95c7549f0baaaa46944"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000013880000000000000000000000003c951d7db3b9c9eb388f7e5fa8dd48e0554af847"
  from: "0x562dfaac27a84be6c96273f5c9594da1681c0da7"
  is: "0x"
  says: "the owner of the routing module 0x630011a3 names another module there for Mantle in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x630011a3e7dc73fe6aa9f95c7549f0baaaa46944"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000013880000000000000000000000003c951d7db3b9c9eb388f7e5fa8dd48e0554af847"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x8fcfcd0b4fa2cc2965a3c7f27995b0a43f210db8"
  fn: "interchainSecurityModule()(address)"
  is: "0xd56421450d656c0e9bdea3eedb29cee3d9c24751"
  says: "the route 0x8fcfcd0b names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xd56421450d656c0e9bdea3eedb29cee3d9c24751"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000013880101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000008fcfcd0b4fa2cc2965a3c7f27995b0a43f210db8000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000630011a3e7dc73fe6aa9f95c7549f0baaaa46944000000000000000000000000b7d55490065c157352b2a560bb3eff5d5c548563"
  says: "for a message from Mantle to it, 0xd5642145 passes the check on to 0x630011a3"
  for:
  - notes
- id: "no-setter"
  selector: "0x930c08ec262bce2489cae1ca822b38a24bd97fbd"
  fn: "setInterchainSecurityModule(address)"
  absent: true
  says: "the route's implementation has no setter for its module"
  for:
  - justification
  - notes
- id: "proxy-admin"
  storage: "0x8fcfcd0b4fa2cc2965a3c7f27995b0a43f210db8"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000009d0a4bb31e188cbefd5b56979f20496acecadc54"
  says: "the route is a proxy whose admin is 0x9d0a4bb3"
  for:
  - justification
  - notes
- id: "proxy-admin-owner"
  call: "0x9d0a4bb31e188cbefd5b56979f20496acecadc54"
  fn: "owner()(address)"
  is: "0xf8740c09f25e2cbf5c9b34ef142ed7b343b42360"
  says: "the proxy admin is owned by the account 0xf8740c09"
  for:
  - justification
  - notes
- id: "upgrade"
  call: "0x9d0a4bb31e188cbefd5b56979f20496acecadc54"
  data: "0x9623609d0000000000000000000000008fcfcd0b4fa2cc2965a3c7f27995b0a43f210db8000000000000000000000000930c08ec262bce2489cae1ca822b38a24bd97fbd00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xf8740c09f25e2cbf5c9b34ef142ed7b343b42360"
  is: "0x"
  says: "that account can upgrade the route in one call"
  for:
  - justification
  - action
  - notes
- id: "upgrade-other"
  call: "0x9d0a4bb31e188cbefd5b56979f20496acecadc54"
  data: "0x9623609d0000000000000000000000008fcfcd0b4fa2cc2965a3c7f27995b0a43f210db8000000000000000000000000930c08ec262bce2489cae1ca822b38a24bd97fbd00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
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
reviews:
- who: "skylenet:T-01a2ac94-7484-7463-bda3-2928bd827903, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; the route has no module setter, and its proxy admin's owner can upgrade it while another account cannot: MEDIUM; the Safe isn't counted (R1/R2)."
  claims: "22964105ab497cd5cfeafb77e4aa619bead29a444693d495ed0459c2176c05cb"
related: []
---

## What happens

This Hyperlane module decides whether a message from Mantle is genuine: four of its six validators must have signed it with ECDSA. One contract trusts it. A quantum attacker who derives four keys can fake a message and have it accepted.

## Evidence

- [The module](https://etherscan.io/address/0x3c951d7db3b9c9eb388f7e5fa8dd48e0554af847#code) names its six validators and the threshold of four in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x8fcfcd0b4fa2cc2965a3c7f27995b0a43f210db8) accepts messages from Mantle through this module.
- [A second module](https://etherscan.io/address/0xe435579a67aff52dc8fa2290f2f60a1c2d251912) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers four signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, 1 through a module of their own. They hold no priced token. An aggregation module wants one of two: this module or 0xe435579a, with the same validators and the same threshold, so four validator keys are enough for the route. Rated MEDIUM (exposure rubric, step 3): the route 0x8fcfcd0b has no setter for its module, so only an upgrade switches it; its proxy admin 0x9d0a4bb3, owned by the account 0xf8740c09, can upgrade it. Hyperlane's Safe 0x562dfaac can switch a shared module on the path, but it is outside the route's administration (R1/R2, the owner, 2026-12-25).

### Checks

- eth_getCode at block 26,700,000: 374 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x3c951d7db3b9c9eb388f7e5fa8dd48e0554af847: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed by a second reader (#5301): checks re-run at the block, rating by the setter rule (#5229).
- 2026-12-25: LOW to MEDIUM (step 3): only an upgrade of the route switches it; Hyperlane's Safe isn't counted (R1/R2, the owner, 2026-12-25).
