---
id: staticmessageidmultisigism-0df58804-signer-quorum
format: 2
title: "Hyperlane module for chain 1716125 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0df5880423c564c0a6e8a7d997acf318609f5b45#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 6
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
  call: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xbde649f8f1479df8e1a323d2d9eaf7e4834071b4"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  has: "000000000000000000000000bde649f8f1479df8e1a323d2d9eaf7e4834071b4"
  says: "the validators stand in the module's own code, so nothing can change them"
  for:
  - evidence-1
  - upgradeable
- id: "recover"
  bytecode: "0x5371942d3ed75b10d77f0f4184ddc85cc35a1420"
  has: "6020604051602081039080840390855afa"
  says: "the implementation calls ecrecover with all remaining gas"
  for:
  - evidence-1
  - what
- id: "clone"
  bytecode: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x0df5880423c564c0a6e8a7d997acf318609f5b45"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e"
  data: "0xde523cf3"
  is: "0x000000000000000000000000230d699a56c18d50191020aaed2a54f34934f75a"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x230d699a56c18d50191020aaed2a54f34934f75a"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001001a2f9d010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000eb43e60a52a8cbe8757a38750c7fabb91fdd1d9e00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000df5880423c564c0a6e8a7d997acf318609f5b450000000000000000000000007878e63f8e2a9634c75d824e61b7b431301ad06e"
  says: "0x230d699a wants two of its two modules, 0x0df58804 among them"
  for:
  - evidence-2
- id: "holds-eb43e6-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e"]
  is: "4022000000000004"
  says: "the route 0xeb43e60a holds 0.0040 ETH"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e"
  fn: "owner()(address)"
  is: "0x8c72f38b21ea9add46b445842d8690812d6edd49"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e"
  data: "0x0e72cc060000000000000000000000000df5880423c564c0a6e8a7d997acf318609f5b45"
  from: "0x8c72f38b21ea9add46b445842d8690812d6edd49"
  is: "0x"
  says: "the owner of the route 0xeb43e60a names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e"
  data: "0x0e72cc060000000000000000000000000df5880423c564c0a6e8a7d997acf318609f5b45"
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
- who: "skylenet:T-01a2ae57-fad2-72d3-88bd-3e7743a35c35, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; the one route holds 0.0040 ETH; its owner names another module in one call, and another account is refused."
  claims: "b6f0e33c3ff58ca7bded14d68aab4dfe7ad1419f0f18028d0d8ed71a0184337c"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x8c72f38b, controls (setInterchainSecurityModule on 0xeb43e60a)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "cfc222511658d2f959510b428ce713f4434a310015702dd7e57d50cdc9fe5a27"
related:
- contract-0df58804-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from chain 1716125 is genuine: its one validator must have signed it with ECDSA. One contract trusts it, and holds about $6. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x0df5880423c564c0a6e8a7d997acf318609f5b45#code) names its one validator in its own code, so nothing can change it.
- [One route](https://etherscan.io/address/0xeb43e60a52a8cbe8757a38750c7fabb91fdd1d9e) holds 0.0040 ETH and accepts messages from chain 1716125 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. Value basis escrow: what those routes hold in ETH and priced tokens (0xeb43e60a 0.0040 ETH). No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is one. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x8c72f38b, controls (setInterchainSecurityModule on 0xeb43e60a). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x0df5880423c564c0a6e8a7d997acf318609f5b45: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
