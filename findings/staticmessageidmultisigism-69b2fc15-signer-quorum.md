---
id: staticmessageidmultisigism-69b2fc15-signer-quorum
format: 2
title: "Hyperlane module for Prom trusts two of two ECDSA validator keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys pass any message; one owner can switch every route, but no post-quantum module exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  name: "StaticMessageIdMultisigIsm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "none"
value:
  usd: 90698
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
  call: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  fn: "validatorsAndThreshold(bytes)(address[],uint8)"
  args: ["0x"]
  is: [["0xf0f07c7be1cf6ee577c9a71f042a4b59106b94cb", "0x967e0b3bd10d9b7765a2d434f660511aa912b78d"], 2]
  says: "the module names 2 validators and a threshold of 2"
  for:
  - evidence-1
  - what
- id: "set-in-code"
  bytecode: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  has: "000000000000000000000000f0f07c7be1cf6ee577c9a71f042a4b59106b94cb000000000000000000000000967e0b3bd10d9b7765a2d434f660511aa912b78d"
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
  bytecode: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  has: "735371942d3ed75b10d77f0f4184ddc85cc35a1420"
  says: "the code is a small proxy that pushes this one implementation address"
  for:
  - notes
- id: "no-owner"
  call: "0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  fn: "owner()(address)"
  reverts: true
  says: "the module answers no owner call"
  for:
  - notes
- id: "route-ism"
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  data: "0xde523cf3"
  is: "0x000000000000000000000000e6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  says: "the route names its own module"
  for:
  - evidence-2
  - what
- id: "step-1"
  call: "0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000e3010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cb0407ec7004e9017ead0975d2358c7acb862a0800000000000000000000000099e055700c437d2127b7b0dd9fb96119a7cd021a"
  says: "0xe6896bbb wants two of its two modules, 0xcb0407ec among them"
  for:
  - evidence-2
- id: "step-2"
  call: "0xcb0407ec7004e9017ead0975d2358c7acb862a08"
  data: "0x15ce45a20000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000e3010101010101010101010101010101010101010101010101010101010101010100000001000000000000000000000000ba18df45758a09647f1902a06807844ea5dd47b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000033b2e3c9fd0803ce800000000000000000000000000000000000000000000"
  is: "0x00000000000000000000000069b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  says: "for a message from Prom, 0xcb0407ec hands the check to 0x69b2fc15"
  for:
  - evidence-2
- id: "holds-ba18df-usdt"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0xba18df45758a09647f1902a06807844ea5dd47b4"]
  is: "90147586125"
  says: "the route 0xba18df45 holds 90,147.5861 USDT"
  for:
  - what
  - evidence-2
- id: "holds-424712-usdc"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x424712bec7c94a0f804c50f77b641a24f33a138e"]
  is: "661409828"
  says: "the route 0x424712be holds 661.4098 USDC"
  for:
  - what
- id: "can-change"
  call: "0xba18df45758a09647f1902a06807844ea5dd47b4"
  fn: "owner()(address)"
  is: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  says: "the owner of the route, a contract"
  for:
  - justification
  - action
  - notes
- id: "sw-1"
  call: "0xcb0407ec7004e9017ead0975d2358c7acb862a08"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000e300000000000000000000000069b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  from: "0xa72f2eac9e63fa5789dd46871dcce70459e63a9c"
  is: "0x"
  says: "the owner of the routing module 0xcb0407ec names another module there for Prom in one call"
  for:
  - justification
  - action
  - notes
- id: "sw-other"
  call: "0xcb0407ec7004e9017ead0975d2358c7acb862a08"
  data: "0x4c0a2ffc00000000000000000000000000000000000000000000000000000000000000e300000000000000000000000069b2fc1567e1a18cd68362f624b6f5a25f9a838f"
  from: "0x2222222222222222222222222222222222222222"
  reverts: true
  says: "another account cannot"
  for:
  - justification
  - notes
