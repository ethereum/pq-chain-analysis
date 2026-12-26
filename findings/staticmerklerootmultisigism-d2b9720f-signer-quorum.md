---
id: staticmerklerootmultisigism-d2b9720f-signer-quorum
format: 2
title: "Hyperlane module for CarrChain trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd2b9720f3176e9548e17d0720366cb2507d37aee"
  name: "StaticMerkleRootMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd2b9720f3176e9548e17d0720366cb2507d37aee#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 5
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
  call: "0xd2b9720f3176e9548e17d0720366cb2507d37aee"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x5fe6a2696d5f9ffa8d4688369048bde390a9d02d"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xd2b9720f3176e9548e17d0720366cb2507d37aee"
  has: "0000000000000000000000005fe6a2696d5f9ffa8d4688369048bde390a9d02d"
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
  bytecode: "0xd2b9720f3176e9548e17d0720366cb2507d37aee"
  has: "73d4dacca08737d2a910b4ad401f805f83d0c170f3"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xd2b9720f3176e9548e17d0720366cb2507d37aee"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x4c8adade648d26d2c3245b2067ab08c5a3f9e998"
  data: "0xde523cf3"
  is: "0x000000000000000000000000e0aab14b3c1688e142d45633d4ad00f96ce37e1d"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xe0aab14b3c1688e142d45633d4ad00f96ce37e1d"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001df30101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000004c8adade648d26d2c3245b2067ab08c5a3f9e99800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000017f6d9034e5b0781bc2729e8e94a8660c5eacb70000000000000000000000005145d0b46dd7b41560862d8184f5e38a355ef49c"
  says: "0xe0aab14b wants two of its two modules, 0x017f6d90 among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0x017f6d9034e5b0781bc2729e8e94a8660c5eacb7"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001df30101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000004c8adade648d26d2c3245b2067ab08c5a3f9e99800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000491bf2c2938793d086e5024005df54722be2de86"
  says: "for a message from CarrChain, 0x017f6d90 hands the check to 0x491bf2c2"
  for:
  - evidence-2
- id: "step-3"
  call: "0x491bf2c2938793d086e5024005df54722be2de86"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001df30101010101010101010101010101010101010101010101010101010101010101000000010000000000000000000000004c8adade648d26d2c3245b2067ab08c5a3f9e99800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000ec9d5c30ff8ac04249ea01283e07f9a5b1190d77000000000000000000000000d2b9720f3176e9548e17d0720366cb2507d37aee"
  says: "0x491bf2c2 wants one of its two modules, 0xd2b9720f among them"
  for:
  - evidence-2
  - evidence-3
- id: "holds-4c8ada-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x4c8adade648d26d2c3245b2067ab08c5a3f9e998"]
  is: "4201111"
  says: "the route 0x4c8adade holds 4.2011 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x4c8adade648d26d2c3245b2067ab08c5a3f9e998"
  fn: "owner()(address)"
  is: "0x483ab386966d4b1691c4222029852e42e0b23b84"
  says: "the owner of the route, a Safe that needs one signatures"
  for:
  - justification
  - action
  - notes
- id: "twin"
  call: "0xec9d5c30ff8ac04249ea01283e07f9a5b1190d77"
  data: "0x2e0ed23400000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000005fe6a2696d5f9ffa8d4688369048bde390a9d02d"
  says: "the second module, with the same validators and a threshold of one"
  for:
  - evidence-3
- id: "sw-1"
  call: "0x017f6d9034e5b0781bc2729e8e94a8660c5eacb7"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001df3000000000000000000000000d2b9720f3176e9548e17d0720366cb2507d37aee"
  from: "0x483ab386966d4b1691c4222029852e42e0b23b84"
  is: "0x"
  says: "the owner of the routing module 0x017f6d90 names another module there for CarrChain in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x017f6d9034e5b0781bc2729e8e94a8660c5eacb7"
  data: "0x4c0a2ffc0000000000000000000000000000000000000000000000000000000000001df3000000000000000000000000d2b9720f3176e9548e17d0720366cb2507d37aee"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x4c8adade648d26d2c3245b2067ab08c5a3f9e998"
  fn: "interchainSecurityModule()(address)"
  is: "0xe0aab14b3c1688e142d45633d4ad00f96ce37e1d"
  says: "the route 0x4c8adade names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xe0aab14b3c1688e142d45633d4ad00f96ce37e1d"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d030000000100001df30000000000000000000000002ea98401a0af88cb44b9666b4c970b7a4f3217b2000000010000000000000000000000004c8adade648d26d2c3245b2067ab08c5a3f9e998000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000017f6d9034e5b0781bc2729e8e94a8660c5eacb70000000000000000000000005145d0b46dd7b41560862d8184f5e38a355ef49c"
  says: "for a message from CarrChain to it, 0xe0aab14b passes the check on to 0x017f6d90"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; the largest route holds 4.20 USDC; one owner sets the routing module every route follows, and another account is refused."
  claims: "9679610acf9872b9cf281a5b34001f606618f23d7cbacae4d9d6e02a7433a700"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x483ab386, controls (set on the routing module 0x017f6d90), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "579132cd8c8e0b0d36be4e0aae076d6d8274c17bfee6d6378b2d8a9a46e5a6d0"
related: []
---

## What happens

This Hyperlane module decides whether a message from CarrChain is genuine: its one validator must have signed it with ECDSA. Four contracts trust it, and they hold about $5. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xd2b9720f3176e9548e17d0720366cb2507d37aee#code) names its one validator in its own code, so nothing can change it.
- [The largest route](https://etherscan.io/address/0x4c8adade648d26d2c3245b2067ab08c5a3f9e998) holds 4.20 USDC and accepts messages from CarrChain through this module.
- [A second module](https://etherscan.io/address/0xec9d5c30ff8ac04249ea01283e07f9a5b1190d77) can pass the same messages in its place, so its value is this same value, not more.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 4 of them reach this module, 4 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0x4c8adade 4.20 USDC). Don't add this value to others: the same routes already stand behind staticmessageidmultisigism-969e8a22-signer-quorum. The card of 0xec9d5c30 counts the same routes. An aggregation module wants one of two: this module or 0xec9d5c30, with the same validators and the same threshold, so one validator key is enough for the largest route. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x483ab386, controls (set on the routing module 0x017f6d90), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xd2b9720f3176e9548e17d0720366cb2507d37aee: verified, name StaticMerkleRootMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
