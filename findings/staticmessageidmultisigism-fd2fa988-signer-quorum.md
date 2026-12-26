---
id: staticmessageidmultisigism-fd2fa988-signer-quorum
format: 2
title: "Hyperlane module for chain 61803 trusts one ECDSA validator key"
status: confirmed
severity: MEDIUM
justification: "One forged key passes any message; the route's owner can switch it, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 243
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
  call: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0x52b8a1566e05eaf384aba45c866005ba95af781b"], 1]
  says: "the module names 1 validator and a threshold of 1"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  has: "00000000000000000000000052b8a1566e05eaf384aba45c866005ba95af781b"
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
  bytecode: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099"
  data: "0xde523cf3"
  is: "0x00000000000000000000000057e3822e6066b7e004c7585dbeae9ff931c0292c"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0x57e3822e6066b7e004c7585dbeae9ff931c0292c"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d03000000010000f16b010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000f8aaed754cc3d55b8fe2d87aaf9768ef20f9b09900000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000d607b58d15405fcf5bc8557e9bde52736c1158c3000000000000000000000000fa7a4719503f74974fdefddcf2d4febdbcbc403b000000000000000000000000fd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  says: "0x57e3822e wants three of its three modules, 0xfd2fa988 among them"
  for:
  - evidence-2
- id: "holds-f8aaed-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099"]
  is: "242706456"
  says: "the route 0xf8aaed75 holds 242.7065 USDC"
  for:
  - what
  - evidence-2
- id: "can-change"
  call: "0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099"
  fn: "owner()(address)"
  is: "0xb2b4bc9d02970a55eff64c2d84c622c87967c19d"
  says: "the owner of the route, one account"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099"
  data: "0x0e72cc06000000000000000000000000fd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
  from: "0xb2b4bc9d02970a55eff64c2d84c622c87967c19d"
  is: "0x"
  says: "the owner of the route 0xf8aaed75 names another module in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099"
  data: "0x0e72cc06000000000000000000000000fd2fa988d7a364fdc1b9b8f9a0c45583ab905168"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: one validator fixed in code; the one route holds 242.71 USDC; its owner names another module in one call, and another account is refused."
  claims: "e47d221b6fee313711eae2d57d50bf71b1d4170cfacf61a1aa1946b7bd13c23d"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xb2b4bc9d, controls (setInterchainSecurityModule on 0xf8aaed75)); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "700bdaeb19655d3fcc54b8125ca3c6b7e06c5f6cc8726a0af28a23ba8b565dfb"
related:
- contract-fd2fa988-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from chain 61803 is genuine: its one validator must have signed it with ECDSA. One contract trusts it, and holds about $243. A quantum attacker who derives one key can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168#code) names its one validator in its own code, so nothing can change it.
- [One route](https://etherscan.io/address/0xf8aaed754cc3d55b8fe2d87aaf9768ef20f9b099) holds 242.71 USDC and accepts messages from chain 61803 through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers one signature over the message's checkpoint with ecrecover and wants it to match a listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. One of them reaches this module, through a module of its own. Value basis escrow: what those routes hold in ETH and priced tokens (0xf8aaed75 242.71 USDC). No module with an older card guards these routes. No second module can pass the same messages, so the threshold that counts for the route is one. 1 route also caps the amount with a rate limit (0xf8aaed75). Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xb2b4bc9d, controls (setInterchainSecurityModule on 0xf8aaed75). But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 214 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0xfd2fa988d7a364fdc1b9b8f9a0c45583ab905168: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
