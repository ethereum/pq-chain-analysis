---
id: staticmessageidmultisigism-04e2214f-signer-quorum
format: 2
title: "Hyperlane module for chain 537713 trusts two of three ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x04e2214f2e8adfe02fc9fd3520aafaa1a9822bfa"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x04e2214f2e8adfe02fc9fd3520aafaa1a9822bfa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 192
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
  call: "0x04e2214f2e8adfe02fc9fd3520aafaa1a9822bfa"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x00a3e4dd32a81bd6458c50f78394a189c0e38d2c", "0x7f43c234a8d3f7880acdbb91cdbc4a544a9c35c0", "0xfa6e06035db8de1b0ac30e6810bdfa05b43e888f"], 2]
  says: "the module names 3 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x04e2214f2e8adfe02fc9fd3520aafaa1a9822bfa"
  has: "00000000000000000000000000a3e4dd32a81bd6458c50f78394a189c0e38d2c0000000000000000000000007f43c234a8d3f7880acdbb91cdbc4a544a9c35c0000000000000000000000000fa6e06035db8de1b0ac30e6810bdfa05b43e888f"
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
  bytecode: "0x04e2214f2e8adfe02fc9fd3520aafaa1a9822bfa"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x04e2214f2e8adfe02fc9fd3520aafaa1a9822bfa"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0x7ce0c5b1d9d0fb35f2d7d57dfe21f371c8dd9f14"
  data: "0xde523cf3"
  is: "0x00000000000000000000000004e2214f2e8adfe02fc9fd3520aafaa1a9822bfa"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "holds-7ce0c5-eth"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7ce0c5b1d9d0fb35f2d7d57dfe21f371c8dd9f14"]
  is: "123383000021380105"
  says: "the route 0x7ce0c5b1 holds 0.1234 ETH"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0x7ce0c5b1d9d0fb35f2d7d57dfe21f371c8dd9f14"
  fn: "owner()(address)"
  is: "0x2b9a8bdd2fe54c75116986f2fa892210a5f22915"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0x7ce0c5b1d9d0fb35f2d7d57dfe21f371c8dd9f14"
  data: "0x0e72cc0600000000000000000000000004e2214f2e8adfe02fc9fd3520aafaa1a9822bfa"
  from: "0x2b9a8bdd2fe54c75116986f2fa892210a5f22915"
  is: "0x"
  says: "the owner of the route 0x7ce0c5b1 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0x7ce0c5b1d9d0fb35f2d7d57dfe21f371c8dd9f14"
  data: "0x0e72cc0600000000000000000000000004e2214f2e8adfe02fc9fd3520aafaa1a9822bfa"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: two of three validators fixed in code; the one route holds 0.1234 ETH; its owner names another module in one call, and another account is refused."
  claims: "a4880248fb91e3697b6399370de4646c516aaa34a9cd8262584eaae366424d2d"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0x2b9a8bdd, controls (setInterchainSecurityModule on 0x7ce0c5b1)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "061b6a7e2c2fdb8a531e34ebcd95b49573e204512f1c682e623a81301c4ebb33"
related: []
---

## What happens

This Hyperlane module decides whether a message from chain 537713 is genuine: two of its three validators must have signed it with ECDSA. One contract trusts it, and holds about $192. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x04e2214f2e8adfe02fc9fd3520aafaa1a9822bfa#code) names its three validators and the threshold of two in its own code, so nothing can change them.
- [One route](https://etherscan.io/address/0x7ce0c5b1d9d0fb35f2d7d57dfe21f371c8dd9f14) holds 0.1234 ETH and accepts messages from chain 537713 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. Value basis escrow: what those routes hold in ETH and priced tokens (0x7ce0c5b1 0.1234 ETH). No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is two. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0x2b9a8bdd, controls (setInterchainSecurityModule on 0x7ce0c5b1). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 278 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x04e2214f2e8adfe02fc9fd3520aafaa1a9822bfa: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