- id: "sw-ism"
  call: "0x424712bec7c94a0f804c50f77b641a24f33a138e"
  fn: "interchainSecurityModule()(address)"
  is: "0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  says: "the route 0x424712be names its own module"
  for:
  - notes
- id: "sw-path-1"
  call: "0xe6896bbb4a70bfca240cf24e3ae9c56c4fc835fe"
  data: "0x6f72df750000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000008d0300000001000000e3000000000000000000000000d9c95e2ad330e11d7dfa58f18504049f625e955e00000001000000000000000000000000424712bec7c94a0f804c50f77b641a24f33a138e000000000000000000000000bebebebebebebebebebebebebebebebebebebebe00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000"
  is: "0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000cb0407ec7004e9017ead0975d2358c7acb862a0800000000000000000000000099e055700c437d2127b7b0dd9fb96119a7cd021a"
  says: "for a message from Prom to it, 0xe6896bbb passes the check on to 0xcb0407ec"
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
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: both validators fixed in code; the largest route holds 90,147.59 USDT; one owner sets the routing module that every route follows, and another account is refused."
  claims: "74bddff590729ca0985acab20cc552518d5ea39a5fafc72b3c9198a52ed330a5"
- who: "skylenet:T-01a2b3d1-2c6b-7344-831a-627e720d7ecf, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold at the block; the name and verified reads could not run here and are left to the gate. LOW rested on one owner's setting (every route's check runs through a setting that one owner, 0xa72f2eac, controls (set on the routing module 0xcb0407ec), also for the routes that name their own module); no post-quantum module exists to switch to, so the fix is a new deployment plus that setting: MEDIUM (the owner's census session, 2026-12-26). Only the rating, its justification and that sentence changed."
  claims: "f755623133e579deed558a7918cdd4ab6d789b38b5b86c0f0c442ab0fa611239"
related:
- contract-69b2fc15-fixed-signer
---

## What happens

This Hyperlane module decides whether a message from Prom is genuine: both of its validators must have signed it with ECDSA. Two contracts trust it, and they hold about $90,700. A quantum attacker who derives two keys can fake a message and take those tokens.

## Evidence

- [The module](https://etherscan.io/address/0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f#code) names its two validators and the threshold of two in its own code, so nothing can change them.
- [The largest route](https://etherscan.io/address/0xba18df45758a09647f1902a06807844ea5dd47b4) holds 90,147.59 USDT and accepts messages from Prom through this module.

## Reviewer notes

### Mechanism

verify(metadata, message) recovers two signatures over the message's checkpoint with ecrecover and wants each to match the next listed validator. The Mailbox hands a message to its recipient once the recipient's module accepts it. Routes were found from every address that ever received or sent a message through the Mailboxes of Ethereum: each one's module, or its Mailbox's default, was followed at the block through routing and aggregation modules for each chain it has a remote router for. 2 of them reach this module, 2 through a module of their own. Value basis escrow: what those routes hold in ETH and priced tokens (0xba18df45 90,147.59 USDT; 0x424712be 661.41 USDC). Don't add this value to others: the same routes already stand behind staticmessageidmultisigism-288dd3e0-signer-quorum. No second module can pass the same messages, so the threshold that counts for the route is two. Rated MEDIUM (step 3; the owner's census session, 2026-12-26): every route's check runs through a setting that one owner, 0xa72f2eac, controls (set on the routing module 0xcb0407ec), also for the routes that name their own module. But no post-quantum module exists yet, so the fix is a new deployment plus that setting.

### Checks

- eth_getCode at block 26,700,000: 246 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,700,000: no answer
- Etherscan for 0x69b2fc1567e1a18cd68362f624b6f5a25f9a838f: verified, name StaticMessageIdMultisigIsm
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a caller check: any account can deliver a message.
- Ruled out: a setter: the validators are part of the code.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: MEDIUM to LOW (step 3): one owner can switch all its routes by a setting.
- 2026-12-25: confirmed (#5249): checks re-run at the block; the rating stands under R1/R2.
- 2026-12-26: LOW to MEDIUM (the owner's census session, 2026-12-26): no post-quantum module exists yet.
